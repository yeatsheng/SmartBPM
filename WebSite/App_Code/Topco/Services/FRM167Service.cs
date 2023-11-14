using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM167Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "167";
    public FRM167Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form167Data formData)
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
    public string GetAllUsersInStationD(Form167Data formData)
    {
        var bpChainId = "supers-6";
        if(formData.APP_EFORM_COMMON.Cocode=="H")
        {
            bpChainId = "supers-0";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM167.AttachFRM165CoCode, bpChainId, GetDeptNo(formData.FRM167.AttachFRM165CoCode, formData.FRM167.PT_ApplyEmpno), formData.FRM167.PT_ApplyEmpno);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetMainFile(string cocode,string ipr_id)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                         SELECT ApplyCaseNo, NationName, PT_Name, PT_Owner, PT_Inventor, RegisterNo, PT_MaintainYear, SUser, SUserName
                        FROM [TOPCO_CONTRACT].[dbo].[IPR_MAIN]
                        WHERE CoCode= '{0}' AND IPR_ID= '{1}' AND Category='PT'
                                ", cocode, ipr_id);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    /// <summary>
    /// 取得 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable DBPlatform(string cocode, string ipr_id)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                         SELECT top 1 FileName
                        FROM [TOPCO_CONTRACT].[dbo].[IPR_FILE]
                        WHERE CoCode= '{0}' AND IPR_ID= '{1}' AND Category='PT' AND FileTypeName= N'專利說明書' ORDER BY XDatetime DESC
                                ", cocode, ipr_id);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得申請人 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetApplyEmpno()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
          

            var sql = string.Format(@"SELECT a.empno, a.empnamec, a.cocode ,a.xdate || a.xtime AS xdatetime
                                    FROM dcd003$master a , dcd001$master b
                                    WHERE LENGTH (a.empno)>0 AND a.quitdate IS NULL AND a.estatus IN ('1','2')
	                                      AND a.CoCode = b.CoCode AND b.eip_active = 'Y'
                                    ORDER BY a.cocode,a.empno
                            ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    /// <summary>
    /// 取得幣別 資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public DataTable GetROCurrency()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {


            var sql = string.Format(@"SELECT SID, CurrencyName
                                    FROM [TOPCO_CONTRACT].[dbo].[IPR_CURRENCY]
                            ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    public string SetDataStationFinish(Form167Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();

                   
                //ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FILE] (CoCode, XUser, XUserName, XDateTime, Category, FileTypeName, IPR_ID, FileName) 
                //                            values ('{0}','{1}','{2}','{3}','PT',N'官方意見書','{4}','{5}')",
                //                                formData.APP_EFORM_COMMON.Cocode,
                //                                formData.APP_EFORM_COMMON.ApplyEmpNo,
                //                                formData.APP_EFORM_COMMON.ApplyEmpName,
                //                                now.ToString("yyyy-MM-dd HH:mm:ss"),
                //                                formData.FRM167.IPR_ID,
                //                                formData.FRM167.PT_OfficalDocName));
                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FORM] (CoCode, Category, XUser, XUserName, XDateTime, XStatus, FormID, FormInstID, IPR_ID) 
                                            values ('{0}','PT','{1}','{2}','{3}',0,'167','{4}','{5}')",
                                                formData.APP_EFORM_COMMON.Cocode,
                                                formData.APP_EFORM_COMMON.ApplyEmpNo,
                                                formData.APP_EFORM_COMMON.ApplyEmpName,
                                                 now.ToString("yyyy-MM-dd HH:mm:ss"),
                                                formData.APP_EFORM_COMMON.FormInstID,
                                                formData.FRM167.IPR_ID));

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

}