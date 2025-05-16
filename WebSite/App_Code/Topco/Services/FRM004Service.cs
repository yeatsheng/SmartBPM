using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Xml.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM004Service 的摘要描述
/// </summary>
public class FRM004Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "004";
    public FRM004Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得人事承辦的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form004Data formData)
    {
        var gresult = new List<string>();
        var nextUsers = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist2");
        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("G"))
        {
            gresult.Add(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "G_HR_Assist2"));
            gresult.Add(nextUsers);
            gresult = gresult.Distinct().ToList();
            nextUsers = string.Join(";", gresult.ToArray());
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得工地主任/專案經理的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form004Data formData)
    {
        //TO DO
        var nextUsers = "";
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationF(Form004Data formData)
    {
        var empdata = getEmployeeData(formData.APP_EFORM_COMMON.ApplyEmpNo);
        dynamic data = JsonConvert.DeserializeObject(empdata);
        var admrank = data[0].@string[1].EmployeeData.adm_rank.ToString();

        var nextUsers = "";
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 抓同部門或自己下屬
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public string getCoWorkList(string empno)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetCoWorkList>();
        var getCoWorkList = new GetCoWorkList { pEmpno = empno };
        listInputData.Add(getCoWorkList);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetCoWorkList(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 依員工編號取得員工基本資料
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public string getEmployeeData(string empno)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeData>();
        var getEmployeeData = new GetEmployeeData { pEmployeeCode = empno };
        listInputData.Add(getEmployeeData);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployeeData(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 撈取專案案號
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<Proj> GetProject(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT A.resaq001 AS PROJNO,A.resaq001 + ' ' + B.resao002 AS PROJNAME 
                      FROM resaq A LEFT JOIN resao B ON A.resaq001=B.resao001 WHERE A.resaq003=@empno");
            var sqlParams = new { empno = empno };
            var result = new List<Proj>().AsEnumerable();
            result = ee.Query<Proj>(sql, sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 撈取工地主任
    /// </summary>
    /// <param name="projno"></param>
    /// <returns></returns> 
    public IEnumerable<ProjLeader> GetSmemp(string projno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"SELECT A.resaq003 EMPNO, B.resak002 EMPNAMEC 
                      FROM resaq A , resak B 
                      WHERE A.resaq001 = @projno
                      AND A.resaq005 = '20'
                      AND A.resaq003 = B.resak001");
            var sqlParams = new { projno = projno };
            var result = new List<ProjLeader>().AsEnumerable();
            result = ee.Query<ProjLeader>(sql, sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 撈取專案經理
    /// </summary>
    /// <param name="projno"></param>
    /// <returns></returns> 
    public IEnumerable<ProjLeader> GetPmemp(string projno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"SELECT A.resaq003 EMPNO, B.resak002 EMPNAMEC 
                      FROM resaq A , resak B 
                      WHERE A.resaq001 = @projno
                      AND A.resaq005 = '30'
                      AND A.resaq003 = B.resak001");
            var sqlParams = new { projno = projno };
            var result = new List<ProjLeader>().AsEnumerable();
            result = ee.Query<ProjLeader>(sql, sqlParams);
            return result;
        }
    }
}