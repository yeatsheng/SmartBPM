using iTextSharp.text;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM163Service 的摘要描述
/// </summary>
public class FRM163Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "163";
    public FRM163Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form163Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form163Data formData)
    {
        var bpChainId = "supers-1";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (new string[] { "H", "H01" }.Contains(formData.APP_EFORM_COMMON.Cocode))
        {
            var appendUserId = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);           
        }

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得國別資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public IEnumerable<FRM163_NationName> GetNation()
    {
        var result = new List<FRM163_NationName>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {   
            var sql = string.Format(@"
                          SELECT SID, NationName
                            FROM [TOPCO_CONTRACT].[dbo].[IPR_NATION] 
                            ORDER BY SID");
            result= ee.Query<FRM163_NationName>(sql);
        }
        return result;
    }
    /// <summary>
    /// 取得當前專利系統編號
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="year"></param>
    /// <returns></returns>
    public int GetPatentNumber(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EIPDBConnString))
        {
            var sql = string.Format(@"SELECT CurrentNo FROM [TOPCO_CONTRACT].[dbo].[IPR_ID] WHERE CoCode = @cocode AND Category='TM' AND YM= @ym");
            var sqlParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
            return Convert.ToInt16(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    /// <summary>
    /// 更新專利系統編號
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public int UpdatePatentNumber(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EIPDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var sql = string.Format(@"UPDATE [TOPCO_CONTRACT].[dbo].[IPR_ID] SET CurrentNo = CurrentNo + 1 WHERE CoCode = @cocode AND Category='TM' AND YM= @ym");
                var sqlParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
                ee.Execute(sql, sqlParams);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM163 UPDATE TOPCO_CONTRACT.IPR_ID Failed; ex= {0}", ex));
            }
        }
    }

}