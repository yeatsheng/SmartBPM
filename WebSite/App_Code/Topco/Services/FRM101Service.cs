using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using System.Web.Script.Serialization;
using System.IO;
using System.Xml;
using System.ServiceModel.Configuration;
using System.Web.Services;
using System.Web.Script.Services;
using Topco.Utility.Extends;
using System.Text.RegularExpressions;


/// <summary>
/// FRM101Service 的摘要描述
/// </summary>
public class FRM101Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "101";

    public FRM101Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public CookieContainer SetHttpClientLogin(string userID, string userPWD)
    {
        var cookieContainer = new CookieContainer();

        try
        {
            string loginUrl = "https://logindev.topco-global.com/nidp/idff/sso"; // 預設為 dev
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();

            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
                // 正式區
                loginUrl = "https://login.topco-global.com/nidp/idff/sso";
                userPWD = "smc2006$";
            }
            else if (currentUrl.Contains("portaluat.topco-global.com/bpm"))
            {
                // 驗證區
                loginUrl = "https://loginuat.topco-global.com/nidp/idff/sso";
            }

            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };

            string postData = "option=credential"
                            + "&Ecom_User_ID=" + HttpUtility.UrlEncode(userID)
                            + "&Ecom_Password=" + HttpUtility.UrlEncode(userPWD);

            byte[] data = Encoding.UTF8.GetBytes(postData);

            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(loginUrl);
            request.Method = "POST";
            request.ContentType = "application/x-www-form-urlencoded";
            request.ContentLength = data.Length;
            request.CookieContainer = cookieContainer;

            using (Stream requestStream = request.GetRequestStream())
            {
                requestStream.Write(data, 0, data.Length);
            }

            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            {
                // 登入後 cookies 已儲存至 cookieContainer
            }

            return cookieContainer;
        }
        catch
        {
            return null;
        }
    }

    public DataTable GetReportInformation(string ym, string pCocode, string pSendEmpCode)
    {

        string apiUrl = "https://portaldev.topco-global.com/CommonApi/MyReport/SelectMyReportLackList_1";

        string strWhere = "IsSend='1' and LastWorkDate >= GETDATE()";
        string urlEncodedWhere = HttpUtility.UrlEncode(strWhere);
        string Hrwsurl = "http://10.129.1.153/Hrws_test/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode=&pStrWhere=" + urlEncodedWhere;

        var pSendEmpCodeNew = "";
        pSendEmpCodeNew = GetSendEmployee(Hrwsurl);

        //string apiUrl = "https://portaldev.topco-global.com/CommonApi/Help/Api/POST-MyReport-SelectMyReportLackList_1";
        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
        string userID = "ap_admin";
        string userPWD = "ap_admin";

        // 先取得登入 cookies
        var cookieContainer = SetHttpClientLogin(userID, userPWD);
        //apiRequest.CookieContainer = cookieContainer;
        if (cookieContainer == null)
        {
            throw new Exception("登入失敗，無法取得 Cookie。");
        }

        if (currentUrl.Contains("portal.topco-global.com/bpm"))
        {
            // 正式區
            apiUrl = "https://portal.topco-global.com/CommonApi/MyReport/SelectMyReportLackList_1";
            
            string strWhere1 = "IsSend='1' and LastWorkDate >= GETDATE()";
            string urlEncodedWhere1 = HttpUtility.UrlEncode(strWhere1);
            string Hrwsurl1 = "http://10.129.1.153/Hrws/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode=&pStrWhere=" + urlEncodedWhere1;
            pSendEmpCodeNew = GetSendEmployee(Hrwsurl1);
        }
        else if (currentUrl.Contains("portaluat.topco-global.com/bpm"))
        {
            // 驗證區
            apiUrl = "https://portaluat.topco-global.com/CommonApi/MyReport/SelectMyReportLackList_1";

        }

        // 準備 API 請求
        var apiRequest = (HttpWebRequest)WebRequest.Create(apiUrl);
        apiRequest.Method = "POST";
        apiRequest.ContentType = "application/json";
        apiRequest.CookieContainer = cookieContainer;

        //呼叫TSCIntegrationService 取得pSendEmpCode
        //var pSendEmpCodeNew = GetSendEmployee(Hrwsurl);

        var payload = new
        {
            pCocode = pCocode,
            pYM = ym,
            pSendEmpCode = pSendEmpCodeNew,
        };
        string jsonPayload = new JavaScriptSerializer().Serialize(payload);
        byte[] apiBytes = Encoding.UTF8.GetBytes(jsonPayload);

        using (var requestStream = apiRequest.GetRequestStream())
        {
            requestStream.Write(apiBytes, 0, apiBytes.Length);
        }

        using (var response = (HttpWebResponse)apiRequest.GetResponse())
        using (var reader = new StreamReader(response.GetResponseStream()))
        {
            string result = reader.ReadToEnd();

            if (!result.TrimStart().StartsWith("{") && !result.TrimStart().StartsWith("["))
            {
                throw new Exception("API 回傳非 JSON 格式，實際回傳：" + result);
            }
            var obj = new JavaScriptSerializer().Deserialize<ReportResponse>(result);
           



            DataTable dt = new DataTable();
            dt.Columns.Add("cocode");
            dt.Columns.Add("ym");
            dt.Columns.Add("deptno");
            dt.Columns.Add("deptabbv");
            dt.Columns.Add("empno");
            dt.Columns.Add("empnamec");
            dt.Columns.Add("less_cnts");
            dt.Columns.Add("lacklist");
            dt.Columns.Add("report_type");

            //將 ResponseData 填入 DataTable
            if (obj != null && obj.ResponseData != null && obj.ResponseData.Length > 0)
            {
                foreach (var item in obj.ResponseData)
                {
                    var row = dt.NewRow();


                    row["cocode"] = item.cocode;
                    row["ym"] = item.ym;
                    row["deptno"] = item.deptno;
                    //row["deptabbv"] = item.deptabbv;

                    var deptName = GetDeptName(item.deptno, item.cocode);
                    row["deptabbv"] = string.IsNullOrEmpty(deptName) ? item.deptabbv : deptName;
  

                    row["empno"] = item.empno;
                    //row["empnamec"] = item.empnamec;
                    var empname = GetEmpName(item.empno, item.cocode);
                    row["empnamec"] = string.IsNullOrEmpty(empname) ? item.empnamec : empname;

               
                    row["less_cnts"] = item.less_cnts;
                    row["lacklist"] = item.lacklist;
                    row["report_type"] = item.report_type;
                    dt.Rows.Add(row);
                }
            }

            //return dt;
            HttpContext.Current.Items["tableExport"] = dt;


            return dt;
        }
    }

    // 回應格式物件
    public class ReportResponse
    {
        public string ResponseCmd { get; set; }
        public ReportItem[] ResponseData { get; set; }
        public string ResponseNo { get; set; }
        public string ResponseNa { get; set; }
    }
    public class ReportItem
    {
        public string cocode { get; set; }
        public string ym { get; set; }
        public string deptno { get; set; }
        public string deptabbv { get; set; } // 部門名稱
        public string empno { get; set; }
        public string empnamec { get; set; }
        public string less_cnts { get; set; }
        public string lacklist { get; set; }
        public string report_type { get; set; }
        
        
    }
    /// <summary>
    /// 取得海外人員編號清單（以 ',' 分隔）
    /// </summary>
    private string GetSendEmployee(string Hrwsurl)
    {
        string result = string.Empty;
        string resultStatus = "";
        string errorMessage = "";

        // 假設這是你封裝的呼叫 WebService 並解析成 DataTable 的方法
        DataTable dt = GetServiceResult(Hrwsurl, out resultStatus, out errorMessage);

        for (int i = 0; i < dt.Rows.Count; i++)
        {
            result += dt.Rows[i]["Code"].ToString() + "','";
        }

        // 移除最後多餘的 "','"
        if (result.Length > 0)
            result = result.Substring(0, result.Length - 3);

        return result;
    }
    public DataTable GetServiceResult(string url, out string status, out string errorMsg)
    {
        status = "OK";
        errorMsg = "";
        DataTable dt = new DataTable();

        try
        {
            // 呼叫 WebService，回傳 XML 結果
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "GET";

            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            using (StreamReader reader = new StreamReader(response.GetResponseStream()))
            {
                string resultXml = reader.ReadToEnd();

                // 載入原始結果為 XmlDocument
                XmlDocument outerXml = new XmlDocument();
                outerXml.LoadXml(resultXml);

                XmlNodeList stringNodes = outerXml.GetElementsByTagName("string");

                if (stringNodes.Count >= 2 && stringNodes[0].InnerText == "Y")
                {
                    string innerXml = stringNodes[1].InnerText;

                    // 處理 innerXml 中多餘的 XML 宣告
                    if (innerXml.Contains("<?xml"))
                    {
                        int index = innerXml.IndexOf("<?xml");
                        int endIndex = innerXml.IndexOf("?>", index);
                        if (endIndex != -1)
                        {
                            innerXml = innerXml.Substring(endIndex + 2).Trim();
                        }
                    }

                    // 將第二段 string 當作 XML 解析成 DataSet
                    DataSet ds = new DataSet();
                    using (StringReader sr = new StringReader(innerXml))
                    {
                        ds.ReadXml(sr);
                    }

                    if (ds != null && ds.Tables.Count > 0)
                        dt = ds.Tables[0];
                }
                else
                {
                    status = "Error";
                    errorMsg = "WebService 回傳格式錯誤或狀態為 N。";
                }
            }
        }
        catch (Exception ex)
        {
            status = "Error";
            //errorMsg = $"Exception: {ex.Message}\nURL: {url}";
            errorMsg = "Exception: " + ex.Message + "\nURL: " + url;

        }


        return dt;
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form101Data formData)
    {
        var bpChainId = "supers-4";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form101Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得員工姓名
    /// </summary>
    /// <returns>人員資料</returns>
    public string GetEmpName(string empno, string cocode)
    {
        // 為避免 SQL Injection，要手動處理參數
        // 特別是 empno 或 cocode 中若包含單引號，要替換成兩個單引號
        empno = empno.Replace("'", "''");
        cocode = cocode.Replace("'", "''");

        var sql = string.Format(@"
        SELECT 
            CASE 
                WHEN QUITDATE IS NOT NULL 
                THEN empnamec || '(' || QUITDATE || ' 離職)' 
                ELSE empnamec 
            END AS empnamec
        FROM dcd003$master
        WHERE cocode = '{0}' AND empno = '{1}'", cocode, empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                    return result.ToString();
                else
                    return null;
            }
            catch (Exception ex)
            {
                // 可加 log
                return null;
            }
        }
    }
    /// <summary>
    /// 取得部門名稱
    /// </summary>
    /// <returns>部門中文</returns>
    public string GetDeptName(string deptno, string cocode)
    {
        // 防止 SQL Injection
        deptno = deptno.Replace("'", "''");
        cocode = cocode.Replace("'", "''");

        var sql = string.Format(@"
        SELECT DEPTABBV 
        FROM dcd002 
        WHERE cocode = '{0}' AND deptno = '{1}'", cocode, deptno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                    return result.ToString();
                else
                    return null;
            }
            catch (Exception ex)
            {
                // 可以記錄 log
                return null;
            }
        }
    }



    /// <summary>
    /// 取得人員資料
    /// </summary>
    /// <returns>人員資料</returns>
    public DataTable GetEmp(string cocode)
    {
        var sql = string.Format(@"
    SELECT empno, empnamec 
    FROM dcd003$master
    WHERE cocode = '{0}'
        AND estatus <> '3' 
        AND (quitdate IS NULL OR quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ORDER BY empno
", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 取得部門資料
    /// </summary>
    /// <returns>部門資料</returns>
    public DataTable GetDept(string cocode)
    {
        var sql = string.Format(@"
    select deptno,deptabbv from dcd002$master
    WHERE cocode = '{0}' AND status='1'
    ORDER BY deptno
", cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //綁定系統種類
    public DataTable GetMailType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM101_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

        return ee.ExecuteDataTable(sql);

    }



    //檢查申請人員是否有使用下載和匯入功能權限
    public bool GetCreatEmp(string cocode, string empno, string DEPTNO)
    {

        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                   SELECT XStatus FROM FRM101_R3 
                               WHERE (COCODE = '{0}' AND EMPNO = '{1}') OR (COCODE = '{0}' AND DEPTNO = '{2}' AND NULLIF(EMPNO, '') IS NULL)
        ", cocode, empno, DEPTNO);

            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
        }
        return result;
    }

    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptData(string cocode)
    {
        var sql = string.Format(@"
    SELECT m1.deptno, m1.deptabbv, m2.empno, m2.empnamec
    FROM dcd002 m1
    JOIN dcd003 m2 ON m1.deptno = m2.deptno
    WHERE m1.cocode = '{0}' 
      AND m1.status = '1'
      AND m2.cocode = '{0}' 
      AND (m2.estatus <> '3' 
           OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
          )
      AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))

    ORDER BY m1.deptno, m2.empno
    ", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptDataTEST()
    {
        var sql = @"
            select m1.cocode,m1.coabbv,m2.deptno,m2.deptabbv,m1.coabbv ||'(' || m1.cocode||')' || m2.deptabbv || '('||m2.deptno||')' as text
            from dcd001$master m1
            inner join dcd002$master m2 on m1.cocode = m2.cocode 
            where m1.eip_active = 'Y' and m2.status = '1' and m2.pdeptno is not null
            order by m2.cocode,m2.deptno
        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    public string GetRemitEmpName(string empno, string cocode)//撈姓名
    {

        var sql = string.Format(@"
        SELECT m2.empnamec
        FROM dcd002 m1
        JOIN dcd003 m2 ON m1.deptno = m2.deptno
        WHERE m1.status = '1' 
          AND m1.cocode = '{0}'
          AND m2.cocode = '{0}'
          AND m2.empno = '{1}'
          AND (m2.estatus <> '3' 
               OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
              )
          AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ", cocode, empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            //var result = ee.ExecuteScalar(sql);
            //return result.ToString();
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                {
                    return result.ToString();
                }
                else
                {
                    // 输出调试信息或记录日志，以便检查为什么结果为 null
                    Console.WriteLine("Result is null");
                    return null; // 或者返回适当的默认值
                }
            }
            catch (Exception ex)
            {

                return null; // 或者返回适当的默认值
            }

        }

    }
   
    /// <summary>
    /// 取得單位部門資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetDeptnoDataTable(string cocode = "", string deptno = "")
    {
        var str = string.Empty;
        str += !string.IsNullOrEmpty(cocode) ? " AND D.COCODE=:COCODE " : " ";
        str += !string.IsNullOrEmpty(deptno) ? " AND D.DEPTNO=:DEPTNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT D.COCODE, D.DEPTNO, D.DEPTABBV, REPLACE(D.LEADER,'?','0') LEADER,E.EMPNAMEC FROM DCD002$MASTER D, DCD003$MASTER E WHERE
                                    D.COCODE=E.COCODE AND D.LEADER=E.EMPNO AND D.STATUS='1'" + str + "ORDER BY D.DEPTNO");
            var sqlParams = new { COCODE = cocode, DEPTNO = deptno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
}