using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM119Service 的摘要描述
/// </summary>
public class FRM119Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "119";
    public FRM119Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form119Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得負責人員階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form119Data formData)
    {
        var bpChainId = "supers-5";//supers-5 簽到協理等級
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        var directLeader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

        //直屬主管非集董但簽核歷程有集董，則移除集董
        if (!directLeader.Contains(groupChairman) && nextUsers.Contains(groupChairman))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        }

        if (string.IsNullOrEmpty(string.Join(";", nextUsers))) return string.Empty;
        return nextUsers;
    }


    #region UI Data

    /// <summary>
    ///取得B2B帳號資訊SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetB2BAcountInfo(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode };
            var sql = string.Format(@"
                                    SELECT B2BName, AccountName, SubAccountName, B2BUrl, ContactEmpNo
                                    FROM FRM118_R1 
                                    WHERE COCODE = @cocode AND PERSONALUSE in ('A','B') 
                                    ORDER BY B2BName
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    ///取得窗口申請執行之作業範圍
    /// </summary>
    /// <param name="workscopeid"></param>
    /// <param name="eformid"></param>
    /// <returns></returns>
    public DataTable GetWorkScope(string workscopeid, string eformid)
    {
        DataTable dtResult = new DataTable();
        //取得窗口申請執行之作業範圍
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParamsCoCodeList = new { WorkScopeID = workscopeid, eFormID = eformid };
            var sqlCoCodeList = string.Format(@"
                                                select * from FRM118_R6 
                                                where WorkScopeID = @WorkScopeID and eFormID = @eFormID
                                            ");
            dtResult = ee.ExecuteDataTable(sqlCoCodeList, sqlParamsCoCodeList);
        }

        return dtResult;
    }

    /// <summary>
    ///判斷是否已有核准人員SQL語法
    /// </summary>
    /// <param name="b2bUrl"></param>
    /// <param name="accountName"></param>
    /// <param name="subAccountName"></param>
    /// <param name="permitCoCode"></param> 
    /// <param name="permitDeptNo"></param>
    /// <param name="permitEmpNo"></param>
    /// <returns></returns>
    public DataTable GetApplyInfo(string b2bUrl, string accountName, string subAccountName, string permitCoCode, string permitDeptNo, string permitEmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParamsCoCodeList = new { B2BUrl = b2bUrl, AccountName = accountName, SubAccountName = subAccountName, PermitCoCode = permitCoCode, PermitDeptNo = permitDeptNo, PermitEmpNo = permitEmpNo };
            var sqlCoCodeList = string.Format(@"
                                              SELECT COUNT(*) 
                                              FROM FRM119_R2 
                                              WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName 
		                                            AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @PermitDeptNo AND PermitEmpNo = @PermitEmpNo
		                                            AND (Status is NULL or Status = 1)

                                            ");
            dtResult = ee.ExecuteDataTable(sqlCoCodeList, sqlParamsCoCodeList);
        }

        return dtResult;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    /// <summary>
    ///取得公司/網域名稱資訊SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetB2BNameInfo(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode };
            var sql = string.Format(@"
                                    SELECT B2BName, B2BUrl, AccountName, SubAccountName, 
		                                    ContactCoCode, ContactDeptNo, ContactDeptName,
		                                    ContactEmpNo, ContactEmpName, ContactEmail
                                    FROM FRM118_R1 
                                    WHERE COCODE = @cocode AND PERSONALUSE in ('A','B') 
                                    ORDER BY B2BName
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }



    /// <summary>
    /// 取得窗口人員 (取得公司別的群組資料SQL語法)
    /// </summary>
    /// <param name="CoCode"></param>
    /// <returns></returns>
    public DataTable GetContact(string cocode)
    {
        DataTable dtResult = new DataTable();
        // 取得窗口人員
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { CoCode = cocode };
            var sql = "";
            if (cocode == "A")
            {
                sql = string.Format(@"
                                        select A.deptno, B.deptabbv, A.empno, A.empnamec, A.MAILBOX
                                        from dcd003$master A, dcd002$master B 
                                        where A.cocode=B.cocode and A.deptno=B.deptno and A.cocode=:CoCode
                                        and A.quitdate is null and A.estatus in ('1','2') 
                                        order by A.deptno,A.empno
                                    ");
            }
            else
            {
                sql = string.Format(@"
                                        select A.deptno, B.deptabbv, A.empno, A.empnamec, A.MAILBOX
                                        from dcd003$master A, dcd002$master B 
                                        where A.cocode=B.cocode and A.deptno=B.deptno and A.cocode =:CoCode 
                                              and A.quitdate is null and A.estatus in ('1','2','3') 
                                        order by A.estatus,A.deptno,A.empno

                                    ");
            }
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }
    ///// <summary>
    /////判斷是否已存在相同B2B網址、帳號總號及個別帳號
    ///// </summary>
    ///// <param name="url"></param>
    ///// <param name="account"></param>
    ///// <param name="subAccount"></param>
    ///// <returns></returns>
    //public DataTable CheckAccountInfo(string url, string account, string subAccount)
    //{
    //    DataTable dtResult = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParams = new { Url = url, Account = account, SubAccount = subAccount };
    //        var sql = string.Format(@"
    //                                    SELECT B2BUrl, AccountName, SubAccountName 
    //                                    FROM FRM118_R1 
    //                                    WHERE B2BUrl　= @Url AND  AccountName = @Account AND SubAccountName = @SubAccount
    //                                ");
    //        dtResult = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dtResult;
    //}

    #endregion
}