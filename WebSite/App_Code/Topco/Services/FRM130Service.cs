using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM130Service 的摘要描述
/// </summary>
public class FRM130Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "130";
    public FRM130Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form130Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form130Data formData)
    {
        var bpChainId = "supers-3";//預設申請金額<=2萬
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;
       
        if (!String.IsNullOrEmpty(formData.FRM130.ClassAmt)&& Convert.ToInt64(formData.FRM130.ClassAmt)>20000 )//預設申請金額>2萬
        {
            bpChainId = "supers-1";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
   
    public string SetDataStationFinish(Form130Data formData)
    {
        //TASK10683移除內訓外訓判斷
        //if (formData.FRM130.ClassAttribute.Equals("0"))
        //{
        //    return "true";
        //}
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                //檢查是否已有新增資料
                var checksqlParams = new
                {
                    FormInstID = formData.APP_EFORM_COMMON.FormInstID
                };
                var checksql = string.Format(@"select 1 from TOPCO_EFORM.dbo.Edureport where doc_no=@FormInstID");
                var CheckCnt = ee.Execute(checksql, checksqlParams);
                if(CheckCnt > 0) return "true";

                //擷取學員資料
                ee.BeginTransaction();
                var SQLTEMP = "";
                var usersql = string.Format(@"select TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname from FRM130_D1 where FORMINSTID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
                var result = ee.Query<FRM130_TrainUser>(usersql);
                if (result.Count() > 0)
                {
                    foreach (var a in result)
                    {
                        if (SQLTEMP != "")
                        {
                            SQLTEMP += ",";
                        }
                        SQLTEMP += string.Format(@"(@CoCode,@FormInstID,@Time,'{0}','{1}','{2}','{3}','','0',@ClassName,@Unit,@ClassTime,@SClassDate,@EClassDate,@ClassAmt,@Subsidy,@priority,@area,@credit)"
                                    , a.TrainEmpno, a.TrainEmpname, a.TrainDeptno, a.TrainDeptname);
                    }
                }
                //新增資料
                var sql = string.Format(@"insert into TOPCO_EFORM.dbo.Edureport (cocode,doc_no,doc_time,empno, empnamec ,deptno,deptno_des,cmark,doc_no2,coursename,institute ,studyhour,date1,date2,fee1,fee4,priority,area,credit) 
                                    values {0}", SQLTEMP);
                var sqlParams = new
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                    Time = formData.APP_EFORM_COMMON.ApplyDate,
                    ClassName = formData.FRM130.ClassName,
                    Unit = formData.FRM130.Unit,
                    ClassTime = formData.FRM130.ClassTime,
                    SClassDate = Convert.ToDateTime(formData.FRM130.SClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                    EClassDate = Convert.ToDateTime(formData.FRM130.EClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                    ClassAmt = formData.FRM130.ClassAmt,
                    Subsidy = formData.FRM130.Subsidy,
                    priority = Convert.ToString(formData.APP_EFORM_COMMON.Priority),
                    area = Convert.ToString(formData.FRM130.Area),
                    credit = "0"
                    };
                    ee.Execute(sql, sqlParams);
                    ee.Commit();

                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
    }
    
    /// <summary>
    /// 取得同仁資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetUser()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select a.cocode,a.empno, a.empnamec,a.empnamee, a.deptno, b.deptabbv from dcd003$master a
                                        inner join dcd002$master b on a.cocode = b.cocode and a.deptno = b.deptno
                                        inner join dcd001$master c on a.cocode = c.cocode and eip_active = 'Y'
                                        where a.quitdate is null and a.estatus in ('1','2') order by empno
                                        ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

}
