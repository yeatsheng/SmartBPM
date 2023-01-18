using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM031Service 的摘要描述
/// </summary>
public class FRM031Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "031";
    public FRM031Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form031Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form031Data formData)
    {
        var nextUsers = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var misadmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "MIS_Admin"); //技術長
        var bpChainId = GetBPChainID(formData.APP_EFORM_COMMON.Cocode,formData.FRM031.SystemId);
        var deptno = GetIsMIS(formData.APP_EFORM_COMMON.ApplyEmpNo) ? GetDeptNo(formData.APP_EFORM_COMMON.Cocode, misadmin) : formData.APP_EFORM_COMMON.ApplyDeptNO;
        var empno = GetIsMIS(formData.APP_EFORM_COMMON.ApplyEmpNo) ? misadmin : formData.APP_EFORM_COMMON.ApplyEmpNo;
        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, deptno, empno);
        if(new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x) && nextUsers.Contains(groupChairman))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得發起人主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationF(Form031Data formData)
    {
        var nextUsers = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var bpChainId = "supers-6";
        if(formData.APP_EFORM_COMMON.Cocode.Equals("T"))
        {
            bpChainId = "supers-5";
        }
        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x) && nextUsers.Contains(groupChairman))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    public string GetMisAdminBpRoleId(Form031Data formData)
    {
        return GetBPRoleID(formData.APP_EFORM_COMMON.Cocode, formData.FRM031.SystemId);
    }

    #region UI Data
    /// <summary>
    /// 取得系統類別資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM031_R1> GetSystem(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT SystemId, SystemName FROM FRM031_R1 WHERE Status = 'Y' AND CoCode=@CoCode ORDER BY OrderNo");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            var result = new List<FRM031_R1>().AsEnumerable();
            result = ee.Query<FRM031_R1>(sql, sqlParams);
            if (!result.Any())
            {
                sqlParams.CoCode = "*";
                result= ee.Query<FRM031_R1>(sql, sqlParams);
            }
            return result;
        }
    }
    /// <summary>
    /// 取得階層主管關卡簽核層級資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPChainID(string cocode , string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPChainID FROM FRM031_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            var sqlParams = new { CoCode = cocode , SystemId = systemid };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT BPChainID FROM FRM031_R1 WHERE Status = 'Y' AND CoCode = '*' AND SystemId=@SystemId");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得MIS主管關卡簽核角色資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPRoleID(string cocode , string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPRoleID FROM FRM031_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            var sqlParams = new { CoCode = cocode , SystemId = systemid };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT BPRoleID FROM FRM031_R1 WHERE Status = 'Y' AND CoCode = '*' AND SystemId=@SystemId");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得使用頻率資料
    /// </summary>
    /// <returns></returns>
    public IEnumerable<FRM031_R3> GetFrequency()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select TypeId, TypeText from frm031_r3
                                      where (CONVERT(varchar(10), GETDATE(), 111) BETWEEN CONVERT(varchar(10), StartDateTime, 111) AND CONVERT(varchar(10), EndDateTime, 111))
                                      OR (StartDateTime IS NULL AND EndDateTime IS NULL)
                                      OR (StartDateTime IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDateTime, 111))
                                      OR (EndDateTime IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDateTime, 111))
                                      order by SortNo asc");
            var result = new List<FRM031_R3>().AsEnumerable();
            result = ee.Query<FRM031_R3>(sql);
            return result;
        }
    }
    /// <summary>
    /// 取得轉單部門資料
    /// </summary>
    /// <returns></returns>
    public IEnumerable<APP_BPROLE> GetBpRole()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"select BPRoleName,MemberEmpNo, BPRoleID from dbo.APP_BPROLE　where cocode='A' and bproleid in ('ERP_MIS','PRJ_MIS')");
            var result = new List<APP_BPROLE>().AsEnumerable();
            result = ee.Query<APP_BPROLE>(sql);
            return result;
        }
    }
    /// <summary>
    /// 判斷是否為MIS人員
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns>
    public bool GetIsMIS(string empno)
    {
        var IsMIS = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct empno,empnamec,deptno from dcd003$master where cocode='A' and ( deptno like '0025_' or deptno in ('00263', '00050')) and quitdate is null and estatus in ('1', '2') and empno = :empno");
            var sqlParams = new { empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result != null)
            {
                IsMIS = true;
            }
        }
        return IsMIS;
    }
    public string GetDeptNo(string cocode , string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select deptno from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode=cocode , empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }

    /// <summary>
    /// 取得接案人資料
    /// </summary>
    /// <param name="CoCode">公司別</param>
    /// <returns>接案人資料</returns>
    public DataTable GetReceivers(string CoCode)
    {
        var dataTable = new DataTable();
        var sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM031_R4 
                     WHERE ((StartDate IS NULL AND EndDate IS NULL)
		             OR (StartDate IS NULL AND GETDATE() < EndDate)
		             OR (EndDate IS NULL AND GETDATE() > StartDate)
		             OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                AND Status = 'Y' AND CoCode = @CoCode");
        var sqlParams = new { CoCode = CoCode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        using (var jps = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            dataTable = ee.ExecuteDataTable(sql,sqlParams);

            if (dataTable == null || dataTable.Rows.Count == 0)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM031_R4 
                    WHERE ((StartDate IS NULL AND EndDate IS NULL)
		            OR (StartDate IS NULL AND GETDATE() < EndDate)
		            OR (EndDate IS NULL AND GETDATE() > StartDate)
		            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                AND Status = 'Y' AND CoCode = '*'");
                dataTable = ee.ExecuteDataTable(sql);
            }

            var deptNos = new List<string>();
            var empNos = new List<string>();

            foreach (DataRow dataRow in dataTable.Rows)
            {
                var deptNo = dataRow["ReceivedDeptno"].ToString();
                var empNo = dataRow["ReceivedEmpno"].ToString();

                if (!string.IsNullOrEmpty(deptNo))
                {
                    deptNos.Add(deptNo);
                }

                if (!string.IsNullOrEmpty(empNo))
                {
                    empNos.Add(empNo);
                }
            }

            sql = string.Format(@"select empno,empnamec,deptno 
                    from dcd003$master 
                    where cocode='A' AND quitdate IS NULL 
                        AND ((deptno IN ('{0}') AND estatus IN ('1', '2')) 
                            OR (empno IN ('{1}')))  
                    order by deptno,empno ", string.Join("','", deptNos.ToArray()), string.Join("','", empNos.ToArray()));

            dataTable = jps.ExecuteDataTable(sql);
        }

        return dataTable;
    }

    public DataTable GetProgramManager(string CoCode)
    {
        var dataTable = new DataTable();
        var sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM031_R2 
                                  WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                          OR (StartDate IS NULL AND GETDATE() < EndDate)
		                          OR (EndDate IS NULL AND GETDATE() > StartDate)
		                          OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                              AND Status = 'Y' AND CoCode = @CoCode");
        var sqlParams = new { CoCode = CoCode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        using (var jps = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            dataTable = ee.ExecuteDataTable(sql, sqlParams);

            if (dataTable == null || dataTable.Rows.Count == 0)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM031_R2 
                                      WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                              OR (StartDate IS NULL AND GETDATE() < EndDate)
		                              OR (EndDate IS NULL AND GETDATE() > StartDate)
		                              OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                                  AND Status = 'Y' AND CoCode = '*'");
                dataTable = ee.ExecuteDataTable(sql);
            }

            var deptNos = new List<string>();
            var empNos = new List<string>();

            foreach (DataRow dataRow in dataTable.Rows)
            {
                var deptNo = dataRow["ReceivedDeptno"].ToString();
                var empNo = dataRow["ReceivedEmpno"].ToString();

                if (!string.IsNullOrEmpty(deptNo))
                {
                    deptNos.Add(deptNo);
                }

                if (!string.IsNullOrEmpty(empNo))
                {
                    empNos.Add(empNo);
                }
            }

            sql = string.Format(@"
                    select empno,empnamec,deptno 
                    from dcd003$master 
                    where cocode='A' AND quitdate IS NULL 
                        AND ((deptno IN ('{0}') AND estatus IN ('1', '2')) 
                            OR (empno IN ('{1}')))  
                    order by deptno,empno ", string.Join("','", deptNos.ToArray()), string.Join("','", empNos.ToArray()));

            dataTable = jps.ExecuteDataTable(sql);
        }

        return dataTable;
    }
    #endregion
}