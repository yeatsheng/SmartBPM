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
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form048Data formData)
    {
        var nextUsers = string.Join(";", formData.FRM048_D2.OrderBy(o => o.Doc_seq).Where(w => w.Doc_seq != "001").Select(s => s.Supervisor));
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string GetaStation(Form048Data formData, string empno)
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
    public DataTable GetSentOtherItems(string Cocode, string face, string obj_no)
    {
        using (var other = _dbSrv.CreateExecutionEngine(GetConnStringEnumByCocode(Cocode)))
        {
            string sql = "";
            if (face == "C")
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
    public string UpdateEvaluationOracleDB(Form048Data formData, string loginUserId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(GetConnStringEnumByCocode(formData.APP_EFORM_COMMON.Cocode)))
        {
            try
            {
                ee.BeginTransaction();

                var score_column = "signself";
                var comment_column = "";
                var status = "N";

                var current_FRM048_R2 = formData.FRM048_D2.Where(w => w.Supervisor == loginUserId).Any() ? formData.FRM048_D2.Where(w => w.Supervisor == loginUserId).First() : null;

                if (current_FRM048_R2 != null)
                {
                    if (current_FRM048_R2.Doc_seq == "001")
                    {
                        score_column = "signself";
                    }
                    else
                    {
                        var number_seq = Convert.ToInt16(current_FRM048_R2.Doc_seq) - 1;
                        score_column = "signuser" + number_seq.ToString("00");
                        comment_column = "v_memo" + number_seq.ToString();
                    }
                    if (formData.FRM048_D2.IndexOf(current_FRM048_R2) == formData.FRM048_D2.Count() - 1)
                    {
                        status = "P";
                    }
                }
                else
                {
                    _logSrv.Log(LogLevel.Information, string.Format(""));
                    return "N";
                }

                //更新dmb005對應欄位 sign_self / sign_user01 / ... => 對應DHR625 V_MEMO1 / V_MEMO2 => 對應DHR625 LAST_SIGN
                var sqlStr = "UPDATE dmb005 SET V_END_DATE = sysdate, V_STATUS = :V_STATUS, V_LAST_UPDATED = :V_LAST_UPDATED, V_LAST_UPDATEDTIME = sysdate, LAST_SIGN = :LAST_SIGN, signself = :SCORE, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO";
                if (comment_column.Length > 0)
                {
                    sqlStr = "UPDATE dmb005 SET V_END_DATE = sysdate, V_STATUS = :V_STATUS, V_LAST_UPDATED = :V_LAST_UPDATED, V_LAST_UPDATEDTIME = sysdate, LAST_SIGN = :LAST_SIGN, " + score_column + " = :SCORE, " + comment_column + " = :MEMO, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO";
                }
                var sqlParaDMB005 = new
                {
                    V_STATUS = status,
                    V_LAST_UPDATED = current_FRM048_R2.Super_name,
                    LAST_SIGN = current_FRM048_R2.Supervisor + "-" + current_FRM048_R2.Obj_score,
                    SCORE = current_FRM048_R2.Supervisor + "-" + current_FRM048_R2.Obj_score,
                    MEMO = current_FRM048_R2.Obj_Comment,
                    XUSER = loginUserId,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    OBJ_NO = formData.FRM048.Obj_no
                };
                ee.Execute(sqlStr, sqlParaDMB005);

                //更新DHR621
                sqlStr = "UPDATE dhr621 SET TOTAL_SCORE = :TOTAL_SCORE, SERINO = :SERINO, STATUS = :STATUS, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO";
                var sqlParaDHR621 = new
                {
                    TOTAL_SCORE = current_FRM048_R2.Obj_score,
                    SERINO = formData.APP_EFORM_COMMON.FormInstID,
                    STATUS = status,
                    XUSER = loginUserId,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    OBJ_NO = formData.FRM048.Obj_no
                };
                ee.Execute(sqlStr, sqlParaDHR621);

                //更新DHR622
                foreach (var MBOItem in formData.FRM048_D1)
                {
                    sqlStr = "UPDATE dhr622 SET SELF_SCORE = :SELF_SCORE, SELF_MEMO = :SELF_MEMO, MANAGER_SCORE = :MANAGER_SCORE, MANAGER_MEMO = :MANAGER_MEMO, SERINO = :SERINO, STATUS = :STATUS, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO AND DOC_SEQ = :DOC_SEQ";
                    var sqlParaDHR622 = new
                    {
                        SELF_SCORE = MBOItem.self_score,
                        SELF_MEMO = MBOItem.self_memo,
                        MANAGER_SCORE = MBOItem.manager_score,
                        MANAGER_MEMO = MBOItem.manager_memo,
                        SERINO = formData.APP_EFORM_COMMON.FormInstID,
                        STATUS = status,
                        XUSER = loginUserId,
                        XDATE = DateTime.Now.ToString("yyyyMMdd"),
                        XTIME = DateTime.Now.ToString("HH:mm:ss"),
                        OBJ_NO = formData.FRM048.Obj_no,
                        DOC_SEQ = MBOItem.Doc_seq
                    };
                    ee.Execute(sqlStr, sqlParaDHR622);
                }
                //更新DHR623
                sqlStr = "UPDATE dhr623 SET SERINO = :SERINO, STATUS = :STATUS, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO";
                var sqlParaDHR623 = new
                {
                    SERINO = formData.APP_EFORM_COMMON.FormInstID,
                    STATUS = status,
                    XUSER = loginUserId,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    OBJ_NO = formData.FRM048.Obj_no
                };
                ee.Execute(sqlStr, sqlParaDHR623);

                //更新DHR624
                sqlStr = "UPDATE dhr624 SET SERINO = :SERINO, STATUS = :STATUS, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO";
                var sqlParaDHR624 = new
                {
                    SERINO = formData.APP_EFORM_COMMON.FormInstID,
                    STATUS = status,
                    XUSER = loginUserId,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    OBJ_NO = formData.FRM048.Obj_no
                };
                ee.Execute(sqlStr, sqlParaDHR624);

                //更新DHR625
                sqlStr = "UPDATE dhr625 SET OBJ_SCORE = :OBJ_SCORE, OBJ_COMMENT = :OBJ_COMMENT, SERINO = :SERINO, STATUS = :STATUS, XUSER = :XUSER, XDATE = :XDATE, XTIME = :XTIME WHERE OBJ_NO = :OBJ_NO AND DOC_SEQ = :DOC_SEQ";
                var sqlParaDHR625 = new
                {
                    OBJ_SCORE = current_FRM048_R2.Obj_score,
                    OBJ_COMMENT = current_FRM048_R2.Obj_Comment,
                    SERINO = formData.APP_EFORM_COMMON.FormInstID,
                    STATUS = status,
                    XUSER = loginUserId,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    OBJ_NO = formData.FRM048.Obj_no,
                    DOC_SEQ = current_FRM048_R2.Doc_seq
                };
                ee.Execute(sqlStr, sqlParaDHR625);

                ee.Commit();
                return "Y";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                return "N";
            }
        }
    }
}