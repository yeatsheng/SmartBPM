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
/// FRM023Service 的摘要描述
/// </summary>
public class FRM023Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "023";
    private readonly ProjectService _projSrv;
    public FRM023Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _projSrv = new ProjectService();
    }

    // 共用方法，移除重複的工號
    private string RemoveDuplicateUsers(string users, string usersToExclude)
    {
        if (string.IsNullOrEmpty(users)) return users;

        var userList = new HashSet<string>(users.Split(';').Where(u => !string.IsNullOrEmpty(u)));
        var excludeList = new HashSet<string>(usersToExclude.Split(';').Where(u => !string.IsNullOrEmpty(u)));

        // 移除重複的工號
        userList.ExceptWith(excludeList);

        return string.Join(";", userList);
    }


    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form023Data formData)
    {
        var bpChainId = "";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        //去撈r1CheckLeader 的bpChainId
        var ApplySealName = formData.FRM023.ApplySealName;
        var COCODE = formData.APP_EFORM_COMMON.Cocode;

        var CheckLeader = GetCheckLeader(COCODE, ApplySealName);
        var ddlApplyScript = formData.FRM023.ApplyScript;//等於3、4
        if (ddlApplyScript == "3" || ddlApplyScript == "4")
        {
            bpChainId = ddlApplyScript;
        }
        else {
            bpChainId = "supers-0";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        var supers0NO6 = "00006";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"),
            supers0NO6
        };
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        // 如果nextUsers包含gotoCList中的任何一個使用者，則將這些使用者從nextUsers中移除
        if (gotoCList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(u => !string.IsNullOrEmpty(u) && !gotoCList.Contains(u)));
        }

        return nextUsers;
    }

    /// <summary>
    /// 取得階層主管C的高階主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetCgotoCList(Form023Data formData)
    {
        var bpChainId = "";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

        // 去撈 r1CheckLeader 的 bpChainId
        var ApplySealName = formData.FRM023.ApplySealName;
        var COCODE = formData.APP_EFORM_COMMON.Cocode;

        var CheckLeader = GetCheckLeader(COCODE, ApplySealName);
        var ddlApplyScript = formData.FRM023.ApplyScript; // 等於3、4
        if (ddlApplyScript == "3" || ddlApplyScript == "4")
        {
            bpChainId = ddlApplyScript;
        }
        else
        {
            bpChainId = "supers-0";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(
            FORM_ID,
            formData.APP_EFORM_COMMON.Cocode,
            bpChainId,
            formData.APP_EFORM_COMMON.ApplyDeptNO,
            formData.APP_EFORM_COMMON.ApplyEmpNo,
            appendUserId
        );

        // 定義 gotoCList 名單
        var supers0NO6 = "00006";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"),
            supers0NO6
        };

        // 如果 nextUsers 為空，直接返回空字串
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

        // 分割 nextUsers，並只保留在 gotoCList 中的使用者
        nextUsers = string.Join(";", nextUsers
            .Split(';')
            .Where(u => !string.IsNullOrEmpty(u) && gotoCList.Contains(u)));

        return nextUsers;
    }




    /// <summary>
    /// 取得印鑑類別核准主管
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="excludeUsers"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form023Data formData, string excludeUsers)
    {
        // 取得 gotocList，並初始化為 HashSet，避免重複
        var gotocList = new HashSet<string>(GetCgotoCList(formData)
            .Split(';')
            .Where(u => !string.IsNullOrEmpty(u)));

        var bpChainId = "supers-0";
        var appendUserId = "";
        var nextUsers = "";
        var cocode = formData.APP_EFORM_COMMON.Cocode;

        // 取得 CEO、supers0NO6、Chairman 和 GroupChairman
        var ceo = _procSrv.GetBPRoleUser(cocode, "CEO");
        var supers0NO6 = "00006"; // 直接指定值
        var chairman = _procSrv.GetBPRoleUser(cocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(cocode, "GroupChairman");

        // 獲取 nextUsers
        var ApplySealName = formData.FRM023.ApplySealName;
        var ApproveTypeBPROLE = GetApproveTypeBPROLE(cocode, ApplySealName);
        bpChainId = ApproveTypeBPROLE;

        if (!string.IsNullOrEmpty(ApproveTypeBPROLE) && ApproveTypeBPROLE.Contains("BPROLE"))
        {
            var parts = ApproveTypeBPROLE.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length > 0)
            {
                var roleName = parts[0].Trim();
                appendUserId = _procSrv.GetBPRoleUser(cocode, roleName);
                nextUsers = appendUserId;
            }
        }
        else
        {
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        }

        // 合併 nextUsers 和 gotocList，並移除重複工號
        var combinedUsers = string.Join(";", nextUsers, string.Join(";", gotocList));
        combinedUsers = RemoveDuplicateUsers(combinedUsers, excludeUsers);

        // 使用者排序：CEO -> supers0NO6 -> Chairman -> GroupChairman
        var userOrder = new List<string> { ceo, supers0NO6, chairman, groupChairman };

        // 依照順序重新排序使用者
        var orderedUsers = userOrder
            .Where(u => !string.IsNullOrEmpty(u) && combinedUsers.Contains(u)) // 確保使用者存在於 combinedUsers 中
            .Concat(combinedUsers.Split(';').Where(u => !userOrder.Contains(u))) // 加入其他使用者
            .Distinct(); // 去重複

        // 組合回傳結果
        return string.Join(";", orderedUsers);
    }



    //public string GetAllUsersInStationD(Form023Data formData, string excludeUsers)
    //{
    //    // 取得 gotocList，並初始化為 HashSet，避免重複
    //    var gotocList = new HashSet<string>(GetCgotoCList(formData).Split(';').Where(u => !string.IsNullOrEmpty(u)));
    //    var bpChainId = "supers-0";
    //    var appendUserId = "";
    //    var nextUsers = "";
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

    //    var ApplySealName = formData.FRM023.ApplySealName;
    //    var COCODE = formData.APP_EFORM_COMMON.Cocode;

    //    var ApproveTypeBPROLE = GetApproveTypeBPROLE(COCODE, ApplySealName);
    //    bpChainId = ApproveTypeBPROLE;

    //    if (!string.IsNullOrEmpty(ApproveTypeBPROLE) && ApproveTypeBPROLE.Contains("BPROLE"))
    //    {
    //        var parts = ApproveTypeBPROLE.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
    //        if (parts.Length > 0)
    //        {
    //            var roleName = parts[0].Trim();
    //            appendUserId = _procSrv.GetBPRoleUser(COCODE, roleName);
    //            nextUsers = appendUserId;
    //        }
    //    }
    //    else
    //    {
    //        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    }

    //    //if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

    //    // 合併 nextUsers 和 gotocList，並移除重複工號
    //    var combinedUsers = string.Join(";", nextUsers, string.Join(";", gotocList));
    //    combinedUsers = RemoveDuplicateUsers(combinedUsers, excludeUsers);

    //    return combinedUsers;
    //}


    //public string GetAllUsersInStationD(Form023Data formData, string excludeUsers)
    //{

    //    var gotocList = GetCgotoCList(Form023Data formData);
    //    var bpChainId = "supers-0";
    //    var appendUserId = "";
    //    var nextUsers = "";
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

    //    var ApplySealName = formData.FRM023.ApplySealName;
    //    var COCODE = formData.APP_EFORM_COMMON.Cocode;

    //    var ApproveTypeBPROLE = GetApproveTypeBPROLE(COCODE, ApplySealName);
    //    bpChainId = ApproveTypeBPROLE;

    //    if (!string.IsNullOrEmpty(ApproveTypeBPROLE) && ApproveTypeBPROLE.Contains("BPROLE"))
    //    {
    //        var parts = ApproveTypeBPROLE.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
    //        if (parts.Length > 0)
    //        {
    //            var roleName = parts[0].Trim();
    //            appendUserId = _procSrv.GetBPRoleUser(COCODE, roleName);
    //            nextUsers = appendUserId;
    //        }
    //    }
    //    else
    //    {
    //        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    }

    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

    //    // 使用 RemoveDuplicateUsers 排除重複工號
    //    nextUsers = RemoveDuplicateUsers(nextUsers, excludeUsers);

    //    return nextUsers;
    //}

    //public string GetAllUsersInStationD(Form023Data formData)
    //{
    //    var bpChainId = "supers-0";
    //    var appendUserId = "";
    //    var nextUsers = "";
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
    //    //取得印鑑簽核層級

    //    //去撈r1CheckLeader 的bpChainId
    //    var ApplySealName = formData.FRM023.ApplySealName;
    //    var COCODE = formData.APP_EFORM_COMMON.Cocode;

    //    var ApproveTypeBPROLE = GetApproveTypeBPROLE(COCODE, ApplySealName);
    //    bpChainId = ApproveTypeBPROLE;

    //    //如果ApproveTypeBPROLE返回的是BPROLE 那就 呼叫另一個 function 執行var AllUsersInStationD = _procSrv.GetBPRoleUser(cocode, keeper);
    //    // 當 ApproveTypeBPROLE 包含 "BPROLE" 時，解析前面的值
    //    if (!string.IsNullOrEmpty(ApproveTypeBPROLE) && ApproveTypeBPROLE.Contains("BPROLE"))
    //    {
    //        // 解析前面的值 (例如: "CEO, BPROLE" -> "CEO")
    //        var parts = ApproveTypeBPROLE.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
    //        if (parts.Length > 0)
    //        {
    //            var roleName = parts[0].Trim(); // 取逗號前的值
    //            appendUserId = _procSrv.GetBPRoleUser(COCODE, roleName); // 使用該值執行
    //            nextUsers = appendUserId;
    //        }

    //    }
    //    else {

    //         nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    }

    //    //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}




    /// <summary>
    /// 檢查印鑑的唯一屬性
    /// </summary>
    /// <returns>取得SealExclude(Y/N)</returns>
    //    public string GetSealExclude(string empno, string cocode)
    //    {
    //        var sql = string.Format(@"
    //                    select d003.ext_no from dcd003$master d003 where d003.empno='{0}' and cocode='{1}'
    //", empno, cocode);

    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            var result = ee.ExecuteScalar(sql);
    //            return result != null ? result.ToString() : "";
    //        }
    //    }


    /// <summary>
    /// 更新 dfx075 管制印鑑類別
    /// </summary>
    /// <param name="OldSealTypeName">管制類別印鑑名稱</param>
    /// <param name="cocode">公司別</param>
    /// <param name="OldASNO">資產編號</param>
    /// <returns>更新結果的訊息字串</returns>
    public string Updatedfx075(string OldSealTypeName, string cocode, string OldASNO)
    {
        // 去除 "(管制)" 並修剪輸入字串
        string cleanedSealTypeName = OldSealTypeName.Trim().Replace("(管制)", "");

        // 建立 SQL 更新語法
        string sql = @"
        BEGIN
            UPDATE dfx075
            SET asdesc = :asdesc
            WHERE asno = :asno
              AND eip_cocode = :cocode;
        END;";

        // 使用參數化查詢以避免 SQL Injection
        var parameters = new Dictionary<string, object>
        {
            { "asdesc", cleanedSealTypeName },
            { "asno", OldASNO },
            { "cocode", cocode }
        };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
            {
                // 嘗試執行查詢並假設執行成功
                ee.ExecuteDataTable(sql, parameters);

                // 返回成功訊息
                return "更新成功";
            }
        }
        catch (Exception ex)
        {
            // 處理異常並返回錯誤訊息
            Console.WriteLine("Error updating dfx075: " + ex.Message);
            return "";
        }
    }
    /// <summary>
    /// (註銷) 舊印章資產狀態註記
    /// </summary>
    /// <param name="FormInstID">表單編號</param>
    /// <param name="cocode">公司別</param>
    /// <param name="OldASNO">資產編號</param>
    /// <param name="OldSealTakeDate">資產處分日期</param>
    public string UpdateSetAsstatus(string FormInstID, string cocode, string OldASNO, string OldSealTakeDate)
    {
        // 建立 SQL 更新語法
        string sql = @"
    BEGIN
        UPDATE dfx075
        SET tak_no = :tak_no,
            takdate = :takdate,
            asstatus = :status
        WHERE asno = :asno
          AND eip_cocode = :cocode;
    END;";

        // 使用參數化查詢以避免 SQL Injection
        var parameters = new Dictionary<string, object>
        {
            { "tak_no", FormInstID },          // 新的 tak_no
            { "takdate", OldSealTakeDate },    // 新的 takdate
            { "status", 1 },                   // 將 asstatus 設定為 1
            { "asno", OldASNO },               // 條件中的 asno
            { "cocode", cocode }               // 條件中的 eip_cocode
        };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
            {
                // 執行查詢
                ee.ExecuteDataTable(sql, parameters);

                // 返回成功訊息
                return "更新成功";
            }
        }
        catch (Exception ex)
        {
            // 處理異常並返回錯誤訊息
            Console.WriteLine("Error updating dfx075: " + ex.Message);
            return "更新失敗: {ex.Message}";
        }
    }



    //    public string UpdateSetAsstatus(string FormInstID, string cocode, string OldASNO,string OldSealTakeDate)
    //    {
    //        // 去除 "(管制)" 並修剪輸入字串
    //        //string cleanedSealTypeName = OldSealTypeName.Trim().Replace("(管制)", "");

    //        // 建立 SQL 更新語法
    //        string sql = @"
    //        BEGIN
    //            UPDATE dfx075
    //            SET asstatus  = :status
    //            WHERE tak_no = :FormInstID
    //              AND takdate = :OldSealTakeDate
    //AND asno  = :asno
    //AND eip_cocode = :cocode;
    //        END;";

    //        // 使用參數化查詢以避免 SQL Injection
    //        var parameters = new Dictionary<string, object>
    //        {
    //            { "status", 1 }, // 將 asstatus 設定為 1
    //            { "tak_no", FormInstID },
    //            { "takdate", OldSealTakeDate },
    //            { "asno", OldASNO },
    //            { "cocode", cocode }
    //        };

    //        try
    //        {
    //            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
    //            {
    //                // 嘗試執行查詢並假設執行成功
    //                ee.ExecuteDataTable(sql, parameters);

    //                // 返回成功訊息
    //                return "更新成功";
    //            }
    //        }
    //        catch (Exception ex)
    //        {
    //            // 處理異常並返回錯誤訊息
    //            Console.WriteLine("Error updating dfx075: " + ex.Message);
    //            return "";
    //        }
    //    }



    /// <summary>
    /// 取得erp保管人設定
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="queryDesc">印鑑類別名稱</param>
    /// /// <param name="keeper">保管人腳色名稱</param>
    /// <returns>SealExclude(Y/N)</returns>
    public List<Dictionary<string, string>> GetERPKeeper(string cocode, string queryDesc, string keeper)
    {
        // 決定使用的連線字串
        var connString = cocode.Equals("Z", StringComparison.OrdinalIgnoreCase)
            ? ConnStringEnum.SJDBConnString
            : ConnStringEnum.TPDBConnString;

        var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

        var sql = string.Format(@"
    SELECT asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
    FROM dfx075
    WHERE eip_cocode='{0}' 
      AND asdesc='{1}'",
            cocode, queryDesc);

        var results = new List<Dictionary<string, string>>();

        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(connString))
        {
            using (var result = ee.ExecuteReader(sql))
            {
                while (result != null && result.Read())
                {
                    var row = new Dictionary<string, string>
                {
                    { "asno", result["asno"].ToString() },
                    { "asdesc", result["asdesc"].ToString() },
                    { "memo", result["memo"].ToString() },
                    { "get_memo", result["get_memo"].ToString() },
                    { "keepuser", result["keepuser"].ToString() },
                    { "empno", result["empno"].ToString() },
                    { "eip_cocode", result["eip_cocode"].ToString() },
                    { "showtext", result["showtext"].ToString() }
                };

                    // 查詢 empno 的中文姓名
                    var empno = result["empno"].ToString();
                    if (!string.IsNullOrEmpty(empno))
                    {
                        row.Add("empnamec_empno", GetEmployeeName(cocode, empno));
                    }

                    // 查詢 keepuser 的中文姓名
                    var keepuser = result["keepuser"].ToString();
                    if (!string.IsNullOrEmpty(keepuser))
                    {
                        row.Add("empnamec_keepuser", GetEmployeeName(cocode, keepuser));
                    }

                    results.Add(row);
                }
            }
        }

        return results;
    }

    /// <summary>
    /// 取得舊印章處理方式(保留)管制類別所選明細
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="queryDesc">印鑑類別名稱</param>
    public List<Dictionary<string, string>> GetOldSealTypeDetail(string cocode, string queryDesc)
    {
        //var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

        // 決定使用的連線字串
        var connString = cocode.Equals("Z", StringComparison.OrdinalIgnoreCase)
            ? ConnStringEnum.SJDBConnString
            : ConnStringEnum.TPDBConnString;

        var sql = string.Format(@"
    SELECT asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
    FROM dfx075
    WHERE eip_cocode='{0}' 
      AND asdesc='{1}'",
            cocode, queryDesc);

        var results = new List<Dictionary<string, string>>();

        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(connString))
        {
            using (var result = ee.ExecuteReader(sql))
            {
                while (result != null && result.Read())
                {
                    var row = new Dictionary<string, string>
                {
                    { "asno", result["asno"].ToString() },
                    { "asdesc", result["asdesc"].ToString() },
                    { "memo", result["memo"].ToString() },
                    { "get_memo", result["get_memo"].ToString() },
                    { "keepuser", result["keepuser"].ToString() },
                    { "empno", result["empno"].ToString() },
                    { "eip_cocode", result["eip_cocode"].ToString() },
                    { "showtext", result["showtext"].ToString() }
                };

                    // 查詢 empno 的中文姓名
                    var empno = result["empno"].ToString();
                    if (!string.IsNullOrEmpty(empno))
                    {
                        row.Add("empnamec_empno", GetEmployeeName(cocode, empno));
                    }

                    // 查詢 keepuser 的中文姓名
                    var keepuser = result["keepuser"].ToString();
                    if (!string.IsNullOrEmpty(keepuser))
                    {
                        row.Add("empnamec_keepuser", GetEmployeeName(cocode, keepuser));
                    }

                    results.Add(row);
                }
            }
        }

        return results;
    }
    /// <summary>
    /// 查詢員工姓名的輔助方法
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns>empnamec</returns>
    public string GetEmployeeName(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = "SELECT empnamec FROM dcd003$master WHERE cocode = :cocode AND empno = :empno";
            var sqlParams = new { cocode = cocode, empno = empno };
            var nameResult = ee.ExecuteDataTable(sql, sqlParams);
            if (nameResult.Rows.Count > 0)
            {
                return nameResult.Rows[0]["empnamec"].ToString();
            }
        }
        return ""; // 若查不到，則設為空字串
    }

    /// <summary>
    /// 查詢TOPCO_SYS CFO財務長角色(MemberEmpNo)
    /// </summary>
    /// <param name="cocode">公司別</param>
    public string GetMemberEmpNo(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                                select MemberEmpNo from APP_BPROLE where CoCode = '{0}' and BPRoleID = 'CFO'
        ", cocode);

            var nameResult = ee.ExecuteDataTable(sql);

            if (nameResult.Rows.Count > 0)
            {
                return nameResult.Rows[0]["MemberEmpNo"].ToString();
            }
        }
        return ""; // 若查不到，則設為空字串
    }
    /// <summary>
    /// 查詢TOPCO_SYS CFO_Keeper財務長印鑑實際保管人(MemberEmpNo)
    /// </summary>
    /// <param name="cocode">公司別</param>
    public string GetCFOKeeperMemberEmpNo(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                                select MemberEmpNo from APP_BPROLE where CoCode = '{0}' and BPRoleID = 'CFO_Keeper'
        ", cocode);

            var nameResult = ee.ExecuteDataTable(sql);

            if (nameResult.Rows.Count > 0)
            {
                return nameResult.Rows[0]["MemberEmpNo"].ToString();
            }
        }
        return ""; // 若查不到，則設為空字串
    }

    //public List<Dictionary<string, string>> GetERPKeeper(string cocode, string queryDesc, string keeper)
    //{
    //    var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

    //    var sql = string.Format(@"
    //    SELECT asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
    //    FROM dfx075
    //    WHERE eip_cocode='{0}' 
    //      --AND asstatus='0' 
    //      AND asdesc='{1}'",
    //        cocode, queryDesc);

    //    //    var sql = string.Format(@"
    //    //SELECT asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo AS showtext
    //    //FROM dfx075
    //    //WHERE eip_cocode = '{0}' 
    //    //  --AND asstatus = '0' 
    //    //  AND asdesc = '{1}'
    //    //  AND asno = (SELECT MAX(asno) 
    //    //              FROM dfx075 
    //    //              WHERE eip_cocode = '{0}' 
    //    //                --AND asstatus = '0' 
    //    //                AND asdesc = '{1}')",
    //    //cocode, queryDesc);




    //    //if (!string.IsNullOrEmpty(KeeperVal))
    //    //{
    //    //    sql += string.Format(" AND KEEPUSER='{0}' ", KeeperVal);
    //    //}

    //    //sql += " ORDER BY asno";

    //    var results = new List<Dictionary<string, string>>();

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
    //    {
    //        using (var result = ee.ExecuteReader(sql))
    //        {
    //            while (result != null && result.Read())
    //            {
    //                var row = new Dictionary<string, string>
    //            {
    //                { "asno", result["asno"].ToString() },
    //                { "asdesc", result["asdesc"].ToString() },
    //                { "memo", result["memo"].ToString() },
    //                { "get_memo", result["get_memo"].ToString() },
    //                { "keepuser", result["keepuser"].ToString() },
    //                { "empno", result["empno"].ToString() },
    //                { "eip_cocode", result["eip_cocode"].ToString() },
    //                { "showtext", result["showtext"].ToString() }
    //            };
    //                results.Add(row);
    //            }
    //        }
    //    }

    //    return results;
    //}


    //public string GetERPKeeper(string cocode, string queryDesc, string keeper)
    //{
    //    var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

    //    var sql = string.Format(@"
    //    SELECT asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
    //    FROM dfx075
    //    WHERE eip_cocode='{0}' 
    //      --AND asstatus='0' 
    //      AND asdesc='{1}'",
    //        cocode, queryDesc);

    //    if (!string.IsNullOrEmpty(KeeperVal))
    //    {
    //        sql += string.Format(" AND KEEPUSER='{0}' ", KeeperVal);
    //    }

    //    sql += " ORDER BY asno"; // 添加排序

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
    //    {
    //        using (var result = ee.ExecuteReader(sql))
    //        {
    //            if (result != null && result.Read()) // 檢查是否有行
    //            {
    //                var sealExcludes = new List<string>();
    //                do
    //                {
    //                    sealExcludes.Add(result["showtext"].ToString());
    //                }
    //                while (result.Read()); // 繼續讀取數據

    //                return string.Join(", ", sealExcludes); // 返回结果
    //            }
    //            return "N"; // 没有结果时返回"N"
    //        }
    //    }
    //}


    /// <summary>
    /// 取得erp保管人工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="queryDesc">印鑑類別名稱</param>
    /// /// <param name="keeper">保管人腳色名稱</param>
    /// <returns>empnamec</returns>
    public KeeperInfo GetERPKeeperNo(string cocode, string queryDesc, string keeper)
    {
        // 如果 cocode 或 keeper 为 null、空或 "undefined"，直接返回默认值
        if (string.IsNullOrEmpty(cocode) || string.IsNullOrEmpty(keeper) || cocode == "undefined" || keeper == "undefined")
        {
            return new KeeperInfo
            {
                EmpName = "參數無效",
                KeeperVal = string.Empty
            };
        }



        // 獲取 KeeperVal（員工編號）
        var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

        // 如果 KeeperVal 为 null 或空，直接返回默认值
        if (string.IsNullOrEmpty(KeeperVal))
        {
            return new KeeperInfo
            {
                EmpName = "未找到對應員工",
                KeeperVal = string.Empty
            };
        }

        // 查询员工姓名
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"SELECT empnamec 
                    FROM dcd003$master 
                    WHERE cocode = :cocode AND empno = :empno";

            var sqlParams = new { cocode = cocode, empno = KeeperVal };
            var dataTable = ee.ExecuteDataTable(sql, sqlParams);

            // 检查数据是否存在
            if (dataTable.Rows.Count > 0)
            {
                return new KeeperInfo
                {
                    EmpName = dataTable.Rows[0]["empnamec"].ToString(),
                    KeeperVal = KeeperVal
                };
            }
            else
            {
                // 返回 KeeperVal 和默认 empnamec
                return new KeeperInfo
                {
                    EmpName = "员工姓名未找到",
                    KeeperVal = KeeperVal
                };
            }
        }
    }


    public class KeeperInfo
    {
        public string EmpName { get; set; } // 默認值為空字符串
        public string KeeperVal { get; set; } // 默認值為空字符串
    }

    /// <summary>
    /// 取得dfx075Keepuser工號
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="queryDesc">印鑑類別名稱</param>
    /// <returns>empnamec</returns>
    public KeeperInfoNo Getdfx075Keepuser(string cocode, string queryDesc)
    {
        // 決定使用的連線字串
        var connString = cocode.Equals("Z", StringComparison.OrdinalIgnoreCase)
            ? ConnStringEnum.SJDBConnString
            : ConnStringEnum.TPDBConnString;

        // 获取 KeeperVal（員工編號）
        //var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

        // 如果 queryDesc 为 null 或空，直接返回默認值
        if (string.IsNullOrEmpty(queryDesc))
        {
            return new KeeperInfoNo
            {
                Keepuser = "未找到對應員工",
                //QueryDesc = string.Empty
            };
        }

        // 查詢工號
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(connString))
        {
            var sql = @"SELECT keepuser 
                    FROM dfx075 
                    WHERE eip_cocode = :Cocode AND asdesc = :QueryDesc";

            var sqlParams = new { Cocode = cocode, QueryDesc = queryDesc };
            var dataTable = ee.ExecuteDataTable(sql, sqlParams);

            // 检查数据是否存在
            if (dataTable.Rows.Count > 0)
            {
                return new KeeperInfoNo
                {
                    Keepuser = dataTable.Rows[0]["keepuser"].ToString(),
                    //KeeperVal = KeeperVal
                };
            }
            else
            {
                // 返回 KeeperVal 和默认 empnamec
                return new KeeperInfoNo
                {
                    Keepuser = "員工姓名未找到",
                    //KeeperVal = KeeperVal
                };
            }
        }
    }


    public class KeeperInfoNo
    {
        //public string EmpName { get; set; } // 默认值为空字符串
        public string Keepuser { get; set; } // 默认值为空字符串
    }


    //public string GetERPKeeperNo(string cocode, string queryDesc, string keeper)
    //{
    //    var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);//腳色取得工號
    //    //工號取得姓名RETuRN
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var sql = string.Format(@"Select empnamec from dcd003$master where cocode=:cocode and empno=:empno");
    //        var sqlParams = new { cocode = cocode, empno = KeeperVal };
    //        return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["empnamec"].ToString();
    //    }

    //}


    public DataTable GetFRM023R1(string cocode, string sealType, string sealName)
    {
        var sql = string.Format(@"
        SELECT SealNo, Keeper
        FROM frm023_r1 
        WHERE cocode='{0}' 
          AND sealtype='{1}' 
          AND sealname='{2}'",
            cocode, sealType, sealName);

       

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
            //var result = ee.ExecuteScalar(sql);
            //return result != null ? result.ToString() : "N";
        }
    }
    public string GetSealExclude(string cocode, string sealType, string sealNo, string sealName, string keeper)
    {
        var sql = string.Format(@"
        SELECT SealExclude 
        FROM frm023_r1 
        WHERE cocode='{0}' 
          AND sealtype='{1}' 
          AND sealno='{2}' 
          AND sealname='{3}'",
            cocode, sealType, sealNo, sealName);

        if (string.IsNullOrWhiteSpace(keeper))
        {
            sql += " AND keeper IS NULL ORDER BY sealno";
        }
        else
        {
            sql += string.Format(" AND keeper='{0}' ORDER BY sealno", keeper);
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "N";
        }
    }
    /// <summary>
    /// 檢查舊印處理-管制類別所選印鑑的唯一
    /// </summary>
    /// <returns>Y/N</returns>
    public string GetSealExcludeOldSealTypeUse(string cocode, string sealType, string sealNo)
    {
        var sql = string.Format(@"
        SELECT SealExclude 
        FROM frm023_r1 
        WHERE cocode='{0}' 
          AND sealtype='{1}' 
          AND sealno='{2}'
",
            cocode, sealType, sealNo);

        //if (string.IsNullOrWhiteSpace(keeper))
        //{
        //    sql += " AND keeper IS NULL ORDER BY sealno";
        //}
        //else
        //{
        //    sql += string.Format(" AND keeper='{0}' ORDER BY sealno", keeper);
        //}

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "N";
        }
    }
    /// <summary>
    /// 取得印鑑序號
    /// </summary>
    /// <returns>印鑑序號</returns>
    public string GetSealNo(string cocode, string sealType, string sealName)
    {
        var sql = string.Format(@"
        SELECT SealNo 
        FROM frm023_r1 
        WHERE cocode='{0}' 
          AND sealtype='{1}' 
          AND sealname='{2}'",
            cocode, sealType, sealName);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : null; // 若無結果回傳 null
        }
    }

    /// <summary>
    /// 取得階層主管印鑑簽核層級C
    /// </summary>
    /// <returns>CheckLeader印鑑簽核層級 </returns>
    public string GetCheckLeader(string cocode, string ApplySealName)
    {
        var sql = string.Format(@"
        SELECT CheckLeader  
        FROM frm023_r1 
        WHERE CoCode='{0}' 
          AND SealName='{1}'",
            cocode, ApplySealName);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : null; // 若無結果回傳 null
        }
    }
    /// <summary>
    /// 取得印鑑類別核准主管簽核層級D
    /// </summary>
    /// <returns>CheckLeader印鑑簽核層級 </returns>
    public string GetApproveTypeBPROLE(string cocode, string ApplySealName)
    {
        // 查詢 ApproveType 和 ApproveLeaderee1
        var sql = string.Format(@"
        SELECT ApproveType, ApproveLeaderee1
        FROM frm023_r1
        WHERE CoCode = '{0}'
          AND SealName = '{1}'
          AND SealType = 'Control'",
            cocode, ApplySealName);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var dt = ee.ExecuteDataTable(sql); // 執行查詢並取得結果表格
            if (dt.Rows.Count > 0)
            {
                var approveType = dt.Rows[0]["ApproveType"] != DBNull.Value ? dt.Rows[0]["ApproveType"].ToString() : null;
                var approveLeaderee1 = dt.Rows[0]["ApproveType"] != DBNull.Value ? dt.Rows[0]["approveLeaderee1"].ToString() : null;
                if (approveType == "BPCHAIN")
                {
                    // 如果 ApproveType 是 BPCHAIN，返回 ApproveLeaderee1
                    //return dt.Rows[0]["ApproveLeaderee1"] != DBNull.Value ? dt.Rows[0]["ApproveLeaderee1"].ToString() : null;
                    return approveLeaderee1;
                }
                else
                {
                    // 否則返回 ApproveType
                    //return approveType;
                    // 如果 ApproveType 是 BPROLE，返回 ApproveLeaderee1, ApproveType
                    return string.Format("{0}, {1}", approveLeaderee1, approveType);
                    //return approveLeaderee1;
                }
            }
        }

        // 若無結果，返回 null
        return null;
    }


    /// <summary>
    /// 取得承辦刻印人員ID
    /// </summary>
    /// <returns>工號</returns>
    public string GetInChargePersonNo_R2(string departmentID)
    {
        var sql = string.Format(@"
            SELECT InChargePersonNo 
            FROM frm023_r2
            WHERE DepartmentID='{0}' 
    ",
            departmentID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : null; // 若無結果回傳 null
        }
    }


    /// <summary>
    /// 查詢印鑑資料是否是原始申請-新創公司
    /// </summary>
    /// <returns>新創公司(Y/N)</returns>
    public string GetNewCompanyUse(string cocode, string sealType, string sealName)
    {
        var sql = string.Format(@"
        SELECT NewCompanyUse 
        FROM frm023_r1 
        WHERE cocode='{0}' 
          AND sealtype='{1}' 
          AND sealname='{2}'
AND Keeper<>'NULL'",
            cocode, sealType, sealName);

        //不可包含[(管制)發票章]

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : null; // 若無結果回傳 null
        }
    }

    public string CheckSealNoExistsInFRM023_R3(string sealNo, string cocode)
    {
        if (sealNo == null)
        {
            return "N"; // 如果 SealNo 為空，直接回傳 N
        }

        var sql = string.Format(@"
        SELECT COUNT(1) 
        FROM frm023_r3 
        WHERE ApplySeal='{0}' 
          AND CoCode='{1}'",
            sealNo, cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return (result != null && Convert.ToInt32(result) > 0) ? "Y" : "N"; // 若存在符合資料則回傳 Y，否則回傳 N
        }
    }


    //public string GetSealNo(string cocode, string sealType, string sealName)
    //{
    //    var sql = string.Format(@"
    //    SELECT SealNo 
    //    FROM frm023_r1 
    //    WHERE cocode='{0}' 
    //      AND sealtype='{1}' 
    //      AND sealname='{2}'",
    //        cocode, sealType, sealName);

    //    //if (string.IsNullOrWhiteSpace(keeper))
    //    //{
    //    //    sql += " AND keeper IS NULL ORDER BY sealno";
    //    //}
    //    //else
    //    //{
    //    //    sql += string.Format(" AND keeper='{0}' ORDER BY sealno", keeper);
    //    //}

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var result = ee.ExecuteScalar(sql);
    //        return result != null ? result.ToString() : "N";
    //    }
    //}



    /// <summary>
    /// 取得保管人者資料
    /// </summary>
    /// <returns>保管人資料</returns>
    public DataTable GetKeeper()
    {
        var sql = string.Format(@"
                        select A.deptno,B.deptabbv,A.empno,A.empnamec empdata,A.empnamec,A.empno,B.cocode empvalues
from dcd003$master A,dcd002$master B 
where A.cocode=B.cocode and A.deptno=B.deptno and A.quitdate is null and A.estatus in ('1','2') 
order by A.cocode,A.deptno,A.empno
");

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 取得原保管人者資料
    /// </summary>
    /// <returns>原保管人資料</returns>
    public DataTable GetOldKeeperChangeTest(string cocode, string queryDesc, string keeper)
    {
        //    var sql = string.Format(@"SELECT  asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
        //    FROM dfx075
        //    WHERE eip_cocode='A'
        //");

        var KeeperVal = _procSrv.GetBPRoleUser(cocode, keeper);

        //    var sql = string.Format(@"
        //SELECT  asno, asdesc, memo, get_memo, keepuser, empno,keepuser, eip_cocode, '(' || asno || ')' || memo as showtext
        //FROM dfx075
        //WHERE eip_cocode='{0}' 
        //  AND asdesc='{1}' AND keepuser = '{2}'",
        //        cocode, queryDesc, KeeperVal);

        var sql = string.Format(@"
    SELECT  asno, asdesc, memo, get_memo, keepuser, empno,keepuser, eip_cocode, '(' || asno || ')' || memo as showtext
    FROM dfx075
    WHERE eip_cocode='{0}' 
      AND asdesc='{1}' AND keepuser = '{2}'",
            cocode, queryDesc, keeper);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetOldKeeperChange(string cocode, string queryDesc, string keeper)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = @"
SELECT  asno, asdesc, memo, get_memo, keepuser, empno,keepuser, eip_cocode, '(' || asno || ')' || memo as showtext
    FROM dfx075
    WHERE eip_cocode=:CoCode
      AND asdesc=:QueryDesc AND keepuser =:Keeper
";

            var sqlParams = new { CoCode = cocode, QueryDesc = queryDesc, Keeper = keeper };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public DataTable GetOldKeeper(string cocode)
    {
        var sql = string.Format(@"SELECT  asno, asdesc, memo, get_memo, keepuser, empno, eip_cocode, '(' || asno || ')' || memo as showtext
            FROM dfx075
             WHERE eip_cocode='{0}' 
        ", cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //public DataTable GetOldKeeper()
    //{
    //    var sql = string.Format(@"
    //                        select A.deptno,B.deptabbv,A.empno,A.empnamec empdata,A.empnamec,A.empno,B.cocode empvalues
    //from dcd003$master A,dcd002$master B 
    //where A.cocode=B.cocode and A.deptno=B.deptno and A.quitdate is null and A.estatus in ('1','2') 
    //order by A.cocode,A.deptno,A.empno
    //");

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        return ee.ExecuteDataTable(sql);
    //    }
    //}

    /// <summary>
    /// 取得印鑑類別資料清單
    /// </summary>
    /// <returns>印鑑類別資料清單</returns>
    public IEnumerable<FRM023_R1> GetR1TYPE(string cocode)
    {
        var sql = "";
        IEnumerable<FRM023_R1> result;

        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = @"SELECT SealType, SealNo, SealName
                FROM FRM023_R1
                WHERE CoCode = @cocode
                ORDER BY SealNo";
            result = ee.Query<FRM023_R1>(sql, sqlParams);

            if (!result.Any())
            {
                throw new Exception("資料庫未返回任何資料，請檢查資料庫或參數");
            }
        }

        return result;
    }




    //public IEnumerable<FRM023_R1> GetR1TYPE(string cocode)
    //{
    //    var sql = "";
    //    var result = new List<FRM023_R1>().AsEnumerable();

    //    if (!result.Any())
    //    {
    //        throw new Exception("資料庫未返回任何資料，請檢查資料庫或參數");
    //    }
    //    var sqlParams = new { cocode = cocode };
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        sql = string.Format(@"select SealType, SealNo, SealName
    //              FROM FRM023_R1 
    //              where CoCode = 'A'
    //              ORDER BY sealNo");

    //        result = ee.Query<FRM023_R1>(sql, sqlParams);
    //    }

    //    return result;
    //}

    //public DataTable GetR1TYPE(string cocode)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sql = string.Format(@"
    //                            select SealType, SealNo, SealName from FRM023_R1 where CoCode = '{0}' order by  sealNo
    //    ", cocode);

    //        return ee.ExecuteDataTable(sql);

    //    }

    //}

    /// <summary>
    /// 取得承辦刻印單位
    /// </summary>
    /// <returns>印鑑類別資料清單</returns>
    public DataTable GetR12YPE()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM023_R2 order by  DepartmentID
        ");

            return ee.ExecuteDataTable(sql);

        }

    }
    /// <summary>
    /// 取得管制類別
    /// </summary>
    /// <returns>印鑑類別資料清單</returns>
    public DataTable GetOldSealTypeFromR1(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM023_R1 where CoCode = '{0}' and SealType='Control' and RemakeCanKeep='Y'  order by  sealNo
        ", cocode);

            return ee.ExecuteDataTable(sql);

        }

    }
    /// <summary>
    /// 取得階層主管的簽核資訊D
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form023Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList = new List<string>();
        var bpChainId = "supers-1";//執行長級
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var appendUserId = "";
        //var appendUserIdList = new List<string>();
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";

        var checkVal = formData.FRM023.IsGroupProject;//是否勾選集團專案
        //預設簽核至董事長
        //appendUserIdList.Add(chairman);

        var DocumentTypeIdVal = formData.FRM023.DocumentTypeId;

        if (checkVal == "Y")//勾選集團專案要簽核崇越董事長
        {
            appendUserId = _procSrv.GetBPRoleUser("A", "Chairman");
        }
        else 
        {
            //如果有勾選集團專案就執行集團專案流程：預設+崇越董事長(00003)，未勾選在按照底下判斷
            if (formData.APP_EFORM_COMMON.Cocode == "J10" || formData.APP_EFORM_COMMON.Cocode == "J17" || formData.APP_EFORM_COMMON.Cocode.Contains("H"))
            {
                bpChainId = "supers-0"; //J10、J17、H預設董事長
            }
        }
        



        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();


        //將撈取的人重新排序，這作法為了確保集董在最後一個簽核
        if (foodchainuserlist.Contains(groupChairman))
        {
            foodchainuserlist.RemoveAll(x => x == groupChairman);
            foodchainuserlist.Add(groupChairman);
        }
        //策略長室流程，先帶入申請人和階層主管原本簽核人的第一位
        bpchainnextuser = foodchainuserlist[0];
        nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
        nextUsersList.Add(nextUser);
        for (var i = 0; i < foodchainuserlist.Count(); i++)
        {
            //原本簽核人非最後一位簽核人，假設有ABC三個簽核人，就是要跑AB、再跑BC，一個是現在簽核人currentuser，另一個是下一位簽核人bpchainnextuser
            if (!i.Equals(foodchainuserlist.Count() - 1))
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = foodchainuserlist[i + 1];
            }
            //原本簽核人為最後一位簽核人
            else
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = "";
            }
            //將上述的值帶入跑策略長室流程
            nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
            //跑完後有下一位簽核人就加入
            if (!string.IsNullOrEmpty(nextUser))
            {
                nextUsersList.Add(nextUser);
            }
        }
        if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10")))
        {
            /// 再將列表做重新排序，集董一定要在最後一個
            if (nextUsersList.Contains(groupChairman))
            {
                // 先將集董添加到最後
                nextUsersList.Remove(groupChairman);
                nextUsersList.Add(groupChairman);
                // 移除排序後的第一個集董（即之前的第一個位置）
                nextUsersList.Remove(groupChairman);
            }

        }
        else {
            //然後將簽核人list做重複過濾
            nextUsersList = nextUsersList.Distinct().ToList();
            //再將列表做重新排序，集董一定要在最後一個
            if (nextUsersList.Contains(groupChairman))
            {
                nextUsersList.RemoveAll(x => x == groupChairman);
                nextUsersList.Add(groupChairman);
            }

        }
        
        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());


        //20240327加上公司別H、H01
        if (checkVal != "Y")//勾選集團專案要簽核崇越董事長
        {
            //非集團專案才變更簽核層級
            if (formData.APP_EFORM_COMMON.Cocode.Contains("H"))
            {
                if (DocumentTypeIdVal == "A")
                { //公函 總經理
                    bpChainId = "supers-3";
                    nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
                }

            }
        }
        
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }


    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(Form023Data formData, params string[] removeValues)
    {
        var nextUser = _projSrv.GetSignUsers(new ProjectQueryModel
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode,
            ProjId = formData.FRM023.ProjNo
        }, FORM_ID);

        return nextUser.RemoveRepeatSigner(removeValues);
    }

