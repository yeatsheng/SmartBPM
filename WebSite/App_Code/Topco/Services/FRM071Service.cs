using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM071Service 的摘要描述
/// </summary>
public class FRM071Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "071";
    public FRM071Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form071Data formData)
    {
        var bpChainId = "supers-6";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        if (formData.APP_EFORM_COMMON.ApplyDeptNO.Substring(0,2).Equals("07")||formData.APP_EFORM_COMMON.Cocode.Equals("R")||formData.APP_EFORM_COMMON.Cocode.Equals("P"))
        {
            bpChainId = "supers-3";
        }
        if(formData.APP_EFORM_COMMON.Cocode.Equals("J11"))
        {
            bpChainId = "supers-1";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if(nextUsers.Contains(groupChairman))
        {
            List<string> filtered = nextUsers.Split(';').ToList().Where(x => x == groupChairman).ToList();
            nextUsers = string.Join(";", filtered);
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    } 
}