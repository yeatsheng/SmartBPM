using iTextSharp.text;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using YZSoft.ESB;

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
        var isMis = GetIsMIS(formData.APP_EFORM_COMMON.ApplyEmpNo);
        var deptno = isMis ? GetDeptNo(formData.APP_EFORM_COMMON.Cocode, misadmin) : formData.APP_EFORM_COMMON.ApplyDeptNO;
        var empno = isMis ? misadmin : formData.APP_EFORM_COMMON.ApplyEmpNo;
        
        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, deptno, empno);

        //直屬主管非集董但簽核歷程有集董，則移除集董
        //var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, empno);
        //if (!directLeader.Equals(groupChairman) && nextUsers.Contains(groupChairman))
        //{
        //    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        //}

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

        //直屬主管非集董但簽核歷程有集董，則移除集董
        //var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        //if (!directLeader.Equals(groupChairman) && nextUsers.Contains(groupChairman))
        //{
        //    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        //}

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
            var sql = string.Format(@"select a.ForwardBpRoleName as bprolename, b.MemberEmpNo as memberempno, a.ForwardBpRoleID as bproleid, a.TitleKey
                                        from TOPCO_BPM.dbo.FRM031_R5 a
                                        inner join TOPCO_SYS.dbo.APP_BPROLE b on b.CoCode = 'A' and b.BPRoleID = a.ForwardBpRoleID
                                        where a.TitleKey is not null AND ((a.StartDate IS NULL AND a.EndDate IS NULL)
		                                          OR (a.StartDate IS NULL AND GETDATE() < a.EndDate)
		                                          OR (a.EndDate IS NULL AND GETDATE() > a.StartDate)
		                                          OR (a.StartDate IS NOT NULL AND a.EndDate IS NOT NULL AND GETDATE() BETWEEN a.StartDate AND a.EndDate))
                                        order by a.SortNo");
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
    /// <summary>
    /// 取得程式管理人資料
    /// </summary>
    /// <param name="CoCode">公司別</param>
    /// <returns>程式管理人資料</returns>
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
    /// <summary>
    /// 取得新的日報工作計畫序號
    /// </summary>
    /// <returns>工作計畫序號資料</returns>
    public decimal GetPlanNo()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            var sql = string.Format(@"select seq_tjp_master.nextval as next from dual");
            var result = ee.ExecuteScalar(sql);
            return result != null ? Convert.ToDecimal(result) : 0;
        }
    }
    /// <summary>
    /// 取得接案人資訊
    /// </summary>
    /// <param name="empno">接案人工號</param>
    /// <returns>接案人資訊</returns>
    public IEnumerable<EmpnoData> GetReceiveEmpNoData(string empno)
    {        
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select cocode,deptno,empno,empnamec from dcd003$master where empno= :empno and cocode= 'A' 
		              and quitdate is null and estatus<> '3'");
            var sqlParams = new { empno = empno };
            var result = ee.Query<EmpnoData>(sql,sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 組成工作計畫XML
    /// </summary>
    /// <returns>工作計畫XML</returns>
    public string GetXMLPlan()
    {
        var result = "<xml version=\"1.0\" encoding=\"BIG5\">+EOL\r\n<sopc name=\"Chinese SOP\" pubdate= \"" + DateTime.Now.ToString() + "\" ><stage name=\"需求分析\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"需求規格訂定\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"程式編修興測試\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"整合測試\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"教育訓練\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"資料處理\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"上線\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"結案\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n</sopc>+EOL\r\n<sope title=\"English SOP\" pubdate= \" " + DateTime.Now.ToString() + "\" >+EOL \r\n</sope>+EOL\r\n</xml>+EOL\r\n";

        return result;
    }
    /// <summary>
    /// 插入工作計畫主資料表
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool InsertPlan(Form031Data formData, UserInfoModel loginUser)
    {
        var receiveempno = formData.FRM031.ReceiveEmpNo;
        if (receiveempno.Contains(";"))
        {
            string[] sArray = receiveempno.Split(';');
            receiveempno = sArray[0];
        }
        var planno = GetPlanNo();
        var workid = BizTjp.getSeq_WorkID();
        var receiveempnodata = GetReceiveEmpNoData(receiveempno).FirstOrDefault();
        var cocode = receiveempnodata.cocode;
        var deptno = receiveempnodata.deptno;
        var empno = receiveempnodata.empno;
        var empnamec = receiveempnodata.empnamec;
        var plan_date2 = DateTime.Now.AddDays(30).ToString("yyyyMMdd");
        if (!string.IsNullOrEmpty(formData.FRM031.FinishDate) && Convert.ToDateTime(formData.FRM031.FinishDate) > DateTime.Now.AddDays(30))
        {
            plan_date2 = Convert.ToDateTime(formData.FRM031.FinishDate).ToString("yyyyMMdd");
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_master 
                      (planno, cocode, deptno, empno, plan_desc_c, plan_date1, plan_date2, sopno, plan_sub, xuser, xdate, xtime, plan_subj_c, pps_cocode, pps_empno, pps_deptno, pps_date, pps_time, serino, pps_empnamec, plan_sub_1, plan_sub_2, NO, PLAN_HR,WORK_SDATE, WORK_EDATE,WORK_ID, PROGRESS, REAL_EDATE, PM_COCODE, pm_empno, PM_DEPTNO, PM_EMPNAMEC) 
                      values (:planno,:cocode,:deptno,:empno, :plan_desc_c, :plan_date1, :plan_date2, :sopno, :plan_sub, :xuser, :xdate, :xtime, :plan_subj_c, :pps_cocode, :pps_empno, :pps_deptno, :pps_date, :pps_time, :serino, :pps_empnamec, :plan_sub_1, :plan_sub_2, :NO, :PLAN_HR,:WORK_SDATE, :WORK_EDATE,:WORK_ID, :PROGRESS, :REAL_EDATE, :PM_COCODE, :pm_empno, :PM_DEPTNO, :PM_EMPNAMEC)");
            var sqlParams = new
            {
                planno = planno,
                cocode = cocode,
                deptno = deptno,
                empno = empno,
                plan_desc_c = formData.FRM031.RequireList,
                plan_date1 = DateTime.Now.ToString("yyyyMMdd"),
                plan_date2 = plan_date2,
                sopno = 50,
                plan_sub = GetXMLPlan(),
                xuser = "SYSTEM",
                xdate = DateTime.Now.ToString("yyyyMMdd"),
                xtime = DateTime.Now.ToString("HH:mm:ss"),
                plan_subj_c = formData.FRM031.Gist,
                pps_cocode = formData.APP_EFORM_COMMON.Cocode,
                pps_empno = formData.APP_EFORM_COMMON.ApplyEmpNo,
                pps_deptno = formData.APP_EFORM_COMMON.ApplyDeptNO,
                pps_date = "",
                pps_time = "",
                serino = formData.APP_EFORM_COMMON.FormInstID,
                pps_empnamec = formData.APP_EFORM_COMMON.ApplyEmpName,
                plan_sub_1 = "",
                plan_sub_2 = "",
                NO = 1,
                PLAN_HR = 0,
                WORK_SDATE = "",
                WORK_EDATE = "",
                WORK_ID = workid,
                PROGRESS = "0",
                REAL_EDATE = "",
                PM_COCODE = "A",
                pm_empno = empno,
                PM_DEPTNO = deptno,
                PM_EMPNAMEC = empnamec
            };
            ee.Execute(sql, sqlParams);
            ee.Commit();
        }
        InsertPlanParter(formData,loginUser,planno,workid);
        InsertPlanDetail(planno, workid);
        return true;
    }
    /// <summary>
    /// 插入工作夥伴資料表
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public bool InsertPlanParter(Form031Data formData, UserInfoModel loginUser, decimal planno,decimal workid)
    {
        var receiveempno = formData.FRM031.ReceiveEmpNo;
        string[] sArray = receiveempno.Split(';');
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_PARTNER (COCODE_G,PLANNO,PART_COCODE,PART_EMPNO,EMPNO,XUSER,XDATE,XTIME,WORK_ID,PROGRESS,REAL_EDATE) 
                      values (:COCODE_G,:PLANNO,:PART_COCODE,:PART_EMPNO,:EMPNO,:XUSER,:XDATE,:XTIME,:WORK_ID,:PROGRESS,:REAL_EDATE) ");
            foreach (var item in sArray)
            {
                ee.Execute(sql, new
                {
                    COCODE_G = GetReceiveEmpNoData(item).FirstOrDefault().cocode,
                    PLANNO = planno,
                    PART_COCODE = "A",
                    PART_EMPNO = GetReceiveEmpNoData(item).FirstOrDefault().empno,
                    EMPNO = loginUser.UserID,
                    XUSER = loginUser.UserName,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    WORK_ID = workid,
                    PROGRESS = "0",
                    REAL_EDATE = ""
                });
            }
            ee.Commit();
        }
        return true;
    }
    /// <summary>
    /// 取得工作項目資料
    /// </summary>
    /// <returns>工作項目資料</returns> 
    public IEnumerable<SopName> GetSopName()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            var sql = string.Format(@"select NAME from tpm_sop_detail where sopno = 50");
            var result = ee.Query<SopName>(sql);
            return result;
        }
    }
    /// <summary>
    /// 插入工作計畫明細資料表
    /// </summary>
    /// <returns></returns> 
    public bool InsertPlanDetail(decimal planno, decimal workid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_master_detail (PLANNO,SOPNO,SOP_CODE,WORK_ID) 
                      values (:PLANNO,:SOPNO,:SOP_CODE,:WORK_ID)");
            foreach (var d1 in GetSopName())
            {
                ee.Execute(sql, new
                {
                    PLANNO = planno,
                    SOPNO = 50,
                    SOP_CODE = d1.NAME,
                    WORK_ID= workid
                });
            }
            ee.Commit();
        }
        return true;
    }
    #endregion
}

public class EmpnoData
{
    public string cocode { get; set; }
    public string deptno { get; set; }
    public string empno { get; set; }
    public string empnamec { get; set; }
}
public class SopName
{
    public string NAME { get; set; }
}