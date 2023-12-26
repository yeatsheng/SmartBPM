using iTextSharp.text;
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
public class FRM166Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "166";
    public FRM166Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form166Data formData)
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
    public string GetAllUsersInStationD(Form166Data formData)
    {
        var bpChainId = "supers-6";
        var chairman = "";
        if (formData.FRM166.AttachFRM165CoCode == "H"|| formData.FRM166.AttachFRM165CoCode == "H01")
        {
            bpChainId = "supers-1";
            chairman = _procSrv.GetBPRoleUser(formData.FRM166.AttachFRM165CoCode, "Chairman");
        }
        List<string> Usertemp = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM166.AttachFRM165CoCode, bpChainId, GetDeptNo(formData.FRM166.AttachFRM165CoCode, formData.FRM166.PT_ApplyEmpno), formData.FRM166.PT_ApplyEmpno).Split(';').ToList();
        if (chairman != "")
        {
            Usertemp.Add(chairman);
        }
        List<string> Users = Usertemp.Distinct().ToList();//去除重複
        var nextUsers = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAttach(string cocode,string ipr_id)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                          with BPM as (
                           SELECT d.FormInstID + ' '+ Folio as FormName,d.FormInstID as FormInstID,ApplyEmpNo,ApplyEmpName, PT_NationName, PT_Name, PT_Inventor, PT_Owner,  PT_ManualFileID,'/BPM/yzsoft/forms/Read.aspx?tid='+CONVERT(varchar(10), e.TaskID) as FormUrl,d.DocSeq
                           FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
                           inner join [TOPCO_BPM].[dbo].FRM165 m on e.TaskID = m.TaskID
                           inner join [TOPCO_BPM].[dbo].FRM165_D1 d on m.TaskID = d.TaskID
                           WHERE d.Cocode = '{0}'  and IPR_ID = '{1}'
                           ),
                           K2 as (
                           select d.FormInstID + ' '+ Folio as FormName,d.FormInstID as FormInstID,ApplyEmpNo,ApplyEmpName, PT_NationName, PT_Name, PT_Inventor, PT_Owner, PT_ManualName,ItemClient+'?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+d.CoCode as FormUrl,d.SeqNo as DocSeq
                           from [TOPCO_EFORM].[dbo].APP_EFORM_HISTORY h
                           inner join [TOPCO_EFORM].[dbo].FRM165 m
                           on h.CoCode=m.CoCode and h.eFormInstID=m.FormInstID 
                           inner join [TOPCO_EFORM].[dbo].FRM165_D1 d
                           on m.CoCode=d.CoCode and m.FormInstID=d.FormInstID
                           WHERE eFormAction = N'START'  and eFormStatus = N'FILED' and d.Cocode = '{0}'  and IPR_ID = '{1}'
                           )
                           select * from BPM
                           union
                           select * from K2
                           order by FormInstID desc,DocSeq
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
          

            var sql = string.Format(@"SELECT a.empno, a.empnamec, a.cocode
                            FROM dcd003$master a , dcd001$master b
                            WHERE LENGTH (a.empno)>0 AND a.quitdate IS NULL AND a.estatus IN ('1','2')
	                        AND a.CoCode = b.CoCode AND b.eip_active = 'Y'
                            ORDER BY a.cocode,a.empno ASC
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
    public string SetDataStationFinish(Form166Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();

                   
                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FILE] (CoCode, XUser, XUserName, XDateTime, Category, FileTypeName, IPR_ID, FileName) 
                                            values ('{0}','{1}','{2}','{3}','PT',N'官方意見書','{4}','{5}')",
                                                formData.APP_EFORM_COMMON.Cocode,
                                                formData.APP_EFORM_COMMON.ApplyEmpNo,
                                                formData.APP_EFORM_COMMON.ApplyEmpName,
                                                now.ToString("yyyy-MM-dd HH:mm:ss"),
                                                formData.FRM166.IPR_ID,
                                                formData.FRM166.PT_OfficalDocName));
                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FORM] (CoCode, Category, XUser, XUserName, XDateTime, XStatus, FormID, FormInstID, IPR_ID) 
                                            values ('{0}','PT','{1}','{2}','{3}',0,'166','{4}','{5}')",
                                                formData.APP_EFORM_COMMON.Cocode,
                                                formData.APP_EFORM_COMMON.ApplyEmpNo,
                                                formData.APP_EFORM_COMMON.ApplyEmpName,
                                                 now.ToString("yyyy-MM-dd HH:mm:ss"),
                                                formData.APP_EFORM_COMMON.FormInstID,
                                                formData.FRM166.IPR_ID));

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