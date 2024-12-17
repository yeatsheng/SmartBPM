using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM019Service 的摘要描述
/// </summary>
public class FRM019Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "019";
    public FRM019Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form019Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得福委總幹事
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form019Data formData)
    {
        string Welfare_Admin=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Welfare_Admin");
        var nextUsers = Welfare_Admin;
        if (formData.APP_EFORM_COMMON.Cocode.Contains("M"))
        {
            BPMService bpmService = new BPMService();
            var bpChainId = "super1";            
            var DeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, Welfare_Admin);
            nextUsers = string.Join(";", Welfare_Admin, _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, DeptNo, Welfare_Admin));
        }   
        return nextUsers;
    }
}