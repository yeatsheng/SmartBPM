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
    /// 取得A-階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form179Data formData)
    {
        BPMService bpmService = new BPMService();
        string DeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, formData.FRM179.HandleEmpNo);

        var bpChainId = "supers-4";//supers-4 簽到副總經理層級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        if (Users != null && formData.FRM179.CaseManager != null && Users.Last().Contains(formData.FRM179.CaseManager))
        {
            Users.Remove(formData.FRM179.CaseManager);
        }

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得E-權責單位階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form179Data formData)
    {
        BPMService bpmService = new BPMService();
        string DeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, formData.FRM179.HandleEmpNo);

        var bpChainId = "supers-4";//supers-4 簽到副總經理層級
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
    /// 取得進案負責人工號SQL語法
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetCaseManagerData(Form179Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CaseSource = formData.FRM179.CaseSource
            };
            var sql = string.Format(@"
                SELECT CaseManager FROM FRM179_R4 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) 
		                 AND CaseSource = @CaseSource
                                    ");
            var result = ee.Query<string>(sql, sqlParams).FirstOrDefault();

            if (string.IsNullOrEmpty(result)) return string.Empty;
            return result;
        }
    }
    /// <summary>
    /// 取得申訴通知收件人的SQL  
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
    /// 取得進案來源的SQL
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
                SELECT CaseSource, CaseSourceName, CaseManager, CaseManagerName, TitleKey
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
    /// 取得購買通路的SQL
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
    /// 取得權責單位主管SQL語法   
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

    /// <summary>
    /// 取得全集團同仁(不包含集董及工號Z開頭)SQL語法 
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
    /// 更新Mail寄送狀態SQL語法
    /// </summary>
    /// <returns></returns>
    public bool UpdateMailStatus(Form179Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {

                var sqlParams = new
                {
                    TaskID = formData.APP_EFORM_COMMON.TaskID
                };
                var sql = string.Format(@"
                    update [TOPCO_BPM].[dbo].[FRM179]
                    set [HasApplySend]='Y'
                    where TaskID=@TaskID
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