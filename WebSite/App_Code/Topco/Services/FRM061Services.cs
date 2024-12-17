using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using System.Xml;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM061Service 的摘要描述
/// </summary>
public class FRM061Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "061";
    public FRM061Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public DataTable GetScoreItemsByCocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select distinct Item, ItemName, Proportion from FRM061_R1 where cocode = @cocode";
            var sqlParams = new
            {
                cocode = cocode
            };
            DataTable dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count == 0)
            {
                sql = @"select distinct Item, ItemName, Proportion from FRM061_R1 where cocode = '*'";
                dt = ee.ExecuteDataTable(sql);
            }

            return dt;
        }
    }
    public DataTable GetTypesByItem(string cocode, string item)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM061_R1 where cocode = @cocode and Item = @item";
            var sqlParams = new
            {
                cocode = cocode,
                item = item
            };
            DataTable dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count == 0)
            {
                sql = @"select * from FRM061_R1 where cocode = '*' and Item = @item";
                sqlParams = new
                {
                    cocode = "*",
                    item = item
                };
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }

            return dt;
        }
    }

    /// <summary>
    /// 取得階層主管所有簽核人員
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>    
    public string GetAllUsersInStationD(Form061Data formData)
    {
        // 預設簽到執行長
        var bpChainId = "supers-1";

        // H建越科技 Z蘇州崇越 階層主管關卡 簽到總經理層級
        if (new List<string> { "H", "Z" }.Any(x => formData.FRM061.NewCocode == x))
        {
            bpChainId = "supers-3";
        }
        // J21越頂科技主管 階層主管簽到董事長
        if (new List<string> { "J21" }.Any(x => formData.FRM061.NewCocode == x)
            && formData.FRM061.IsManager == "Y")
        {
            bpChainId = "supers-0";
        }

        var dleader = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.FRM061.NewDeptNo, formData.FRM061.NewEmpNo);

        // 移除直屬主管
        nextUsers = nextUsers.Replace(dleader + ";", "");

        // 安永除了直屬郭董的同仁外，一律不給郭董簽核(適用於新進同仁六職等以下)
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM061.NewCocode, "GroupChairman");
        if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.FRM061.NewCocode == x)
            && nextUsers.Contains(groupChairman)
            && Convert.ToInt16(formData.FRM061.NewDClass) <= 6)
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }

        // J18全越運動 A01台北分公司 五職等以下不給集董簽
        if (new List<string> { "J18", "A01" }.Any(x => formData.FRM061.NewCocode == x)
            && nextUsers.Contains(groupChairman)
            && Convert.ToInt16(formData.FRM061.NewDClass) <= 5)
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }

        return nextUsers;
    }
    public void UpdateDCD003(string pass, string cert_date, string cocode, string empno)
    {
        if (cert_date.Length > 0)
        {
            cert_date = Convert.ToDateTime(cert_date).AddDays(-10).ToString("yyyyMMdd");
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sql = "update dcd003 set pass = :pass ";
            if (cert_date.Length > 0)
            {
                sql += ", cert_date = :cert_date ";
            }
            sql += "where cocode = :cocode and empno = :empno";
            var sqlParams = new
            {
                pass = pass,
                cert_date = cert_date,
                cocode = cocode,
                empno = empno
            };
            ee.Execute(sql, sqlParams);
        }
    }
    public void UpdateHRM_Pass(string pass, string empno)
    {
        string url;
        if (pass == "Y")
        {            
            url = string.Format("http://10.129.1.153/hrws/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=LastModifiedDate&val01={1}&col02=pass&val02={2}&col03=EmployeeStateId&val03={3}&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"), pass, "EmployeeState2001");
            //url = string.Format("http://10.129.1.153/hrws_test/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=LastModifiedDate&val01={1}&col02=pass&val02={2}&col03=EmployeeStateId&val03={3}&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"), pass, "EmployeeState2001");
        }
        else
        {
            url = string.Format("http://10.129.1.153/hrws/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=LastModifiedDate&val01={1}&col02=pass&val02={2}&col03=&val03=&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"), pass);
            //url = string.Format("http://10.129.1.153/hrws_test/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=LastModifiedDate&val01={1}&col02=pass&val02={2}&col03=&val03=&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"), pass);
        }
        string result = CallWebService(url);
    }
    public void UpdateHRM_Extend(string pass, string cert_date, string empno)
    {
        string url;
        url = string.Format("http://10.129.1.153/hrws/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=pass&val01={1}&col02=IntendTransformDate&val02={2}&col03=&val03=&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, pass, cert_date);
        //url = string.Format("http://10.129.1.153/hrws_test/Efintegration.asmx/UpdateEmployee?EmpCode={0}&col01=pass&val01={1}&col02=IntendTransformDate&val02={2}&col03=&val03=&col04=&val04=&col05=&val05=&col06=&val06=&col07=&val07=&col08=&val08=&col09=&val09=&col10=&val10=&col11=&val11=&col12=&val12=&col13=&val13=&col14=&val14=&col15=&val15=&col16=&val16=&col17=&val17=&col18=&val18=&col19=&val19=&col20=&val20=", empno, pass, cert_date);
        string result = CallWebService(url);
    }
    public string ReportToPreSigner(Form061Data formData)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationDSigners = GetAllUsersInStationD(formData).Split(';').ToList(); //階層主管簽核人員資料
        for (var i = 0; i < stationDSigners.Count; i++)
        {
            if (stationDSigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationDSigners[i - 1];
        }
        return reporttopresigner;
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
                    result = resultDataTable.Rows[0][0].ToString();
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
    public List<string> GetCocodeUseHRM()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = @"select cocode from dgl900 where HRM_ACTIVE='Y' and eip_active='Y'";
            return ee.Query<string>(sql, null).ToList();
            //return new string[] { "A", "A01", "J08", "003", "M", "P", "K", "J09", "J13", "H", "H01", "J07", "J10", "J13" }.ToList();
        }
    }
}