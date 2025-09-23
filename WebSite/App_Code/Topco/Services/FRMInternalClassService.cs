using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRMInternalClassService 的摘要描述
/// </summary>
public class FRMInternalClassService
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "InternalClass";

    public FRMInternalClassService(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(FormInternalClassData formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }

    //導入課程名稱
    public DataTable GetClass()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ClassID, ClassName from FRMInternalClass_R1 where Enable = 'Y'
            ");
            return ee.ExecuteDataTable(sql);
        }
    }
    //導入課程資訊
    public DataTable GetClassInfo(string ClassID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ClassContent, ClassTime, ClassLimit from FRMInternalClass_R1 where ClassID = '{0}' and Enable = 'Y'
            ", ClassID);
            return ee.ExecuteDataTable(sql);
        }
    }
    //更新報名人數與工號
    public DataTable RefreshRegisterInfo(string ClassID, string empNo)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        update FRMInternalClass_R1 set RegisterLimit = RegisterLimit+1, RegisterUser = concat(RegisterUser, '{1},') where ClassID = '{0}' and Enable = 'Y'
            ", ClassID, empNo);
            return ee.ExecuteDataTable(sql);
        }
    }
    //檢查課程人數是否已滿
    public DataTable CheckRegisterLimitClass(string ClassID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                select case when ClassLimit > RegisterLimit then 'true' else 'false' end as IsLimit from FRMInternalClass_R1 where ClassID = '{0}' and Enable = 'Y'
            ", ClassID);
            return ee.ExecuteDataTable(sql);
        }
    }
}