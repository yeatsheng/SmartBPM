using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM029Service 的摘要描述
/// </summary>
public class FRM029Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "029";

    public FRM029Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form029Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }

    /// <summary>
    /// 取得階層主管所有簽核人員
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>    
    public string GetAllUsersInStationA(Form029Data formData)
    {
        var bpChainId = GetFRM029R1_BPChainID(formData);
        if (formData.FRM029.SystemId.Equals("700") || formData.FRM029.SystemId.Equals("701"))
        {
            if (!IsAccountingDept(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.FRM029.SystemId.Equals("007"))    //資訊安全策略
        {
            bpChainId = GetFRM029R2_BPChainID(formData);

            //機密檔案複製申請
            if (formData.FRM029.ApplyType.Equals("3")
                && IsStaff(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo))
            {
                bpChainId = "supers-1";
            }
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        var directLeader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-6", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

        //直屬主管非集董但簽核歷程有集董，則移除集董
        if (!directLeader.Contains(groupChairman) && nextUsers.Contains(groupChairman))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }

        return nextUsers;
    }

    /// <summary>
    /// 取得MIS主管簽核角色
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <returns>下一簽核人</returns>
    public string GetMisAdminBpRoleId(Form029Data formData)
    {
        if (formData.FRM029.SystemId.Equals("007"))
        {
            //公司機密檔案複製申請
            if (formData.FRM029.ApplyType.Equals("3"))
            {
                var contentValue = JsonConvert.DeserializeObject<List<ApplyTypeValue>>(formData.FRM029.ContentValue);
                ApplyTypeValue byMedia = contentValue.FirstOrDefault(x => x.KeyName == "ByMedia");

                if (byMedia != null && byMedia.Value.Equals("5"))
                {
                    return "PRJ_MIS";
                }
            }

            return GetFRM029R2_BPRoleID(formData);
        }
        else
        {
            return GetFRM029R1_BPRoleID(formData);
        }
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
                        ORDER BY B.Count DESC, FRM029_R1.OrderNo ASC", coCode);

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
                        ORDER BY B.Count DESC, FRM029_R1.OrderNo ASC";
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
    public DataTable GetUsagerData()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"
                        select distinct empno,empnamec,empnamee from 
                        (
                            select distinct c.*, row_number() over(partition by c.empno order by c.cocode asc) n 
                            from(
                                select distinct a.cocode,a.empno,a.empnamec,a.empnamee
                                from jps.dcd003$master a
                                inner join jps.dcd001$master b on a.cocode=b.cocode
                                where a.cocode not in ('C') and b.eip_active='Y' 
                                      and a.quitdate is null 
                                      and instr(a.EMPNO, '$') = 0 and instr(a.EMPNO, '!') = 0 and instr(a.EMPNO, '*') = 0 
                                      and instr(a.EMPNO, '#') = 0 and instr(a.EMPNO, '?') = 0 and instr(a.EMPNO, '@') = 0
                            ) c
                        ) d
                        where d.n = 1
                        order by empno";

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
            var sql = string.Format(@"select distinct ID, Sys_Name, (Convert(varchar, ID) + '_' + Convert(varchar, isnull(SystemId, 'N'))) as Id_Value 
                                        from Sys_Info where Active = 1 and DeptNo='{0}'", deptNo);

            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得接案人資料
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <returns>接案人資料</returns>
    public DataTable GetReceivers(string coCode)
    {
        var dataTable = new DataTable();
        string sql = string.Format(@"
            SELECT ReceivedDeptno,ReceivedEmpno 
            from FRM029_R4 c 
            where ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) 
                    OR (EndDate IS NULL AND GETDATE() > StartDate) 
                    OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                AND Status = 'Y' AND CoCode = '{0}'", coCode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        using (var jps = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            dataTable = ee.ExecuteDataTable(sql);

            if (dataTable == null || dataTable.Rows.Count == 0)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = @"
                    SELECT ReceivedDeptno,ReceivedEmpno 
                    from FRM029_R4 c 
                    where ((StartDate IS NULL AND EndDate IS NULL) 
                            OR (StartDate IS NULL AND GETDATE() < EndDate) 
                            OR (EndDate IS NULL AND GETDATE() > StartDate) 
                            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                        AND Status = 'Y' AND CoCode = '*'";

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

            sql= string.Format(@"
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

    /// <summary>
    /// 是否為財會部門
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <param name="deptNo">部門代碼</param>
    /// <param name="empNo">工號</param>
    /// <returns>true：是；false：否</returns>
    public bool IsAccountingDept(string coCode, string deptNo, string empNo)
    {
        bool isAccountingDept = false;
        var sql = @"
                    SELECT * FROM FRM029_R3 
                    WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                      OR (StartDate IS NULL AND GETDATE() < EndDate)
		                      OR (EndDate IS NULL AND GETDATE() > StartDate)
		                      OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                      AND CoCode = @CoCode AND (AccountingDeptno = @DeptNo OR AccountingEmpno = @EmpNo)";
        object sqlParams = new
        {
            CoCode = coCode,
            DeptNo = deptNo,
            EmpNo = empNo
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            if (ee.ExecuteDataTable(sql, sqlParams).Rows.Count.Equals(0))
            {
                sqlParams = new
                {
                    CoCode = "*",
                    DeptNo = deptNo,
                    EmpNo = empNo
                };

                isAccountingDept = ee.ExecuteDataTable(sql, sqlParams).Rows.Count > 0;
            }
            else
            {
                isAccountingDept = true;
            }
        }

        return isAccountingDept;
    }

    /// <summary>
    /// 取得一般系統名稱的簽核層級
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <returns>簽核層級</returns>
    private string GetFRM029R1_BPChainID(Form029Data formData)
    {
        object result = null;
        string sql = string.Format(@"
            SELECT BPChainID FROM FRM029_R1 
            WHERE Status = 'Y' AND CoCode='{0}' AND SystemId = '{1}' 
            ORDER BY OrderNo ASC", formData.APP_EFORM_COMMON.Cocode, formData.FRM029.SystemId);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.ExecuteScalar(sql);

            if (result == null)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"
                    SELECT BPChainID FROM FRM029_R1 
                    WHERE Status = 'Y' AND CoCode='*' AND SystemId = '{0}' 
                    ORDER BY OrderNo ASC", formData.FRM029.SystemId);
                result = ee.ExecuteScalar(sql);
            }
        }

        return result != null ? result.ToString() : string.Empty;
    }

    /// <summary>
    /// 取得資訊安全策略申請類別的簽核層級
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <returns>簽核層級</returns>
    private string GetFRM029R2_BPChainID(Form029Data formData)
    {
        object result = null;
        string sql = string.Format(@"
            SELECT BPChainID FROM FRM029_R2 
            WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) 
                    OR (EndDate IS NULL AND GETDATE() > StartDate) 
                    OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                   AND  Status = 'Y' AND CoCode='{0}' AND ApplyType = '{1}' ORDER BY OrderNo ASC", formData.APP_EFORM_COMMON.Cocode, formData.FRM029.ApplyType);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.ExecuteScalar(sql);

            if (result == null)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"
                    SELECT BPChainID FROM FRM029_R2 
                    WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) 
                            OR (EndDate IS NULL AND GETDATE() > StartDate) 
                            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                           AND  Status = 'Y' AND CoCode='*' AND ApplyType = '{0}' ORDER BY OrderNo ASC", formData.FRM029.ApplyType);
                result = ee.ExecuteScalar(sql);
            }
        }

        return result != null ? result.ToString() : string.Empty;
    }

    /// <summary>
    /// 取得一般系統名稱的MIS主管簽核角色
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <returns>MIS主管簽核角色</returns>
    private string GetFRM029R1_BPRoleID(Form029Data formData)
    {
        object result = null;
        string sql = string.Format(@"
            SELECT BPRoleID FROM FRM029_R1
            WHERE cocode = '{0}' AND systemid = '{1}'", formData.APP_EFORM_COMMON.Cocode, formData.FRM029.SystemId);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.ExecuteScalar(sql);

            if (result == null)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"
                    SELECT BPRoleID FROM FRM029_R1
                    WHERE cocode = '*' AND systemid = '{0}'", formData.FRM029.SystemId);
                result = ee.ExecuteScalar(sql);
            }
        }

        return result != null ? result.ToString() : string.Empty;
    }

    /// <summary>
    /// 取得資訊安全策略申請類別的MIS主管簽核角色
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <returns>MIS主管簽核角色</returns>
    private string GetFRM029R2_BPRoleID(Form029Data formData)
    {
        object result = null;
        string sql = string.Format(@"
            SELECT BPRoleID FROM FRM029_R2 
            WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) 
                    OR (EndDate IS NULL AND GETDATE() > StartDate) 
                    OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                   AND  Status = 'Y' AND CoCode='{0}' AND ApplyType = '{1}' 
            ORDER BY OrderNo ASC", formData.APP_EFORM_COMMON.Cocode, formData.FRM029.ApplyType);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.ExecuteScalar(sql);

            if (result == null)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"
                    SELECT BPRoleID FROM FRM029_R2 
                    WHERE ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) 
                            OR (EndDate IS NULL AND GETDATE() > StartDate) 
                            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                           AND  Status = 'Y' AND CoCode='*' AND ApplyType = '{0}' 
                    ORDER BY OrderNo ASC", formData.FRM029.ApplyType);
                result = ee.ExecuteScalar(sql);
            }
        }

        return result != null ? result.ToString() : string.Empty;
    }

    /// <summary>
    /// 是否為幕僚
    /// </summary>
    /// <param name="coCode">公司別</param>
    /// <param name="empNo">工號</param>
    /// <returns>true：是；false：否</returns>
    private bool IsStaff(string coCode, string empNo)
    {
        bool isStaff = false;

        if (!string.IsNullOrEmpty(coCode) && !string.IsNullOrEmpty(empNo)) {
            var sql = @"
                        select sbu from dcd002$master a
                        inner join dcd003$master b on a.cocode = b.cocode and a.deptno = b.deptno
                        where a.cocode = :CoCode and b.empno = :EmpNo";
            object sqlParams = new
            {
                COCODE = coCode,
                EmpNo = empNo
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                string sbu = ee.ExecuteScalar<string>(sql, sqlParams);

                if(sbu.Equals("2")) { isStaff = true; }
            }
        }

        return isStaff;
    }
}

public class ApplyTypeValue
{
    public int Row_Idx { get; set; }
    public int Cell_Idx { get; set; }
    public int Idx { get; set; }
    public string TagName { get; set; }
    public string Required { get; set; }
    public string KeyName { get; set; }
    public string Value { get; set; }
    public string HeaderName { get; set; }
    public string EditStation { get; set; }
    public string InvisibleStation { get; set; }

}