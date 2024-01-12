using iTextSharp.text;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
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
using System.Collections.Generic;
/// <summary>
/// FRM119Service 的摘要描述
/// </summary>
public class FRM119Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "119";
    private const string FORM_Name = "FRM119";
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
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        //直屬主管非集董但簽核歷程有集董，則移除集董
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman))
        {
            Users.Remove(groupChairman);
        }
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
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
                                    SELECT B2BName, AccountName, SubAccountName, B2BUrl, ContactEmpNo,ContactEmpName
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
		                                    ContactEmpNo, ContactEmpName, ContactEmail,SeqNo
                                    FROM FRM118_R1 
                                    WHERE COCODE = @cocode 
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
    #endregion


    #region SQL insert 使用者帳號_抄寫資料表

    /// <summary>
    /// 使用者帳號_抄寫資料表
    /// </summary>
    /// <returns></returns>
    public Boolean insertSQLApplyType1(Form119Data formData)
    {

        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                for (int i = 0; i < formData.FRM119_D1.Count; i++)
                {
                    formData.FRM119_D1[i].B2BUrl = System.Net.WebUtility.HtmlDecode(formData.FRM119_D1[i].B2BUrl);
                    //判斷是否有核准人員資料 
                    var sqlParams_CheckDataCount = new
                    {
                        B2BUrl = formData.FRM119_D1[i].B2BUrl,
                        AccountName = formData.FRM119_D1[i].AccountName,
                        SubAccountName = formData.FRM119_D1[i].SubAccountName,
                        PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                        PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                        PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo
                    };
                    var sqlCheckDataCount = string.Format(@"
                                    SELECT COUNT(*) CheckDataCount
                                    FROM FRM118_R2 
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
		                                    AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @PermitDeptNo AND PermitEmpNo = @PermitEmpNo
		                                    AND (Status is NULL or Status = 1) 
                                    ");
                    int CheckDataCount_FRM118_R2 = (int)ee.ExecuteScalar(sqlCheckDataCount, sqlParams_CheckDataCount);

                    //新增核准人員執行之作業範圍資料(FRM118_R2_D1)：若已有核准人員資料，刪除此核准人員的執行之作業範圍所有資料並重新新增資料
                    if (CheckDataCount_FRM118_R2 > 0)
                    {
                        //刪除FRM118_D2_R1 多筆
                        var sqlParams_Del_FRM118_D2_R1 = new
                        {
                            B2BUrl = formData.FRM119_D1[i].B2BUrl,
                            AccountName = formData.FRM119_D1[i].AccountName,
                            SubAccountName = formData.FRM119_D1[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                            PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo
                        };
                        var sql_Del_FRM118_D2_R1 = string.Format(@"
                               DELETE [TOPCO_BPM].[dbo].[FRM118_R2_D1] 
                               WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
		                                AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @PermitDeptNo AND PermitEmpNo = @PermitEmpNo
                                    ");

                        ee.Query<string>(sql_Del_FRM118_D2_R1, sqlParams_Del_FRM118_D2_R1);
                    }
                    else//新增核准人員執行之作業範圍資料(FRM118_R2_D1)：若無，直接新增資料
                    {
                        //寫入FRM118_R2 
                        var sqlParams_Insert_FRM118_R2 = new
                        {
                            B2BUrl = formData.FRM119_D1[i].B2BUrl,
                            AccountName = formData.FRM119_D1[i].AccountName,
                            SubAccountName = formData.FRM119_D1[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                            PermitDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,
                            PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,
                            PermitEmpName = formData.APP_EFORM_COMMON.ApplyEmpName,
                            PermitEmail = formData.FRM119.ApplyEmail,
                            Status = "1"
                        };
                        var sql_Insert_FRM118_R2 = string.Format(@"
                                  insert [TOPCO_BPM].[dbo].[FRM118_R2] ( 
	                                     [B2BUrl],[AccountName],[SubAccountName]
                                        ,[PermitCoCode],[PermitDeptNo],[PermitDeptName],[PermitEmpNo],[PermitEmpName],[PermitEmail]
                                        ,[Status]
                                    )values(
	                                     @B2BUrl,@AccountName,@SubAccountName
                                        ,@PermitCoCode,@PermitDeptNo,@PermitDeptName,@PermitEmpNo,@PermitEmpName,@PermitEmail
                                        ,@Status
		                                )
                                    ");

                        ee.Query<string>(sql_Insert_FRM118_R2, sqlParams_Insert_FRM118_R2);
                    }

                    //增核准人員執行之作業範圍資料(FRM118_R2_D1)
                    DataTable data = new DataTable();
                    for (int j = 0; j < formData.FRM119_D2.Count; j++)
                    {
                        var sqlParams_Insert_FRM118_D2_R1 = new
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                            B2BUrl = formData.FRM119_D1[i].B2BUrl,
                            AccountName = formData.FRM119_D1[i].AccountName,
                            SubAccountName = formData.FRM119_D1[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                            PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,
                            WorkScopeID = formData.FRM119_D2[j].WorkScopeID,
                            WorkScopeName = formData.FRM119_D2[j].WorkScopeName,
                            WorkScopeItemID = formData.FRM119_D2[j].WorkScopeItemID,
                            WorkScopeItemName = formData.FRM119_D2[j].WorkScopeItemName,
                            WorkScopeItemKey = formData.FRM119_D2[j].WorkScopeItemKey
                        };
                        var sql_Insert_FRM118_D2_R1 = string.Format(@"
                                 insert [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                  (	   [CoCode],[FormInstID],[B2BUrl],[AccountName],[SubAccountName]
                                      ,[PermitCoCode],[PermitDeptNo],[PermitEmpNo]
                                      ,[WorkScopeID],[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName],[WorkScopeItemKey]
	                               )values(
	                                   @CoCode,@FormInstID,@B2BUrl,@AccountName,@SubAccountName
                                      ,@PermitCoCode,@PermitDeptNo,@PermitEmpNo
                                      ,@WorkScopeID,@WorkScopeName,@WorkScopeItemID,@WorkScopeItemName,@WorkScopeItemKey
	                                  )
                                    ");

                        ee.Query<string>(sql_Insert_FRM118_D2_R1, sqlParams_Insert_FRM118_D2_R1);

                    }
                }

                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }

        }
    }
    #endregion

    #region SQL insert 異動作業-異動窗口人員_抄寫資料表

    /// <summary>
    /// 異動作業-異動窗口人員_抄寫資料表
    /// </summary>
    /// <returns></returns>
    public Boolean insertSQLApplyType2(Form119Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                for (int i = 0; i < formData.FRM119_D3.Count; i++)
                {
                    formData.FRM119_D3[i].B2BUrl = System.Net.WebUtility.HtmlDecode(formData.FRM119_D3[i].B2BUrl);
                    if (formData.FRM119_D3[i].ChangeType == "1")//異動窗口人員
                    {
                        string B2BUrl = formData.FRM119_D3[i].B2BUrl;
                        string AccountName = formData.FRM119_D3[i].AccountName;
                        string SubAccountName = formData.FRM119_D3[i].SubAccountName;

                        if (formData.FRM119_D3[i].newB2BUrl != null) B2BUrl = formData.FRM119_D3[i].newB2BUrl;
                        if (formData.FRM119_D3[i].newAccountName != null) AccountName = formData.FRM119_D3[i].newAccountName;
                        if (formData.FRM119_D3[i].newSubAccountName != null) SubAccountName = formData.FRM119_D3[i].newSubAccountName;
                        //判斷是否有核准人員資料 
                        var sqlParams_DataCount_FRM118_R2 = new
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName,
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            ChangeContactDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                            ChangeContactEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo
                        };
                        var sql_DataCount_FRM118_R2 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM FRM118_R2 
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
		                                AND PermitCoCode = @CoCode AND PermitDeptNo = @ChangeContactDeptNo AND PermitEmpNo = @ChangeContactEmpNo
                                    ");
                        int DataCount_FRM118_R2 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2, sqlParams_DataCount_FRM118_R2);

                        if (DataCount_FRM118_R2 > 0)//若資料筆數1筆 且 Status = 0：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)，將此筆資料的Status欄位值變更為1
                                                    //若資料筆數大於2筆：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)刪除資料後，再依據0筆資料方式新增一筆資料
                        {
                            //刪除FRM118_R2 
                            var sqlParams_Del_FRM118_R2 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                                ChangeContactDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                                ChangeContactEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo
                            };
                            var sql_Del_FRM118_R2 = string.Format(@"
                               DELETE [TOPCO_BPM].[dbo].[FRM118_R2] 
                               WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
		                                AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @ChangeContactDeptNo AND PermitEmpNo = @ChangeContactEmpNo
                                    ");

                            ee.Query<string>(sql_Del_FRM118_R2, sqlParams_Del_FRM118_R2);
                        }

                        //若資料筆數0筆：參考BPM118_B2B新增帳號申請單的3.5章節，新增異動後窗口人員資料FRM118_R2
                        var sqlParams_Insert_FRM118_R2 = new
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                            PermitDeptName = formData.FRM119_D3[i].ChangeContactDeptName,
                            PermitEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo,
                            PermitEmpName = formData.FRM119_D3[i].ChangeContactEmpName,
                            PermitEmail = formData.FRM119_D3[i].ChangeContactEmail,
                            Status = "1"
                        };
                        var sql_Insert_FRM118_R2 = string.Format(@"
                                  insert [TOPCO_BPM].[dbo].[FRM118_R2] ( 
	                                     [B2BUrl],[AccountName],[SubAccountName]
                                        ,[PermitCoCode],[PermitDeptNo],[PermitDeptName],[PermitEmpNo],[PermitEmpName],[PermitEmail]
                                        ,[Status]
                                    )values(
	                                     @B2BUrl,@AccountName,@SubAccountName
                                        ,@PermitCoCode,@PermitDeptNo,@PermitDeptName,@PermitEmpNo,@PermitEmpName,@PermitEmail
                                        ,@Status
		                                )
                                    ");

                        ee.Query<string>(sql_Insert_FRM118_R2, sqlParams_Insert_FRM118_R2);

                        ////–新增核准人員執行之作業範圍資料(FRM118_R2_D1)：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)查詢資料若有資料無需處理；若無，依據相同條件查詢出異動前窗口人員的資料。依據異動前窗口人員資料新增出異動後窗口人員資料。
                        //var sqlParams_DataCount_FRM118_D2_R1 = new
                        //{
                        //    B2BUrl = B2BUrl,
                        //    AccountName = AccountName,
                        //    SubAccountName = SubAccountName,
                        //    CoCode = formData.APP_EFORM_COMMON.Cocode,
                        //    ChangeContactDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                        //    ChangeContactEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo
                        //};
                        //var sql_DataCount_FRM118_D2_R1 = string.Format(@"
                        //            SELECT COUNT(*) DataCount
                        //            FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                        //            WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                        //          AND PermitCoCode = @CoCode AND PermitDeptNo = @ChangeContactDeptNo AND PermitEmpNo = @ChangeContactEmpNo
                        //            ");

                        //int DataCount_FRM118_D2_R1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_D2_R1, sqlParams_DataCount_FRM118_D2_R1);
                        //if (DataCount_FRM118_D2_R1 == 0)//新增核准人員執行之作業範圍資料(FRM118_R2_D1)：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)查詢資料若有資料無需處理；
                        //                                //若無，依據相同條件查詢出異動前窗口人員的資料。依據異動前窗口人員資料新增出異動後窗口人員資料
                        //{
                        //    //寫入異動後的FRM118_D2_R1 
                        //    var sqlParams_Insert_FRM118_D2_R1 = new
                        //    {
                        //        B2BUrl = B2BUrl,
                        //        AccountName = AccountName,
                        //        SubAccountName = SubAccountName,
                        //        PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                        //        PermitDeptNo = formData.FRM119_D3[i].ContactDeptNo,
                        //        PermitEmpNo = formData.FRM119_D3[i].ContactEmpNo,
                        //        ChangeContactDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                        //        ChangeContactEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo,
                        //        CoCode = formData.APP_EFORM_COMMON.Cocode,
                        //        FormInstID = formData.APP_EFORM_COMMON.FormInstID
                        //    };
                        //    var sql_Insert_FRM118_D2_R1 = string.Format(@"
                        //        insert [TOPCO_BPM].[dbo].[FRM118_R2_D1] 
                        //      (
                        //       [CoCode],[FormInstID],[DocSeq],[B2BUrl],[AccountName],[SubAccountName]
                        //            ,[PermitCoCode],[PermitDeptNo],[PermitEmpNo]
                        //            ,[WorkScopeID],[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName],[WorkScopeItemKey]
                        //      ) 
                        //     SELECT  @CoCode [CoCode], @FormInstID [FormInstID],[DocSeq],[B2BUrl],[AccountName],[SubAccountName]
                        //               ,[PermitCoCode],@ChangeContactDeptNo [PermitDeptNo],@ChangeContactEmpNo [PermitEmpNo],[WorkScopeID]
                        //               ,[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName],[WorkScopeItemKey]
                        //        FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1] 
                        //        WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                        //          AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @PermitDeptNo AND PermitEmpNo = @PermitEmpNo
                        //                ");

                        //    ee.Query<string>(sql_Insert_FRM118_D2_R1, sqlParams_Insert_FRM118_D2_R1);
                        //}
                        //增核准人員執行之作業範圍資料(FRM118_R2_D1)
                        DataTable data = new DataTable();
                        for (int j = 0; j < formData.FRM119_D2.Count; j++)
                        {
                            if (formData.FRM119_D3[i].ItemDocSeq == formData.FRM119_D2[j].ChangeDocSeq)
                            {
                                var sqlParams_Insert_FRM118_D2_R1 = new
                                {
                                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                                    FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                                    B2BUrl = B2BUrl,
                                    AccountName = AccountName,
                                    SubAccountName = SubAccountName,
                                    PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                                    PermitDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                                    PermitEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo,
                                    WorkScopeID = formData.FRM119_D2[j].WorkScopeID,
                                    WorkScopeName = formData.FRM119_D2[j].WorkScopeName,
                                    WorkScopeItemID = formData.FRM119_D2[j].WorkScopeItemID,
                                    WorkScopeItemName = formData.FRM119_D2[j].WorkScopeItemName,
                                    WorkScopeItemKey = formData.FRM119_D2[j].WorkScopeItemKey
                                };
                                var sql_Insert_FRM118_D2_R1 = string.Format(@"
                                 insert [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                  (	   [CoCode],[FormInstID],[B2BUrl],[AccountName],[SubAccountName]
                                      ,[PermitCoCode],[PermitDeptNo],[PermitEmpNo]
                                      ,[WorkScopeID],[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName],[WorkScopeItemKey]
	                               )values(
	                                   @CoCode,@FormInstID,@B2BUrl,@AccountName,@SubAccountName
                                      ,@PermitCoCode,@PermitDeptNo,@PermitEmpNo
                                      ,@WorkScopeID,@WorkScopeName,@WorkScopeItemID,@WorkScopeItemName,@WorkScopeItemKey
	                                  )
                                    ");

                                ee.Query<string>(sql_Insert_FRM118_D2_R1, sqlParams_Insert_FRM118_D2_R1);
                            }

                        }


                        //更新窗口人員資料(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName)，
                        //更新窗口公司別(ContactCoCode)、窗口部門代碼(ContactDeptNo)、窗口部門名稱(ContactDeptName)、窗口工號(ContactEmpNo)、窗口姓名(ContactEmpName)及窗口郵件(ContactEmail)
                        var sqlParams_DataCount_FRM118_R1 = new//先確認是否已經有資料了
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R1]
                                    WHERE [CoCode] = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R1, sqlParams_DataCount_FRM118_R1);
                        if (DataCount_FRM118_R1 > 0)
                        {
                            var sqlParams_Update_FRM118_R1 = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,

                                ChangeContactDeptNo = formData.FRM119_D3[i].ChangeContactDeptNo,
                                ChangeContactDeptName = formData.FRM119_D3[i].ChangeContactDeptName,
                                ChangeContactEmpNo = formData.FRM119_D3[i].ChangeContactEmpNo,
                                ChangeContactEmpName = formData.FRM119_D3[i].ChangeContactEmpName,
                                ChangeContactEmail = formData.FRM119_D3[i].ChangeContactEmail
                            };
                            var sql_Update_FRM118_R1 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R1]
                                    SET  [ContactCoCode]=@CoCode,[ContactDeptNo]=@ChangeContactDeptNo,[ContactDeptName]=@ChangeContactDeptName
                                        ,[ContactEmpNo]=@ChangeContactEmpNo,[ContactEmpName]=@ChangeContactEmpName,[ContactEmail]=@ChangeContactEmail
                                    WHERE [CoCode] = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");

                            ee.Query<string>(sql_Update_FRM118_R1, sqlParams_Update_FRM118_R1);
                        }

                    }
                    else if (formData.FRM119_D3[i].ChangeType == "2")//刪除帳號
                    {
                        string B2BUrl = formData.FRM119_D3[i].B2BUrl;
                        string AccountName = formData.FRM119_D3[i].AccountName;
                        string SubAccountName = formData.FRM119_D3[i].SubAccountName;

                        if (formData.FRM119_D3[i].newB2BUrl != null) B2BUrl = formData.FRM119_D3[i].newB2BUrl;
                        if (formData.FRM119_D3[i].newAccountName != null) AccountName = formData.FRM119_D3[i].newAccountName;
                        if (formData.FRM119_D3[i].newSubAccountName != null) SubAccountName = formData.FRM119_D3[i].newSubAccountName;
                        //複製刪除帳號的資料(FRM118_R1_DEL)：依據條件(CoCode、B2Burl、AccountName、SubAccountName)複製FRM118_R1的資料至FRM118_R1_DEL資料表
                        var sqlParams_DataCount_FRM118_R1_DEL = new//確認是否有FRM118_R1_DEL是否有新增
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R1_DEL = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R1_DEL]
                                    WHERE [CoCode] = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R1_DEL = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R1_DEL, sqlParams_DataCount_FRM118_R1_DEL);
                        if (DataCount_FRM118_R1_DEL == 0)
                        {
                            var sqlParams_Insert_FRM118_R1_DEL = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName
                            };
                            var sql_Insert_FRM118_R1_DEL = string.Format(@"
                              INSERT  [TOPCO_BPM].[dbo].[FRM118_R1_DEL]
                              SELECT [SeqNo],[CoCode],[B2BName],[B2BUrl],[AccountName],[SubAccountName],[PersonalUse],[PersonalUseName]
                                ,[ContactCoCode],[ContactDeptNo],[ContactDeptName],[ContactEmpNo],[ContactEmpName],[ContactEmail]
                                ,[PassLength],[PassUpdateFreq],[PassUpdateFreqName],[PassCanChange],[PassFormat],[PassFormatName],[ExPassword],[ExPasswordDate]
                                ,[NowPassword],[NowPasswordDate],[Remarks],[XUser],[XUserName],[XDateTime]
                              FROM [TOPCO_BPM].[dbo].[FRM118_R1]
                              WHERE CoCode=@CoCode AND B2BUrl = @B2BUrl AND AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");

                            ee.Query<string>(sql_Insert_FRM118_R1_DEL, sqlParams_Insert_FRM118_R1_DEL);
                        }

                        DataCount_FRM118_R1_DEL = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R1_DEL, sqlParams_DataCount_FRM118_R1_DEL);//確認是否複製成功
                        //刪除帳號的資料(FRM118_R1)：複製成功後，依據條件(CoCode、B2Burl、AccountName、SubAccountName)刪除資料
                        if (DataCount_FRM118_R1_DEL > 0)
                        {
                            var sqlParams_Del_FRM118_R1 = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName
                            };
                            var sql_Del_FRM118_R1 = string.Format(@"
                              DELETE [TOPCO_BPM].[dbo].[FRM118_R1]
                              WHERE CoCode=@CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");
                            ee.Query<string>(sql_Del_FRM118_R1, sqlParams_Del_FRM118_R1);
                        }

                        //停用核准人員帳號：依據條件(B2Burl、AccountName及SubAccountName)，將FRM118_R2資料表的Status欄位值變更為0

                        var sqlParams_DataCount_FRM118_R2 = new//確認是否有FRM118_R1_DEL是否有新增
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R2 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R2 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2, sqlParams_DataCount_FRM118_R2);
                        if (DataCount_FRM118_R2 > 0)
                        {
                            var sqlParams_Update_FRM118_R2 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                Status = "0"
                            };
                            var sql_Update_FRM118_R2 = string.Format(@"
                              UPDATE [TOPCO_BPM].[dbo].[FRM118_R2]
                              SET [Status]=@Status
                              WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");
                            ee.Query<string>(sql_Update_FRM118_R2, sqlParams_Update_FRM118_R2);
                        }

                    }
                    else if (formData.FRM119_D3[i].ChangeType == "3")//異動B2B網址
                    {
                        string B2BUrl = formData.FRM119_D3[i].B2BUrl;
                        string AccountName = formData.FRM119_D3[i].AccountName;
                        string SubAccountName = formData.FRM119_D3[i].SubAccountName;

                        if (formData.FRM119_D3[i].newB2BUrl != null) B2BUrl = formData.FRM119_D3[i].newB2BUrl;
                        if (formData.FRM119_D3[i].newAccountName != null) AccountName = formData.FRM119_D3[i].newAccountName;
                        if (formData.FRM119_D3[i].newSubAccountName != null) SubAccountName = formData.FRM119_D3[i].newSubAccountName;
                        //更新設定檔(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName),更新為異動後的B2B網址
                        var sqlParams_DataCount_FRM118_R1 = new//確認是否有FRM118_R1是否有新增
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R1]
                                    WHERE [CoCode] = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R1, sqlParams_DataCount_FRM118_R1);
                        if (DataCount_FRM118_R1 > 0)
                        {
                            var sqlParams_Update_FRM118_R1 = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeB2BUrl = formData.FRM119_D3[i].ChangeB2BUrl
                            };
                            var sql_Update_FRM118_R1 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R1]
                                    SET [B2BUrl]=@ChangeB2BUrl
                                    WHERE [CoCode] = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");

                            ee.Query<string>(sql_Update_FRM118_R1, sqlParams_Update_FRM118_R1);
                        }

                        //更新核准人員(FRM118_R2)：依據條件(B2Burl、AccountName、SubAccountName),更新為異動後的B2B網址
                        var sqlParams_DataCount_FRM118_R2 = new//確認是否有FRM118_R2是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R2 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R2 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2, sqlParams_DataCount_FRM118_R2);
                        if (DataCount_FRM118_R2 > 0)
                        {
                            var sqlParams_Update_FRM118_R2 = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeB2BUrl = formData.FRM119_D3[i].ChangeB2BUrl
                            };
                            var sql_Update_FRM118_R2 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R2]
                                    SET [B2BUrl]=@ChangeB2BUrl
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");

                            ee.Query<string>(sql_Update_FRM118_R2, sqlParams_Update_FRM118_R2);
                        }
                        //更新核准人員執行之作業範圍(FRM118_R2_D1)：依據條件(B2Burl、AccountName、SubAccountName),更新為異動後的B2B網址
                        var sqlParams_DataCount_FRM118_R2_D1 = new//確認是否有FRM118_R2_D1是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R2_D1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R2_D1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2_D1, sqlParams_DataCount_FRM118_R2_D1);
                        if (DataCount_FRM118_R2_D1 > 0)
                        {
                            var sqlParams_Update_FRM118_D2_R1 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeB2BUrl = formData.FRM119_D3[i].ChangeB2BUrl
                            };
                            var sql_Update_FRM118_D2_R1 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                    SET [B2BUrl]=@ChangeB2BUrl
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                            ee.Query<string>(sql_Update_FRM118_D2_R1, sqlParams_Update_FRM118_D2_R1);
                        }
                        //更新帳號上傳檔案(FRM118_R4)：依據條件(B2Burl、AccountName、SubAccountName, Status = 'Y'),更新為異動後的B2B網址
                        var sqlParams_DataCount_FRM118_R4 = new//確認是否有FRM118_R4是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName,
                            Status = "Y"
                        };
                        var sql_DataCount_FRM118_R4 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R4]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName AND [Status]=@Status
                                    ");
                        int DataCount_FRM118_R4 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R4, sqlParams_DataCount_FRM118_R4);

                        if (DataCount_FRM118_R4 > 0)
                        {
                            var sqlParams_Update_FRM118_R4 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                Status = "Y",
                                ChangeB2BUrl = formData.FRM119_D3[i].ChangeB2BUrl
                            };
                            var sql_Update_FRM118_R4 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R4]
                                    SET [B2BUrl]=@ChangeB2BUrl
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName AND [Status]=@Status
                                    ");

                            ee.Query<string>(sql_Update_FRM118_R4, sqlParams_Update_FRM118_R4);
                        }
                    }
                    else if (formData.FRM119_D3[i].ChangeType == "4")//異動帳號
                    {
                        string B2BUrl = formData.FRM119_D3[i].B2BUrl;
                        string AccountName = formData.FRM119_D3[i].AccountName;
                        string SubAccountName = formData.FRM119_D3[i].SubAccountName;

                        if (formData.FRM119_D3[i].newB2BUrl != null) B2BUrl = formData.FRM119_D3[i].newB2BUrl;
                        if (formData.FRM119_D3[i].newAccountName != null) AccountName = formData.FRM119_D3[i].newAccountName;
                        if (formData.FRM119_D3[i].newSubAccountName != null) SubAccountName = formData.FRM119_D3[i].newSubAccountName;
                        //更新設定檔(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName),更新為異動後的帳號總號及個別帳號
                        var sqlParams_DataCount_FRM118_R1 = new//確認是否有FRM118_R1是否有資料
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R1]
                                    WHERE CoCode = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R1, sqlParams_DataCount_FRM118_R1);
                        if (DataCount_FRM118_R1 > 0)
                        {
                            var sqlParams_Update_FRM118_R1 = new
                            {
                                CoCode = formData.APP_EFORM_COMMON.Cocode,
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeAccountName = formData.FRM119_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM119_D3[i].ChangeSubAccountName
                            };
                            var sql_Update_FRM118_R1 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R1]
                                    SET [AccountName]=@ChangeAccountName,[SubAccountName]=@ChangeSubAccountName
                                    WHERE CoCode = @CoCode AND B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");
                            ee.Query<string>(sql_Update_FRM118_R1, sqlParams_Update_FRM118_R1);
                        }
                        //更新核准人員(FRM118_R2)：依據條件(B2Burl、AccountName、SubAccountName),更新為異動後的帳號總號及個別帳號
                        var sqlParams_DataCount_FRM118_R2 = new//確認是否有FRM118_R2是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R2 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R2 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2, sqlParams_DataCount_FRM118_R2);
                        if (DataCount_FRM118_R2 > 0)
                        {
                            var sqlParams_Update_FRM118_R2 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeAccountName = formData.FRM119_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM119_D3[i].ChangeSubAccountName
                            };
                            var sql_Update_FRM118_R2 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R2]
                                    SET [AccountName]=@ChangeAccountName,[SubAccountName]=@ChangeSubAccountName
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");
                            ee.Query<string>(sql_Update_FRM118_R2, sqlParams_Update_FRM118_R2);
                        }
                        //更新核准人員執行之作業範圍(FRM118_R2_D1)：依據條件(B2Burl、AccountName、SubAccountName),更新為異動後的帳號總號及個別帳號
                        var sqlParams_DataCount_FRM118_R2_D1 = new//確認是否有FRM118_R2_D1是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R2_D1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R2_D1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R2_D1, sqlParams_DataCount_FRM118_R2_D1);
                        if (DataCount_FRM118_R2_D1 > 0)
                        {
                            var sqlParams_Update_FRM118_R2_D1 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                ChangeAccountName = formData.FRM119_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM119_D3[i].ChangeSubAccountName
                            };
                            var sql_Update_FRM118_R2_D1 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                    SET [AccountName]=@ChangeAccountName,[SubAccountName]=@ChangeSubAccountName
                                    WHERE B2BUrl = @B2BUrl AND AccountName = @AccountName AND SubAccountName = @SubAccountName
                                        ");
                            ee.Query<string>(sql_Update_FRM118_R2_D1, sqlParams_Update_FRM118_R2_D1);
                        }
                        //更新帳號上傳檔案(FRM118_R4)：依據條件(B2Burl、AccountName、SubAccountName, Status = 'Y'),更新為異動後的帳號總號及個別帳號
                        var sqlParams_DataCount_FRM118_R4 = new//確認是否有FRM118_R4是否有資料
                        {
                            B2BUrl = B2BUrl,
                            AccountName = AccountName,
                            SubAccountName = SubAccountName
                        };
                        var sql_DataCount_FRM118_R4 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R4]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                    ");
                        int DataCount_FRM118_R4 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_R4, sqlParams_DataCount_FRM118_R4);
                        if (DataCount_FRM118_R4 > 0)
                        {
                            var sqlParams_Update_FRM118_R4 = new
                            {
                                B2BUrl = B2BUrl,
                                AccountName = AccountName,
                                SubAccountName = SubAccountName,
                                Status = "Y",
                                ChangeAccountName = formData.FRM119_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM119_D3[i].ChangeSubAccountName
                            };
                            var sql_Update_FRM118_R4 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R4]
                                    SET [AccountName]=@ChangeAccountName,[SubAccountName]=@ChangeSubAccountName
                                    WHERE B2BUrl = @B2BUrl AND AccountName = @AccountName AND SubAccountName = @SubAccountName AND Status=@Status
                                        ");
                            ee.Query<string>(sql_Update_FRM118_R4, sqlParams_Update_FRM118_R4);
                        }
                    }
                }
                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }


        }

    }

    public Form119Data Form119_D3_DataChange(Form119Data formData)
    {
        for (int i = 0; i < formData.FRM119_D3.Count; i++)
        {
            DataTable dt = new DataTable();
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sqlParams = new
                {
                    SeqNo = formData.FRM119_D3[i].SeqNo
                };
                var sql = string.Format(@"
                                  SELECT  B2BUrl ,AccountName ,SubAccountName
                                  FROM FRM118_R1
                                  where SeqNo=@SeqNo
                                    ");

                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    formData.FRM119_D3[i].B2BUrl = dr["B2BUrl"].ToString();
                    formData.FRM119_D3[i].AccountName = dr["AccountName"].ToString();
                    formData.FRM119_D3[i].SubAccountName = dr["SubAccountName"].ToString();
                }
            }

            if (formData.FRM119_D3[i].ChangeType == "3")//異動網址
            {
                formData.FRM119_D3[i].B2BUrl = System.Net.WebUtility.HtmlDecode(formData.FRM119_D3[i].B2BUrl);
                for (int j = i + 1; j < formData.FRM119_D3.Count; j++)
                {
                    formData.FRM119_D3[j].B2BUrl = System.Net.WebUtility.HtmlDecode(formData.FRM119_D3[j].B2BUrl);
                    if (formData.FRM119_D3[i].SeqNo == formData.FRM119_D3[j].SeqNo)
                    {
                        formData.FRM119_D3[j].newB2BUrl = formData.FRM119_D3[i].ChangeB2BUrl;
                    }
                }
            }
            else if (formData.FRM119_D3[i].ChangeType == "4")//異動帳號
                for (int j = i + 1; j < formData.FRM119_D3.Count; j++)
                {
                    if (formData.FRM119_D3[i].SeqNo == formData.FRM119_D3[j].SeqNo)
                    {
                        formData.FRM119_D3[j].newAccountName = formData.FRM119_D3[i].ChangeAccountName;
                        formData.FRM119_D3[j].newSubAccountName = formData.FRM119_D3[i].ChangeSubAccountName;
                    }
                }
        }
        return formData;
    }

    #endregion

}