using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM116Service 的摘要描述
/// </summary>
public class FRM116Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "116";
    public FRM116Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form116Data formData)
    {
        var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        List<string> Users = new List<string>();
        if (!string.IsNullOrEmpty(Cosign))
        {
            Users = Cosign.Split(';').ToList();

        }

        var nextUser = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form116Data formData)
    {
        var bpChainId = "supers-6";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationJ(Form116Data formData)
    {
        var bpChainId = "supers-1";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    public string SetDataStationFinish(Form116Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, formData.APP_EFORM_COMMON.Cocode))
        {
            try
            {
                ee.BeginTransaction();
                var datasql = string.Format(@"select * from FRM175 where FORMINSTID = '{0}'",formData.APP_EFORM_COMMON.FormInstID);
                var data = ee.ExecuteScalar(datasql);
                var dataNum = Convert.ToInt32(data);
                if (dataNum == 0)
                {
                    var sql = string.Format(@"insert into FRM175 (COCODE ,FORMINSTID, EVALCATE, SUPPLIERNAME, XDATE, XTIME, ASPX_NAME) 
                                    values (:CoCode,:FormInstID,:EvalCate,:SupplierName,:XDate,:XTime,:ASPX_NAME)");
                    var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, FormInstID= formData.APP_EFORM_COMMON.FormInstID, EvalCate = formData.FRM116.EvalCate,
                        SupplierName=formData.FRM116.SupplierName, XDate = now.ToString("yyyyMMdd"), XTime = now.ToString("HH:mm:ss"),
                        ASPX_NAME= "/yzsoft/forms/Read.aspx?tid="+formData.APP_EFORM_COMMON.TaskID
                    };
                    ee.Execute(sql, sqlParams);
                    ee.Commit();
                }
                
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
    /// 取得 評鑑類型資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetcQuitUser()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,empno || ' ' || empnamec as acText
                                    from dcd003$master a,dcd002$master b
                                    where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.cocode 
                                    in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                    order by empno");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    /// <summary>
    /// 取得分案指定人員 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetPointSendUser()
    {
        DataTable dt = new DataTable();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,empno || ' ' || empnamec as acText
                                    from dcd003$master a,dcd002$master b
                                    where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.cocode 
                                    in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                    and quitdate is null
                                    order by empno
                                    ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    public DataTable GetAssets(string empno,string empname)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,empno || ' ' || empnamec as acText
                                    from dcd003$master a,dcd002$master b
                                    where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.cocode 
                                    in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                    and quitdate is null
                                    order by empno
                                    ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

}