using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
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
        //TO DO
        var nextUsers = "";
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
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
}