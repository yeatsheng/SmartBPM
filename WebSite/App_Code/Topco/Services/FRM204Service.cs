using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Data;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using Topco.DAL;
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
using System.ServiceModel;
using System.Xml.Linq;
using System.Net.Mail;
using Topco.Utility.Services;
using Newtonsoft.Json;
/// <summary>
/// FRM204Service 的摘要描述
/// </summary>
public class FRM204Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private object _dbContext;
    private const string FORM_ID = "204";
    private readonly ProjectService _projSrv;

    public FRM204Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _projSrv = new ProjectService();
    }

    /// <summary>撈「特休假-新制(年假)」的 BeginDate / EndDate / ActualAmount</summary>
    public SpecialLeaveInfo FetchSpecialLeaveInfo(string applyEmpNo)
    {
        if (string.IsNullOrWhiteSpace(applyEmpNo)) return null;

        // --- 1. 決定環境 ---
        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
        bool isProd = currentUrl.Contains("portal.topco-global.com/bpm");

        string baseUrl = isProd
            ? "http://10.129.1.153/Hrws/efIntegration.asmx"
            : "http://10.129.1.153/Hrws_test/efIntegration.asmx";

        // --- 2. 先拿 EmployeeId ---
        string empId = GetEmployeeId(baseUrl, applyEmpNo);
        if (string.IsNullOrEmpty(empId)) return null;

        // --- 3. 再拿特休資訊 ---
        string url = baseUrl + "/GetEmployeeLeaveInfo_forBPM004"
                   + "?pEmployeeId=" + HttpUtility.UrlEncode(empId)
                   + "&pDate=" + HttpUtility.UrlEncode(DateTime.Now.ToString("yyyy/MM/dd"));

        string leaveXml = HttpGet(url);
        return ParseSpecialLeave(leaveXml);
    }

    //public SpecialLeaveInfo FetchSpecialLeaveInfo(string applyEmpNo)
    //{
    //    if (string.IsNullOrWhiteSpace(applyEmpNo)) return null;

    //    // --- 1. 決定環境 ---
    //    string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //    bool isProd = currentUrl.Contains("portal.topco-global.com/bpm");
    //    bool isUat = currentUrl.Contains("portaluat.topco-global.com/bpm");

    //    string baseUrl = "http://10.129.1.153/Hrws_test/efIntegration.asmx";   // dev / test 預設
    //    if (isProd) baseUrl = "http://10.129.1.153/Hrws/efIntegration.asmx";
    //    else if (isUat) baseUrl = "http://10.129.1.153/Hrws_uat/efIntegration.asmx";  // 若有

    //    // ---------- 2. 先拿 EmployeeId ----------
    //    string empId = GetEmployeeId(baseUrl, applyEmpNo);
    //    if (string.IsNullOrEmpty(empId)) return null;

    //    // ---------- 3. 再拿特休資訊 ----------
    //    string url = baseUrl + "/GetEmployeeLeaveInfo_forBPM004"
    //   + "?pEmployeeId=" + HttpUtility.UrlEncode(empId)
    //   + "&pDate=" + HttpUtility.UrlEncode(DateTime.Now.ToString("yyyy/MM/dd"));


    //    string leaveXml = HttpGet(url);
    //    return ParseSpecialLeave(leaveXml);
    //}

    // === 共用小工具 ===
    private static string HttpGet(string url)
    {
        var req = (HttpWebRequest)WebRequest.Create(url);
        req.Method = "GET";
        req.Timeout = 10000;                       // 10 秒
        using (var resp = (HttpWebResponse)req.GetResponse())
        using (var sr = new StreamReader(resp.GetResponseStream()))
        {
            return sr.ReadToEnd();
        }
    }

    /// <summary>
    /// 依員工工號撈 EmployeeId
    /// </summary>
    private static string GetEmployeeId(string baseUrl, string empNo)
    {
        string url = baseUrl + "/GetEmployeeData?pEmployeeCode=" + HttpUtility.UrlEncode(empNo);
        string respXml = HttpGet(url);
        if (string.IsNullOrEmpty(respXml))
            return null;

        // 解析最外層的 XML (ArrayOfString)
        XDocument outerDoc = XDocument.Parse(respXml);
        XNamespace ns = "http://tempuri.org/"; // 注意這個命名空間

        var secondString = outerDoc
            .Descendants(ns + "string")
            .Skip(1) // 取第二個 <string>，第一個是 Y
            .FirstOrDefault();

        if (secondString == null)
            return null;

        // 第二個 <string> 的內容是經過 HTML 編碼的 XML，要先 decode
        string innerXml = HttpUtility.HtmlDecode(secondString.Value);
        if (string.IsNullOrEmpty(innerXml))
            return null;

        // 再次解析 decoded XML，這次是 <Root><EmployeeData>...</EmployeeData></Root>
        XDocument innerDoc = XDocument.Parse(innerXml);
        var empIdNode = innerDoc.Descendants("EmployeeId").FirstOrDefault();

        return empIdNode == null ? null : empIdNode.Value.Trim();
    }
    /// <summary>
    /// 從 WebService 原始字串 (外層 ArrayOfString) 取回特休資訊
    /// </summary>
    public static SpecialLeaveInfo ParseSpecialLeave(string respXml)
    {
        if (string.IsNullOrEmpty(respXml))
            return null;

        // ===== 1) 解析外層 <ArrayOfString> =====
        XNamespace ns = "http://tempuri.org/";               // 外層 namespace
        XDocument outer = XDocument.Parse(respXml);

        // 第二個 <string> (index = 1) 才是實際資料，但已被 HTML escape
        string innerEscaped = outer
            .Descendants(ns + "string")
            .Skip(1)                         // 跳過第一個 "Y"
            .Select(s => s.Value)
            .FirstOrDefault();

        if (string.IsNullOrEmpty(innerEscaped))
            return null;

        // ===== 2) HTML 解碼後再 Parse =====
        string innerXml = HttpUtility.HtmlDecode(innerEscaped);
        XDocument inner = XDocument.Parse(innerXml);

        // ===== 3) 找符合 LeaveTypeName 的 <Result> =====
        var target = inner.Descendants("Result")
            .FirstOrDefault(r =>
                (string)r.Element("LeaveTypeName") == "特休假-新制(年假)");

        if (target == null)
            return null;

        // ===== 4) 回填資料 =====
        return new SpecialLeaveInfo
        {
            BeginDate = (string)target.Element("BeginDate"),
            EndDate = (string)target.Element("EndDate"),
            RemainAmount = (string)target.Element("RemainAmount")//原先抓 ActualAmount，但跟批次取得WS值不同應該改成RemainAmount
        };
    }

    /// <summary>DTO：回前端或後續程式使用</summary>
    public class SpecialLeaveInfo
    {
        public string BeginDate { get; set; }
        public string EndDate { get; set; }
        public string RemainAmount { get; set; }
    }


    //private static SpecialLeaveInfo ParseSpecialLeave(string xml)
    //{
    //    if (string.IsNullOrEmpty(xml)) return null;

    //    // 解碼 HTML escape，例如 &lt; → <
    //    string decodedXml = HttpUtility.HtmlDecode(xml);

    //    // 解析真正 XML
    //    XDocument doc = XDocument.Parse(decodedXml);

    //    // 尋找符合 LeaveTypeName 的 <Result>
    //    var item = doc.Descendants("Result")
    //        .FirstOrDefault(x => (string)x.Element("LeaveTypeName") == "特休假-新制(年假)");

    //    if (item == null) return null;

    //    return new SpecialLeaveInfo
    //    {
    //        BeginDate = (string)item.Element("BeginDate"),
    //        EndDate = (string)item.Element("EndDate"),
    //        ActualAmount = (string)item.Element("ActualAmount")
    //    };
    //}
    ///// <summary>回前端用的 DTO</summary>
    //public class SpecialLeaveInfo
    //{
    //    public string BeginDate { get; set; }
    //    public string EndDate { get; set; }
    //    public string ActualAmount { get; set; }
    //}






    public string GetStartDate(string empno)
    {
        var sql = string.Format(@"
                        select d003.birthplace from dcd003$master d003 where d003.empno='{0}'
        ", empno);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : string.Empty;
            //var result = ee.ExecuteScalar(sql);
            //return result.ToString();
        }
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
    public string GetAllUsersInStationA(Form204Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList = new List<string>();
        //var bpChainId = "supers-3";//總經理級
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var appendUserId = "";
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";

        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "supers-3";//總經理級

        //20250821移除：公司別為H(建越)或H01(建越台中)：簽核至「supers-5(處級)」。
        //if (formData.APP_EFORM_COMMON.Cocode.StartsWith("H"))
        //{
        //    bpChainId = "supers-5";//處
        //}
        //else
        //{
        //    bpChainId = "supers-3";//總經理級
        //}

        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        ////若最後簽核人非該公司董事長角色，加簽該公司董事長角色
        //if (foodchainuserlist.LastOrDefault() != chairman)
        //    foodchainuserlist.Add(chairman);

        ////上呈集團董事長勾選需要(Y)：加簽該集團董事長
        //if (formData.FRM204.IsReportToChairman.Equals("Y"))
        //{
        //    foodchainuserlist.Add(groupChairman);
        //}


        //將撈取的人重新排序，這作法為了確保集董在最後一個簽核
        if (foodchainuserlist.Contains(groupChairman))
        {
            foodchainuserlist.RemoveAll(x => x == groupChairman);
            foodchainuserlist.Add(groupChairman);
        }
        //策略長室流程，先帶入申請人和階層主管原本簽核人的第一位
        bpchainnextuser = foodchainuserlist[0];
        nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
        nextUsersList.Add(nextUser);
        for (var i = 0; i < foodchainuserlist.Count(); i++)
        {
            //原本簽核人非最後一位簽核人，假設有ABC三個簽核人，就是要跑AB、再跑BC，一個是現在簽核人currentuser，另一個是下一位簽核人bpchainnextuser
            if (!i.Equals(foodchainuserlist.Count() - 1))
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = foodchainuserlist[i + 1];
            }
            //原本簽核人為最後一位簽核人
            else
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = "";
            }
            //將上述的值帶入跑策略長室流程
            nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
            //跑完後有下一位簽核人就加入
            if (!string.IsNullOrEmpty(nextUser))
            {
                nextUsersList.Add(nextUser);
            }
        }
        //上面已跑完原本簽核流程和策略長室流程，準備下面的條件判斷
        //若表單公司 = J10 且 下一位簽核人為董事長(就是簽核人有包含董事長的意思)
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10") && nextUsersList.Contains(chairman))
        {
            // 下一位簽核人改為空 
            nextUsersList.RemoveAll(x => x == chairman);
        }

        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，公司董事長一定要在最後一個
        if (nextUsersList.Contains(chairman))
        {
            nextUsersList.RemoveAll(x => x == chairman);
            nextUsersList.Add(chairman);
        }

        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，集董一定要在最後一個
        if (nextUsersList.Contains(groupChairman))
        {
            nextUsersList.RemoveAll(x => x == groupChairman);
            nextUsersList.Add(groupChairman);
        }
        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }


    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    //public string ReportToPreSigner(Form204Data formData, UserInfoModel loginUser)//上呈按鈕使用，配合PAGELOAD
    //{
    //    var reporttopresigner = "";
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
    //    List<string> stationASigners = GetAllUsersInStationA(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
    //    for (var i = 0; i < stationASigners.Count; i++)
    //    {
    //        if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
    //            reporttopresigner = stationASigners[i - 1];
    //    }
    //    return reporttopresigner;
    //}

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
                        SELECT TYPEID, TYPETEXT FROM FRM204_R1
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
                                   SELECT XStatus FROM FRM204_R3 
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

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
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
    /// 將「特休處理方式」寫回 HRM；成功回 true
    /// </summary>
    public ResultData AddEmployeeTWALParameter(string empNo, string actionFlag, string formInstId)
    {
        var result = new ResultData();

        if (string.IsNullOrEmpty(empNo) || string.IsNullOrEmpty(formInstId))
        {
            result.success = false;
            result.msg = "參數不足";
            return result;
        }

        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
        bool isProd = currentUrl.Contains("portal.topco-global.com/bpm");
        bool isUat = currentUrl.Contains("portaluat.topco-global.com/bpm");

        string baseUrl = "http://10.129.1.153/Hrws_Test/efIntegration.asmx"; // default
        if (isProd) baseUrl = "http://10.129.1.153/Hrws/efIntegration.asmx";

        string url = baseUrl
            + "/AddEmployeeTWALParameter"
            + "?pEmployeeCode=" + HttpUtility.UrlEncode(empNo)
            + "&pAction=" + HttpUtility.UrlEncode(actionFlag)
            + "&pSourceFormNo=" + HttpUtility.UrlEncode(formInstId);

        try
        {
            string respXml = HttpGet(url);

            if (string.IsNullOrEmpty(respXml))
            {
                result.success = false;
                result.msg = "WebService 無回應";
                return result;
            }

            XDocument doc = XDocument.Parse(respXml);
            XNamespace ns = "http://tempuri.org/";

            // 取得所有 <string> 值
            var strings = doc.Descendants(ns + "string")
                             .Select(s => s.Value.Trim())
                             .ToList();

            string flag = strings.ElementAtOrDefault(0); // 第一個 string
            string errMsg = strings.ElementAtOrDefault(1); // 第二個 string，錯誤訊息

            if (string.Equals(flag, "Y", StringComparison.OrdinalIgnoreCase))
            {
                result.success = true;
                return result;
            }
            else
            {
                result.success = false;
                result.msg = !string.IsNullOrEmpty(errMsg)
                             ? "WebService 錯誤訊息：" + errMsg
                             : "WebService 回傳非 Y，實際值: " + flag;
                return result;
            }
        }
        catch (Exception ex)
        {
            result.success = false;
            result.msg = "WebService 解析錯誤：" + ex.Message;
            return result;
        }
    }

    //public ResultData AddEmployeeTWALParameter(string empNo, string actionFlag, string formInstId)
    //{
    //    var result = new ResultData();

    //    if (string.IsNullOrEmpty(empNo) || string.IsNullOrEmpty(formInstId))
    //    {
    //        result.success = false;
    //        result.msg = "參數不足";
    //        return result;
    //    }

    //    string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //    bool isProd = currentUrl.Contains("portal.topco-global.com/bpm");
    //    bool isUat = currentUrl.Contains("portaluat.topco-global.com/bpm");

    //    string baseUrl = "http://10.129.1.153/Hrws_Test/efIntegration.asmx"; // default
    //    if (isProd) baseUrl = "http://10.129.1.153/Hrws/efIntegration.asmx";

    //    string url = baseUrl
    //        + "/AddEmployeeTWALParameter"
    //        + "?pEmployeeCode=" + HttpUtility.UrlEncode(empNo)
    //        + "&pAction=" + HttpUtility.UrlEncode(actionFlag)
    //        + "&pSourceFormNo=" + HttpUtility.UrlEncode(formInstId);

    //    try
    //    {
    //        string respXml = HttpGet(url);

    //        if (string.IsNullOrEmpty(respXml))
    //        {
    //            result.success = false;
    //            result.msg = "WebService 無回應";
    //            return result;
    //        }

    //        XDocument doc = XDocument.Parse(respXml);
    //        XNamespace ns = "http://tempuri.org/";
    //        string flag = doc.Descendants(ns + "string")
    //                         .Select(s => s.Value.Trim())
    //                         .FirstOrDefault();

    //        if (string.Equals(flag, "Y", StringComparison.OrdinalIgnoreCase))
    //        {
    //            result.success = true;
    //            return result;
    //        }
    //        else
    //        {
    //            result.success = false;
    //            result.msg = "WebService 回傳非 Y，實際值: " + flag;
    //            return result;
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        result.success = false;
    //        result.msg = "WebService 解析錯誤：" + ex.Message;
    //        return result;
    //    }
    //}
    public class ResultData
    {
        public bool success { get; set; }
        public string msg { get; set; }
    }

    //public bool AddEmployeeTWALParameter(string empNo, string actionFlag, string formInstId)
    //{
    //    if (string.IsNullOrEmpty(empNo) || string.IsNullOrEmpty(formInstId))
    //        return false;

    //    // === 1) 判斷環境 ===
    //    string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //    bool isProd = currentUrl.Contains("portal.topco-global.com/bpm");
    //    bool isUat = currentUrl.Contains("portaluat.topco-global.com/bpm");

    //    string baseUrl = "http://10.129.1.153/Hrws_Test/efIntegration.asmx";     // dev / test
    //    if (isProd) baseUrl = "http://10.129.1.153/Hrws/efIntegration.asmx";

    //    // === 2) 組 GET URL（WebService 支援網址列參數） ===
    //    string url = baseUrl
    //        + "/AddEmployeeTWALParameter"
    //        + "?pEmployeeCode=" + HttpUtility.UrlEncode(empNo)
    //        + "&pAction=" + HttpUtility.UrlEncode(actionFlag)
    //        + "&pSourceFormNo=" + HttpUtility.UrlEncode(formInstId);

    //    /* === 3) 呼叫 WebService === */
    //    string respXml = HttpGet(url);
    //    if (string.IsNullOrEmpty(respXml))
    //        return false;

    //    /* === 4) 解析 <ArrayOfString>，讀第一個 <string> === */
    //    try
    //    {
    //        XDocument doc = XDocument.Parse(respXml);
    //        XNamespace ns = "http://tempuri.org/";        // 外層 namespace
    //        string flag = doc.Descendants(ns + "string")
    //                                .Select(s => s.Value.Trim())
    //                                .FirstOrDefault();        // 第一個 <string>

    //        return string.Equals(flag, "Y", System.StringComparison.OrdinalIgnoreCase);

    //    }
    //    catch
    //    {
    //        // XML 解析錯誤，一律視為失敗
    //        return false;
    //    }
    //}



    /// <summary>
    /// 取得Mail收件者的資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetReceiver(Form204Data formData)
    {
        // 收件者 = 公司別 A 的 MIS_HRSystem + FRM209_R2.ExceptionReceiver
        var roleUsers = _procSrv.GetBPRoleUser("A", "MIS_HRSystem");
        var exceptionReceivers = GetFRM209_R2Value(); // SELECT Value FROM FRM209_R2 WHERE Type='ExceptionReceiver'

        var receivers = new List<string>();
        if (!string.IsNullOrWhiteSpace(roleUsers))
            receivers.Add(roleUsers);
        if (!string.IsNullOrWhiteSpace(exceptionReceivers))
            receivers.Add(exceptionReceivers);

        return string.Join(";", receivers);
    }
    public string GetFRM209_R2Value()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "SELECT Value FROM FRM209_R2 WHERE Type = 'ExceptionReceiver'";
            var fromMailAddr = Convert.ToString(ee.ExecuteScalar(sql));

            if (!string.IsNullOrEmpty(fromMailAddr)) return fromMailAddr;

            var msg = "查無寄信來源設定資料(FRM209_R2)";
            _logSrv.Log(LogLevel.Warning, msg);
            throw new Exception(msg);
        }
    }

}