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
using System.Web.Services;
using System.Web.Script.Services;
using Topco.Utility.Extends;

/// <summary>
/// FRM135Service 的摘要描述
/// </summary>
public class FRM135Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private string serviceUrl;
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


    //欄位範例
    //    public string SetDataStationFinish(Form135Data formData)
    //    {
    //        // 建立 DataTable 並填入要送的欄位
    //        var dt = new DataTable("Table");
    //        var cols = new[] {
    //        "COCODE", "YM", "EMPNO", "DEPTNO", "DUTYNO", "DCLASS", "DLEVEL",
    //        "SIGNCODE", "FULLABS", "GENDER", "EDUCODE", "WORKYEARS", "LOCATION", "IO",
    //        "ABS01", "ABS02", "ABS03", "ABS04", "ABS05", "ABS06", "ABS07",
    //        "ABS08", "ABS09", "ABS10", "ABS11", "ABS12", "ABS13", "ABS14",
    //        "ABS15", "ABS16", "ABS17", "ABS18", "ABS19", "ABS020", "ABS021",
    //        "ABS022", "ABS023", "ABS024", "ABS025", "ABS026", "ABS028", "ABS029",
    //        "ABS032", "ABS033", "ABS034", "ABS035", "ABS036", "ABS037", "ABS038",
    //        "ABS039", "ABS040", "ABS041", "ABS042", "ABS043", "ABS044", "ABS045",
    //        "ABS046", "ABS047", "ABS048", "ABS049", "ABS050", "ABS051", "ABS057",
    //        "ABS058", "ABS059", "ABS061", "ABS098",
    //        "OTTYPE4_ABS014", "OTTYPE4_ABS015", "OTTYPE4_ABS016",
    //        "OTTYPE4_ABS044", "OTTYPE4_ABS045", "OTTYPE4_ABS046", "OTTYPE4_ABS047",
    //        "OTTYPE4_ABS052", "OTTYPE4_ABS053",
    //        "XDATE", "XTIME", "XUSER", "G_DEPTNO",
    //        "EFORM156_NO", "EFORM156_ACTION", "SENDFORM",
    //        "LESSMIN", "LESSPAY", "GETFULLABS",
    //        "PTWORKHR", "PTDPAYHR", "NEW_PAY_HRS",
    //        "EmployeeStateId", "LastWorkDate", "COMPANY",
    //        "CREATOR", "USR_GROUP", "CREATE_DATE", "MODIFIER", "MODI_DATE",
    //        "FLAG"
    //    };
    //        foreach (var c in cols)
    //            dt.Columns.Add(c, typeof(string));

    //        foreach (var item in formData.FRM135_D1)
    //        {
    //            var row = dt.NewRow();
    //            // 基本欄位
    //            row["COCODE"] = item.CoCode;
    //            row["YM"] = item.YM;
    //            row["EMPNO"] = item.EMPNO;
    //            row["DEPTNO"] = item.DEPTNO;
    //            row["DUTYNO"] = item.DUTYNO;
    //            row["DCLASS"] = item.DCLASS;
    //            row["DLEVEL"] = item.DLEVEL;
    //            row["SIGNCODE"] = item.SIGNCODE;
    //            row["FULLABS"] = item.FULLABS;
    //            row["GENDER"] = item.GENDER;
    //            row["EDUCODE"] = item.EDUCODE;
    //            row["WORKYEARS"] = item.WORKYEARS;
    //            row["LOCATION"] = item.LOCATION;
    //            row["IO"] = item.IO;

    //            // ABS 系列
    //            foreach (var num in new[] {
    //    "01","02","03","04","05","06","07","08","09","10","11","12","13","14",
    //    "15","16","17","18","19","020","021","022","023","024","025","026",
    //    "028","029","032","033","034","035","036","037","038","039","040",
    //    "041","042","043","044","045","046","047","048","049","050","051",
    //    "057","058","059","061","098"
    //})
    //            {
    //                var key = "ABS" + num;
    //                var prop = typeof(FRM135_D1).GetProperty(key);
    //                if (prop != null)
    //                {
    //                    object val = prop.GetValue(item, null);
    //                    row[key] = val != null ? val.ToString() : "";
    //                }
    //                else
    //                {
    //                    row[key] = "";
    //                }
    //            }

    //            // OTTYPE4_ABS 系列
    //            foreach (var key in new[] {
    //    "OTTYPE4_ABS014","OTTYPE4_ABS015","OTTYPE4_ABS016",
    //    "OTTYPE4_ABS044","OTTYPE4_ABS045","OTTYPE4_ABS046",
    //    "OTTYPE4_ABS047","OTTYPE4_ABS052","OTTYPE4_ABS053"
    //})
    //            {
    //                var prop = typeof(FRM135_D1).GetProperty(key);
    //                if (prop != null)
    //                {
    //                    object val = prop.GetValue(item, null);
    //                    row[key] = val != null ? val.ToString() : "";
    //                }
    //                else
    //                {
    //                    row[key] = "";
    //                }
    //            }



    //            // 其他欄位
    //            row["XDATE"] = item.XDATE;
    //            row["XTIME"] = item.XTIME;
    //            row["XUSER"] = item.XUSER;
    //            row["G_DEPTNO"] = item.G_DEPTNO;
    //            row["EFORM156_NO"] = item.EFORM156_NO;
    //            row["EFORM156_ACTION"] = item.EFORM156_ACTION;
    //            row["SENDFORM"] = item.SENDFORM;
    //            row["LESSMIN"] = item.LESSMIN;
    //            row["LESSPAY"] = item.LESSPAY;
    //            row["GETFULLABS"] = item.GETFULLABS;
    //            row["PTWORKHR"] = item.PTWORKHR;
    //            row["PTDPAYHR"] = item.PTDPAYHR;
    //            row["NEW_PAY_HRS"] = item.NEW_PAY_HRS;
    //            row["EmployeeStateId"] = item.EmployeeStateId;
    //            row["LastWorkDate"] = item.LastWorkDate;
    //            row["COMPANY"] = item.COMPANY;
    //            row["CREATOR"] = item.CREATOR;
    //            row["USR_GROUP"] = item.USR_GROUP;
    //            row["CREATE_DATE"] = item.CREATE_DATE;
    //            row["MODIFIER"] = item.MODIFIER;
    //            row["MODI_DATE"] = item.MODI_DATE;
    //            row["FLAG"] = item.FLAG;

    //            dt.Rows.Add(row);
    //        }




    //        //// 將 DataSet 轉為 XML 字串
    //        //var ds = new DataSet("NewDataSet");
    //        //ds.Tables.Add(dt);
    //        //var sw = new StringWriter();
    //        //ds.WriteXml(sw, XmlWriteMode.IgnoreSchema);
    //        //string pXmlParam = sw.ToString();

    //        //// 組 SOAP Body
    //        //string soapBody = string.Format(
    //        //    "<?xml version=\"1.0\" encoding=\"utf-8\"?>" +
    //        //    "<soap:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" " +
    //        //                   "xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" " +
    //        //                   "xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\">" +
    //        //      "<soap:Body>" +
    //        //        "<InsertMonthlyAttendanceSummary xmlns=\"http://tempuri.org/\">" +
    //        //          "<pXmlParam>{0}</pXmlParam>" +
    //        //        "</InsertMonthlyAttendanceSummary>" +
    //        //      "</soap:Body>" +
    //        //    "</soap:Envelope>", pXmlParam
    //        //);


    //        // 準備 DataSet
    //        DataSet ds = new DataSet("NewDataSet");
    //        ds.Namespace = "http://tempuri.org/";
    //        dataTable.TableName = "Table";
    //        ds.Tables.Add(dataTable);

    //        // 1. 產生 DataSet 的 XML（省略宣告）
    //        string xmlData;
    //        using (var ms = new MemoryStream())
    //        using (var writer = XmlWriter.Create(ms, new XmlWriterSettings
    //        {
    //            OmitXmlDeclaration = true,
    //            Encoding = Encoding.UTF8,
    //            Indent = false
    //        }))
    //        {
    //            ds.WriteXml(writer, XmlWriteMode.DiffGram);
    //            writer.Flush();
    //            ms.Position = 0;
    //            xmlData = new StreamReader(ms, Encoding.UTF8).ReadToEnd();
    //        }

    //        // 2. 用 CDATA 包裹
    //        string cdataXml = string.Format("<![CDATA[{0}]]>", xmlData);

    //        // 3. 組 SOAP Envelope（避免字串插值）
    //        string soapBody = string.Format(
    //            "<soap:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" " +
    //            "xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" " +
    //            "xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\">" +
    //            "<soap:Body>" +
    //            "<InsertMonthlyAttendanceSummary xmlns=\"http://tempuri.org/\">" +
    //            "<pXmlParam>{0}</pXmlParam>" +
    //            "</InsertMonthlyAttendanceSummary>" +
    //            "</soap:Body>" +
    //            "</soap:Envelope>", cdataXml
    //        );

    //        // 4. 發送 HTTP POST 請求
    //        var req = (HttpWebRequest)WebRequest.Create(serviceUrl);
    //        req.Method = "POST";
    //        req.ContentType = "text/xml; charset=utf-8";
    //        req.Headers.Add("SOAPAction", "\"http://tempuri.org/InsertMonthlyAttendanceSummary\"");

    //        using (var reqStream = req.GetRequestStream())
    //        using (var sw = new StreamWriter(reqStream, Encoding.UTF8))
    //        {
    //            sw.Write(soapBody);
    //        }

    //        // 5. 取得並回傳結果
    //        using (var resp = (HttpWebResponse)req.GetResponse())
    //        using (var sr = new StreamReader(resp.GetResponseStream(), Encoding.UTF8))
    //        {
    //            return sr.ReadToEnd();
    //        }



    //        //// 判斷呼叫 URL
    //        //string apiUrl = "http://10.129.7.61/erpws/efIntegration_ERP.asmx";
    //        //string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //        //if (currentUrl.Contains("portal.topco-global.com/bpm"))
    //        //    apiUrl = "http://10.129.1.67/erpws/efIntegration_ERP.asmx";

    //        //var req = (HttpWebRequest)WebRequest.Create(apiUrl);
    //        //req.Method = "POST";
    //        //req.ContentType = "text/xml; charset=utf-8";
    //        //req.Headers.Add("SOAPAction", "\"http://tempuri.org/InsertMonthlyAttendanceSummary\"");

    //        //byte[] bytes = Encoding.UTF8.GetBytes(soapBody);
    //        //using (var stm = req.GetRequestStream())
    //        //    stm.Write(bytes, 0, bytes.Length);

    //        //using (var resp = (HttpWebResponse)req.GetResponse())
    //        //using (var sr = new StreamReader(resp.GetResponseStream()))
    //        //{
    //        //    string xmlRet = sr.ReadToEnd();
    //        //    var dsRet = new DataSet();
    //        //    using (var reader = new StringReader(xmlRet))
    //        //        dsRet.ReadXml(reader);

    //        //    DataTable resultTable = dsRet.Tables["Table"];
    //        //    HttpContext.Current.Items["tableExport"] = resultTable;
    //        //    return resultTable;
    //        //}
    //    }







    /// <summary>
    /// 呼叫WEBSERVICE寫入DHR211
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public DataTable FinishDHR211(Form135Data formData)
    {
        string resultStatus = "", errorMessage = "", url = "";
        DataTable dt = new DataTable();

        var pXmlParam = @"<?xml version=""1.0"" encoding=""utf-8""?>
<DataSet>
    <xs:schema id=""NewDataSet"" xmlns=""http://tempuri.org/"" xmlns:xs=""http://www.w3.org/2001/XMLSchema"" xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"">
        <xs:element name=""NewDataSet"" msdata:IsDataSet=""true"" msdata:MainDataTable=""Table"" msdata:UseCurrentLocale=""true"">
            <xs:complexType>
                <xs:choice minOccurs=""0"" maxOccurs=""unbounded"">
                    <xs:element name=""Table"">
                        <xs:complexType>
                            <xs:sequence>
                                <xs:element name=""COCODE"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""YM"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""EMPNO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""DEPTNO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""DUTYNO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""DCLASS"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""DLEVEL"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""SIGNCODE"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""FULLABS"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""GENDER"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""EDUCODE"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""WORKYEARS"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""LOCATION"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""IO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS01"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS02"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS03"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS04"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS05"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS06"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS07"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS08"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS09"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS10"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS11"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS12"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS13"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS14"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS15"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS16"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS17"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS18"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS19"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""XDATE"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""XTIME"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""XUSER"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""G_DEPTNO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS020"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS021"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS022"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS023"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS024"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS025"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS026"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""EFORM156_NO"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""EFORM156_ACTION"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""SENDFORM"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS033"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS034"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS035"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS036"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS028"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS029"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS037"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS038"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS039"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS040"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS041"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS042"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS043"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS032"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""LESSMIN"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""LESSPAY"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""GETFULLABS"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""PTWORKHR"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""PTDPAYHR"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""NEW_PAY_HRS"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS044"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS045"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS046"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS047"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS014"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS015"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS016"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS044"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS045"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS046"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""OTTYPE4_ABS047"" type=""xs:string"" minOccurs=""0"" />
                                <xs:element name=""ABS048"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS049"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS050"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS051"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""OTTYPE4_ABS052"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""OTTYPE4_ABS053"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS057"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS058"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS059"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS061"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""ABS098"" type=""xs:string"" minOccurs=""0"" />
                            </xs:sequence>
                        </xs:complexType>
                    </xs:element>
                </xs:choice>
            </xs:complexType>
        </xs:element>
    </xs:schema>
    <diffgr:diffgram xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"" xmlns:diffgr=""urn:schemas-microsoft-com:xml-diffgram-v1"">
        <NewDataSet>
            <Table diffgr:id=""Table1"" msdata:rowOrder=""0"">
                <COCODE>A</COCODE>
                <YM>202505</YM>
                <EMPNO>03052</EMPNO>
                <DEPTNO>06400</DEPTNO>
                <DUTYNO>045</DUTYNO>
                <DCLASS>01</DCLASS>
                <DLEVEL>000</DLEVEL>
                <SIGNCODE>Y</SIGNCODE>
                <FULLABS>N</FULLABS>
                <GENDER>M</GENDER>
                <EDUCODE>3</EDUCODE>
                <WORKYEARS>0.0</WORKYEARS>
                <LOCATION>173</LOCATION>
                <IO>1</IO>
                <ABS01>0</ABS01>
                <ABS02>0</ABS02>
                <ABS03>0</ABS03>
                <ABS04>0</ABS04>
                <ABS05>0</ABS05>
                <ABS06>0</ABS06>
                <ABS07>0</ABS07>
                <ABS08>0</ABS08>
                <ABS09>0</ABS09>
                <ABS10>0</ABS10>
                <ABS11>0</ABS11>
                <ABS12>0</ABS12>
                <ABS13>0</ABS13>
                <ABS14>0</ABS14>
                <ABS15>0</ABS15>
                <ABS16>0</ABS16>
                <ABS17>0</ABS17>
                <ABS18>0</ABS18>
                <ABS19>0</ABS19>
                <XDATE>20250422</XDATE>
                <XTIME>17:22:18</XTIME>
                <XUSER>03052</XUSER>
                <G_DEPTNO>00252</G_DEPTNO>
                <ABS020>0</ABS020>
                <ABS021>0</ABS021>
                <ABS022>0</ABS022>
                <ABS023>0</ABS023>
                <ABS024>0</ABS024>
                <ABS025>0</ABS025>
                <ABS026>0</ABS026>
                <EFORM156_NO></EFORM156_NO>
                <EFORM156_ACTION></EFORM156_ACTION>
                <SENDFORM></SENDFORM>
                <ABS033>0</ABS033>
                <ABS034>0</ABS034>
                <ABS035>0</ABS035>
                <ABS036>0</ABS036>
                <ABS028>0</ABS028>
                <ABS029>0</ABS029>
                <ABS037>0</ABS037>
                <ABS038>0</ABS038>
                <ABS039>0</ABS039>
                <ABS040>0</ABS040>
                <ABS041>0</ABS041>
                <ABS042>0</ABS042>
                <ABS043>0</ABS043>
                <ABS032>0</ABS032>
                <LESSMIN></LESSMIN>
                <LESSPAY></LESSPAY>
                <GETFULLABS></GETFULLABS>
                <PTWORKHR></PTWORKHR>
                <PTDPAYHR></PTDPAYHR>
                <NEW_PAY_HRS>0.00</NEW_PAY_HRS>
                <ABS044>0</ABS044>
                <ABS045>0</ABS045>
                <ABS046>0</ABS046>
                <ABS047>0</ABS047>
                <OTTYPE4_ABS014>0</OTTYPE4_ABS014>
                <OTTYPE4_ABS015>0</OTTYPE4_ABS015>
                <OTTYPE4_ABS016>0</OTTYPE4_ABS016>
                <OTTYPE4_ABS044>0</OTTYPE4_ABS044>
                <OTTYPE4_ABS045>0</OTTYPE4_ABS045>
                <OTTYPE4_ABS046>0</OTTYPE4_ABS046>
                <OTTYPE4_ABS047>0</OTTYPE4_ABS047>
                <ABS048>0</ABS048>
                <ABS049>0</ABS049>
                <ABS050>0</ABS050>
                <ABS051>0</ABS051>
                <OTTYPE4_ABS052>0</OTTYPE4_ABS052>
                <OTTYPE4_ABS053>0</OTTYPE4_ABS053>
                <ABS057>0</ABS057>
                <ABS058>0</ABS058>
                <ABS059>0</ABS059>
                <ABS061>0</ABS061>
                <ABS098>0</ABS098>
            </Table>
            <!-- 第二筆資料 -->
            <Table diffgr:id=""Table2"" msdata:rowOrder=""1"">
                <COCODE>A</COCODE>
                <YM>202505</YM>
                <EMPNO>05060</EMPNO>
                <DEPTNO>06400</DEPTNO>
                <DUTYNO>045</DUTYNO>
                <DCLASS>01</DCLASS>
                <DLEVEL>000</DLEVEL>
                <SIGNCODE>Y</SIGNCODE>
                <FULLABS>N</FULLABS>
                <GENDER>M</GENDER>
                <EDUCODE>3</EDUCODE>
                <WORKYEARS>0.0</WORKYEARS>
                <LOCATION>173</LOCATION>
                <IO>1</IO>
                <ABS01>0</ABS01>
                <ABS02>0</ABS02>
                <ABS03>0</ABS03>
                <ABS04>0</ABS04>
                <ABS05>0</ABS05>
                <ABS06>0</ABS06>
                <ABS07>0</ABS07>
                <ABS08>0</ABS08>
                <ABS09>0</ABS09>
                <ABS10>0</ABS10>
                <ABS11>0</ABS11>
                <ABS12>0</ABS12>
                <ABS13>0</ABS13>
                <ABS14>0</ABS14>
                <ABS15>0</ABS15>
                <ABS16>0</ABS16>
                <ABS17>0</ABS17>
                <ABS18>0</ABS18>
                <ABS19>0</ABS19>
                <XDATE>20250422</XDATE>
                <XTIME>17:22:18</XTIME>
                <XUSER>03052</XUSER>
                <G_DEPTNO>00252</G_DEPTNO>
                <ABS020>0</ABS020>
                <ABS021>0</ABS021>
                <ABS022>0</ABS022>
                <ABS023>0</ABS023>
                <ABS024>0</ABS024>
                <ABS025>0</ABS025>
                <ABS026>0</ABS026>
                <EFORM156_NO></EFORM156_NO>
                <EFORM156_ACTION></EFORM156_ACTION>
                <SENDFORM></SENDFORM>
                <ABS033>0</ABS033>
                <ABS034>0</ABS034>
                <ABS035>0</ABS035>
                <ABS036>0</ABS036>
                <ABS028>0</ABS028>
                <ABS029>0</ABS029>
                <ABS037>0</ABS037>
                <ABS038>0</ABS038>
                <ABS039>0</ABS039>
                <ABS040>0</ABS040>
                <ABS041>0</ABS041>
                <ABS042>0</ABS042>
                <ABS043>0</ABS043>
                <ABS032>0</ABS032>
                <LESSMIN></LESSMIN>
                <LESSPAY></LESSPAY>
                <GETFULLABS></GETFULLABS>
                <PTWORKHR></PTWORKHR>
                <PTDPAYHR></PTDPAYHR>
                <NEW_PAY_HRS>0.00</NEW_PAY_HRS>
                <ABS044>0</ABS044>
                <ABS045>0</ABS045>
                <ABS046>0</ABS046>
                <ABS047>0</ABS047>
                <OTTYPE4_ABS014>0</OTTYPE4_ABS014>
                <OTTYPE4_ABS015>0</OTTYPE4_ABS015>
                <OTTYPE4_ABS016>0</OTTYPE4_ABS016>
                <OTTYPE4_ABS044>0</OTTYPE4_ABS044>
                <OTTYPE4_ABS045>0</OTTYPE4_ABS045>
                <OTTYPE4_ABS046>0</OTTYPE4_ABS046>
                <OTTYPE4_ABS047>0</OTTYPE4_ABS047>
                <ABS048>0</ABS048>
                <ABS049>0</ABS049>
                <ABS050>0</ABS050>
                <ABS051>0</ABS051>
                <OTTYPE4_ABS052>0</OTTYPE4_ABS052>
                <OTTYPE4_ABS053>0</OTTYPE4_ABS053>
                <ABS057>0</ABS057>
                <ABS058>0</ABS058>
                <ABS059>0</ABS059>
                <ABS061>0</ABS061>
                <ABS098>0</ABS098>
            </Table>
        </NewDataSet>
    </diffgr:diffgram>
</DataSet>";

        // 2. 包裝成 SOAP Envelope
        var escapedParam = System.Security.SecurityElement.Escape(pXmlParam);
        var sb = new StringBuilder();

        sb.AppendLine("<?xml version=\"1.0\" encoding=\"utf-8\"?>");
        sb.AppendLine("<soap:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"");
        sb.AppendLine("               xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\"");
        sb.AppendLine("               xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\">");
        sb.AppendLine("  <soap:Body>");
        sb.AppendLine("    <InsertMonthlyAttendanceSummary xmlns=\"http://tempuri.org/\">");
        sb.Append("      <pXmlParam>");
        sb.Append(escapedParam);
        sb.AppendLine("</pXmlParam>");
        sb.AppendLine("    </InsertMonthlyAttendanceSummary>");
        sb.AppendLine("  </soap:Body>");
        sb.Append("</soap:Envelope>");

        string soapRequest = sb.ToString();


        System.Diagnostics.Debug.WriteLine(soapRequest);
        // 或者如果是 Console 應用：
        Console.WriteLine(soapRequest);

        try
        {
            // 判斷當前網址，選擇對應的 WebService URL
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
                url = string.Format("http://10.129.7.61/erpws/efIntegration_ERP.asmx");
            }
            else
            {
                url = string.Format("http://10.129.7.61/erpws/efIntegration_ERP.asmx");
            }

            // 調用 WebService 並取得結果
            //dt = GetServiceResult(url, out resultStatus, out errorMessage);


            // 4. 建立 HttpWebRequest 並設定 Header
            var request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "POST";
            request.ContentType = "text/xml; charset=utf-8";
            // 這裡的 SOAPAction 就是告訴服務要執行哪個 Method
            request.Headers.Add("SOAPAction", "\"http://tempuri.org/InsertMonthlyAttendanceSummary\"");

            // 5. 把整個 soapRequest 寫到 Request Body
            using (var stream = request.GetRequestStream())
            using (var writer = new StreamWriter(stream))
            {
                writer.Write(soapRequest);
            }

            // 6. 拿到回應並讀成字串
            string responseXml;
            using (var response = (HttpWebResponse)request.GetResponse())
            using (var reader = new StreamReader(response.GetResponseStream()))
            {
                responseXml = reader.ReadToEnd();
            }

            // 7. responseXml 就是 WebService 回傳的完整 SOAP Envelope
            //Console.WriteLine("回傳的 SOAP：");
            //Console.WriteLine(responseXml);

        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error in GetEmployType: " + ex.Message);
        }

        return dt;
    }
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