using iTextSharp.text;
using iTextSharp.text.pdf.parser.clipper;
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

/// <summary>
/// FRM022Service 的摘要描述
/// </summary>
public class FRM022Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "022";
    public FRM022Service(IDbService dbSrv)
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
    public string GetAllUsersInStationB(Form022Data formData)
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
    public string GetAllUsersInStationA(Form022Data formData)
    {

        //var bpChainId = "supers-5";//supers-5 簽到協理等級
        var bpChainId = "";
        DataTable dt = new DataTable();
        dt = GetBPChainID(formData.FRM022.CoCode, formData.FRM022.ApplyType);//supers-5 簽到協理等級
        foreach (DataRow row in dt.Rows)
        {
            bpChainId = row["BPChainID"].ToString();
        }
        //取得簽核人員清單
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
        //取得的所有簽核人員移除含有主表{ DestinationUserE }的簽核人員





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
    /// <summary>
    /// E-權責主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form022Data formData)
    {

        var bpChainId = "supers-1";
        if (formData.FRM022.ApplyType == "5")
        {
            bpChainId = "";
        }
        DataTable dt = new DataTable();
        dt = GetBPChainID(formData.FRM022.CoCode, formData.FRM022.ApplyType);//supers-1 簽到協理等級
        foreach (DataRow row in dt.Rows)
        {
            bpChainId = row["BPChainID"].ToString();
        }
        //取得簽核人員清單
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
        //	取得的所有簽核人員移除含有主表{ DestinationUserE }的簽核人員
        var DestinationUserE = GetAllUsersInStationE(formData);
        Users.Remove(DestinationUserE);

        //	申請人員直屬主管是集董 且 主表{ DestinationUserE }不包含集董
        //判斷直屬主管是不是集董區塊
        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        //直屬主管非集董但簽核歷程有集董，則移除集董
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman) && !DestinationUserE.Contains(groupChairman))
        {
            Users.Remove(groupChairman);
        }

        //	申請人員直屬主管不是集董 且((表單公司別 = J10 或 主表{ ApplyEmpPraCoCode } = J10) 且 主表{ HasClassA } = N 且 主表{ HasClassC } = N 且 主表{ HasClassB } = Y)
        //上述任一成立，則移除集董簽核

        if ((formData.FRM022.CoCode == "J10" || formData.FRM022.ApplyEmpPraCoCode == "J10") && formData.FRM022.HasClassA == "N" && formData.FRM022.HasClassC == "N" && formData.FRM022.HasClassB == "Y")
        {
            //上述任一成立，則移除集董簽核
            Users.Remove(groupChairman);
        }




        //判斷直屬主管是不是集董區塊End
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }



    /// <summary>
    /// 取得公司簽核層級SQL語法(取得一般簽核層級SQL語法)
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="ApplyType"></param>
    /// <returns></returns>
    public DataTable GetBPChainID(string cocode, string ApplyType)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, ApplyType = ApplyType };
            //取得公司簽核層級SQL語法
            var sqlByCoCode = string.Format(@"
                SELECT BPChainID FROM FRM022_R1
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND CoCode = @cocode AND ApplyType = @ApplyType  
                                    ");
            dt = ee.ExecuteDataTable(sqlByCoCode, sqlParams);
            //若撈取出的資料筆數為0，改撈取一般簽核層級
            if (dt.Rows.Count == 0)
            {
                dt.Clear();
                //取得一般簽核層級SQL語法
                var sql = string.Format(@"
                SELECT BPChainID FROM FRM022_R1
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND CoCode = '*' AND ApplyType = @ApplyType

                                    ");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dt;
    }


    #region UI Data

    /// <summary>
    ///取得公司申請類別的SQL
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM022_R1> GetApplyType(string cocode)
    {
        List<FRM022_R1> listResult = new List<FRM022_R1>();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParamsByFormCocode = new { cocode = cocode };
            var sqlByFormCocode = string.Format(@"
                                SELECT ApplyType, ApplyTypeName, TitleKey
                                FROM FRM022_R1 
                                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                                OR (StartDate IS NULL AND GETDATE() < EndDate)
		                                OR (EndDate IS NULL AND GETDATE() > StartDate)
		                                OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                                AND CoCode = @cocode
                                ORDER BY OrderNo
                                    ");
            listResult = ee.Query<FRM022_R1>(sqlByFormCocode, sqlParamsByFormCocode).ToList();
            //若撈取出的資料筆數為0，改撈取一般公司的申請類別
            if (listResult.Count == 0)
            {
                var sqlParams = new { cocode = cocode };
                var sql = string.Format(@"
                                SELECT ApplyType, ApplyTypeName, TitleKey
                                FROM FRM022_R1 
                                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                                  AND CoCode = '*'
                                ORDER BY OrderNo
                                    ");
                listResult = ee.Query<FRM022_R1>(sql, sqlParams).ToList();
            }

        }

        return listResult;
    }

    /// <summary>
    ///取得預設資產資料的SQL
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    //public IEnumerable<FRM022_R1> GetAsNo(string cocode)
    public DataTable GetAsNo(string cocode)
    {
        List<FRM022_R1> listResult = new List<FRM022_R1>();
        DataTable dt = new DataTable();
        //呼叫BizDCD.GetTT_CocodeScope(string 表單公司別)，回傳true為已上TT的公司別；反之，為未上TT的公司別。若為已上TT的公司別 且 取得TT資產資料有資料，則以TT資產資料為主；否則，以預設資產資料為主
        BizDCD bizDCD = new BizDCD();
        //if (bizDCD.GetTT_CocodeScope(cocode))
        //{//call web aoi

        //}
        //else
        //取得預設資產資料的SQL
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
            {
                var sqlParamsByFormCocode = new { cocode = cocode };
                var sqlByFormCocode = string.Format(@"
                            select a.cocode, a.astype, a.asno, a.asdesc, a.getdate, 
		                            a.leeamt, a.keepuser, b.empnamec keepusername, a.storage  
                            from dfx011 a
                            left join dcd003 b on a.cocode = b.cocode and a.keepuser = b.empno 
                            where a.asstatus = '0' and a.astype in ('A', 'B', 'C') and a.cocode =:cocode
                            order by a.storage, a.glsort, a.asno

                                    ");
                //listResult = ee.Query<FRM022_R1>(sqlByFormCocode, sqlParamsByFormCocode).ToList();
                dt = ee.ExecuteDataTable(sqlByFormCocode, sqlParamsByFormCocode);
            }
        }


        return dt;
    }


    #endregion










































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



    #region SQL insert 使用者帳號_抄寫資料表

    /// <summary>
    /// 使用者帳號_抄寫資料表
    /// </summary>
    /// <returns></returns>
    public Boolean insertSQLApplyType1(Form022Data formData)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                for (int i = 0; i < formData.FRM022_D1.Count; i++)
                {
                    //判斷是否有核准人員資料 
                    var sqlParams_CheckDataCount = new
                    {
                        B2BUrl = formData.FRM022_D1[i].B2BUrl,
                        AccountName = formData.FRM022_D1[i].AccountName,
                        SubAccountName = formData.FRM022_D1[i].SubAccountName,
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
                            B2BUrl = formData.FRM022_D1[i].B2BUrl,
                            AccountName = formData.FRM022_D1[i].AccountName,
                            SubAccountName = formData.FRM022_D1[i].SubAccountName,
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
                            B2BUrl = formData.FRM022_D1[i].B2BUrl,
                            AccountName = formData.FRM022_D1[i].AccountName,
                            SubAccountName = formData.FRM022_D1[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,//需確認是否有問題
                            PermitDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,//需確認是否有問題
                            PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,//需確認是否有問題
                            PermitEmpName = formData.APP_EFORM_COMMON.ApplyEmpName,//需確認是否有問題
                            PermitEmail = formData.FRM022.ApplyEmail,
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
                    for (int j = 0; j < formData.FRM022_D2.Count; j++)
                    {
                        var sqlParams_Insert_FRM118_D2_R1 = new
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                            B2BUrl = formData.FRM022_D1[i].B2BUrl,
                            AccountName = formData.FRM022_D1[i].AccountName,
                            SubAccountName = formData.FRM022_D1[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
                            PermitEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,
                            WorkScopeID = formData.FRM022_D2[j].WorkScopeID,
                            WorkScopeName = formData.FRM022_D2[j].WorkScopeName,
                            WorkScopeItemID = formData.FRM022_D2[j].WorkScopeItemID,
                            WorkScopeItemName = formData.FRM022_D2[j].WorkScopeItemName
                        };
                        var sql_Insert_FRM118_D2_R1 = string.Format(@"
                                 insert [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                  (	   [CoCode],[FormInstID],[B2BUrl],[AccountName],[SubAccountName]
                                      ,[PermitCoCode],[PermitDeptNo],[PermitEmpNo]
                                      ,[WorkScopeID],[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName]
                                )values(
                                    @CoCode,@FormInstID,@B2BUrl,@AccountName,@SubAccountName
                                      ,@PermitCoCode,@PermitDeptNo,@PermitEmpNo
                                      ,@WorkScopeID,@WorkScopeName,@WorkScopeItemID,@WorkScopeItemName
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
                _logSrv.Log(LogLevel.Warning, ex.ToString());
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
    public Boolean insertSQLApplyType2(Form022Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                for (int i = 0; i < formData.FRM022_D3.Count; i++)
                {
                    if (formData.FRM022_D3[i].ChangeType == "1")//異動窗口人員
                    {
                        //判斷是否有核准人員資料 
                        var sqlParams_DataCount_FRM118_R2 = new
                        {
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName,
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            ChangeContactDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                            ChangeContactEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                                ChangeContactDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                                ChangeContactEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName,
                            PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                            PermitDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                            PermitDeptName = formData.FRM022_D3[i].ChangeContactDeptName,
                            PermitEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo,
                            PermitEmpName = formData.FRM022_D3[i].ChangeContactEmpName,
                            PermitEmail = formData.FRM022_D3[i].ChangeContactEmail,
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

                        //–新增核准人員執行之作業範圍資料(FRM118_R2_D1)：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)查詢資料若有資料無需處理；若無，依據相同條件查詢出異動前窗口人員的資料。依據異動前窗口人員資料新增出異動後窗口人員資料。
                        var sqlParams_DataCount_FRM118_D2_R1 = new
                        {
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName,
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            ChangeContactDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                            ChangeContactEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo
                        };
                        var sql_DataCount_FRM118_D2_R1 = string.Format(@"
                                    SELECT COUNT(*) DataCount
                                    FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1]
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                  AND PermitCoCode = @CoCode AND PermitDeptNo = @ChangeContactDeptNo AND PermitEmpNo = @ChangeContactEmpNo
                                    ");
                        int DataCount_FRM118_D2_R1 = (int)ee.ExecuteScalar(sql_DataCount_FRM118_D2_R1, sqlParams_DataCount_FRM118_D2_R1);
                        if (DataCount_FRM118_D2_R1 == 0)//新增核准人員執行之作業範圍資料(FRM118_R2_D1)：依據相同條件(B2Burl、AccountName、SubAccountName、PermitCoCode、PermitDeptNo及PermitEmpNo)查詢資料若有資料無需處理；
                                                        //若無，依據相同條件查詢出異動前窗口人員的資料。依據異動前窗口人員資料新增出異動後窗口人員資料
                        {
                            //寫入異動後的FRM118_D2_R1 
                            var sqlParams_Insert_FRM118_D2_R1 = new
                            {
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                PermitCoCode = formData.APP_EFORM_COMMON.Cocode,
                                PermitDeptNo = formData.FRM022_D3[i].ContactDeptNo,
                                PermitEmpNo = formData.FRM022_D3[i].ContactEmpNo,
                                ChangeContactDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                                ChangeContactEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo
                            };
                            var sql_Insert_FRM118_D2_R1 = string.Format(@"
                                insert [TOPCO_BPM].[dbo].[FRM118_R2_D1] 
                              (
                               [CoCode],[FormInstID],[DocSeq],[B2BUrl],[AccountName],[SubAccountName]
                                    ,[PermitCoCode],[PermitDeptNo],[PermitEmpNo]
                                    ,[WorkScopeID],[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName]
                              ) 
                             SELECT  [CoCode],[FormInstID],[DocSeq],[B2BUrl],[AccountName],[SubAccountName]
                                       ,[PermitCoCode],@ChangeContactDeptNo [PermitDeptNo],@ChangeContactEmpNo [PermitEmpNo],[WorkScopeID]
                                       ,[WorkScopeName],[WorkScopeItemID],[WorkScopeItemName]
                                FROM [TOPCO_BPM].[dbo].[FRM118_R2_D1] 
                                WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName
                                  AND PermitCoCode = @PermitCoCode AND PermitDeptNo = @PermitDeptNo AND PermitEmpNo = @PermitEmpNo
                                        ");

                            ee.Query<string>(sql_Insert_FRM118_D2_R1, sqlParams_Insert_FRM118_D2_R1);
                        }



                        //更新窗口人員資料(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName)，
                        //更新窗口公司別(ContactCoCode)、窗口部門代碼(ContactDeptNo)、窗口部門名稱(ContactDeptName)、窗口工號(ContactEmpNo)、窗口姓名(ContactEmpName)及窗口郵件(ContactEmail)
                        var sqlParams_DataCount_FRM118_R1 = new//先確認是否已經有資料了
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,

                                ChangeContactDeptNo = formData.FRM022_D3[i].ChangeContactDeptNo,
                                ChangeContactDeptName = formData.FRM022_D3[i].ChangeContactDeptName,
                                ChangeContactEmpNo = formData.FRM022_D3[i].ChangeContactEmpNo,
                                ChangeContactEmpName = formData.FRM022_D3[i].ChangeContactEmpName,
                                ChangeContactEmail = formData.FRM022_D3[i].ChangeContactEmail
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
                    else if (formData.FRM022_D3[i].ChangeType == "2")//刪除帳號
                    {
                        //複製刪除帳號的資料(FRM118_R1_DEL)：依據條件(CoCode、B2Burl、AccountName、SubAccountName)複製FRM118_R1的資料至FRM118_R1_DEL資料表

                        var sqlParams_DataCount_FRM118_R1_DEL = new//確認是否有FRM118_R1_DEL是否有新增
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName
                            };
                            var sql_Insert_FRM118_R1_DEL = string.Format(@"
                              INSERT  [TOPCO_BPM].[dbo].[FRM118_R1_DEL]
                              SELECT [CoCode],[B2BName],[B2BUrl],[AccountName],[SubAccountName],[PersonalUse],[PersonalUseName]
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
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
                    else if (formData.FRM022_D3[i].ChangeType == "3")//異動B2B網址
                    {
                        //更新設定檔(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName),更新為異動後的B2B網址
                        var sqlParams_DataCount_FRM118_R1 = new//確認是否有FRM118_R1是否有新增
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeB2BUrl = formData.FRM022_D3[i].ChangeB2BUrl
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeB2BUrl = formData.FRM022_D3[i].ChangeB2BUrl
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeB2BUrl = formData.FRM022_D3[i].ChangeB2BUrl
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName,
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                Status = "Y",
                                ChangeB2BUrl = formData.FRM022_D3[i].ChangeB2BUrl
                            };
                            var sql_Update_FRM118_R4 = string.Format(@"
                                    UPDATE [TOPCO_BPM].[dbo].[FRM118_R4]
                                    SET [B2BUrl]=@ChangeB2BUrl
                                    WHERE B2BUrl = @B2BUrl AND  AccountName = @AccountName AND SubAccountName = @SubAccountName AND [Status]=@Status
                                    ");

                            ee.Query<string>(sql_Update_FRM118_R4, sqlParams_Update_FRM118_R4);
                        }
                    }
                    else if (formData.FRM022_D3[i].ChangeType == "4")//異動帳號
                    {
                        //更新設定檔(FRM118_R1)：依據條件(CoCode、B2Burl、AccountName、SubAccountName),更新為異動後的帳號總號及個別帳號
                        var sqlParams_DataCount_FRM118_R1 = new//確認是否有FRM118_R1是否有資料
                        {
                            CoCode = formData.APP_EFORM_COMMON.Cocode,
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeAccountName = formData.FRM022_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM022_D3[i].ChangeSubAccountName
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeAccountName = formData.FRM022_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM022_D3[i].ChangeSubAccountName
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                ChangeAccountName = formData.FRM022_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM022_D3[i].ChangeSubAccountName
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
                            B2BUrl = formData.FRM022_D3[i].B2BUrl,
                            AccountName = formData.FRM022_D3[i].AccountName,
                            SubAccountName = formData.FRM022_D3[i].SubAccountName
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
                                B2BUrl = formData.FRM022_D3[i].B2BUrl,
                                AccountName = formData.FRM022_D3[i].AccountName,
                                SubAccountName = formData.FRM022_D3[i].SubAccountName,
                                Status = "Y",
                                ChangeAccountName = formData.FRM022_D3[i].ChangeAccountName,
                                ChangeSubAccountName = formData.FRM022_D3[i].ChangeSubAccountName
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
                _logSrv.Log(LogLevel.Warning, ex.ToString());
                return false;
            }


        }

    }


    #endregion

}