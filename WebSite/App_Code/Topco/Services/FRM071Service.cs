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
    public string GetAllUsersInStationA(Form071Data formData, UserInfoModel loginUser)
    {
        var bpChainId = "supers-6";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        if (formData.APP_EFORM_COMMON.ApplyDeptNO.Substring(0,2).Equals("07")||formData.APP_EFORM_COMMON.Cocode.Equals("R")||formData.APP_EFORM_COMMON.Cocode.Equals("P"))
        {
            bpChainId = "supers-3";
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J11"))
        {
            bpChainId = "supers-1";
        }
        if (loginUser.UserDutyScript.Contains("教練"))
        {
            appendUserId = chairman;
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId,formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (loginUser.UserDutyScript.Contains("球員"))
        {
            if (nextUsers.Contains(chairman))
            {
                List<string> filtered = nextUsers.Split(';').ToList().Where(x => x != chairman).ToList();
                nextUsers = string.Join(";", filtered);
            }
        }
        // 特別排除董事長, 除了客制流程
        if (nextUsers.Contains(groupChairman))
        {
            List<string> filtered = nextUsers.Split(';').ToList().Where(x => x != groupChairman).ToList();
            nextUsers = string.Join(";", filtered);
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data
    public DataTable GetPlan(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT planno,plan_subj_c,plan_date2 FROM tjp_master a
                                      WHERE cocode = :cocode AND empno = :empno AND plan_date2 >= :plandate AND status IS NULL
                                      GROUP BY planno,plan_subj_c,plan_date2 ORDER BY plan_date2");
            var sqlParams = new { cocode = cocode , empno = empno , plandate = DateTime.Now.ToString("yyyyMMdd")};
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    #endregion
}