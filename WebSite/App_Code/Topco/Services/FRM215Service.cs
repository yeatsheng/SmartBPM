using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.IO;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Net;
using System.Text;
using System.Xml;
using ZXing;
using BPM.Client.ESB;
using System.Web.Services;
using System.Web.Services.Protocols;
using System.Security.Cryptography.X509Certificates;
using System.Runtime.Remoting;
using System.Xml.Serialization;
using System.Web.UI.WebControls;
using MailKit.Net.Smtp;
using System.Web.Script.Serialization;
using BPM;
using System.IdentityModel.Tokens;
using System.Xml.Linq;
using System.Security.Policy;
using Org.BouncyCastle.Asn1.Pkcs;
using Topco.WebUserControls.MultiAutoComplete;
using Newtonsoft.Json.Linq;

/// <summary>
/// FRM215Service 的摘要描述
/// </summary>TPDBConnString
public class FRM215Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "215";
    private const string FORM_Name = "FRM215";
    public FRM215Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }

    /// <summary>
    /// 取得A-階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form215Data formData)
    {

        var bpChainId = "supers-5";//supers-5 簽到協理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data 

    /// <summary>
    /// 自動完成-取得員工SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmpNoData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select a.cocode,a.empno,a.empnamec,a.deptno,b.deptabbv,a.estatus,a.hiredate,a.quitdate 
                from dcd003 a 
                left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno 
                where a.cocode=:CoCode and a.quitdate is null and a.estatus <> '3' 
                order by a.empno
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得兒童資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetChildNameData(string cocode, string applyEmpno)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                ApplyEmpno = applyEmpno
            };

            var sql = string.Format(@"
               with K2Data as 
                (
	                select distinct a.ChildName, a.ChildID, Convert(nvarchar(8), a.ChildBirthday, 112) as ChildBirthday,
		                   a.Allowance, Convert(nvarchar(8), a.AllowanceDate, 112) as AllowanceDate, 
		                   Convert(nvarchar(8), b.XDateTime, 112) as FilingDate
	                from TOPCO_EFORM.dbo.FRM214_D1 a 
	                left join TOPCO_EFORM.dbo.FRM214 b on a.CoCode=b.CoCode and a.FormInstID=b.FormInstID 
	                where Status='FILED' and a.CoCode=@CoCode and b.ApplyEmpno=@ApplyEmpno
                ),
                BPMData as
                (
	                select distinct a.ChildName, a.ChildID, Convert(nvarchar(8), a.ChildBirthday, 112) as ChildBirthday,
		                   a.Allowance, Convert(nvarchar(8), a.AllowanceDate, 112) as AllowanceDate, 
		                   Convert(nvarchar(8), c.XDateTime, 112) as FilingDate
	                from TOPCO_BPM.dbo.FRM214_D1 a 
	                inner join BPMDB.dbo.BPMInstTasks b on b.TaskID = a.TaskID
	                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID
	                where b.State = 'Approved' and a.CoCode=@CoCode and c.ApplyEmpNo=@ApplyEmpno
                )
                select *, 'K2' as FormSource from K2Data
                union all
                select *, 'BPM' as FormSource from BPMData

                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得育兒津貼資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="CurrentYear"></param>
    /// <param name="CurrentMonth"></param>
    /// <returns></returns>
    public DataTable GetChildAllwanceData(string cocode, string CurrentYear, string CurrentMonth)
    {
        List<ChildAllwanceResult> result = new List<ChildAllwanceResult>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            int currentYYYY = int.Parse(CurrentYear);
            int currentMM = int.Parse(CurrentMonth);

            var sqlParams = new
            {
                CoCode = cocode,
                CurrentMonth1 = new DateTime(currentYYYY, currentMM, 1),// '{當月1號，ex：20240601}'
                CurrentMonth15 = new DateTime(currentYYYY, currentMM, 15, 23, 59, 00),//'{當月15號 23:59，ex：20240615 23:59}'
                PreMonth16 = new DateTime(currentYYYY, currentMM, 16).AddMonths(-1),// '{上月16號，ex：20240516}'
            };

            var sql = string.Format(@"
              with K2Data as
            (
	            select a.ApplyEmpno as EmpNo, a.ApplyEmpName as EmpName, a.ApplyDeptno as DeptNo, a.ApplyDeptName as DeptName,
		                0 as SubTotal, '' as HireDate, '' as QuitDate, b.ChildName, b.ChildID, 
		                Convert(nvarchar(8), b.ChildBirthday, 112) as ChildBirthday, Convert(nvarchar(8), b.AllowanceDate, 112) as AllowanceDate, b.Allowance,
		                0 as EffectDays, a.IsPreMonth,
		                a.XDateTime, Convert(nvarchar(8), a.XDateTime, 112) as FilingDate,
		                ROW_NUMBER() over (partition by a.ApplyEmpno, b.ChildID, a.IsPreMonth order by a.xdatetime desc) as GroupNo
	            from
	            (
		            select *, 'N' as IsPreMonth
		            from TOPCO_EFORM.dbo.FRM214
		            where Status = 'FILED' and CoCode = @CoCode and XDateTime <= @CurrentMonth15
		            union all
		            select *, 'Y' as IsPreMonth
		            from TOPCO_EFORM.dbo.FRM214
		            where Status = 'FILED' and CoCode=@CoCode and (XDateTime >= @PreMonth16 and XDateTime < @CurrentMonth1)
	            ) a
	            left join TOPCO_EFORM.dbo.FRM214_D1 b on a.CoCode = b.CoCode and a.FormInstID = b.FormInstID 
            ),
            BPMData as
            (
		            select c.ApplyEmpNo as EmpNo, c.ApplyEmpName as EmpName, c.ApplyDeptno as DeptNo, c.ApplyDeptName as DeptName,
		                0 as SubTotal, '' as HireDate, '' as QuitDate, b.ChildName, b.ChildID, 
		                Convert(nvarchar(8), b.ChildBirthday, 112) as ChildBirthday, Convert(nvarchar(8), b.AllowanceDate, 112) as AllowanceDate, b.Allowance,
		                0 as EffectDays, a.IsPreMonth,
		                a.XDateTime, Convert(nvarchar(8), a.XDateTime, 112) as FilingDate,
		                ROW_NUMBER() over (partition by c.ApplyEmpNo, b.ChildID, a.IsPreMonth order by a.xdatetime desc) as GroupNo
	            from
	            (
		            select c.*, d.FinishAt as XDateTime, 'N' as IsPreMonth
		            from TOPCO_BPM.dbo.FRM214 c
		            inner join BPMDB.dbo.BPMInstTasks d on d.TaskID = c.TaskID
		            where d.State = 'Approved' and c.CoCode = @CoCode and d.FinishAt <= @CurrentMonth15
		            union all
		            select c.*, d.FinishAt as XDateTime, 'Y' as IsPreMonth
		            from TOPCO_BPM.dbo.FRM214 c
		            inner join BPMDB.dbo.BPMInstTasks d on d.TaskID = c.TaskID
		            where d.State = 'Approved' and c.CoCode = @CoCode and (d.FinishAt >= @PreMonth16 and d.FinishAt < @CurrentMonth1)
	            ) a
	            inner join TOPCO_BPM.dbo.FRM214_D1 b on b.TaskID = a.TaskID 
	            inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID 
            )
            select a.*
            from
            (
	            select *, 'K2' as FormSource from K2Data
	            where GroupNo = 1
	            union all
	            select *, 'BPM' as FormSource from BPMData
	            where GroupNo = 1
            ) a
            order by a.EmpNo, a.ChildBirthday, a.IsPreMonth
                ");

            result = ee.Query<ChildAllwanceResult>(sql, sqlParams).ToList();

            if (result != null && result.Any())
            {
                //取得實際的到職日期SQL語法
                var empNoList = string.Join("','", result.Select(x => x.EmpNo).ToList());
                var dtHireDateData = GetHireDateData(cocode, empNoList);
                result.ToList().ForEach(x =>
                {
                    var data = dtHireDateData.FirstOrDefault(y => y.EMPNO == x.EmpNo);
                    x.DeptNo = data.DEPTNO;
                    x.DeptName = data.DEPTABBV;
                    x.EmpName = data.EMPNAMEC;
                    x.HireDate = data.HIREDATE;
                    x.QuitDate = data.QUITDATE;
                    x.estatus = data.ESTATUS;
                });

            }

        }

        return result.ToDataTable<ChildAllwanceResult>();
    }

    /// <summary>
    /// 取得實際的到職日期SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public List<HireDateModel> GetHireDateData(string cocode, string empNo)
    {
        List<HireDateModel> dtResult = new List<HireDateModel>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select a.cocode, a.empno, a.empnamec, a.deptno, b.deptabbv, a.estatus, a.hiredate, a.quitdate 
                from dcd003 a 
                left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno 
                where a.cocode =:CoCode and a.empno in ('@empno') 
                ");
            sql = sql.Replace("@empno", empNo);
            dtResult = ee.Query<HireDateModel>(sql, sqlParams).ToList();
        }

        return dtResult;
    }

    /// <summary>
    /// 取得原公司離職日SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetPreQuitDateData(string cocode, string empNo, string CurrentMonth01)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                empno = empNo,
                nowDate = CurrentMonth01
            };

            var sql = string.Format(@"
                select valdate from dhr102 
                where cocode=:CoCode and empno=:empno and valdate>=:nowDate  
                      and estatus='1' and trancode='16' 
                order by valdate desc

                ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 每個人員小計加總後資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSubTotalData(string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode, a.FormInstID, b.YM, a.EmpNo, sum(SubTotal) as SubTotal 
                from FRM215_D1 a
                inner join FRM215 b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode and a.FormInstID = @FormInstID 
                group by a.CoCode, a.FormInstID, b.YM, a.EmpNo
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    /// <summary>
    /// 每個人員小計加總後資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public object GetSubTotalData1(Form215Data formData, UserInfoModel loginUser, string cocode, string formInstID)
    {
        object objResult = false;
        Dictionary<string, object> dictJson = new Dictionary<string, object>();
        List<object> list = new List<object>();
        DataTable dtResult = new DataTable();
        string Url = "";
        using (var eeEF = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            DataTable dtUrl = new DataTable();
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                select sysba002 from sysba 
                where sysba001='HRCustomerSoapUrl'
                ");
            dtUrl = eeEF.ExecuteDataTable(sql, null);
            Url = dtUrl.AsEnumerable().Select(x => x.Field<string>("sysba002")).FirstOrDefault();
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode, a.FormInstID,ItemDocSeq, b.YM, a.EmpNo, sum(SubTotal) as SubTotal 
                from FRM215_D1 a
                inner join FRM215 b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode and a.FormInstID = @FormInstID 
                group by a.CoCode, a.FormInstID,ItemDocSeq, b.YM, a.EmpNo
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
            int i = 0;//2024 test

            WSHelperV2 wSHelperV2 = new WSHelperV2();
            bool checkType = true;//2024 test

            foreach (DataRow row in dtResult.Rows)
            {
                #region
                //-依HRM Web Service，
                //AddSalaryVarItem(
                //string[表單公司別，CoCode],
                //string[工號，EmpNo],
                //string[計薪年月，YM],
                //"EFORM215",
                //[表單單號，FormInstID],
                //[加總小計，SubTotal]
                //)，公司別需3碼, 不足後補XX, 例: 公司別為“H”更改為“HXX”，逐一呼叫
                #endregion

                //if (!checkType) return objResult;//WS回血異常時，回傳錯誤訊息。
                if (i < 3)//2024 test 
                {
                    object[] args = { row["CoCode"].ToString().PadRight(3, 'X'), row["EmpNo"].ToString(), row["YM"].ToString(), "EFORM215", row["FormInstID"].ToString(), row["SubTotal"] };
                    //objResult = WebServiceHelper.InvokeWebService(Url, "Efintegration", "AddSalaryVarItem", args);

                    string postdata = string.Empty;
                    bool postdataType = false;
                    var inputData = new GetEmployeeData
                    {
                        pEmployeeCode = "04930"
                    };

                    #region bak
                    //var inputData = new AddSalaryVarItem
                    //{
                    //    pCocode = row["CoCode"].ToString().PadRight(3, 'X'),
                    //    pEmpCode = row["EmpNo"].ToString(),
                    //    pYM = row["YM"].ToString(),
                    //    pDoc_type = "EFORM215",
                    //    pDpc_no = row["FormInstID"].ToString(),
                    //    pKeyValue = row["SubTotal"].ToString()
                    //};
                    #endregion

                    #region 呼叫SOAP
                    _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetEmployeeData(呼叫)", JsonConvert.SerializeObject(inputData)));

                    postdataType = wSHelperV2.GetSoapXMLV11(inputData, out postdata);//產生呼叫的SOAP格式資料

                    if (!postdataType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetSoapXMLV12", "SOAP格式產生失敗!!")); return false; }

                    //呼叫postAPI取得WebService的回傳XML資料
                    var postAPIResult = string.Empty;
                    _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetEmployeeData(呼叫XML)", postdata));
                    var postapi = _commonSrv.PostAPIT(loginUser.UserID, loginUser.UserPwd, Url, postdata, out postAPIResult, true);//PostAPI呼叫Service
                    if (!postapi) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "PostAPIT", "PostAPI呼叫失敗!!")); return false; }


                    //取得回傳資料解析為JSON
                    string jsonResult = string.Empty;//XML轉換為JSON資料
                    bool jsonType = wSHelperV2.ParseSOAPToJsonV12(postAPIResult, out jsonResult);
                    _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetEmployeeData(接收)", jsonResult ));
                    if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "ParseSOAPToJsonV12", "Response轉JSON解析失敗!!")); return false; }
                    #endregion

                    #region 組合成指定格式
                    //解析回傳資料是否正確
                    JObject JO = JObject.Parse(jsonResult);
                    if (JO == null && !JO.ContainsKey("string")) return false;
                    JArray jArray = JArray.Parse(JO["string"].ToString());
                    if (jArray.Count < 2) return false;

                    string Code = jArray[0].ToString();//處理狀態
                    string MSG = jArray[1].ToString();//處理訊息與明細資料
                    //轉換成使用格式
                    Dictionary<string, object> data = new Dictionary<string, object>();
                    data.Add("ItemDocSeq", row["ItemDocSeq"].ToString());
                    data.Add("Code", Code);
                    data.Add("MSG", JsonConvert.DeserializeObject(MSG));

                    list.Add(data);
                    #endregion
                }
                i++;

            }

        }

        return JsonConvert.SerializeObject(list);
    }


    #endregion


    public object GetWS3(Form215Data formData, UserInfoModel loginUser)
    {
        var url = "http://10.129.1.153/hrws_test/efIntegration.asmx";
        var json = string.Empty;
        var aa = new GetEmployeeData
        {
            pEmployeeCode = "04930"
        };

        WSHelperV2 wSHelperV2 = new WSHelperV2();
        string postdata = string.Empty;
        bool postdataType = false;
        postdataType = wSHelperV2.GetSoapXMLV12(aa, out postdata);//產生呼叫的SOAP格式資料
        if (postdataType)
        {
            var result = "";
            var postapi = _commonSrv.PostAPIT(loginUser.UserID, loginUser.UserPwd, url, postdata, out result, true);
            if (postapi)
            {
                bool jsonType = false;
                jsonType = wSHelperV2.ParseSOAPToJsonV12(result, out result);
                if (jsonType)
                {
                    json = result;
                }
            }
        }

        object[] args = { "04930" };
        //var json = WebServiceHelper.InvokeWebService("http://10.129.1.153/Hrws_Test/Efintegration.Asmx", "Efintegration", "GetEmployeeData", args);

        return json;
    }

    [XmlRoot("GetEmployeeData", Namespace = "http://tempuri.org/")]
    public class GetEmployeeData
    {
        [XmlElement("pEmployeeCode")]
        public string pEmployeeCode { get; set; }
    }

    [XmlRoot("AddSalaryVarItem", Namespace = "http://tempuri.org/")]
    public class AddSalaryVarItem
    {
        //[XmlElement("pCocode")]
        public string pCocode { get; set; }
        //[XmlElement("pEmpCode")]
        public string pEmpCode { get; set; }
        //[XmlElement("pYM")]
        public string pYM { get; set; }
        //[XmlElement("pDoc_type")]
        public string pDoc_type { get; set; }
        //[XmlElement("pDpc_no")]
        public string pDpc_no { get; set; }
        //[XmlElement("pKeyValue")]
        public string pKeyValue { get; set; }
    }




    #region WebServiceTest

    //public string GetWS(Form215Data formData, UserInfoModel loginUser)
    ////private string GetWS(  UserInfoModel loginUser)
    //{
    //    var empnos = "";
    //    var msg = "";
    //    var msgresult = "";
    //    List<string> list = new List<string>();
    //    //var result = string.Empty;
    //    var _configSrv = new ConfigService();
    //    //var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
    //    //var url = string.Format("http://10.129.1.153/hrws_test/efIntegration.asmx?op={0}", "GetEmployeeData");
    //    object postdata = new { pEmployeeCode = "04930" };
    //    try
    //    {
    //        //var client = new HttpClient();
    //        //var request = new HttpRequestMessage(HttpMethod.Post, "http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetEmployeeData");
    //        //var content = new StringContent("<?xml version=\"1.0\" encoding=\"utf-8\"?>\r\n<soap12:Envelope xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" xmlns:soap12=\"http://www.w3.org/2003/05/soap-envelope\">\r\n  <soap12:Body>\r\n    <GetEmployeeData xmlns=\"http://tempuri.org/\">\r\n      <pEmployeeCode>04930</pEmployeeCode>\r\n    </GetEmployeeData>\r\n  </soap12:Body>\r\n</soap12:Envelope>", null, "text/xml");
    //        //request.Content = content;
    //        //var response = await client.SendAsync(request);
    //        //response.EnsureSuccessStatusCode();
    //        //Console.WriteLine(await response.Content.ReadAsStringAsync());

    //        object[] args = new object[1];
    //        args.SetValue("cyy_JS", 0);

    //        var url = "http://10.129.1.153/hrws_test/efIntegration.asmx?op=GetEmployeeData";
    //        var soapEnvelope = @"<?xml version=""1.0"" encoding=""utf-8""?>
    //                            <soap12:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap12=""http://www.w3.org/2003/05/soap-envelope"">
    //                              <soap12:Body>
    //                                <GetEmployeeData xmlns=""http://tempuri.org/"">
    //                                  <pEmployeeCode>04930</pEmployeeCode>
    //                                </GetEmployeeData>
    //                              </soap12:Body>
    //                            </soap12:Envelope>";

    //        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
    //        request.Method = "POST";
    //        request.ContentType = "text/xml; charset=utf-8";

    //        // Write the SOAP envelope to the request stream
    //        using (StreamWriter writer = new StreamWriter(request.GetRequestStream(), Encoding.UTF8))
    //        {
    //            writer.Write(soapEnvelope);
    //        }

    //        // Get the response
    //        using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
    //        {
    //            using (StreamReader reader = new StreamReader(response.GetResponseStream()))
    //            {
    //                //WebReference.efIntegration ef = new WebReference.efIntegration();  
    //                string resultXML = reader.ReadToEnd();
    //                Console.WriteLine(resultXML);
    //                //msgresult = resultT;
    //                XmlDocument doc = new XmlDocument();

    //                //doc.LoadXml(ef.GetEmployeeData("04930").ToString());
    //                string josn = JsonConvert.SerializeXmlNode(doc);
    //                msgresult = josn;
    //            }
    //        }

    //        #region bak test
    //        //var postapi = _commonSrv.PostAPI(formData.APP_EFORM_COMMON.ApplyEmpNo, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        //if (postapi)
    //        //{
    //        //    JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //        //    jsonTextReader.SupportMultipleContent = true;
    //        //    if (jsonTextReader.Read())
    //        //    {
    //        //        var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //        //        if (data["ResponseData"] != null)
    //        //        {
    //        //            var responsedata = data["ResponseData"].ToString();
    //        //            var ProjEmpNoData = JsonConvert.DeserializeObject<ProjEmpNoObj[]>(responsedata);
    //        //            foreach (var item in ProjEmpNoData)
    //        //            {
    //        //                list.Add(item.EmpNo);
    //        //            }
    //        //            empnos = string.Join(";", list);
    //        //        }
    //        //    }
    //        //}
    //        //else
    //        //{
    //        //    msg = result;
    //        //    _logSrv.Log(LogLevel.Information, result);
    //        //}
    //        #endregion 
    //    }
    //    catch (Exception ex)
    //    {
    //        msg = ex.Message;
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    return msgresult;
    //}


    //public object GetWS1(string cocode, string empno, string forminstid)
    //{
    //    string result = "";
    //    object[] args = new object[2];
    //    args.SetValue(cocode, 0);
    //    args.SetValue(forminstid, 1);
    //    //-依HRM Web Service，
    //    //AddSalaryVarItem(string[表單公司別，CoCode], string[工號，EmpNo], string[計薪年月，YM], "EFORM215", [表單單號，FormInstID], [加總小計，SubTotal])，公司別需3碼, 不足後補XX, 例: 公司別為“H”更改為“HXX”，逐一呼叫
    //    //string[] args = { "参数1", "参数2" };
    //    object[] args2 = { cocode, empno, forminstid };
    //    //object obj = WebServiceHelper.InvokeWebService("http://10.129.1.153/Hrws_Test/Efintegration.Asmx", "Efintegration", "GetEmployeeData", args);
    //    object obj = WebServiceHelper.InvokeWebService("http://10.129.1.153/Hrws_Test/Efintegration.Asmx", "Efintegration", "GetEmployeeData", args);

    //    return obj;
    //}

    //public string postDataSoap(object requestObject)
    //{
    //    string soapBody = SerializeToXml(requestObject);

    //    var soapEnvelope = @"<?xml version=""1.0"" encoding=""utf-8""?>
    //                            <soap12:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" 
    //                                           xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" 
    //                                           xmlns:soap12=""http://www.w3.org/2003/05/soap-envelope"">
    //                                <soap12:Body>
    //                                @soapBody
    //                                </soap12:Body>
    //                            </soap12:Envelope>";
    //    soapEnvelope = soapEnvelope.Replace("@soapBody", soapBody);
    //    return soapEnvelope;
    //}
    //private static string SerializeToXml(object obj)
    //{
    //    //using (StringWriter stringWriter = new StringWriter())
    //    //{
    //    //    //XmlSerializer serializer = new XmlSerializer(obj.GetType());
    //    //    //XmlSerializerNamespaces xmlnsns = new XmlSerializerNamespaces();
    //    //    //xmlnsns.Add("", "");
    //    //    //XmlWriterSettings xmlWriterSettings = new XmlWriterSettings();
    //    //    ////xmlWriterSettings.Encoding= Encoding.UTF8;
    //    //    //xmlWriterSettings.OmitXmlDeclaration = true;
    //    //    //serializer.Serialize(stringWriter, obj, xmlnsns);
    //    //    //return stringWriter.ToString();

    //    //}
    //    var xmlSerializer = new XmlSerializer(obj.GetType());

    //    // 設定序列化時的命名空間
    //    var namespaces = new XmlSerializerNamespaces();
    //    namespaces.Add(string.Empty, "http://tempuri.org/");
    //    using (var stringWriter = new StringWriter())
    //    using (var xmlWriter = XmlWriter.Create(stringWriter, new XmlWriterSettings { OmitXmlDeclaration = true }))
    //    {
    //        xmlSerializer.Serialize(xmlWriter, obj, namespaces);
    //        return stringWriter.ToString();
    //    }


    //}


    //public object GetWS2(Form215Data formData, UserInfoModel loginUser)
    //{
    //    var url = "http://10.129.1.153/hrws_test/efIntegration.asmx";
    //    //var postdata = @"<?xml version=""1.0"" encoding=""utf-8""?>
    //    //                <soap12:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap12=""http://www.w3.org/2003/05/soap-envelope"">
    //    //                    <soap12:Body>
    //    //                    <GetEmployeeData xmlns=""http://tempuri.org/"">
    //    //                        <pEmployeeCode>04930</pEmployeeCode>
    //    //                    </GetEmployeeData>
    //    //                    </soap12:Body>
    //    //                </soap12:Envelope>";

    //    var aa = new GetEmployeeData
    //    {
    //        pEmployeeCode = "04930"
    //    };
    //    var postdata = postDataSoap(aa);


    //    //object postdata = new { ProjNo = formData.FRM215.TaskID};
    //    var result = "";
    //    var postapi = _commonSrv.PostAPIT(loginUser.UserID, loginUser.UserPwd, url, postdata, out result, true);

    //    #region     testV2

    //    XmlSerializer serializer = new XmlSerializer(typeof(Envelope));
    //    Envelope envelope;

    //    using (StringReader reader = new StringReader(result))
    //    {
    //        envelope = (Envelope)serializer.Deserialize(reader);
    //    }

    //    string status = envelope.Body.GetEmployeeDataResponse.GetEmployeeDataResult.Strings[0];
    //    string employeeDataXml = envelope.Body.GetEmployeeDataResponse.GetEmployeeDataResult.Strings[1];

    //    XmlSerializer rootSerializer = new XmlSerializer(typeof(Root));
    //    Root root;
    //    string json = "";
    //    XmlDocument rootXml = new XmlDocument();
    //    rootXml.LoadXml(employeeDataXml);
    //    XmlNode rootNode = rootXml.DocumentElement;
    //    if (rootNode != null && rootNode.HasChildNodes)
    //    {
    //        Dictionary<string, string> dicData = new Dictionary<string, string>();
    //        XmlNode dataNode = rootNode.FirstChild;
    //        string dataNodeName = dataNode.Name;
    //        foreach (XmlNode item in dataNode.ChildNodes)
    //        {
    //            dicData[item.Name] = item.InnerText;
    //        }
    //        var resultObject = new Dictionary<string, object>
    //            {
    //                { "Status", status },
    //                { "dicData", dicData }
    //            };
    //        JavaScriptSerializer jsonSerializer = new JavaScriptSerializer();
    //        json = jsonSerializer.Serialize(resultObject);
    //    }



    //    //using (StringReader reader = new StringReader(employeeDataXml))
    //    //{
    //    //    root = (Root)rootSerializer.Deserialize(reader);
    //    //}

    //    //var resultDict = new
    //    //{
    //    //    Status = status,
    //    //    EmployeeData = new
    //    //    {
    //    //        DetailData = dicData
    //    //    }
    //    //};

    //    Console.WriteLine("JSON結果:");
    //    Console.WriteLine(json);
    //    #endregion

    //    #region bak V1
    //    //using (XmlReader reader = XmlReader.Create(result))  
    //    //{
    //    //    //WebReference.efIntegration ef = new WebReference.efIntegration();  
    //    //    string resultXML = reader.ReadOuterXml();
    //    //    Console.WriteLine(resultXML);
    //    //    //msgresult = resultT;
    //    //    XmlDocument doc = new XmlDocument();

    //    //    //doc.LoadXml(ef.GetEmployeeData("04930").ToString());
    //    //    string josn = JsonConvert.SerializeXmlNode(doc);
    //    //}
    //    XmlDocument doc = new XmlDocument();
    //    doc.LoadXml(result);


    //    //testV1
    //    XmlElement responseElement = doc.DocumentElement;
    //    XmlElement bodyElement = (XmlElement)responseElement.FirstChild;
    //    XmlElement getEDataResponseElement = (XmlElement)bodyElement.FirstChild;
    //    XmlElement getEDataResultElement = (XmlElement)getEDataResponseElement.FirstChild;

    //    XmlNodeList stringElements = getEDataResultElement.GetElementsByTagName("string");





    //    //XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
    //    //nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");
    //    //nsManager.AddNamespace("temp", "http://tempuri.org/");

    //    //XmlNodeList resultNodes = doc.SelectNodes("//temp:GetEmployeeDataResult/*", nsManager);

    //    //if (resultNodes != null && resultNodes.Count > 0)
    //    //{
    //    //    string status = resultNodes[0].InnerText;
    //    //    string employeeData = resultNodes[1].InnerText;

    //    //    Console.WriteLine("Status: " + status);
    //    //    Console.WriteLine("Employee Data: " + employeeData);

    //    //    // 解析員工數據
    //    //    XmlDocument employeeDoc = new XmlDocument();
    //    //    employeeDoc.LoadXml(employeeData);

    //    //    XmlNode employeeIdNode = employeeDoc.SelectSingleNode("//EmployeeId");
    //    //    if (employeeIdNode != null)
    //    //    {
    //    //        string employeeId = employeeIdNode.InnerText;
    //    //        Console.WriteLine("Employee ID: " + employeeId);
    //    //    }
    //    //}

    //    //testV1 End















    //    ////string value = xmlDoc.DocumentElement["soap:Body"]["SalesResponse"]["SalesResult"].InnerXml;
    //    //string value = doc.DocumentElement["soap:Body"].InnerXml;
    //    //string aa = JsonConvert.SerializeXmlNode(doc.DocumentElement["soap:Body"]);
    //    //object bb = JsonConvert.SerializeXmlNode(doc.DocumentElement["soap:Body"]["GetEmployeeDataResponse"]["GetEmployeeDataResult"]);
    //    ////string value = doc.DocumentElement["soap:Body"]["GetEmployeeDataResponse"]["GetEmployeeDataResult"];


    //    ////XmlNodeList xmlNodeList = doc.SelectNodes(doc.DocumentElement["soap:Body"]["GetEmployeeDataResponse"]["GetEmployeeDataResult"].ToString());
    //    //Console.WriteLine(DeserializeArrayOfString(doc.DocumentElement["soap:Body"]["GetEmployeeDataResponse"]["GetEmployeeDataResult"].InnerXml.ToString()));
    //    //string cc = DeserializeArrayOfString(result.ToString()).ToString();
    //    #endregion



    //    return json;
    //}


    #endregion






















}