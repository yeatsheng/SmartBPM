using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM029Service 的摘要描述
/// </summary>
public class FRM029Service
{
    private readonly IDbService _dbSrv;

    public FRM029Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
    }


    /// <summary>
    /// 取得系統名稱資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <returns>系統名稱資料</returns>
    public DataTable GetFRM029_R1(string coCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        SELECT FRM029_R1.SystemId, FRM029_R1.SystemName, FRM029_R1.ShowExpDateType, FRM029_R1.DefaultExpMonths, 
                                ISNULL(FRM029_R1.ExpDateTitleKey,'0') ExpDateTitleKey, FRM029_R1.MaxExpMonths, FRM029_R1.ExpDateRequired 
                        FROM FRM029_R1 
                        LEFT JOIN 
                        (
                            SELECT * FROM
                            (
                                SELECT SystemId, COUNT(SystemId) OVER(PARTITION BY SystemId) AS Count 
                                FROM FRM029 --WHERE ApplyDate > convert(datetime, '2021-12-02', 111)
                            ) A 
                            GROUP BY A.SystemId, A.Count
                       ) B ON FRM029_R1.SystemId = B.SystemId 
                        WHERE FRM029_R1.Status = 'Y' AND FRM029_R1.CoCode = '{0}' 
                        ORDER BY B.Count DESC, FRM029_R1.OderNo ASC", coCode);

            if (ee.ExecuteDataTable(sql).Rows.Count == 0) //特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = @"SELECT FRM029_R1.SystemId, FRM029_R1.SystemName, FRM029_R1.ShowExpDateType, FRM029_R1.DefaultExpMonths,
                            ISNULL(FRM029_R1.ExpDateTitleKey,'0') ExpDateTitleKey, FRM029_R1.MaxExpMonths, FRM029_R1.ExpDateRequired 
                        FROM FRM029_R1 
                        LEFT JOIN 
                        (
                            SELECT * FROM
                           (
                                SELECT SystemId, COUNT(SystemId) OVER(PARTITION BY SystemId) AS Count 
                                FROM FRM029 --WHERE ApplyDate > convert(datetime, '2021-12-02', 111)
                           ) A GROUP BY A.SystemId, A.Count
                         ) B ON FRM029_R1.SystemId = B.SystemId 
                        WHERE FRM029_R1.Status = 'Y' AND FRM029_R1.CoCode = '*' 
                        ORDER BY B.Count DESC, FRM029_R1.OderNo ASC";
            }

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得申請類別資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <returns>申請類別資料</returns>
    public DataTable GetFRM029_R2(string coCode, string applyType)
    {
        string applyTypeFilter = string.IsNullOrEmpty(applyType) ? string.Empty : string.Format(" AND ApplyType = '{0}'", applyType);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        SELECT * 
                        FROM FRM029_R2 
                        WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) OR (EndDate IS NULL AND GETDATE() > StartDate) OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                                AND  Status = 'Y' AND CoCode='{0}' {1}
                        ORDER BY OrderNo ASC", coCode, applyTypeFilter);

            if (ee.ExecuteDataTable(sql).Rows.Count == 0) //特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@" 
                        SELECT * 
                        FROM FRM029_R2 
                        WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) OR (EndDate IS NULL AND GETDATE() > StartDate) OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                                AND  Status = 'Y' AND CoCode='*' {0}
                        ORDER BY OrderNo ASC", applyTypeFilter);
            }

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得使用人員名單資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <returns>使用人員名單資料</returns>
    public DataTable GetUsagerData(string coCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"
                        select distinct empno,empnamec,empnamee 
                        from dcd003$master a
                        inner join dcd001$master b on a.cocode=b.cocode
                        where a.cocode not in ('C') and b.eip_active='Y' 
	                        and a.quitdate is null and a.cocode='{0}' 
                            and instr(a.EMPNO, '$') = 0 and instr(a.EMPNO, '!') = 0 and instr(a.EMPNO, '*') = 0 
	                        and instr(a.EMPNO, '#') = 0 and instr(a.EMPNO, '?') = 0
                        order by empno", coCode);

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得使用人員名單資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <param name="empNos">使用人員工號字串以分號區隔</param>
    /// <returns>使用人員名單資料</returns>
    public DataTable GetUsagerData(string coCode, string empNos)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"
                        select distinct empno,empnamec 
                        from dcd003$master a
                        inner join dcd001$master b on a.cocode=b.cocode
                        where a.cocode not in ('C') and b.eip_active='Y' 
	                        and a.quitdate is null and a.cocode='{0}' and a.empno in ('{1}')
                            and instr(a.EMPNO, '$') = 0 and instr(a.EMPNO, '!') = 0 and instr(a.EMPNO, '*') = 0 
	                        and instr(a.EMPNO, '#') = 0 and instr(a.EMPNO, '?') = 0
                        order by empno", coCode, empNos.Replace(";", "','"));

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得AMS系統負責單位資料
    /// </summary>
    /// <returns>AMS系統負責單位資料</returns>
    public DataTable GetAmsDeptData()
    {
        using (var ee = _dbSrv.CreateExecutionEngine("AMSConnString"))
        {
            var sql = "select distinct DeptNo, Dept_Name from Sys_Info where Active = 1 and DeptNo is not null";

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得AMS系統名稱資料
    /// </summary>
    /// <returns>AMS系統名稱資料</returns>
    public DataTable GetAmsSystemData(string deptNo)
    {
        using (var ee = _dbSrv.CreateExecutionEngine("AMSConnString"))
        {
            var sql = string.Format(@"select distinct ID, Sys_Name from Sys_Info where Active = 1 and DeptNo='{0}'", deptNo);

            return ee.ExecuteDataTable(sql);
        }
    }
}