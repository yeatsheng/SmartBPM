using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM175Service 的摘要描述
/// </summary>
public class FRM175Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "175";
    public FRM175Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form175Data formData)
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
    public string GetAllUsersInStationA(Form175Data formData)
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
    public string GetAllUsersInStationJ(Form175Data formData)
    {
        var bpChainId = "supers-1";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    public string SetDataStationFinish(Form175Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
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
                    var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, FormInstID= formData.APP_EFORM_COMMON.FormInstID, EvalCate = formData.FRM175.EvalCate,
                        SupplierName=formData.FRM175.SupplierName, XDate = now.ToString("yyyyMMdd"), XTime = now.ToString("HH:mm:ss"),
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
    public DataTable GetEvalCate(string cocode)
    {
        DataTable dt = new DataTable();
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, Time = now.ToString("yyyy-MM-dd HH:mm:ss") };
            var sql = string.Format(@"select * from FRM175_R1 where CoCode=@CoCode and @Time >= StartDate and EndDate is null order by SortNo
                        ");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }

    /// <summary>
    /// 取得分案指定人員 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetAssignEmpNo()
    {
        DataTable dt = new DataTable();
        DataTable dtTemp = new DataTable();
        DataTable dt175R2 = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT CoCode,DeptNo,EmpNo FROM [TOPCO_BPM].[dbo].[FRM175_R2] WHERE XStatus='Y'");
            dt175R2 = ee.ExecuteDataTable(sql);
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var SQLTemp_1 = "";
            var SQLTemp_2 = "";
            var SQL = "";
            DataRow[] dt175R2_1 = dt175R2.Select("EmpNo is null");
            DataRow[] dt175R2_2 = dt175R2.Select("EmpNo is not null");
            if (dt175R2_1.Length > 0)
            {
                bool bFirst = false;
                foreach (DataRow row in dt175R2_1)
                {
                    if (bFirst)
                    {
                        SQLTemp_1 += ",";
                    }
                    SQLTemp_1 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "')";
                    bFirst = true;
                }
            }
            if (dt175R2_2.Length > 0)
            {              
                bool bFirst = false;
                foreach (DataRow row in dt175R2_2)
                {
                    if (bFirst)
                    {
                        SQLTemp_2 += ",";
                    }
                    SQLTemp_2 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "','" + row["EmpNo"] + "')";
                    bFirst = true;
                }
            }
            SQL = string.Format(@"select distinct a.cocode,a.empno, a.empnamec
                                    from dcd003$master a inner join dcd002$master b on b.status ='1' and b.cocode = a.cocode and b.deptno = a.deptno
                                    where a.estatus in ('1','2','3') and a.quitdate is null and a.hiredate is not null and a.ADM_RANK > 4
                                    and ((a.cocode, a.deptno) IN ({0}) or (a.cocode, a.deptno,a.empno) IN ({1})) ORDER BY empno", SQLTemp_1, SQLTemp_2);
            dtTemp = ee.ExecuteDataTable(SQL);
            dt= dtTemp.AsEnumerable().GroupBy(p => p["empno"]).Select(x=>x.First()).CopyToDataTable();
        }

        return dt;
    }
    /// <summary>
    /// 取得補充評估文件 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSupplementaryDoc(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT DocID, DocName FROM FRM175_R3 WHERE CoCode='*' AND Xstatus = 'Y' ORDER BY DocID ", cocode);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    public DataTable GetSalesEmpno(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {   
            var sql = string.Format(@"
                          select distinct e.cocode, e.empno, e.empnamec, d.deptno, d.deptabbv
                           from dcd003$master e, dcd002$master d
                           where e.cocode=d.cocode and e.deptno=d.deptno
                           and (e.empno not like '?%' and e.empno ! = '*' and e.empno not like '#%' and e.empno not like '@%')  
                           and e.quitdate is null and e.cocode='{0}' order by e.cocode, d.deptno, e.empno
                                ", cocode);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    public DataTable GetSupplierCountry()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        {
            var sql = string.Format(@"
                          select country, (country_abbv || '　' || country_dsc) as country_name, country_abbv, country_dsc FROM dcd116 order by sort_level, country
                                ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
}