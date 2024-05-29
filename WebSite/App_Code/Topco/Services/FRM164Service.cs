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
public class FRM164Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "164";
    public FRM164Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form164Data formData)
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
    public string GetAllUsersInStationD(Form164Data formData)
    {
        var bpChainId = "supers-6";
        if (formData.FRM164.AttachFRM163CoCode == "H"|| formData.FRM164.AttachFRM163CoCode == "H01")
        {
            bpChainId = "supers-0";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM164.AttachFRM163CoCode, bpChainId, GetDeptNo(formData.FRM164.AttachFRM163CoCode, formData.FRM164.TM_ApplyEmpno), formData.FRM164.TM_ApplyEmpno);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAttach(string cocode,string forminstid)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, FormInstID = forminstid };
            var sql = string.Format(@"
                            with BPM as (
                            SELECT d.Cocode,d.FormInstID, d.FormInstID + ' ' + ApplyEmpName + '::' + Folio as FormName,ApplyEmpNo,ApplyEmpName, i.NationName, i.TM_Name, i.TM_Color, i.TM_ProductName,i.ApplyCaseNo,'/BPM/yzsoft/forms/Read.aspx?tid='+CONVERT(varchar(10), e.TaskID) as FormUrl,d.DocSeq
                            FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
                            inner join [TOPCO_BPM].[dbo].FRM163 m on e.TaskID = m.TaskID
                            inner join [TOPCO_BPM].[dbo].FRM163_D1 d on m.TaskID = d.TaskID
                            inner join [TOPCO_CONTRACT].[dbo].IPR_MAIN i on m.IPR_ID = i.IPR_ID and i.Category='TM'
                            WHERE d.Cocode = @CoCode  and m.FormInstID = @FormInstID
                            ),
                            K2 as (
                            select d.Cocode,d.FormInstID, d.FormInstID + ' ' + ApplyEmpName + '::' + Folio as FormName,ApplyEmpNo,ApplyEmpName, i.NationName, i.TM_Name, i.TM_Color, i.TM_ProductName,i.ApplyCaseNo,ItemClient+'?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+d.CoCode as FormUrl,d.SeqNo as DocSeq
                            from [TOPCO_EFORM].[dbo].APP_EFORM_HISTORY h
                            inner join [TOPCO_EFORM].[dbo].FRM163 m
                            on h.CoCode=m.CoCode and h.eFormInstID=m.FormInstID 
                            inner join [TOPCO_EFORM].[dbo].FRM163_D1 d
                            on m.CoCode=d.CoCode and m.FormInstID=d.FormInstID
                            inner join [TOPCO_CONTRACT].[dbo].IPR_MAIN i on d.IPR_ID = i.IPR_ID and i.Category='TM'
                            WHERE eFormAction = N'START'  and d.Cocode = @CoCode  and m.FormInstID = @FormInstID
                            )
                            select * from BPM
                            union
                            select * from K2
                            order by FormInstID desc,DocSeq
                            ");
            dt = ee.ExecuteDataTable(sql,sqlParams);
        }

        return dt;
    }
    /// <summary>
    /// 取得 商標圖形資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetLogo(string cocode, string ipr_id)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, IPR_ID = ipr_id };
            var sql = string.Format(@"select top 1 * from [TOPCO_CONTRACT].[dbo].[IPR_FILE] 
                                      where CoCode=@CoCode and Category='TM' and IPR_ID=@IPR_ID and FileTypeName=N'商標圖形' 
                                        order by XDateTime desc");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }
    /// <summary>
    /// 取得 官方意見書資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetOpinion(string cocode, string ipr_id)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, IPR_ID = ipr_id };
            var sql = string.Format(@"select top 1 * from [TOPCO_CONTRACT].[dbo].[IPR_FILE] 
                                      where CoCode=@CoCode and Category='TM' and IPR_ID=@IPR_ID and FileTypeName=N'官方意見書' 
                                        order by XDateTime desc");
            dt = ee.ExecuteDataTable(sql, sqlParams);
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
    public string SetDataStationFinish(Form164Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();
                var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, IPR_ID = formData.FRM164.IPR_ID, ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo, ApplyEmpName = formData.APP_EFORM_COMMON.ApplyEmpName, FormInstID = formData.APP_EFORM_COMMON.FormInstID, TM_OfficalDocName = formData.FRM164.TM_OfficalDocName, TM_OfficalDocFileID=formData.FRM164.TM_OfficalDocFileID, TM_ApplyCaseNo=formData.FRM164.TM_ApplyCaseNo, Time = now.ToString("yyyy-MM-dd HH:mm:ss") };

                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FILE] (CoCode, XUser, XUserName, XDateTime, Category, FileTypeName, IPR_ID, FileName,TM_LogoFileID) 
                                            values (@CoCode,@ApplyEmpNo,@ApplyEmpName,@Time,'TM',N'官方意見書',@IPR_ID,@TM_OfficalDocName,@TM_OfficalDocFileID)"), sqlParams);
                                              
                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FORM] (CoCode, Category, XUser, XUserName, XDateTime, XStatus, FormID, FormInstID, IPR_ID) 
                                            values (@CoCode,'TM',@ApplyEmpNo,@ApplyEmpName,@Time,0,'164',@FormInstID,@IPR_ID)"), sqlParams);

                ee.Execute(string.Format(@"update [TOPCO_CONTRACT].[dbo].[IPR_MAIN] set ApplyCaseNo=@TM_ApplyCaseNo where CoCode=@CoCode and Category='TM' and IPR_ID=@IPR_ID"), sqlParams);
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