using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRM093Service 的摘要描述
/// </summary>
public class FRM093Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "093";
    public FRM093Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form093Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form093Data formData)
    {
        var bpChainId = "supers-6";
        var appendUserId = "";
        
        //if ()//簽核至董事長
        //{
        //    bpChainId = "supers-0";
        //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
        //    var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        //    List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        //}
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得請假假別 資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public DataTable GetAbs()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {


            var sql = string.Format(@"SELECT * FROM FRM093_R1 WHERE GETDATE() between Convert(datetime, SDate, 111) and Convert(datetime, EDate, 111)");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得課程名稱 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetClassNo()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT ClassName, FORMAT(ClassDateS, 'yyyy-MM-dd tt hh:mm:ss') AS ClassDateS , FORMAT(ClassDateE, 'yyyy-MM-dd tt hh:mm:ss') AS ClassDateE, id, IsReportToChairman,StartDateTime,EndDateTime FROM TOPCO_BPM.dbo.Conference
                                    WHERE GETDATE() BETWEEN Convert(nvarchar(10), StartDateTime, 112 ) AND Convert(nvarchar(10), EndDateTime, 112 )");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }


}