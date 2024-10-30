using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI.WebControls;
using System.Web.Util;
using System.Xml;
using System.Xml.Serialization;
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
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "123";
    public FRM123Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _commonSrv = new CommonService();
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
        var url = string.Format(@"http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode=" + empno + "&pStrWhere=");
        var result = CallWebService(url);
        return result;
    }
    public string getHighEducation(string empno)
    {
        var url = string.Format(@"http://10.129.1.153/Hrws_Test/EFIntegration.asmx/GetHighEducation?pEmpCode=" + empno);
        var result = CallWebService(url);
        return result;
    }
    private string CallWebService(string url)
    {
        //呼叫WebService的REQUEST
        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);

        request.Method = "GET";
        request.Accept = "application/json";

        HttpWebResponse response = (HttpWebResponse)request.GetResponse();
        StreamReader reader = new StreamReader(response.GetResponseStream());
        string output = reader.ReadToEnd();

        DataSet resultDataSet = ConvertXmlToDataSet(output);
        string result = "";
        DataTable dataTable = new DataTable();
        if (resultDataSet.Tables.Count != 0)
        {
            DataTable resultDataTable = resultDataSet.Tables[0];
            if (resultDataTable.Rows.Count == 2)
            {
                if (resultDataTable.Rows[0][0].ToString().Equals("Y"))
                {
                    result = resultDataTable.Rows[1][0].ToString();
                }
                else
                {
                    result = "N";
                }
            }
        }

        reader.Close();
        response.Close();

        return result;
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