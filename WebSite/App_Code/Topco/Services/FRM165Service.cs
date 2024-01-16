using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM165Service 的摘要描述
/// </summary>
public class FRM165Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "165";
    public FRM165Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form165Data formData)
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
    public string GetAllUsersInStationH(Form165Data formData)
    {
        var bpChainId = "supers-1";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (new string[] { "H", "H01" }.Contains(formData.APP_EFORM_COMMON.Cocode))
        {
            nextUsers += ";" + _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        }

        nextUsers = string.Join(";", nextUsers.Split(';').Distinct());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得法務承辦
    /// </summary>
    /// <param name="Cocode"></param>
    /// <returns></returns>
    public string GetLegal_IPR(string Cocode)
    {
        return _procSrv.GetBPRoleUser(Cocode, "Legal_IPR");
    }

    /// <summary>
    /// 取得國別資料
    /// </summary>
    /// <returns></returns>
    public IEnumerable<Nation> GetNations()
    {
        var sql = "";
        var result = new List<Nation>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EIPDBConnString))
        {
            sql = string.Format(@"SELECT SID, NationName FROM [TOPCO_CONTRACT].[dbo].[IPR_NATION]");
            result = ee.Query<Nation>(sql).OrderBy(o => o.SID);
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
            var sql = string.Format(@"SELECT CurrentNo FROM [TOPCO_CONTRACT].[dbo].[IPR_ID] WHERE CoCode = @cocode AND Category='PT' AND YM= @ym");
            var sqlParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
            return Convert.ToInt16(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    /// <summary>
    /// 更新專利系統編號
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="year"></param>
    /// <returns></returns>
    public string UpdatePatentNumber(Form165Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var sql = string.Format(@"UPDATE [TOPCO_CONTRACT].[dbo].[IPR_ID] SET CurrentNo = CurrentNo + 1 WHERE CoCode = @cocode AND Category='PT' AND YM= @ym");
                var sqlParams = new { cocode = formData.APP_EFORM_COMMON.Cocode, ym = DateTime.Now.ToString("yyyy") };
                ee.Execute(sql, sqlParams);
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("更新智財編號資料失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }
}