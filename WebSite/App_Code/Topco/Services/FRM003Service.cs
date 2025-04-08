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


        
    public DataTable GetFiler(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"
                                SELECT SbookingDate,EbookingDate,Area FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new {cocode = cocode, FormInstID = FORMINSTID};
            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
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
        try
        {
            var sql = "SELECT * FROM [TOPCO_BPM].[dbo].[FRM002_D1] WHERE CoCode = @cocode AND FormInstID = @FormInstID";
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
                var dt = ee.ExecuteDataTable(sql, sqlParams);

                if (dt != null && dt.Rows.Count > 0)
                {
                    Console.WriteLine("查詢結果：" + dt.Rows.Count);
                }
                else
                {
                    Console.WriteLine("查詢無資料");
                }

                return dt;
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("SQL 執行錯誤：" + ex.Message);
            throw;
        }
    }


    //public DataTable GetallDate(string cocode, string FORMINSTID)
    //{
    //    var sql = "SELECT* FROM[TOPCO_BPM].[dbo].[FRM002] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
    //        var result = ee.ExecuteScalar(sql, sqlParams);
    //        return ee.ExecuteDataTable(sql, sqlParams); ;
    //        //return result.ToString();
    //    }

    //}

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

var fallbackSql = "SELECT *, Year_Subsidy AS YearSubsidy, Subsidy1 AS ApplySubsidy, Subsidy2 AS ApprovedSubsidy, Subsidy3 AS AccumulatedSubsidy, Quit_Script AS QuitScript, Class_Type AS ClassType  " +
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
            receiver = _procSrv.GetBPRoleUser("G", "G_HR_Assist3") + ";" +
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
        //var docNo = formData.APP_EFORM_COMMON.FormInstID;
        var docNo = formData.FRM003.AttachList;//這個抓的是002教育訓練請表單號
        

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();

                string approvedSubsidy = !string.IsNullOrEmpty(formData.FRM003.ApprovedSubsidy)
                    ? formData.FRM003.ApprovedSubsidy
                    : "0"; // 如果「實際申請費用」為空，則寫入 0

                string docTime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

                // 更新 Edureport (包含交易處理)
                string sql = @"
                BEGIN TRY
                    BEGIN TRANSACTION;

                    UPDATE TOPCO_EFORM.dbo.Edureport
                    SET 
                        fee4 = @fee4,
                        doc_time = @doc_time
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
                    fee4 = approvedSubsidy,
                    doc_time = docTime,
                    cocode = cocodeVal,
                    doc_no = docNo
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







    //public string SetDataStationFinish(Form003Data formData)
    //{
    //    var cocodeVal = formData.APP_EFORM_COMMON.Cocode;

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        try
    //        {
    //            ee.BeginTransaction();


    //            var val1 = formData.APP_EFORM_COMMON.Cocode;
    //            var val2 = formData.APP_EFORM_COMMON.FormInstID;

    //            var val3 = formData.APP_EFORM_COMMON.ApplyEmpNo;
    //            var val4 = formData.APP_EFORM_COMMON.ApplyEmpName;
    //            var val5 = formData.APP_EFORM_COMMON.ApplyDeptNO;
    //            var val6 = formData.APP_EFORM_COMMON.ApplyDeptName;


    //            var val7 = formData.FRM003.ClassName ?? ""; // 避免 NULL 值
    //            var val8 = formData.FRM003.Unit ?? "";
    //            var val9 = formData.FRM003.ClassTime;//上課總時數



    //            string sClassDate = Convert.ToDateTime(formData.FRM003.SClassDate).ToString("yyyy-MM-dd HH:mm:ss");
    //            string eClassDate = Convert.ToDateTime(formData.FRM003.EClassDate).ToString("yyyy-MM-dd HH:mm:ss");

    //            // 如果是 decimal 類型的數字，直接轉換為字串
    //            string classAmt = formData.FRM003.ClassTime; // 用 "0" 或其他格式來格式化數字



    //            string approvedSubsidy = formData.FRM003.ApprovedSubsidy;

    //            // 插入 Edureport 
    //            ee.Execute(string.Format(@"
    //            INSERT INTO TOPCO_EFORM.dbo.Edureport 
    //            (cocode, doc_no, doc_time, empno, empnamec, deptno, deptno_des, cmark, doc_no2, coursename,
    //            institute, studyhour, date1, date2, fee1, fee4) 
    //            VALUES 
    //            ('{0}', '{1}', '{2}', '{3}', '{4}', '{5}', '{6}', '{7}', '{8}', '{9}',
    //            '{10}', {11}, '{12}', '{13}', {14}, {15})
    //        ",
    //                formData.APP_EFORM_COMMON.Cocode,
    //                formData.APP_EFORM_COMMON.FormInstID,
    //                formData.APP_EFORM_COMMON.ApplyDate,
    //                formData.APP_EFORM_COMMON.ApplyEmpNo,
    //                formData.APP_EFORM_COMMON.ApplyEmpName,
    //                formData.APP_EFORM_COMMON.ApplyDeptNO,
    //                formData.APP_EFORM_COMMON.ApplyDeptName,
    //                "", // cmark 預設為空
    //                "0", // doc_no2 預設為 0
    //                formData.FRM003.ClassName ?? "", // 避免 NULL 值
    //                formData.FRM003.Unit ?? "",
    //                formData.FRM003.ClassTime,//上課總時數
    //                sClassDate,
    //                eClassDate,
    //                classAmt,
    //                approvedSubsidy
    //            ));

    //            ee.Commit();
    //            return "true";
    //        }
    //        catch (Exception ex)
    //        {
    //            ee.Rollback();
    //            _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗, {0}, {1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
    //            return string.Empty;
    //        }
    //    }
    //}

}