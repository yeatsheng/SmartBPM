using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM223Service 的摘要描述
/// </summary>
public class FRM223Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "223";

    public FRM223Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form223Data formData)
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
                        select ClassID, ClassName from FRM223_R1 where Enable = 'Y'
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
                        select ClassContent, ClassTime, ClassLimit from FRM223_R1 where ClassID = '{0}' and Enable = 'Y'
            ", ClassID);
            return ee.ExecuteDataTable(sql);
        }
    }
    //更新報名人數(R1)，新增報名資料(L1)
    public DataTable RefreshRegisterInfo(string ClassID, string empNo, string empName, string ClassName)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        update FRM223_R1 set RegisterLimit = RegisterLimit+1 where ClassID = '{0}' and Enable = 'Y';
                        insert into FRM223_L1 (EmpNo, EmpName, ClassID, ClassName) values ('{1}', '{2}', '{0}', '{3}')
            ", ClassID, empNo, empName, ClassName);
            return ee.ExecuteDataTable(sql);
        }
    }
    //檢查課程是否報名過
    public DataTable CheckRegisterAgain(string EmpNo, string ClassID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                select case when exists( select 1 from FRM223_L1 where EmpNo = {0} and ClassID = {1} ) then 'false' else 'true' end as IsAgain
            ", EmpNo, long.Parse(ClassID));
            return ee.ExecuteDataTable(sql);
        }
    }
    //檢查課程人數是否已滿
    public DataTable CheckRegisterLimitClass(string ClassID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                select case when ClassLimit > RegisterLimit then 'true' else 'false' end as IsLimit from FRM223_R1 where ClassID = '{0}' and Enable = 'Y'
            ", ClassID);
            return ee.ExecuteDataTable(sql);
        }
    }
}