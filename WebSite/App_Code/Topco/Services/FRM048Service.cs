using BPM;
using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRM048Service 的摘要描述
/// </summary>
public class FRM048Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "048";
    public FRM048Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form048Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string GetaStation(Form048Data formData,string empno)
    {

        DataTable D2 = new DataTable();
        int Doc_seq = 0;

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {

            string sql = string.Format("select * from FRM048_D2 where FormInstID = '{0}' order by cast(Doc_seq as integer) asc", formData.APP_EFORM_COMMON.FormInstID);
            D2 = ee.ExecuteDataTable(sql);

            for (int i = 0; i < D2.Rows.Count; i++)
            {
                if (D2.Rows[i]["Supervisor"].ToString() == empno)
                {
                    Doc_seq = i + 1;
                    break;
                }
            }

        }
        return Doc_seq.ToString();
    }
    static ConnStringEnum GetConnStringEnumByCocode(string cocode)
    {
        if (cocode == "T")
        {
            return ConnStringEnum.SHDBConnString;
        }
        else if (cocode == "Z")
        {
            return ConnStringEnum.SJDBConnString;
        }
        else
        {
            return ConnStringEnum.TPDBConnString;
        }
    }
    
    public DataTable GetSentMBOItems(string taskId, string face)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select row_number() over (order by Doc_seq asc) as Doc_seq, Face, Obj_des, KPI_no, KPI_des, obj_type, cal_type, s_weight, standa_a, standa_b, standa_c, plan_memo,auto_score,self_score,manager_score,self_memo,manager_memo,goal,actuality,achieve_rate from FRM048_D1 where TaskID = @taskId and Face = @face";
            var sqlParams = new
            {
                taskId = taskId,
                face = face
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetSentOtherItems(string Cocode, string face,string obj_no)
    {
        using (var other = _dbSrv.CreateExecutionEngine(GetConnStringEnumByCocode(Cocode)))
        {
            string sql = "";
            if(face=="C")
            {
                sql = string.Format("select * from dhr623 where obj_no = '{0}'", obj_no);
            }
            else if (face == "D")
            {
                sql = string.Format("select * from dhr624 where obj_no = '{0}'", obj_no);
            }
                   
            return other.ExecuteDataTable(sql);
        }
    }
    public DataTable GetSentTotalItems(string taskId,string level)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "";
            if (level=="1")
            {
                sql = "select Super_name from FRM048_D2 where TaskID = @taskId order by Doc_seq asc";
            }
            else
            {
                sql = "select N'間接主管複評' as Title,Doc_seq, Super_name from FRM048_D2 where TaskID = @taskId order by Doc_seq asc";
            }
            
            var sqlParams = new
            {
                taskId = taskId,
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string SetDataStationA(Form048Data formData)
    {
        DataTable FRM048Main = new DataTable();
        DataTable D1= new DataTable();
        DataTable D2= new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            string sql = string.Format("select * from FRM048 where FormInstID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
            FRM048Main = ee.ExecuteDataTable(sql);
            sql = string.Format("select * from FRM048_D1 where FormInstID = '{0}' order by Doc_seq asc", formData.APP_EFORM_COMMON.FormInstID);
            D1 =ee.ExecuteDataTable(sql);
            sql = string.Format("select * from FRM048_D2 where FormInstID = '{0}' order by cast(Doc_seq as integer) asc", formData.APP_EFORM_COMMON.FormInstID);
            D2 =ee.ExecuteDataTable(sql);

        }
        using (var other = _dbSrv.CreateExecutionEngine(GetConnStringEnumByCocode(formData.APP_EFORM_COMMON.Cocode)))
        {
            try
            {
                other.BeginTransaction();
                string sql = "";
                string TimeNow = DateTime.Now.ToString("yyyyMMdd HH:mm:ss");
                sql = string.Format("UPDATE from dmb005 SET V_START_DATE='{1}', V_STATUS='{2}',V_LAST_UPDATED='{3}',V_LAST_UPDATETIME='{4}',SIGNSELF='{5}',LAST_SIGN='{6}' where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), TimeNow, "N",formData.APP_EFORM_COMMON.ApplyEmpName, TimeNow, D2.Rows[0]["Obj_score"].ToString(), formData.APP_EFORM_COMMON.ApplyEmpNo+"-"+ D2.Rows[0]["Obj_score"].ToString());
                other.Execute(sql);

                for (int i = 0; i < D1.Rows.Count; i++)
                {
                    sql = string.Format("UPDATE from dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',SERINO='{4}' where obj_no = '{0}' and doc_seq='{1}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), formData.APP_EFORM_COMMON.FormInstID);
                    other.Execute(sql);
                }
                sql = string.Format("UPDATE from dhr625 SET OBJ_SCORE='{1}', OBJ_CLASS='{2}',OBJ_COMMENT='{3}',SERINO='{4}' where obj_no = '{0}' and doc_seq='001'",
                       FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[0]["Obj_score"].ToString(), D2.Rows[0]["Obj_class"].ToString(), D2.Rows[0]["Obj_Comment"].ToString(), formData.APP_EFORM_COMMON.FormInstID);
                other.Execute(sql);

                other.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                other.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }
    public string SetDataStationB(Form048Data formData)
    {
        DataTable FRM048Main = new DataTable();
        DataTable D1 = new DataTable();
        DataTable D2 = new DataTable();
        int Doc_seq = 0;
        string Status = "N";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                string sql = string.Format("select * from FRM048 where FormInstID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
                FRM048Main = ee.ExecuteDataTable(sql);
                sql = string.Format("select * from FRM048_D1 where FormInstID = '{0}' order by Doc_seq asc", formData.APP_EFORM_COMMON.FormInstID);
                D1 = ee.ExecuteDataTable(sql);
                sql = string.Format("select * from FRM048_D2 where FormInstID = '{0}' order by cast(Doc_seq as integer) asc", formData.APP_EFORM_COMMON.FormInstID);
                D2 = ee.ExecuteDataTable(sql);


                //check now B station
                for (int i = 0; i < D2.Rows.Count; i++)
                {
                    if (D2.Rows[i]["Obj_score"].ToString() == "")
                    {
                        Doc_seq = i ;
                    }
                }
                if (Doc_seq == 0)
                {//歸檔
                    ee.BeginTransaction();
                    Status = "P";
                    sql = string.Format("UPDATE from [TOPCO].[dbo].[EVALUATION_FORMID_MAPPING] SET Status='{1}' where ProcInstID = '{0}'",formData.FRM048.TaskID, Status);
                    ee.Execute(sql);
                    ee.Commit();
                }
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
        using (var other = _dbSrv.CreateExecutionEngine(GetConnStringEnumByCocode(formData.APP_EFORM_COMMON.Cocode)))
        {
            
            try
            {
                other.BeginTransaction();
                string sql = "";
                string TimeNow = DateTime.Now.ToString("yyyyMMdd HH:mm:ss");
       
                if (Doc_seq == 0)
                {//歸檔
                    sql = string.Format("UPDATE from dmb005 SET V_END_DATE='{1}', V_STATUS='{2}',V_LAST_UPDATED='{3}',V_LAST_UPDATETIME='{4}',LAST_SIGN='{5}',SIGNUSER{6}='{5}',V_MEMO{8}='{9}' where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), TimeNow, Status, D2.Rows[Doc_seq-1]["Super_name"].ToString(), TimeNow, D2.Rows[Doc_seq - 1]["Supervisor"].ToString() + "-" + D2.Rows[D2.Rows.Count - 1]["Obj_score"].ToString(), (D2.Rows.Count - 1).ToString("00"), (D2.Rows.Count - 1).ToString(), D2.Rows[D2.Rows.Count-1]["Obj_Comment"].ToString());
                }
                else
                {
                    sql = string.Format("UPDATE from dmb005 SET V_START_DATE='{1}', V_STATUS='{2}',V_LAST_UPDATED='{3}',V_LAST_UPDATETIME='{4}',SIGNSELF='{5},'LAST_SIGN='{6}',SIGNUSER{7}='{6}',V_MEMO{8}='{9}' where obj_no = '{0}'",
                   FRM048Main.Rows[0]["Obj_no"].ToString(), TimeNow, Status, D2.Rows[Doc_seq - 1]["Super_name"].ToString(), TimeNow, D2.Rows[Doc_seq-1]["Obj_score"].ToString(), D2.Rows[Doc_seq - 1]["Supervisor"].ToString() + "-" + D2.Rows[Doc_seq-1]["Obj_score"].ToString(), (Doc_seq - 1).ToString("00"), (Doc_seq - 1).ToString(), D2.Rows[Doc_seq - 1]["Obj_Comment"].ToString());
                }
                other.Execute(sql);

                for (int i = 0; i < D1.Rows.Count; i++)
                {
                    if (Doc_seq == 0)
                    {//歸檔
                        sql = string.Format("UPDATE from dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',MANAGER_SCORE='{4}',MANAGER_MEMO='{5}',STATUS='{6}' where obj_no = '{0}' and doc_seq='{1}'",
                     FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), D1.Rows[i]["manager_score"].ToString(), D1.Rows[i]["manager_memo"].ToString(), Status);
                    }
                    else
                    {
                        sql = string.Format("UPDATE from dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',MANAGER_SCORE='{4}',MANAGER_MEMO='{5}',,SERINO='{6}' where obj_no = '{0}' and doc_seq='{1}'",
                      FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), D1.Rows[i]["manager_score"].ToString(), D1.Rows[i]["manager_memo"].ToString(), formData.APP_EFORM_COMMON.FormInstID);
                    }
                       
                    other.Execute(sql);
                }
                for (int i = 0; i < D2.Rows.Count; i++)
                {
                    if (Doc_seq == 0)
                    {//歸檔
                        sql = string.Format("UPDATE from dhr625 SET OBJ_SCORE='{2}', OBJ_CLASS='{3}',OBJ_COMMENT='{4}',STATUS='{5}' where obj_no = '{0}' and doc_seq='{1}'",
                       FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[i]["Doc_seq"].ToString(), D2.Rows[i]["Obj_score"].ToString(), D2.Rows[i]["Obj_class"].ToString(), D2.Rows[i]["Obj_Comment"].ToString(), Status);
                    }
                    else
                    {
                        sql = string.Format("UPDATE from dhr625 SET OBJ_SCORE='{2}', OBJ_CLASS='{3}',OBJ_COMMENT='{4}',SERINO='{5}' where obj_no = '{0}' and doc_seq='{1}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[i]["Doc_seq"].ToString(), D2.Rows[i]["Obj_score"].ToString(), D2.Rows[i]["Obj_class"].ToString(), D2.Rows[i]["Obj_Comment"].ToString(), formData.APP_EFORM_COMMON.FormInstID);
                    }
                    other.Execute(sql);
                }

                other.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                other.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }
}