using System;
using System.Collections.Generic;
using System.Data;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System;

/// <summary>
/// FRM003Service 的摘要描述
/// </summary>
public class FRM003Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "003";
    public FRM003Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _sharedSrv = new SharedService();
    }


    public DataTable GetAttachForm002(string empno, string cocode)
    {
        return _sharedSrv.GetFormHistoryList(cocode, empno, new List<string> { "002" });
    }

    //sql為空執行sql2
    public string GetALLDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"SELECT SbookingDate FROM [TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result == null) // 判断结果是否为空 || result == DBNull.Value
            {
                var sql2 = string.Format(@"SELECT SbookingDate FROM [TOPCO_BPM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);
                var result2 = ee.ExecuteScalar(sql2, sqlParams);
                return result2.ToString();
            }

            return result.ToString();
        }
    }

    public DataTable GetallDateD1(string cocode, string FORMINSTID)
    {
        var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };

        try
        {
            // 主要查詢：BPMFORMDBConnString
            var sql = "SELECT * FROM [TOPCO_BPM].[dbo].[FRM002_D1] WHERE CoCode = @cocode AND FormInstID = @FormInstID";
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var dt = ee.ExecuteDataTable(sql, sqlParams);

                if (dt != null && dt.Rows.Count > 0)
                {
                    Console.WriteLine("從 BPM 資料庫取得 " + dt.Rows.Count + " 筆資料");
                    return dt;
                }
                else
                {
                    Console.WriteLine("BPM 資料庫查無資料，改查 EFORM 資料庫");
                }
            }

            // 備援查詢：EFORMDBConnString
            //var fallbackSql = "SELECT * FROM [TOPCO_EFORM].[dbo].[FRM002_D1] WHERE CoCode = @cocode AND FormInstID = @FormInstID";
            var fallbackSql = @"
    SELECT 
        ID AS TaskID, ID AS DocSeq,
        CoCode, FormInstID, SubClassName, SubClassTime
    FROM [TOPCO_EFORM].[dbo].[FRM002_D1] 
    WHERE CoCode = @cocode AND FormInstID = @FormInstID";

            using (var ee2 = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
            {
                var fallbackDt = ee2.ExecuteDataTable(fallbackSql, sqlParams);
                Console.WriteLine("從 EFORM 資料庫取得 " + fallbackDt.Rows.Count + " 筆資料");
                return fallbackDt;
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("SQL 執行錯誤：" + ex.Message);
            throw;
        }
    }

    public DataTable GetallData(string cocode, string FORMINSTID)
    {
        var sql = "SELECT * FROM [TOPCO_BPM].[dbo].[FRM002] WHERE CoCode = @cocode AND FormInstID = @FormInstID";
        var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteDataTable(sql, sqlParams);

            if (result != null && result.Rows.Count > 0)
            {
                return result;
            }
        }

        // 若第一個查詢沒資料，則查另一個資料庫
        //var fallbackSql = "SELECT * FROM [TOPCO_EFORM].[dbo].[FRM002] WHERE CoCode = @cocode AND FormInstID = @FormInstID";

var fallbackSql = "SELECT *, Year_Subsidy AS YearSubsidy, Subsidy1 AS ApplySubsidy, Subsidy3 AS ApprovedSubsidy, Subsidy2 AS AccumulatedSubsidy, Quit_Script AS QuitScript, Class_TypeID AS ClassType ,Class_Type AS ClassTypeOtherDesc, Class_Type AS ClassTypeDesc  " +
    "FROM [TOPCO_EFORM].[dbo].[FRM002] WHERE CoCode = @cocode AND FormInstID = @FormInstID";

        using (var ee2 = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            return ee2.ExecuteDataTable(fallbackSql, sqlParams);
        }
    }

    public string GetSDate(string cocode, string FORMINSTID)
    {
        var sql = "SELECT SbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEDate(string cocode, string FORMINSTID)
    {
        var sql = "SELECT EbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEArea(string cocode, string FORMINSTID)
    {

        var sql = "SELECT AreaId FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }


    /// <summary>
    /// 取得A-教育訓練承辦
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form003Data formData)
    {
        var receiver = "";

        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;
        //if (string.IsNullOrEmpty(cocodeVal))
        //{
        //    return "未提供 CoCode";
        //}

        if (cocodeVal.StartsWith("G"))
        {
            receiver = _procSrv.GetBPRoleUser(cocodeVal, "G_HR_Assist3") + ";" +
                       _procSrv.GetBPRoleUser(cocodeVal, "HR_Assist3");
        }
        else
        {
            // 預設：簽核角色：HR_Assist3
            receiver = _procSrv.GetBPRoleUser(cocodeVal, "HR_Assist3");
        }

        return receiver;
    }


    /// <summary>
    /// 取得階層主管的簽核資訊B
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form003Data formData)
    {
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";

        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
        {
            bpChainId = "supers-3";
        }
        else
        {
            bpChainId = "supers-6";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string SetDataStationFinish(Form003Data formData)
    {
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;
        var doc_no3 = formData.APP_EFORM_COMMON.FormInstID;
        var docNo = formData.FRM003.AttachList;//這個抓的是002教育訓練請表單號
        var TotalScore = formData.FRM003.TotalScore;

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();

                //string approvedSubsidy = !string.IsNullOrEmpty(formData.FRM003.ApprovedSubsidy)
                //    ? formData.FRM003.ApprovedSubsidy
                //    : "0"; // 如果「實際申請費用」為空，則寫入 0

                string ApplySubsidy = !string.IsNullOrEmpty(formData.FRM003.ApplySubsidy) //ApplySubsidy
                    ? formData.FRM003.ApplySubsidy
                    : "0"; // 如果「實際申請費用」為空，則寫入 0

                string docTime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

                string doc_time3 = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

                // 更新 Edureport (包含交易處理)
                string sql = @"
                BEGIN TRY
                    BEGIN TRANSACTION;
                    UPDATE TOPCO_EFORM.dbo.Edureport
                    SET 
                        fee4 = @fee4,
                        --doc_time = @doc_time,
                        doc_no3 = @doc_no3,
                        doc_time3 = @doc_time3,
                        credit = @credit
                    WHERE 
                        cocode = @cocode AND doc_no = @doc_no;

                    COMMIT TRANSACTION;
                END TRY
                BEGIN CATCH
                    ROLLBACK TRANSACTION;

                    -- 捕獲錯誤並丟出異常
                    THROW;
                END CATCH;
            ";

                // 執行 SQL 語法並綁定參數
                ee.Execute(sql, new
                {
                    fee4 = ApplySubsidy,
                    //doc_time = docTime,
                    cocode = cocodeVal,
                    doc_no = docNo,
                    doc_time3 = doc_time3,
                    doc_no3 = doc_no3,
                    credit = TotalScore
                });

                ee.Commit(); // 提交交易
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback(); // 回滾交易（萬一內部交易失敗）
                _logSrv.Log(LogLevel.Warning, ex,
                    string.Format("更新資料失敗, doc_no: {0}, 錯誤: {1}", docNo, ex.ToString()));
                return string.Empty;
            }
        }
    }

}