using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using XFormDesigner.Framework;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM078Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "078";
    public FRM078Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form078Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form078Data formData)
    {
        //預設
        var bpChainId = "supers-1";//執行長層級

        var appendUserId = "";
        var appendUserIdList = new List<string>();
        var UsersTemp = new List<string>();
        if (formData.APP_EFORM_COMMON.Cocode=="H"|| formData.APP_EFORM_COMMON.Cocode == "H01")
        {
            bpChainId = "supers-3";
        }
        else if(BizDCD.IsEligibleEmpNo("T", formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            appendUserIdList.Add(_procSrv.GetBPRoleUser("T", "Chairman"));
        }

        appendUserId = string.Join(";", appendUserIdList.ToArray());
        //撈取原本要簽核的人+董事長
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> Users = foodchainuser.Split(';').ToList();
        //去除重複
        UsersTemp = Users.Distinct().ToList();
        var nextUsers = string.Join(";", UsersTemp.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
  
}