/// <summary>
/// 取得專案簽核人員資料
/// </summary>
/// <param name="formData"></param>
/// <returns></returns> 
private string GetProjectData(Form023Data formData, UserInfoModel loginUser)
    {
        var empnos = "";
        var msg = "";
        var msgresult = "";
        List<string> list = new List<string>();
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
        object postdata = new { ProjNo = formData.FRM023.ProjNo };
        try
        {
            var postapi = _commonSrv.PostAPI(formData.APP_EFORM_COMMON.ApplyEmpNo, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
            if (postapi)
            {
                JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
                jsonTextReader.SupportMultipleContent = true;
                if (jsonTextReader.Read())
                {
                    var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
                    if (data["ResponseData"] != null)
                    {
                        var responsedata = data["ResponseData"].ToString();
                        var ProjEmpNoData = JsonConvert.DeserializeObject<ProjEmpNoObj[]>(responsedata);
                        foreach (var item in ProjEmpNoData)
                        {
                            list.Add(item.EmpNo);
                        }
                        empnos = string.Join(";", list);
                    }
                }
            }
            else
            {
                msg = result;
                _logSrv.Log(LogLevel.Information, result);
            }
        }
        catch (Exception ex)
        {
            msg = ex.Message;
            _logSrv.Log(LogLevel.Information, ex);
        }

        if (!string.IsNullOrEmpty(msg))
            msgresult = empnos + "_" + msg;
        else
            msgresult = empnos;

        return msgresult;
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊A
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form023Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }


    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form023Data formData, UserInfoModel loginUser)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationD(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }


}