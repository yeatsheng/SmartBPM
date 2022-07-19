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
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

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
        var deptNoT = new List<string>() { "S3000", "S3020" };
        var deptNoOther = new List<string>() { "00180", "00220", "00221", "00222", "Z0001" };
        if (formData.FRM029.SystemId.Equals("700") || formData.FRM029.SystemId.Equals("701"))
        {
            if ((formData.APP_EFORM_COMMON.Cocode.Equals("T") && deptNoT.Contains(formData.APP_EFORM_COMMON.ApplyDeptNO))
                || (!formData.APP_EFORM_COMMON.Cocode.Equals("T") && deptNoOther.Contains(formData.APP_EFORM_COMMON.ApplyDeptNO)))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.FRM029.SystemId.Equals("007"))
        {
            bpChainId = GetFRM029R2_BPChainID(formData);
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo);


        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x)
            && nextUsers.Contains(groupChairman))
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
            return GetFRM029R2_BPRoleID(formData);
        }
        else
        {
            return GetFRM029R1_BPRoleID(formData);
        }
    }

    /// <summary>
    /// 取得表單申請送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="bpStation"></param>
    public string GetNextUserFromApply(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationH(formData, LoginUser.UserID, out station);

        #region A-階層主管
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region H-會簽人員
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得階層主管送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationA(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);

        #region J-人事承辦
        if (string.IsNullOrEmpty(nextUser) && formData.FRM029.MoreAccounts != null && formData.FRM029.MoreAccounts.Equals("YES"))
        {
            nextUser = GetNextUserInStationJ(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region K-MIS技術長
        if (string.IsNullOrEmpty(nextUser) && formData.FRM029.SystemId.Equals("008"))
        {
            nextUser = GetNextUserInStationK(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region B-MIS主管
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationB(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region A-階層主管
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得人事承辦送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationJ(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = string.Empty;

        #region K-MIS技術長
        if (formData.FRM029.SystemId.Equals("008"))
        {
            nextUser = GetNextUserInStationK(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region B-MIS主管
        nextUser = GetNextUserInStationB(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得MIS技術長送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationK(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationB(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);

        #region B-MIS主管
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得MIS主管送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationB(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationF(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);

        #region F-接案人
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得接案人送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationF(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationF(formData, LoginUser.UserID, out station);

        #region G-MIS主管覆核
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationB(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = "G";
            return nextUser;
        }
        #endregion

        #region F-接案人
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得MIS主管覆核送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    public string GetNextUserFromStationG(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = string.Empty;

        if (!string.IsNullOrEmpty(formData.FRM029.InstalSoftWare) && !formData.FRM029.InstalSoftWare.Equals("Needless"))
        {
            nextUser = GetNextUserInStationI(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
        }

        #region Finish-發起人
        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = "Finish";
            return formData.APP_EFORM_COMMON.ApplyEmpNo;
        }
        #endregion

        #region I-軟體安裝者
        bpStation = station;
        return nextUser;
        #endregion
    }

    /// <summary>
    /// 取得公告管理人送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationI(Form029Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        bpStation = "Finish";
        return formData.APP_EFORM_COMMON.ApplyEmpNo;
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
                        AND Status = 'Y'";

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
            ORDER BY OderNo ASC", formData.APP_EFORM_COMMON.Cocode, formData.FRM029.SystemId);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.ExecuteScalar(sql);

            if (result == null)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"
                    SELECT BPChainID FROM FRM029_R1 
                    WHERE Status = 'Y' AND CoCode='*' AND SystemId = '{0}' 
                    ORDER BY OderNo ASC", formData.FRM029.SystemId);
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
    /// 取得接案人詳細資訊列表資料
    /// </summary>
    /// <param name="receiverDetail">接案人詳細資訊</param>
    /// <returns>接案人詳細資訊列表資料</returns>
    private List<APP_EFORM_COSIGN> GetReceiverList(string receiverDetail)
    {
        var receiverList = new List<APP_EFORM_COSIGN>();

        string[] receiveEmpNoList = receiverDetail.Split(new char[] { ';' });
        List<string> receiveEmpNames = new List<string>();
        foreach (string receiveEmp in receiveEmpNoList)
        {
            string[] empInfo = receiveEmp.Split(new char[] { '_' });
            if (empInfo.Length == 2)
            {
                receiverList.Add(new APP_EFORM_COSIGN()
                {
                    CosignUser = empInfo[0],
                    CosignUserName = empInfo[1]
                });
            }
        }

        return receiverList;
    }


    /// <summary>
    /// 取得會簽人員下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationH(Form029Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = _procSrv.GetBPCoSignNextUser(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "H";
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationA(Form029Data formData, string currentUserId, out string bpStation)
    {
        var bpChainId = GetFRM029R1_BPChainID(formData);
        var deptNoT = new List<string>() { "S3000", "S3020" };
        var deptNoOther = new List<string>() {"00180", "00220", "00221", "00222", "Z0001" };
        if (formData.FRM029.SystemId.Equals("700") || formData.FRM029.SystemId.Equals("701"))
        {
            if ((formData.APP_EFORM_COMMON.Cocode.Equals("T") && deptNoT.Contains(formData.APP_EFORM_COMMON.ApplyDeptNO))
                || (!formData.APP_EFORM_COMMON.Cocode.Equals("T") && deptNoOther.Contains(formData.APP_EFORM_COMMON.ApplyDeptNO)))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.FRM029.SystemId.Equals("007"))
        {
            bpChainId = GetFRM029R2_BPChainID(formData);
        }

        if (string.IsNullOrEmpty(formData.APP_EFORM_COMMON.BPstation) || !formData.APP_EFORM_COMMON.BPstation.Equals("A"))
        {
            currentUserId = formData.APP_EFORM_COMMON.ApplyEmpNo;
        }
        var nextUser = _procSrv.GetFoodChainNextUser(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x)
            && nextUser.Equals(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman")))
        {
            nextUser = string.Empty;
        }

        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "A";
        return nextUser;
    }

    /// <summary>
    /// 取得人事承辦下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationJ(Form029Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "J";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist2");
    }

    /// <summary>
    /// 取得MIS技術長下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationK(Form029Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "K";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "MIS_Admin");
    }

    /// <summary>
    /// 取得MIS主管下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationB(Form029Data formData, string currentUserId, out string bpStation)
    {
        var bpRoleId = string.Empty;

        if (formData.FRM029.SystemId.Equals("007"))
        {
            bpRoleId = GetFRM029R2_BPRoleID(formData);
        }
        else
        {
            bpRoleId = GetFRM029R1_BPRoleID(formData);
        }

        bpStation = "B";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, bpRoleId);
    }

    /// <summary>
    /// 取得接案人下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationF(Form029Data formData, string currentUserId, out string bpStation)
    {
        var receiverList = GetReceiverList(formData.FRM029.ReceiveEmpDetail);
        var nextUser = _procSrv.GetBPCoSignNextUser(receiverList, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (string.IsNullOrEmpty(nextUser) || formData.FRM029.HasReceiver.Equals("N"))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "F";
        return nextUser;
    }

    /// <summary>
    /// 取得軟體安裝者下一位的簽核資訊
    /// </summary>
    /// <param name="formData">表單資料</param>
    /// <param name="LoginUser">簽核人資料</param>
    /// <param name="bpStation">關卡代碼</param>
    /// <returns>下一簽核人</returns>
    private string GetNextUserInStationI(Form029Data formData, string currentUserId, out string bpStation)
    {
        var bpRoleId = string.Empty;
        if (!string.IsNullOrEmpty(formData.FRM029.InstalSoftWare) && formData.FRM029.InstalSoftWare.Contains("Taipei"))
        {
            bpRoleId = "Computer_Admin";
        }
        else
        {
            bpRoleId = "Computer";
        }

        bpStation = "I";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, bpRoleId);
    }
}