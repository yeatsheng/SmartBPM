using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
/// <summary>
/// FRM179Service 的摘要描述
/// </summary>TPDBConnString
public class FRM179Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "179";
    private const string FORM_Name = "FRM179";
    public FRM179Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form179Data formData)
    {

        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得G-權責單位階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(Form179Data formData)
    {
        BPMService bpmService = new BPMService();
        string DeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, formData.FRM179.HandleEmpNo);

        var bpChainId = "supers-1";//supers-1 簽到執行長層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, DeptNo, formData.FRM179.HandleEmpNo).Split(';').ToList();

        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.FRM179.HandleEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        //所有簽核人員含有集董(GroupChairman) 且 權責單位人員直屬主管不是集董，則移除集董簽核
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman))
        {
            Users.Remove(groupChairman);
        }
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    #region UI Data 

    /// <summary>
    /// 判斷是否為客服人員SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyEmpNo"></param>
    /// <returns></returns>
    public DataTable GetAYCSstaffData(string cocode, string applyEmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                ApplyEmpNo = applyEmpNo
            };
            var sql = string.Format(@"
                select * from APP_BPROLE
                where BPRoleID = 'AYCSstaff' and CoCode = @CoCode and MemberEmpNo = @ApplyEmpNo
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得申訴通知收件人的SQL ok
    /// </summary>
    /// <param name="complainGrade"></param>
    /// <returns></returns>
    public string GetComplainEmailData(Form179Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                ComplainGrade = formData.FRM179.ComplainGrade
            };
            var sql = string.Format(@"
                SELECT DISTINCT EmpNo FROM FRM179_R3 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
		                 AND ComplainGrade = @ComplainGrade
                                    ");
            var result = ee.Query<FRM179_R3>(sql, sqlParams);

            var nextUsers = string.Join(";", result.Select(x => x.EmpNo).ToArray());
            if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
            return nextUsers;
        }
    }

    /// <summary>
    /// 取得收件人手機號碼的SQL 2024
    /// </summary>
    /// <param name="MailReceiver"></param>
    /// <returns></returns>
    public string GetMobileReceiverData(string MailReceiver)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            MailReceiver = MailReceiver.Replace(";", "','");
            var sqlParams = new
            {
            };
            var sql = string.Format(@"
                select distinct empno,mobileno
                from dcd003$master
                where empno in ('@MailReceiver') 
		                and quitdate is null and estatus <>'3' 
		                and rtrim(mobileno) is not null
                                    ");
            sql = sql.Replace("@MailReceiver", MailReceiver);
            DataTable dtMobile = ee.ExecuteDataTable(sql, null);
            List<string> list = new List<string>();
            foreach (DataRow row in dtMobile.Rows)
            {
                if (Regex.IsMatch(row["MOBILENO"].ToString(), @"^[0]{1}\d{9}$"))
                {
                    list.Add(row["MOBILENO"].ToString());
                }
            }
            string result = string.Join(";", list);
            if (string.IsNullOrEmpty(result)) return string.Empty;
            return result;
        }

    }

    /// <summary>
    /// 取得申訴通知收件人的SQL 2024 test
    /// </summary>
    /// <param name="complainGrade"></param>
    /// <returns></returns>
    public DataTable insertSMSData(string complainGrade)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sqlParams = new
            {
                ComplainGrade = complainGrade
            };
            var sql = string.Format(@"
                insert into sms_sendair (sno, smsg, cocode, deptno, xuser, xdate, xtime, btime, xtype, xprg, xmsg)
                values ('{手機號碼}', '{簡訊內容}', '{CoCode}', '{ApplyDeptNO}', '{ApplyEmpNo}', '{系統日，格式為yyyyMMdd}', '{系統時間，格式為HHmmss}', GETDATE(), 'eForm', 'eForm179', 'eForm179 Message')
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }



    /// <summary>
    /// 取得進案來源的SQL 2024 ok
    /// </summary>
    /// <returns></returns>
    public DataTable GetCaseSourceData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
            };
            var sql = string.Format(@"
                SELECT CaseSource, CaseSourceName, TitleKey
                FROM FRM179_R4
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                    OR (StartDate IS NULL AND GETDATE() < EndDate)
		                    OR (EndDate IS NULL AND GETDATE() > StartDate)
		                    OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
                ORDER BY OrderNo

                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得購買通路的SQL 2024 ok
    /// </summary>
    /// <returns></returns>
    public DataTable GetChannelData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
            };
            var sql = string.Format(@"
                SELECT Channel, ChannelName, TitleKey
                FROM FRM179_R5
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
                ORDER BY OrderNo
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得分類明細SQL語法
    /// </summary>
    /// <returns></returns>
    public DataTable GetComplainTypeData(string QuestionType)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                QuestionType = QuestionType
            };
            var sql = string.Format(@"
                SELECT ComplainType, ComplainTypeName, TitleKey
                FROM FRM179_R2
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
		                AND QuestionType = @QuestionType 
                ORDER BY OrderNo

                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得權責單位主管SQL語法 2024 test
    /// </summary>
    /// <returns></returns>
    public DataTable GetHandleEmpNoData(string CoCode, string QuestionType, string ComplainType)
    {
        DataTable dtResult = new DataTable();
        DataTable dtFRM179_R2_D1Result = new DataTable();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                QuestionType = QuestionType,
                ComplainType = ComplainType
            };

            var sql = string.Format(@"
                SELECT DISTINCT EmpNo
                FROM FRM179_R2_D1 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
                                    ");
            //1.若“問題分類”已選取，條件式加入“ and questiontype = '{問題分類}'”
            if (!string.IsNullOrEmpty(QuestionType)) sql += " and questiontype =@QuestionType";
            //2.若“分類明細”已選取，條件式加入“ and complaintype = '{分類明細}'”
            if (!string.IsNullOrEmpty(ComplainType)) sql += " and complaintype =@ComplainType";

            sql += " ORDER BY EmpNo";
            dtFRM179_R2_D1Result = ee.ExecuteDataTable(sql, sqlParams);
        }
        if (dtFRM179_R2_D1Result.Rows.Count > 0)
        {
            List<string> listEmpNo = new List<string>();
            foreach (DataRow row in dtFRM179_R2_D1Result.Rows)
            {
                listEmpNo.Add(row["EmpNo"].ToString());
            }
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sqlParams = new
                {
                    CoCode = CoCode
                };
                var sql = string.Format(@"
                select distinct empno, empnamec 
                from dcd003$master 
                where quitdate is null and cocode =:CoCode and empno in (@EmpNo)
                                    ");
                sql = sql.Replace("@EmpNo", "'" + string.Join("','", listEmpNo) + "'");
                dtResult = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dtResult;
    }

    ///// <summary>
    ///// 取得在職人員姓名SQL語法 2024 test
    ///// </summary>
    ///// <param name="MailReceiver"></param>
    ///// <returns></returns>
    //public DataTable GetEmpNoData(string cocode, string EmpNo)
    //{
    //    DataTable dtResult = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var sqlParams = new
    //        {
    //            CoCode = cocode
    //        };
    //        var sql = string.Format(@"
    //            select distinct empno, empnamec 
    //            from dcd003$master 
    //            where quitdate is null and cocode =:CoCode and empno in (@EmpNo)
    //                                ");
    //        sql.Replace("@EmpNo", EmpNo);
    //        dtResult = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dtResult;
    //}
    /// <summary>
    /// 取得全集團同仁(不包含集董及工號Z開頭)SQL語法 2024 test
    /// </summary>
    /// <param name="MailReceiver"></param>
    /// <returns></returns>
    public DataTable GetAllEmpNpData(string cocode, string EmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                EmpNo = EmpNo
            };
            var sql = string.Format(@"
                select a.empno, a.empnamec 
                from
                (
                  select distinct cocode, empno, empnamec 
                  from groupfoodchn
                  where quitdate is null and cocode =:CoCode and supervisor =:EmpNo
                  union
                  select distinct cocode, empno, empnamec
                  from dcd003$master
                  where quitdate is null and cocode =:CoCode and empno =:EmpNo
                ) a, dcd001$master b
                where a.cocode = b.cocode and b.eip_active = 'Y'
                order by a.empno
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    /// <summary>
    /// 更新退件FRM179的案件狀態
    /// </summary>
    /// <param name="complainGrade"></param>
    /// <returns></returns>
    public Boolean updateCaseStatusByReject(Form179Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var sqlParams = new
                {
                    TaskID = formData.FRM179.TaskID
                };
                var sql = string.Format(@" 
                  UPDATE [TOPCO_BPM].[dbo].[FRM179]
                  SET CaseStatus='2'
                  WHERE TaskID=@TaskID                                 
                ");
                ee.Query<string>(sql, sqlParams);
                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }
        }
    }
    #endregion

}