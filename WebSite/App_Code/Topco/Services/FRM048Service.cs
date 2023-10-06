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
      
        DataTable D2 = new DataTable();
        var nextUsers = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {

            string sql = string.Format("select Supervisor from FRM048_D2 where FormInstID = '{0}' and Doc_seq!='001' order by cast(Doc_seq as integer) asc", formData.APP_EFORM_COMMON.FormInstID);
            D2 = ee.ExecuteDataTable(sql);
        }
        for(int i = 0; i < D2.Rows.Count; i++)
        {
            if(i != D2.Rows.Count-1)
            {
                nextUsers += D2.Rows[i]["SUPERVISOR"].ToString()+";";
            }
            else
            {
                nextUsers+= D2.Rows[i]["SUPERVISOR"].ToString();
            }
           
        }
        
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
               //dmb005
                sql = string.Format("UPDATE dmb005 SET V_START_DATE=sysdate, V_STATUS='{1}',V_LAST_UPDATED='{2}',V_LAST_UPDATEDTIME=sysdate,SIGNSELF='{3}',LAST_SIGN='{3}',XUSER='{4}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), "N",formData.APP_EFORM_COMMON.ApplyEmpName, formData.APP_EFORM_COMMON.ApplyEmpNo+"-"+ D2.Rows[0]["Obj_score"].ToString(), formData.APP_EFORM_COMMON.ApplyEmpNo);
                other.Execute(sql);
                //dhr621
                sql = string.Format("UPDATE dhr621 SET TOTAL_SCORE='{1}',SERINO='{2}',XUSER='{3}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[0]["Obj_score"].ToString(), formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo);
                other.Execute(sql);
                //dhr622
                for (int i = 0; i < D1.Rows.Count; i++)
                {
                    sql = string.Format("UPDATE dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',SERINO='{4}',XUSER='{5}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='{1}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo);
                    other.Execute(sql);
                }
                //dhr623/dhr624
                for (int i = 3; i <= 4; i++)
                {
                    sql = string.Format("UPDATE dhr62{3} SET SERINO='{1}',XUSER='{2}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo,i.ToString());
                    other.Execute(sql);
                }
                //dhr625
                sql = string.Format("UPDATE dhr625 SET OBJ_SCORE='{1}', OBJ_CLASS='{2}',OBJ_COMMENT='{3}',SERINO='{4}',XUSER='{5}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='001'",
                       FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[0]["Obj_score"].ToString(), D2.Rows[0]["Obj_class"].ToString(), D2.Rows[0]["Obj_Comment"].ToString(), formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo);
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
        int Doc_seqIdx = 0;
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
                    if (D2.Rows[i]["Supervisor"].ToString().Contains(FRM048Main.Rows[0]["XUserB"].ToString()))
                    {
                        Doc_seqIdx = i;
              
                        break;
                    }
                }
                if (Doc_seqIdx == D2.Rows.Count - 1)
                {//歸檔
                    ee.BeginTransaction();
                    Status = "P";
                    sql = string.Format("UPDATE [TOPCO].[dbo].[EVALUATION_FORMID_MAPPING] SET Status='{1}' where ProcInstID = '{0}'",formData.APP_EFORM_COMMON.TaskID, Status);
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
                //dmb005
                if (Doc_seqIdx == D2.Rows.Count - 1)
                {//歸檔
                    sql = string.Format("UPDATE dmb005 SET V_END_DATE=sysdate, V_STATUS='{1}',V_LAST_UPDATED='{2}',V_LAST_UPDATEDTIME=sysdate,LAST_SIGN='{3}',SIGNUSER{4}='{3}',V_MEMO{5}='{6}',XUSER='{7}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), Status, D2.Rows[D2.Rows.Count - 1]["Super_name"].ToString(), D2.Rows[D2.Rows.Count - 1]["Supervisor"].ToString() + "-" + D2.Rows[D2.Rows.Count - 1]["Obj_score"].ToString(), (D2.Rows.Count - 1).ToString("00"), (D2.Rows.Count - 1).ToString(), D2.Rows[D2.Rows.Count-1]["Obj_Comment"].ToString(), D2.Rows[D2.Rows.Count - 1]["Supervisor"].ToString());
                }
                else
                {
                    sql = string.Format("UPDATE dmb005 SET V_START_DATE=sysdate, V_STATUS='{1}',V_LAST_UPDATED='{2}',V_LAST_UPDATEDTIME=sysdate,LAST_SIGN='{3}',SIGNUSER{4}='{3}',V_MEMO{5}='{6}',XUSER='{7}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                   FRM048Main.Rows[0]["Obj_no"].ToString(), Status, D2.Rows[Doc_seqIdx]["Super_name"].ToString(), D2.Rows[Doc_seqIdx]["Supervisor"].ToString() + "-" + D2.Rows[Doc_seqIdx]["Obj_score"].ToString(), (Doc_seqIdx).ToString("00"), (Doc_seqIdx).ToString(), D2.Rows[Doc_seqIdx]["Obj_Comment"].ToString(), D2.Rows[Doc_seqIdx]["Supervisor"].ToString());
                }
                other.Execute(sql);

                //dhr621
                if (Doc_seqIdx == D2.Rows.Count - 1)
                {//歸檔
                    sql = string.Format("UPDATE dhr621 SET TOTAL_SCORE='{1}',SERINO='{2}',STATUS='P' ,XUSER='{3}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                    FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[D2.Rows.Count - 1]["Obj_score"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString());
                }
                else
                {
                    sql = string.Format("UPDATE dhr621 SET TOTAL_SCORE='{1}',SERINO='{2}',XUSER='{3}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                   FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[Doc_seqIdx]["Obj_score"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString());
                }
                other.Execute(sql);

                //dhr622
                for (int i = 0; i < D1.Rows.Count; i++)
                {
                    if (Doc_seqIdx == D2.Rows.Count - 1)
                    {//歸檔
                        sql = string.Format("UPDATE dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',MANAGER_SCORE='{4}',MANAGER_MEMO='{5}',STATUS='{6}',XUSER='{7}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='{1}'",
                     FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), D1.Rows[i]["manager_score"].ToString(), D1.Rows[i]["manager_memo"].ToString(), Status, D2.Rows[D2.Rows.Count - 1]["Supervisor"].ToString());
                    }
                    else
                    {
                        sql = string.Format("UPDATE dhr622 SET SELF_SCORE='{2}', SELF_MEMO='{3}',MANAGER_SCORE='{4}',MANAGER_MEMO='{5}',SERINO='{6}',XUSER='{7}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='{1}'",
                      FRM048Main.Rows[0]["Obj_no"].ToString(), D1.Rows[i]["Doc_seq"].ToString(), D1.Rows[i]["self_score"].ToString(), D1.Rows[i]["self_memo"].ToString(), D1.Rows[i]["manager_score"].ToString(), D1.Rows[i]["manager_memo"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString());
                    }
                       
                    other.Execute(sql);
                }
                
                //dhr623/dhr624
                for (int i = 3; i <= 4; i++)
                {
                    if (Doc_seqIdx == D2.Rows.Count - 1)
                    {//歸檔
                        sql = string.Format("UPDATE dhr62{3} SET SERINO='{1}',STATUS='P',XUSER='{2}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString(), i.ToString());
                    }
                    else
                    {
                        sql = string.Format("UPDATE dhr62{3} SET SERINO='{1}',XUSER='{2}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}'",
                       FRM048Main.Rows[0]["Obj_no"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString(), i.ToString());
                    }
                    other.Execute(sql);
                }
                //dhr625
                for (int i = 0; i < D2.Rows.Count; i++)
                {
                    if (Doc_seqIdx == D2.Rows.Count - 1)
                    {//歸檔
                        sql = string.Format("UPDATE dhr625 SET OBJ_SCORE='{2}', OBJ_CLASS='{3}',OBJ_COMMENT='{4}',SERINO='{5}',STATUS='P',XUSER='{6}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='{1}'",
                       FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[D2.Rows.Count - 1]["Doc_seq"].ToString(), D2.Rows[D2.Rows.Count - 1]["Obj_score"].ToString(), D2.Rows[D2.Rows.Count - 1]["Obj_class"].ToString(), D2.Rows[D2.Rows.Count - 1]["Obj_Comment"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[D2.Rows.Count - 1]["Supervisor"].ToString());
                        other.Execute(sql);
                        break;
                    }
                    else if(Doc_seqIdx==i)
                    {
                        sql = string.Format("UPDATE dhr625 SET OBJ_SCORE='{2}', OBJ_CLASS='{3}',OBJ_COMMENT='{4}',SERINO='{5}',XUSER='{6}',XDATE=to_char(sysdate,'YYYYMMDD'),XTIME=to_char(sysdate,'HH24:MI:SS') where obj_no = '{0}' and doc_seq='{1}'",
                        FRM048Main.Rows[0]["Obj_no"].ToString(), D2.Rows[i]["Doc_seq"].ToString(), D2.Rows[i]["Obj_score"].ToString(), D2.Rows[i]["Obj_class"].ToString(), D2.Rows[i]["Obj_Comment"].ToString(), formData.APP_EFORM_COMMON.FormInstID, D2.Rows[Doc_seqIdx]["Supervisor"].ToString());
                        other.Execute(sql);
                        break;
                    }
                   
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