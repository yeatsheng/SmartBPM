using BPM.Client;
using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI.WebControls;
using System.Web.Util;
using System.Xml;
using System.Xml.Serialization;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM123Service 的摘要描述
/// </summary>
public class FRM123Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private static IConfigService _configSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "123";
    public FRM123Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
        _configSrv = new ConfigService();
    }
    /// <summary>
    /// 取得用人單位主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(string cocode,string deptno,string empno)
    {
        var bpChainId = "supers-1";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocode, bpChainId, deptno, empno);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(List<APP_EFORM_COSIGN> cosigns)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(cosigns);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    public string GetHRLeader(string cocode)
    {
        var hrassist6 = _procSrv.GetBPRoleUser(cocode, "HR_Assist6");
        var hrleader = _procSrv.GetLeaderFromEmployee(cocode, hrassist6);
        return hrleader;
    }
    public DataTable GetEmp(string cocode = "", string empno = "")
    {
        var cocodestr = !string.IsNullOrEmpty(cocode) ? " and a.cocode=:cocode" : string.Empty;
        var empnostr = !string.IsNullOrEmpty(empno) ? " and a.empno=:empno" : string.Empty;
        var sql = string.Format(@"select a.cocode, c.coabbv, a.empno, a.empnamec, b.deptno, b.deptabbv,
                  a.cocode || ' ' || a.empno || ' ' || a.empnamec as co_empno_namec
                  from dcd003$master a
                  inner join dcd002$master b on a.cocode=b.cocode and a.deptno=b.deptno
                  inner join dcd001$master c on a.cocode=c.cocode
                  where a.estatus<>'3' and (a.quitdate is null or a.quitdate='')"
                  + cocodestr + empnostr +
                  " order by a.empno");
        var sqlParams = new { cocode = cocode, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string getTSC(string empno)
    {
        var hrurl = GetHRUrl();
        var respContent = string.Empty;
        var url = string.Format(hrurl + @"/TSCIntegrationService.asmx/GetEmployee");
        var postData = string.Format(@"pEmployeeCode=" + empno + "&pStrWhere=");
        var result = CallWebService(url, postData, out respContent);
        var resultDataTable = GetWSData(result, respContent);
        var resultData = resultDataTable.Rows[0][0].ToString();
        if (resultData.Equals("N"))
            _logSrv.Log(LogLevel.Information, resultDataTable.Rows[1][0].ToString());
        return resultDataTable.Rows[1][0].ToString();
    }
    public string getHighEducation(string empno)
    {
        var hrurl = GetHRUrl();
        var respContent = string.Empty;
        var url = string.Format(hrurl + @"/EFIntegration.asmx/GetHighEducation");
        var postData = string.Format(@"pEmpCode=" + empno);
        var result = CallWebService(url, postData, out respContent);
        var resultDataTable = GetWSData(result, respContent);
        var resultData = resultDataTable.Rows[0][0].ToString();
        if (resultData.Equals("N"))
            _logSrv.Log(LogLevel.Information, resultDataTable.Rows[1][0].ToString());
        return resultDataTable.Rows[1][0].ToString();
    }
    public string FinishHandle(string cocode,string empno,string applydate,string forminstid,string amt,string applydeptno)
    {
        var result = false;
        var respContent = string.Empty;
        var hrurl = GetHRUrl();
        var sburl = GetSBUrl();
        var CoCodeHUrl = string.Format(hrurl + @"/EFIntegration.asmx/AddSalaryVarItem");
        var CcoCodeHPostData = string.Format(@"pCocode=" + cocode.PadRight(3, 'X') + "&pEmpCode=" + empno + "&pYM=" + applydate + "&pDoc_type=ODMES123&pDpc_no=" + forminstid + "&pKeyValue=" + amt);
        var CoCodeAUrl= string.Format(sburl + @"/EFIntegration_SB.asmx/AddSalaryDSB021");
        var CoCodeAPostData = string.Format(@"pCocode=" + cocode + "&pEmpCode=" + empno + "&pEmpDept=" + applydeptno + "&pYM=" + applydate + "&pDoc_type=ODMES123&pDoc_no=" + forminstid + "&pKeyValue=" + amt);
        result = new List<string> { "H", "H01", "J23" }.Any(x => cocode == x) ? CallWebService(CoCodeHUrl, CcoCodeHPostData, out respContent) : CallWebService(CoCodeAUrl, CoCodeAPostData, out respContent);
        var resultDataTable = GetWSData(result, respContent);
        var resultData = resultDataTable.Rows[0][0].ToString();
        if (resultData.Equals("N"))
            _logSrv.Log(LogLevel.Information, resultDataTable.Rows[1][0].ToString());
        return resultData;
    }
    private bool CallWebService(string url, string postData, out string respContent)
    {
        HttpWebRequest httpWebRequest = (HttpWebRequest)WebRequest.Create(url);
        httpWebRequest.Method = "POST";
        httpWebRequest.ContentType = "application/x-www-form-urlencoded";
        try
        {
            using (StreamWriter streamWriter = new StreamWriter(httpWebRequest.GetRequestStream()))
            {
                streamWriter.Write(postData);
            }

            _logSrv.Log(LogLevel.Information, string.Format(@"後端 POST API送出請求資料：" + httpWebRequest.RequestUri.AbsoluteUri, JsonConvert.SerializeObject(postData)));
            respContent = string.Empty;
            HttpWebResponse httpWebResponse = (HttpWebResponse)httpWebRequest.GetResponse();
            StreamReader streamReader = new StreamReader(httpWebResponse.GetResponseStream());
            _logSrv.Log(LogLevel.Information, string.Format(@"後端 POST API送出請求資料：" + httpWebRequest.RequestUri.AbsoluteUri, JsonConvert.SerializeObject(postData)));
            respContent = streamReader.ReadToEnd();
            if (httpWebResponse.StatusCode == HttpStatusCode.OK)
            {
                return true;
            }

            respContent = httpWebResponse.StatusCode.ToString() + "-" + httpWebResponse.StatusDescription;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, string.Format(@"後端 POST API送出請求資料：" + httpWebRequest.RequestUri.AbsoluteUri, JsonConvert.SerializeObject(postData)));
            respContent = ex.Message + ":" + ex.StackTrace;
        }

        return false;
    }
    private DataTable GetWSData(bool result, string respContent)
    {
        var resultDataSet = new DataSet();
        var resultDataTable = new DataTable();
        if (result)
            resultDataSet = ConvertXmlToDataSet(respContent);
        if (resultDataSet.Tables.Count != 0)
            resultDataTable = resultDataSet.Tables[0];
        return resultDataTable;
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
    private string GetHRUrl()
    {
        var hrurl = _configSrv.GetSetting("HRWebServiceUrl");
        return hrurl;
    }
    private string GetSBUrl()
    {
        var sburl = _configSrv.GetSetting("SBWebServiceUrl");
        return sburl;
    }
    public string GetDeptNo(string cocode,string empno)
    {
        var sql = "select deptno from dcd003$master where cocode =:cocode and empno =:empno";
        var sqlParams = new
        {
            cocode = cocode,
            empno = empno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return Convert.ToString(result);
        }
    }
}