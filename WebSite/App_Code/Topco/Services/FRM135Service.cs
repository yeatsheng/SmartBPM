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
using Topco.Utility.Services;
using System.Web.Script.Serialization;
using System.IO;
using System.Xml;
using System.ServiceModel.Configuration;

/// <summary>
/// FRM135Service 的摘要描述
/// </summary>
public class FRM135Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "135";

    public FRM135Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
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


    public DataTable GetEmployType(string cocode, string year, string month)
    {
        string resultStatus = "", errorMessage = "", url = "";
        DataTable dt = new DataTable();

        try
        {
            // 判斷當前網址，選擇對應的 WebService URL
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
                url = string.Format("http://10.129.1.153/Hrws/TSCIntegrationService.asmx/GetMonthlyLeaveDataSummary?pCoCode={0}&pYear={1}&pMonth={2}", cocode, year, month);
            }
            else
            {
                //url = string.Format("http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetMonthlyLeaveDataSummary?pCoCode={0}&pYear={1}&pMonth={2}", cocode, year, month);
                url = string.Format("http://10.129.1.153/hrws_test/efIntegration.asmx/GetMonthlyLeaveDataSummary?pCoCode={0}&pYear={1}&pMonth={2}", cocode, year, month);

                //http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetMonthlyLeaveDataSummary
            }

            // 調用 WebService 並取得結果
            dt = GetServiceResult(url, out resultStatus, out errorMessage);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error in GetEmployType: " + ex.Message);
        }

        return dt;
    }




    private DataSet ConvertXmlToDataSet(string xmlString)
    {
        DataSet ds = new DataSet();

        try
        {
            XmlDocument dom = new XmlDocument();
            dom.LoadXml(xmlString);

            XmlReader xmlreader = XmlReader.Create(new System.IO.StringReader(dom.InnerXml));
            ds.ReadXml(xmlreader);
        }
        catch (Exception ex)
        {
        }
        return ds;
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

    public DataTable GetReportInformation(string cocode, string year, string month)
    {
        //http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetMonthlyLeaveDataSummary
        
        string apiUrl = "http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetMonthlyLeaveDataSummary";
        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
        
        //string userID = "ap_admin";
        //string userPWD = "ap_admin";

        //// 先取得登入 cookies
        //var cookieContainer = SetHttpClientLogin(userID, userPWD);
        //if (cookieContainer == null)
        //{
        //    throw new Exception("登入失敗，無法取得 Cookie。");
        //}

        if (currentUrl.Contains("portal.topco-global.com/bpm"))
        {
            // 正式區
            apiUrl = "http://10.129.1.153/hrws/efIntegration.asmx?op=GetMonthlyLeaveDataSummary";
        }
        else if (currentUrl.Contains("portaluat.topco-global.com/bpm"))
        {
            // 驗證區
            apiUrl = "http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetMonthlyLeaveDataSummary";
        }

        // 準備 API 請求
        var apiRequest = (HttpWebRequest)WebRequest.Create(apiUrl);
        apiRequest.Method = "POST";
        apiRequest.ContentType = "application/json";
        //apiRequest.CookieContainer = cookieContainer;

        var payload = new
        {
            cocode = cocode,
            year = year,
            month = month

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


            if (obj != null && obj.ResponseData != null && obj.ResponseData.Length > 0)
            {
                foreach (var item in obj.ResponseData)
                {
                    var row = dt.NewRow();


                    row["cocode"] = item.cocode;
                    row["ym"] = item.ym;
                    row["deptno"] = item.deptno;
                    row["deptabbv"] = item.deptabbv;
                    row["empno"] = item.empno;
                    row["empnamec"] = item.empnamec;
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
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form135Data formData)
    {
        var bpChainId = "supers-3";//預設總經理
        string Cocode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        if (!String.IsNullOrEmpty(Cocode) && (Cocode.StartsWith("A") || Cocode.StartsWith("J23")))
        {
            bpChainId = "supers-1";//執行長
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, Cocode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form135Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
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
                        SELECT TYPEID, TYPETEXT FROM FRM135_R1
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
                                   SELECT XStatus FROM FRM135_R3 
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
    /// <summary>
    /// 呼叫WEBSERVICE寫入DHR211
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public DataTable SetDataStationFinish(Form135Data formData)
    {
        // 建立 DataTable 並填入要送的欄位
        var dt = new DataTable("Table");
        var cols = new[] {
        "COCODE","YM","EMPNO","DEPTNO","DUTYNO","DCLASS","DLEVEL",
        "SIGNCODE","FULLABS","GENDER","EDUCODE","WORKYEARS","LOCATION","IO",
        //... 其他 ABSxx 欄位 ...
        "ABS098"
    };
        foreach (var c in cols)
            dt.Columns.Add(c, typeof(string));

        foreach (var item in formData.FRM135_D1)
        {
            var row = dt.NewRow();
            row["COCODE"] = item.CoCode;
            row["YM"] = item.YM;
            row["EMPNO"] = item.EMPNO;
            row["DEPTNO"] = item.DEPTNO;
            row["DUTYNO"] = item.DUTYNO;
            row["DCLASS"] = item.DCLASS;
            row["DLEVEL"] = item.DLEVEL;
            row["SIGNCODE"] = item.SIGNCODE;
            row["FULLABS"] = item.FULLABS;
            row["GENDER"] = item.GENDER;
            row["EDUCODE"] = item.EDUCODE;
            row["WORKYEARS"] = item.WORKYEARS;
            row["LOCATION"] = item.LOCATION;
            row["IO"] = item.IO;
            row["ABS098"] = item.ABS098;
            dt.Rows.Add(row);
        }

        // 組成 XML
        var ds = new DataSet("NewDataSet");
        ds.Tables.Add(dt);
        var sw = new StringWriter();
        ds.WriteXml(sw, XmlWriteMode.IgnoreSchema);
        string pXmlParam = sw.ToString();

        // 目標網址（非 SOAP，直接 POST）
        string targetUrl = "http://10.129.130.131/EFNET/ERP_TEST_XML.aspX";

        // 建立 POST 請求
        var req = (HttpWebRequest)WebRequest.Create(targetUrl);
        req.Method = "POST";
        req.ContentType = "text/xml; charset=utf-8";

        byte[] dataBytes = Encoding.UTF8.GetBytes(pXmlParam);
        req.ContentLength = dataBytes.Length;

        using (var stream = req.GetRequestStream())
        {
            stream.Write(dataBytes, 0, dataBytes.Length);
        }

        // 讀取回應
        using (var resp = (HttpWebResponse)req.GetResponse())
        using (var reader = new StreamReader(resp.GetResponseStream()))
        {
            string responseXml = reader.ReadToEnd();

            // 解析回傳 XML（假設仍然是 DataSet 格式）
            var dsRet = new DataSet();
            using (var sr = new StringReader(responseXml))
                dsRet.ReadXml(sr);

            DataTable resultTable = dsRet.Tables.Count > 0 ? dsRet.Tables[0] : new DataTable();
            HttpContext.Current.Items["tableExport"] = resultTable;
            return resultTable;
        }
    }



    //public DataTable SetDataStationFinish(Form135Data formData)
    //{
    //    // 建立 DataTable 並填入要送的欄位
    //    var dt = new DataTable("Table");
    //    var cols = new[] {
    //    "COCODE","YM","EMPNO","DEPTNO","DUTYNO","DCLASS","DLEVEL",
    //    "SIGNCODE","FULLABS","GENDER","EDUCODE","WORKYEARS","LOCATION","IO",
    //    //... 其他 ABSxx 欄位 ...
    //    "ABS098"
    //};
    //    foreach (var c in cols)
    //        dt.Columns.Add(c, typeof(string));

    //    foreach (var item in formData.FRM135_D1)
    //    {
    //        var row = dt.NewRow();
    //        row["COCODE"] = item.CoCode;
    //        row["YM"] = item.YM;
    //        row["EMPNO"] = item.EMPNO;
    //        row["DEPTNO"] = item.DEPTNO;
    //        row["DUTYNO"] = item.DUTYNO;
    //        row["DCLASS"] = item.DCLASS;
    //        row["DLEVEL"] = item.DLEVEL;
    //        row["SIGNCODE"] = item.SIGNCODE;
    //        row["FULLABS"] = item.FULLABS;
    //        row["GENDER"] = item.GENDER;
    //        row["EDUCODE"] = item.EDUCODE;
    //        row["WORKYEARS"] = item.WORKYEARS;
    //        row["LOCATION"] = item.LOCATION;
    //        row["IO"] = item.IO;
    //        row["ABS098"] = item.ABS098;
    //        dt.Rows.Add(row);
    //    }

    //    // 將 DataSet 轉為 XML 字串
    //    var ds = new DataSet("NewDataSet");
    //    ds.Tables.Add(dt);
    //    var sw = new StringWriter();
    //    ds.WriteXml(sw, XmlWriteMode.IgnoreSchema);
    //    string pXmlParam = sw.ToString();

    //    // 組 SOAP Body
    //    string soapBody = string.Format(
    //        "<?xml version=\"1.0\" encoding=\"utf-8\"?>" +
    //        "<soap:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" " +
    //                       "xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" " +
    //                       "xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\">" +
    //          "<soap:Body>" +
    //            "<InsertMonthlyAttendanceSummary xmlns=\"http://tempuri.org/\">" +
    //              "<pXmlParam>{0}</pXmlParam>" +
    //            "</InsertMonthlyAttendanceSummary>" +
    //          "</soap:Body>" +
    //        "</soap:Envelope>", pXmlParam
    //    );

    //    // 判斷呼叫 URL
    //    string apiUrl = "http://10.129.7.61/erpws/efIntegration_ERP.asmx";
    //    string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //    if (currentUrl.Contains("portal.topco-global.com/bpm"))
    //        apiUrl = "http://10.129.1.67/erpws/efIntegration_ERP.asmx";

    //    var req = (HttpWebRequest)WebRequest.Create(apiUrl);
    //    req.Method = "POST";
    //    req.ContentType = "text/xml; charset=utf-8";
    //    req.Headers.Add("SOAPAction", "\"http://tempuri.org/InsertMonthlyAttendanceSummary\"");

    //    byte[] bytes = Encoding.UTF8.GetBytes(soapBody);
    //    using (var stm = req.GetRequestStream())
    //        stm.Write(bytes, 0, bytes.Length);

    //    using (var resp = (HttpWebResponse)req.GetResponse())
    //    using (var sr = new StreamReader(resp.GetResponseStream()))
    //    {
    //        string xmlRet = sr.ReadToEnd();
    //        var dsRet = new DataSet();
    //        using (var reader = new StringReader(xmlRet))
    //            dsRet.ReadXml(reader);

    //        DataTable resultTable = dsRet.Tables["Table"];
    //        HttpContext.Current.Items["tableExport"] = resultTable;
    //        return resultTable;
    //    }
    //}




    //public DataTable SetDataStationFinish(Form135Data formData)
    //{

    //    var pXmlParam = "自己組";

    //    // 應該先組好XML在呼叫WS
    //    string apiUrl = string.Format("http://10.129.7.61/erpws/efIntegration_ERP.asmx?op=InsertMonthlyAttendanceSummary?pXmlParam={0}", pXmlParam);
    //    string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //    if (currentUrl.Contains("portal.topco-global.com/bpm"))
    //        apiUrl = string.Format("http://10.129.1.67/erpws/efIntegration_ERP.asmx?op=InsertMonthlyAttendanceSummary?pXmlParam={0}", pXmlParam);


    //    // 建立 DataTable 並填入要送的欄位
    //    var dt = new DataTable("Table");
    //    var cols = new[] {
    //    "COCODE","YM","EMPNO","DEPTNO","DUTYNO","DCLASS","DLEVEL",
    //    "SIGNCODE","FULLABS","GENDER","EDUCODE","WORKYEARS","LOCATION","IO",
    //    //... 其他 ABSxx 欄位 ...
    //    "ABS098"
    //};
    //    foreach (var c in cols)
    //        dt.Columns.Add(c, typeof(string));

    //    // 假設 formData.Items 是要送的多筆紀錄
    //    foreach (var item in formData.FRM135_D1)
    //    {
    //        var row = dt.NewRow();
    //        row["COCODE"] = item.CoCode;
    //        row["YM"] = item.YM;
    //        row["EMPNO"] = item.EMPNO;
    //        row["DEPTNO"] = item.DEPTNO;
    //        row["DUTYNO"] = item.DUTYNO;
    //        row["DCLASS"] = item.DCLASS;
    //        row["DLEVEL"] = item.DLEVEL;
    //        row["SIGNCODE"] = item.SIGNCODE;
    //        row["FULLABS"] = item.FULLABS;
    //        row["GENDER"] = item.GENDER;
    //        row["EDUCODE"] = item.EDUCODE;
    //        row["WORKYEARS"] = item.WORKYEARS;
    //        row["LOCATION"] = item.LOCATION;
    //        row["IO"] = item.IO;
    //        // ... 其他 ABS 欄位賦值 ...
    //        row["ABS098"] = item.ABS098;
    //        dt.Rows.Add(row);
    //    }

    //    // 先把 DataSet 寫成 XML 字串（和前面一樣）
    //    var ds = new DataSet("NewDataSet");
    //    ds.Tables.Add(dt);
    //    var sw = new StringWriter();
    //    ds.WriteXml(sw, XmlWriteMode.IgnoreSchema);
    //    string datasetXml = sw.ToString();

    //    string escapedXml = EscapeXml(datasetXml);

    //    string soapBody = string.Format(
    //        "<?xml version=\"1.0\" encoding=\"utf-8\"?>" +
    //        "<soap:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" " +
    //                       "xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" " +
    //                       "xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\">" +
    //          "<soap:Body>" +
    //            "<InsertMonthlyAttendanceSummary xmlns=\"http://tempuri.org/\">" +
    //              "<ds>{0}</ds>" +
    //            "</InsertMonthlyAttendanceSummary>" +
    //          "</soap:Body>" +
    //        "</soap:Envelope>",
    //        escapedXml
    //    );

    //    // 接下來再把 soapBody 寫入 RequestStream，步驟同前面示範
    //    var req = (HttpWebRequest)WebRequest.Create(apiUrl);
    //    req.Method = "POST";
    //    req.ContentType = "text/xml; charset=utf-8";
    //    req.Headers.Add("SOAPAction", "\"http://tempuri.org/InsertMonthlyAttendanceSummary\"");

    //    byte[] bytes = Encoding.UTF8.GetBytes(soapBody);
    //    using (var stm = req.GetRequestStream())
    //        stm.Write(bytes, 0, bytes.Length);

    //    // 讀取回應也同前面做法
    //    using (var resp = (HttpWebResponse)req.GetResponse())
    //    using (var sr = new StreamReader(resp.GetResponseStream()))
    //    {
    //        string xmlRet = sr.ReadToEnd();
    //        var dsRet = new DataSet();
    //        using (var reader = new StringReader(xmlRet))
    //            dsRet.ReadXml(reader);

    //        DataTable resultTable = dsRet.Tables["Table"];
    //        HttpContext.Current.Items["tableExport"] = resultTable;
    //        return resultTable;
    //    }

    //}



    /// <summary>
    /// 將字串裡的特殊 XML 字元轉為 entity
    /// </summary>
    private string EscapeXml(string xml)
    {
        if (string.IsNullOrEmpty(xml)) return string.Empty;
        return xml
            .Replace("&", "&amp;")
            .Replace("<", "&lt;")
            .Replace(">", "&gt;")
            .Replace("\"", "&quot;")
            .Replace("'", "&apos;");
    }
}