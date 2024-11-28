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
    public string GetAllUsersInStationA(Form175Data formData)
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
    /// 取得K品管中心指定會簽的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationK(Form175Data formData)
    {
        var Cosign = _procSrv.GetBPCoSignAllUsers(formData.FRM175_D1, false);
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
    /// 取得C/F-負責業務階層主管階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationCF(Form175Data formData)
    {
        var bpChainId = "supers-6";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.FRM175.SalesDeptno;
        string applyEmpNo = formData.FRM175.SalesEmpno;
        if(coCode=="T")
        {
            bpChainId = "supers-5";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得H階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationH(Form175Data formData)
    {
        var bpChainId = "supers-3";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.FRM175.SalesDeptno;
        string applyEmpNo = formData.FRM175.SalesEmpno;
      
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        nextUsers = applyEmpNo + ";"+ nextUsers;
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得N-品管中心階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationN(Form175Data formData)
    {
        var bpChainId = "supers-4";
        var CTO_Member = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CTO_Member");
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string DeptNo = GetDeptNo(coCode, CTO_Member);
       
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, DeptNo, CTO_Member);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
 

    public string SetDataStationFinish(Form175Data formData)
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
                    var sql = string.Format(@"insert into FRM175 (COCODE ,FORMINSTID, EVALCATE, SUPPLIERNAME,SALESEMPNO, XDATE, XTIME, ASPX_NAME,PRODDVPTSTATUS) 
                                    values (:CoCode,:FormInstID,:EvalCate,:SupplierName,:SALESEMPNO,:XDate,:XTime,:ASPX_NAME,:PRODDVPTSTATUS)");
                    var sqlParams = new {
                        CoCode = formData.APP_EFORM_COMMON.Cocode,
                        FormInstID= formData.APP_EFORM_COMMON.FormInstID,
                        EvalCate = formData.FRM175.EvalCate,
                        SupplierName=formData.FRM175.SupplierName,
                        SALESEMPNO= formData.FRM175.SalesEmpno, 
                        XDate = now.ToString("yyyyMMdd"), 
                        XTime = now.ToString("HH:mm:ss"),
                        ASPX_NAME= "/yzsoft/forms/Read.aspx?tid="+formData.APP_EFORM_COMMON.TaskID,
                        PRODDVPTSTATUS= formData.FRM175.ProdDvptStatus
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
    /// 取得補充評估文件 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSupplementaryDoc(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            var sql = string.Format(@"SELECT CoCode,DocID, DocName FROM FRM175_R3 WHERE CoCode=@CoCode AND Xstatus = 'Y' ORDER BY DocID  ");
            dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count <= 0)
            {
                sqlParams.CoCode = "*";
                 dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }

        return dt;
    }
    /// <summary>
    /// 取得負責業務 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSalesEmpno(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { CoCode = cocode };
            var sql = string.Format(@"
                          select distinct e.cocode, e.empno, e.empnamec, d.deptno, d.deptabbv
                           from dcd003$master e, dcd002$master d
                           where e.cocode=d.cocode and e.deptno=d.deptno
                           and (e.empno not like '?%' and e.empno ! = '*' and e.empno not like '#%' and e.empno not like '@%')  
                           and e.quitdate is null and e.cocode=:CoCode order by e.cocode, d.deptno, e.empno");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }
    /// <summary>
    /// 取得所在地國家 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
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

    /// <summary>
    /// 取得部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public string GetDeptNo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select deptno from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得核准通知人資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetMailReceiver(Form175Data formData)
    {
        List<string> Users = new List<string>();
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode };
            var sql = string.Format(@"SELECT * FROM FRM175_R2 WHERE XStatus = 'Y' and CoCode=@CoCode ");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        var filteredt = dt.AsEnumerable().Where(row => !_procSrv.IsEmployeeQuit((string)row["CoCode"], (string)row["Empno"]));
        foreach (var row in filteredt)
        {
            Users.Add(row["Empno"].ToString());
        }
        var nextUser = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
}