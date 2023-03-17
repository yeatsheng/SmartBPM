using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM036Service 的摘要描述
/// </summary>
public class FRM036Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "036";
    public FRM036Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form036Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得原表單簽核人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationF(Form036Data formData)
    {
        var nextUsers = "";
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form036Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管關卡簽核層級
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPChainID(string cocode, string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPChainID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            var sqlParams = new { CoCode = cocode, SystemId = systemid };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT BPChainID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = '*' AND SystemId=@SystemId");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得MIS主管關卡簽核角色
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPRoleID(string cocode, string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPRoleID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            var sqlParams = new { CoCode = cocode, SystemId = systemid };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT BPRoleID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = '*' AND SystemId=@SystemId");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
}