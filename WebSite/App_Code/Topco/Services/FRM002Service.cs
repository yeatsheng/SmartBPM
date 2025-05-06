using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Xml;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System;

/// <summary>
/// FRM002Service 的摘要描述
/// </summary>
public class FRM002Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "002";
    private readonly ProjectService _projSrv;
    public FRM002Service(IDbService dbSrv)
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

    //取得年度可用總金額
    public string GetYearSubsidy(string cocode, string DClass)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            // 先嘗試使用原始 cocode 查詢
            var sql = string.Format(@"
            SELECT TOP 1 SubsidyMax FROM FRM002_R1
            WHERE cocode = '{0}'
            AND DClassMin <= '{1}'
            AND '{1}' <= DClassMax
            AND XStatus = 'Y'
            ORDER BY SubsidyMin
", cocode, DClass);

            var result = ee.ExecuteScalar(sql);

            // 如果沒有找到結果，則使用 '*' 作為 cocode 再查詢一次
            if (result == null)
            {
                sql = string.Format(@"
                SELECT TOP 1 SubsidyMax FROM FRM002_R1
                WHERE cocode = '*'
                AND DClassMin <= '{0}'
                AND '{0}' <= DClassMax
                AND XStatus = 'Y'
                ORDER BY SubsidyMin
", DClass);

                result = ee.ExecuteScalar(sql);
            }

            //return result != null ? string.Format("{0:N0}", Convert.ToDecimal(result)) : string.Empty;

            return result != null ? result.ToString() : string.Empty;
        }
    }
    //取得階層主管簽核(C)
    public string GetBPChain(string dclassVal, int ApplySubsidyVal, string cocodeVal)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            // 先嘗試使用原始 cocode 查詢
            var sql = string.Format(@"
            SELECT TOP 1 BPChainID FROM FRM002_R1
            WHERE DClassMin  <= '{0}'
            AND '{0}' <= DclassMax
            AND SubsidyMin <= {1}
            AND {1} <= SubsidyMax
            AND XStatus = 'Y'
            AND cocode= '{2}'

", dclassVal, ApplySubsidyVal, cocodeVal);

            var result = ee.ExecuteScalar(sql);

            // 如果沒有找到結果，則使用 '*' 作為 cocode 再查詢一次
            if (result == null)
            {
                sql = string.Format(@"
                SELECT TOP 1 BPChainID FROM FRM002_R1
                WHERE cocode = '*'
            AND DClassMin  <= '{0}'
            AND '{0}' <= DclassMax
            AND SubsidyMin <= {1}
            AND ({1} <= SubsidyMax or SubsidyMax is null)
            AND XStatus = 'Y'
", dclassVal, ApplySubsidyVal);

                result = ee.ExecuteScalar(sql);
            }

            //return result != null ? string.Format("{0:N0}", Convert.ToDecimal(result)) : string.Empty;

            return result != null ? result.ToString() : string.Empty;
        }
    }

    //累計補助金額
    public string GetAccumulatedSubsidy(string cocode,string year1, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var year = "2025";

            var sql = string.Format(@"
            SELECT SUM(FEE4) AS COST FROM Edureport
            WHERE cocode = '{0}'
            AND CONVERT(VARCHAR(20),DATE1,112) LIKE '%{1}%'
            AND EMPNO = '{2}'
", cocode, year1, empno);

            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : string.Empty;
        }
    }

    //本年度已修習學分
    public string GetCreditsEarned(string cocode, int year1, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = "";
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
        
                //正式區
                sql = string.Format(@"
                SELECT Credits_ThisYear FROM [10.129.1.178].[TrainingASP3].[dbo].[V_TopcoEmpSumTrainingScore]
                WHERE EmployeeID  = '{0}'
                AND PassYear = '{1}'
", empno, year1);
            }
            else
            {
                // 測試區沒有連線資訊
                // 測試區直接回傳 0，不撈取 SQL
                return "0";

            }

            var result = ee.ExecuteScalar(sql);
            // 如果 result 為 null 或空值，則回傳 "0"
            return result != null ? result.ToString() : "0";

            //var result = ee.ExecuteScalar(sql);
            //return result != null ? result.ToString() : string.Empty;
        }
    }

    /// <summary>
    /// 取得備註人力資源一部承辦人員
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string HR_Assist3(string coCode)
    {
        try
        {
            var Assist3Empno = _procSrv.GetBPRoleUser(coCode, "HR_Assist3");
            if (string.IsNullOrEmpty(Assist3Empno))
            {
                return "未設定 HR_Assist3";
            }

            var EmpName = GetEmpName(coCode, Assist3Empno);
            return string.IsNullOrEmpty(EmpName) ? "未找到對應人員" : EmpName;
        }
        catch (Exception ex)
        {
            // 記錄錯誤日誌，避免影響系統運行
            //LogError("HR_Assist3", ex);
            return "系統錯誤，請聯絡管理員";
        }
    }

    /// <summary>
    /// 取得中文姓名資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public string GetEmpName(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"Select empnamec from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["empnamec"].ToString();
        }
    }
    /// <summary>
    /// 檢核申請人是否須考核且考核通過
    /// </summary>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public string GetHIREDATE(string cocode, string empno)
    {

        //若值為空或NULL，表示無須考核或考核通過，不繼續執行；若有值，表示在試用期內，RETURN Y往下執行2.
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"
            SELECT HIREDATE 
            FROM dcd003$master 
            WHERE ESTATUS <> '3' 
              AND QUITDATE IS NULL 
              AND CERTIFICATE = 'Y' 
              AND PASS IS NULL 
              AND CERT_DATE1 < TO_CHAR(SYSDATE, 'yyyyMMdd') 
              AND cocode = :cocode 
              AND empno = :empno";

            var sqlParams = new { cocode = cocode, empno = empno };
            var dt = ee.ExecuteDataTable(sql, sqlParams);

            if (dt.Rows.Count > 0 && dt.Rows[0]["HIREDATE"] != DBNull.Value)
            {
                return "Y";
            }

            return string.Empty;
        }
    }



    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form002Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管簽核至BPChainID層級
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetR1_BPChainID(string cocode, string DClass)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            // 先嘗試使用原始 cocode 查詢
            var sql = string.Format(@"
            SELECT TOP 1 BPChainID FROM FRM002_R1
            WHERE cocode = '{0}'
            AND DClassMin <= '{1}'
            AND '{1}' <= DClassMax
            AND XStatus = 'Y'
            
", cocode, DClass);

            var result = ee.ExecuteScalar(sql);

            // 如果沒有找到結果，則使用 '*' 作為 cocode 再查詢一次
            if (result == null)
            {
                sql = string.Format(@"
                SELECT TOP 1 BPChainID FROM FRM002_R1
                WHERE cocode = '*'
                AND DClassMin <= '{0}'
                AND '{0}' <= DClassMax
                AND XStatus = 'Y'

", DClass);

                result = ee.ExecuteScalar(sql);
            }

            //return result != null ? string.Format("{0:N0}", Convert.ToDecimal(result)) : string.Empty;

            return result != null ? result.ToString() : string.Empty;
        }
    }

    /// <summary>
    /// 取得G-教育訓練承辦
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(Form002Data formData)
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
        else {
            // 預設：簽核角色：HR_Assist3
            receiver = _procSrv.GetBPRoleUser(cocodeVal, "HR_Assist3");
        }

        return receiver;
    }

    /// <summary>
    /// 取得D-教育訓練主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form002Data formData)
    {
        var receiverList = new List<string>();
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;

        //Z*、T01(上海崇耀)、T02(興業化學)、T04(崇菱化工)，教育訓練主管(簽核角色：Train) + 人事處主管(簽核角色：HR_Admin)
        //G*、T* 且非T01、T02和T04、J21(越頂)、US1(美國子公司)，人事處主管(簽核角色：HR_Admin)
        if (cocodeVal.StartsWith("Z") || cocodeVal == "T01" || cocodeVal == "T02" || cocodeVal == "T04")
        {
            receiverList.Add(_procSrv.GetBPRoleUser(cocodeVal, "Train")); // 教育訓練主管 (Train)
            receiverList.Add(_procSrv.GetBPRoleUser(cocodeVal, "HR_Admin")); // 人事處主管 (HR_Admin)
        }
        // G*、T* (但排除 T01、T02、T04)、J21、US1
        else if (cocodeVal.StartsWith("G") || (cocodeVal.StartsWith("T") && cocodeVal != "T01" && cocodeVal != "T02" && cocodeVal != "T04") || cocodeVal == "J21" || cocodeVal == "US1")
        {
            receiverList.Add(_procSrv.GetBPRoleUser(cocodeVal, "HR_Admin")); // 人事處主管 (HR_Admin)
        }
        else
        {
            //預設，A(崇越)公司的人力資源一部(00235)的部主管 + 人事處主管(簽核角色：HR_Admin)
            //select empno from dcd003$master where cocode='A' and quitdate is null and estatus <> '3' and deptno ='00235'

            //去叫Get235Empno執行sql，看return甚麼
            var deptVal = "00235";
            var dept235Leader = GetLeader("A", deptVal);

            receiverList.Add(dept235Leader);
            receiverList.Add(_procSrv.GetBPRoleUser(cocodeVal, "HR_Admin"));

        }

        // 過濾掉空值並合併結果
        return string.Join(";", receiverList.Where(r => !string.IsNullOrEmpty(r)));
        //return receiver;
    }
    /// <summary>
    /// 取得H-人事階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form002Data formData)
    {

        var receiver = "";
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;
        //if (string.IsNullOrEmpty(cocodeVal))
        //{
        //    return "未提供 CoCode";
        //}


        //預設，A(崇越)公司的人力資源一部(00235)的部主管 + 人事處主管(簽核角色：HR_Admin) 03911 +人事處主管(簽核角色：HR_Admin)在A(崇越)公司的直屬主管
        var deptnoVal = "00235";
        var dept235Leader = GetLeader("A", deptnoVal);
        
        //var dept235all = Get235Empno();
        var HR_Admin = _procSrv.GetBPRoleUser(cocodeVal, "HR_Admin");//人事處主管
        var leader = GetLeaderEmpno(HR_Admin);//人事處主管(簽核角色：HR_Admin)在A(崇越)公司的直屬主管

        //檢查上面回傳甚麼
        // 合併所有工號，過濾空值，並用 ; 分隔
        receiver = string.Join(";", new[] { dept235Leader, HR_Admin, leader }.Where(s => !string.IsNullOrEmpty(s)));


        return receiver;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊C
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form002Data formData)
    {
        var bpChainId = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); // 集董
        var ceo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"); // 執行長
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"); // 董事長
        var supers0NO6 = "00006";
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;
        var EmployeeStateIdVal = EmployeeStateId(formData.APP_EFORM_COMMON.ApplyEmpNo);
        var nextUsers = "";
        var nextUsersList = new List<string>();
        //var bpChainId = "supers-0";
        var gotoEList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"),
            supers0NO6
        };


        bpChainId = GetR1_BPChainID(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.Dclass);

        int isApprovedSubsidy = 0;
        int isAccumulatedSubsidy = 0;
        int isYearSubsidy = 0;
        int isApplySubsidy = 0;

        int.TryParse(formData.FRM002.ApprovedSubsidy, out isApprovedSubsidy);   // 核定補助金額
        int.TryParse(formData.FRM002.AccumulatedSubsidy, out isAccumulatedSubsidy); // 累計補助金額
        int.TryParse(formData.FRM002.YearSubsidy, out isYearSubsidy);         // 年度可用總金額
        int.TryParse(formData.FRM002.ApplySubsidy, out isApplySubsidy); //申請補助金額

        //條件1公司別判斷移除
        //if (!cocodeVal.StartsWith("Z") && !cocodeVal.StartsWith("T") && !cocodeVal.StartsWith("G") && cocodeVal != "J21" && cocodeVal != "US1")
        if (isApprovedSubsidy > 0) //條件2：「核定補助金額」超過0元
        {
            //申請補助金額>年度可用金額(參照測試案例，新增此項條件)
            //核定補助金額=申請補助金額

            // 條件3：新增條件：累計補助金額 + 核定補助金額 是否大於 年度可用總金額
            if (((isAccumulatedSubsidy + isApprovedSubsidy) > isYearSubsidy) || (isApplySubsidy > isYearSubsidy))
            {
                if (isApplySubsidy > 0)//條件4：「申請補助金額」超過0元
                {
                    bpChainId = "supers-0";
                    nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

                    // 簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
                    var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
                    // 分割現有 nextUsers 並移除空值
                    var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
                    // 如果尚未包含董事長才加入
                    if (!userList.Contains(chairman))
                    {
                        userList.Add(chairman);
                    }
                    //// 重組為字串
                    //nextUsers = string.Join(";", userList);

                    // 排序列表，如果有集董將 groupChairman 放在最後
                    if (userList.Contains(groupChairman))
                    {
                        userList.Remove(groupChairman); // 確保不重複
                        userList.Add(groupChairman);
                        // 重新組合為字串
                        nextUsers = string.Join(";", userList);
                    }

                    

                    //var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
                    //nextUsers += ";" + Chairman;

                }
                else {
                    nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

                }

            }
            else
            {

                //nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

            }
        }
        else
        {
            //加上R2表判斷，職等、ApplySubsidy申請的補助金、取得簽核層級
            //大於一萬supers-1  isApplySubsidy>10001
            //var cocodeVal = formData.APP_EFORM_COMMON.Cocode;

            var ApplySubsidyVal = isApplySubsidy;
            //var dclassVal = formData.APP_EFORM_COMMON.Dclass;
            var dclassVal = formData.APP_EFORM_COMMON.Dclass.ToString().PadLeft(2, '0');

            var BPChainID = GetBPChain(dclassVal, ApplySubsidyVal, cocodeVal);    
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, BPChainID, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

            // 分割現有 nextUsers 並移除空值
            var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
            // 排序列表，如果有集董將 groupChairman 放在最後
            if (userList.Contains(groupChairman))
            {
                userList.Remove(groupChairman); // 確保不重複
                userList.Add(groupChairman);
                // 重新組合為字串
                nextUsers = string.Join(";", userList);
            }
        }

        if (string.IsNullOrWhiteSpace(EmployeeStateIdVal))//(EmployeeStateIdVal == "")
        {
            //找無EmployeeStateId欄位或EmployeeStateId為空，表示該公司員工資料無上HRM，繼續執行STEP 2

            //如果RETURN Y 往下執行2=>簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
            var step2Val = GetHIREDATE(cocodeVal, formData.APP_EFORM_COMMON.ApplyEmpNo);
            if (step2Val == "Y")
            {
                bpChainId = "supers-0";
                nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

                // 簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
                var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
                // 將 nextUsers 轉為 List 並檢查是否已包含 Chairman
                var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
                if (!string.IsNullOrEmpty(Chairman) && !userList.Contains(Chairman))
                {
                    userList.Add(Chairman);
                }
                // 如果 userList 原本有 groupChairman，就把它移到最後
                if (!string.IsNullOrEmpty(groupChairman) && userList.Contains(groupChairman))
                {
                    userList.RemoveAll(u => u == groupChairman); // 移除所有出現的 groupChairman
                    userList.Add(groupChairman); // 加到最後
                }

                // 重組 nextUsers
                nextUsers = string.Join(";", userList);

            }

        }
        //EmployeeStateId欄位內容為EmployeeState1001，表示在試用期內，往下執行2.
        //EmployeeStateId欄位內容非EmployeeState1001，表示無須考核或考核通過，不繼續執行
        else if (EmployeeStateIdVal != "EmployeeState1001")
        {


        }
        else if (EmployeeStateIdVal == "EmployeeState1001")
        {
            //EmployeeStateId欄位內容為EmployeeState1001，表示在試用期內，往下執行2.
            //2.簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
            bpChainId = "supers-0";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

            // 簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
            var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
            // 將 nextUsers 轉為 List 並檢查是否已包含 Chairman
            var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
            if (!string.IsNullOrEmpty(Chairman) && !userList.Contains(Chairman))
            {
                userList.Add(Chairman);
            }
            // 如果 userList 原本有 groupChairman，就把它移到最後
            if (!string.IsNullOrEmpty(groupChairman) && userList.Contains(groupChairman))
            {
                userList.RemoveAll(u => u == groupChairman); // 移除所有出現的 groupChairman
                userList.Add(groupChairman); // 加到最後
            }

            // 重組 nextUsers
            nextUsers = string.Join(";", userList);

        }
        else { 
        
        }






        //找無XPASS1欄位 或 XPASS1欄位內容為N或空或NULL，表示在試用期內簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
        //if (XPASS1Val != "Y") {
        //    bpChainId = "supers-0";
        //    nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        //    // 簽核至「supers-0(董事長級)」+ 董事長(簽核角色：Chairman)
        //    var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        //    // 將 nextUsers 轉為 List 並檢查是否已包含 Chairman
        //    var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
        //    if (!string.IsNullOrEmpty(Chairman) && !userList.Contains(Chairman))
        //    {
        //        userList.Add(Chairman);
        //    }
        //    //// 處理 groupChairman：先移除，最後再加回
        //    //if (!string.IsNullOrEmpty(groupChairman))
        //    //{
        //    //    userList.RemoveAll(u => u == groupChairman); // 移除所有重複的集團董事長
        //    //    userList.Add(groupChairman); // 加到最後
        //    //}

        //    // 如果 userList 原本有 groupChairman，就把它移到最後
        //    if (!string.IsNullOrEmpty(groupChairman) && userList.Contains(groupChairman))
        //    {
        //        userList.RemoveAll(u => u == groupChairman); // 移除所有出現的 groupChairman
        //        userList.Add(groupChairman); // 加到最後
        //    }

        //    // 重組 nextUsers
        //    nextUsers = string.Join(";", userList);


        //    //nextUsers += ";" + Chairman;

        //}


        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        //申請人職等低於 6，且直屬主管非 集團董事長，當簽核流程到達集團董事長時，自動跳過該關卡

        var applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var checkGroupChairman = CheckSupervisorGCTest(formData, applyEmpNo); // 回傳 true 代表直屬主管有集團董事長

        int gradeValue;
        var dclass = formData.APP_EFORM_COMMON.Dclass;

        if (int.TryParse(dclass, out gradeValue))
        {
            // 如果申請人職等低於 6 且直屬主管非集團董事長，則從 nextUsers 刪除 groupChairman
            if (gradeValue < 6 && !checkGroupChairman)
            {
                var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();

                // 移除 groupChairman
                if (userList.Contains(groupChairman))
                {
                    userList.Remove(groupChairman);
                }

                // 重新組合成字串
                nextUsers = string.Join(";", userList);
            }
        }



        if (cocodeVal == "J10")
        {
            // 轉成列表進行操作
            var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
            // 如果不存在 groupChairman，則加入
            if (!userList.Contains(groupChairman) && !string.IsNullOrEmpty(groupChairman))
            {
                userList.Add(groupChairman);
            }
            // 如果存在 chairman，則移除
            if (userList.Contains(chairman) && !string.IsNullOrEmpty(chairman))
            {
                userList.Remove(chairman);
            }
            // 排序列表，將 groupChairman 放在最後
            userList.Remove(groupChairman); // 確保不重複
            userList.Add(groupChairman);
            // 重新組合為字串
            nextUsers = string.Join(";", userList);
        }

        
        
        return nextUsers;
    }

    /// <summary>
    /// 取得人力資源一部(00235)的部主管
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string Get235Empno()
    {
        string sql = @"
        SELECT empno 
        FROM dcd003$master 
        WHERE cocode = 'A' 
          AND quitdate IS NULL 
          AND estatus <> '3' 
          AND deptno = '00235'";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            DataTable dt = ee.ExecuteDataTable(sql);

            if (dt == null || dt.Rows.Count == 0)
            {
                return string.Empty; // 若無資料，回傳空字串
            }

            // 使用 LINQ 來將 empno 值轉為 ; 分隔的字串
            return string.Join(";", dt.AsEnumerable().Select(row => row["empno"].ToString()));
        }
    }
    /// <summary>
    /// 取得部門主管
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string GetLeader(string cocode, string deptno)
    {
        var sql = "select leader from DCD002$Master where cocode= :cocode and deptno= :deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return Convert.ToString(result);
        }
    }


    /// <summary>
    /// 取得A公司直屬主管
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string GetLeaderEmpno(string empno)
    {
        string sql = string.Format(@"
        SELECT LEADER 
        FROM dcd003$master 
        WHERE cocode = 'A' 
          AND quitdate IS NULL 
          AND estatus <> '3' 
          AND EMPNO = '{0}'
    ", empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                return dt.Rows[0]["LEADER"].ToString(); // 取第一列的 LEADER 值
            }
        }

        return string.Empty; // 若查無資料，回傳空字串
    }


    /// <summary>
    /// 檢查申請人直屬主管是否為集董
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool CheckSupervisorGC(Form002Data formData, UserInfoModel loginUser)
    {
        var result = true;
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var bpChainId = "supers-0";
        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();

        if (foodchainuserleaderlist[0].Contains(groupChairman))
        {
            result = false;
        }
        return result;
    }
    /// <summary>
    /// 檢查申請人直屬主管是否為集董
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool CheckSupervisorGCTest(Form002Data formData, string ApplyEmpNo)
    {
        var result = true;
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var bpChainId = "supers-0";
        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();

        if (foodchainuserleaderlist[0].Contains(groupChairman))
        {
            result = false;
        }
        return result;
    }

    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form002Data formData, UserInfoModel loginUser)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        //List<string> stationASigners = GetAllUsersInStationE(formData, loginUser).Split(';').ToList(); //高階主管簽核人員資料
        List<string> stationASigners = GetAllUsersInStationC(formData).Split(';').ToList(); //高階主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }

    /// <summary>
    /// 檢核是否在試用期內
    /// </summary>
    /// <param name="pEMPNO"></param>
    /// <returns></returns> 
    public string EmployeeStateId(string pEMPNO)
    {
        string resultStatus = "", errorMessage = "", url = "";
        string EmployeeStateId = "";

        try
        {
            // 判斷當前網址，選擇對應的 WebService URL
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
                // 正式區網址 http://10.129.1.153/hrws/efIntegration.asmx?op=GetEmployeeData
                url = string.Format("http://10.129.1.153/Hrws/efIntegration.asmx/GetEmployeeData?pEmployeeCode={0}", pEMPNO);
            }
            else
            {
                // 測試區網址
                url = string.Format("http://10.129.1.153/hrws_test/efIntegration.asmx/GetEmployeeData?pEmployeeCode={0}", pEMPNO);
            }

            // 調用 GetServiceResult 方法取得 DataTable
            DataTable dt = GetServiceResult(url, out resultStatus, out errorMessage);

            // 確保返回的 DataTable 非空且有資料
            if (dt != null && dt.Rows.Count > 0)
            {
                foreach (DataRow row in dt.Rows)
                {
                    // 取得 workingAgeBeginDate
                    if (dt.Columns.Contains("EmployeeStateId") && row["EmployeeStateId"] != DBNull.Value)
                    {
                        EmployeeStateId = row["EmployeeStateId"].ToString().Trim();
                        break; // 找到後直接跳出迴圈
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 記錄錯誤並返回錯誤訊息
            System.Diagnostics.Debug.WriteLine("Error in GetEmployType: " + ex.Message);
            return "Error: " + ex.Message;
        }

        return EmployeeStateId;
    }


    //public string GetXPASS1(string pEMPNO)
    //{
    //    string resultStatus = "", errorMessage = "", url = "";
    //    string XPASS1 = "";

    //    try
    //    {
    //        // 判斷當前網址，選擇對應的 WebService URL
    //        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
    //        if (currentUrl.Contains("portal.topco-global.com/bpm"))
    //        {
    //            // 正式區網址
    //            url = string.Format("http://10.129.1.153/Hrws/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode={0}&pStrWhere={1}", pEMPNO, "");
    //        }
    //        else
    //        {
    //            // 測試區網址
    //            url = string.Format("http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode={0}&pStrWhere={1}", pEMPNO, "");
    //        }

    //        // 調用 GetServiceResult 方法取得 DataTable
    //        DataTable dt = GetServiceResult(url, out resultStatus, out errorMessage);

    //        // 確保返回的 DataTable 非空且有資料
    //        if (dt != null && dt.Rows.Count > 0)
    //        {
    //            foreach (DataRow row in dt.Rows)
    //            {
    //                // 取得 workingAgeBeginDate
    //                if (dt.Columns.Contains("XPASS1") && row["XPASS1"] != DBNull.Value)
    //                {
    //                    XPASS1 = row["XPASS1"].ToString().Trim();
    //                    break; // 找到後直接跳出迴圈
    //                }
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        // 記錄錯誤並返回錯誤訊息
    //        System.Diagnostics.Debug.WriteLine("Error in GetEmployType: " + ex.Message);
    //        return "Error: " + ex.Message;
    //    }

    //    return XPASS1;
    //}

    /// <summary>
    /// 取得年資起算日
    /// </summary>
    /// <param name="pEMPNO"></param>
    /// <returns></returns> 
    public string GetEmployType(string pEMPNO)
    {
        string resultStatus = "", errorMessage = "", url = "";
        string workingAgeBeginDate = "";

        try
        {
            // 判斷當前網址，選擇對應的 WebService URL
            string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
            if (currentUrl.Contains("portal.topco-global.com/bpm"))
            {
                // 正式區網址
                url = string.Format("http://10.129.1.153/Hrws/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode={0}&pStrWhere={1}", pEMPNO, "");
            }
            else
            {
                // 測試區網址
                url = string.Format("http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx/GetEmployee?pEmployeeCode={0}&pStrWhere={1}", pEMPNO, "");
            }

            // 調用 GetServiceResult 方法取得 DataTable
            DataTable dt = GetServiceResult(url, out resultStatus, out errorMessage);

            // 確保返回的 DataTable 非空且有資料
            if (dt != null && dt.Rows.Count > 0)
            {
                foreach (DataRow row in dt.Rows)
                {
                    // 取得 workingAgeBeginDate
                    if (dt.Columns.Contains("workingAgeBeginDate") && row["workingAgeBeginDate"] != DBNull.Value)
                    {
                        workingAgeBeginDate = row["workingAgeBeginDate"].ToString().Trim();
                        break; // 找到後直接跳出迴圈
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 記錄錯誤並返回錯誤訊息
            System.Diagnostics.Debug.WriteLine("Error in GetEmployType: " + ex.Message);
            return "Error: " + ex.Message;
        }

        return workingAgeBeginDate;
    }

    private DataTable GetServiceResult(string webServiceUrl, out string resultStatus, out string errorMessage)
    {
        resultStatus = string.Empty;
        errorMessage = string.Empty;
        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(webServiceUrl);

        request.Method = "GET";
        request.Accept = "application/json";

        HttpWebResponse response = (HttpWebResponse)request.GetResponse();
        StreamReader reader = new StreamReader(response.GetResponseStream());
        string output = reader.ReadToEnd();

        DataSet resultDataSet = ConvertXmlToDataSet(output);
        DataSet dataSet = null;
        DataTable dataTable = new DataTable();
        if (resultDataSet.Tables.Count != 0)
        {
            DataTable resultDataTable = resultDataSet.Tables[0];
            if (resultDataTable.Rows.Count == 2)
            {
                resultStatus = resultDataTable.Rows[0][0].ToString();
                if (resultStatus.Equals("Y"))
                {
                    dataSet = ConvertXmlToDataSet(resultDataSet.Tables[0].Rows[1][0].ToString());

                    if (dataSet.Tables.Count != 0)
                    {
                        dataTable = dataSet.Tables[0];
                    }
                }
                else
                    errorMessage = resultDataSet.Tables[0].Rows[1][0].ToString();
            }
            else if (resultDataTable.Rows.Count > 2)
            {
                return resultDataTable;
            }
        }
        return dataTable;

    }
    private DataSet ConvertXmlToDataSet(string xmlString)
    {
        DataSet ds = new DataSet();

        try
        {
            XmlDocument dom = new XmlDocument();
            dom.LoadXml(xmlString);

            XmlReader xmlreader = XmlReader.Create(new System.IO.StringReader(dom.InnerXml));
            ds.ReadXml(xmlreader);
        }
        catch (Exception ex)
        {
        }
        return ds;
    }



    /// <summary>
    /// 呼叫webservice
    /// </summary>
    /// <returns>Response</returns>
    public string GetSealNo(string ApplyEmpNo)
    {
        string url = "http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx";
        string soapAction = "http://tempuri.org/GetEmployee"; // 這個要對應你WebService定義的namespace和method名

        string soapXml = string.Format(
@"<soap:Envelope xmlns:xsi='http://www.w3.org/2001/XMLSchema-instance' xmlns:xsd='http://www.w3.org/2001/XMLSchema' xmlns:soap='http://schemas.xmlsoap.org/soap/envelope/'>
  <soap:Body>
    <GetEmployee xmlns='http://tempuri.org/'>
      <pEmployeeCode>{0}</pEmployeeCode>
    </GetEmployee>
  </soap:Body>
</soap:Envelope>", ApplyEmpNo);


        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
        request.Method = "POST";
        request.ContentType = "text/xml; charset=utf-8";
        request.Headers.Add("SOAPAction", soapAction);

        using (StreamWriter streamWriter = new StreamWriter(request.GetRequestStream()))
        {
            streamWriter.Write(soapXml);
        }

        try
        {
            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            {
                using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                {
                    string result = reader.ReadToEnd();
                    return result;
                }
            }
        }
        catch (WebException ex)
        {
            string errorResponse = string.Empty;

            if (ex.Response != null)
            {
                using (StreamReader reader = new StreamReader(ex.Response.GetResponseStream()))
                {
                    errorResponse = reader.ReadToEnd();
                }
            }

            return "呼叫 WebService 失敗: " + ex.Message + "\nResponse內容: " + errorResponse;
        }

    }

    /// <summary>
    /// 取得上層主管資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public bool IsLeaderMatch(string ApplyEmpNo, string cocode, string loginEmpNo)
    {
        var str = !string.IsNullOrEmpty(cocode) ? " and cocode=:cocode " : " ";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"
            select LEADER 
            from dcd003$master 
            where EMPNO=:ApplyEmpNo 
            and cocode=:cocode 
            and quitdate is null 
            and estatus <> '3'";

            var sqlParams = new { cocode = cocode, ApplyEmpNo = ApplyEmpNo };
            var dt = ee.ExecuteDataTable(sql, sqlParams);

            if (dt.Rows.Count > 0)
            {
                var leader = dt.Rows[0]["LEADER"].ToString();

                // 先判斷是不是直屬主管
                if (leader == loginEmpNo)
                {
                    // 再檢查是否為集團董事長
                    string groupChairman = _procSrv.GetBPRoleUser(cocode, "GroupChairman");

                    // 如果不是集團董事長，才回傳true
                    if (loginEmpNo != groupChairman)
                    {
                        return true;
                    }
                }
            }
            return false;
        }
    }
    public string SetDataStationFinish(Form002Data formData)
    {
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();

                // 基本欄位
                var val1 = formData.APP_EFORM_COMMON.Cocode;
                var val2 = formData.APP_EFORM_COMMON.FormInstID;
                var val3 = formData.APP_EFORM_COMMON.ApplyEmpNo;
                var val4 = formData.APP_EFORM_COMMON.ApplyEmpName;
                var val5 = formData.APP_EFORM_COMMON.ApplyDeptNO;
                var val6 = formData.APP_EFORM_COMMON.ApplyDeptName;
                var val7 = formData.FRM002.ClassName ?? "";
                var val8 = formData.FRM002.Unit ?? "";
                var val9 = formData.FRM002.ClassTime;

                string sClassDate = Convert.ToDateTime(formData.FRM002.SClassDate).ToString("yyyy-MM-dd HH:mm:ss");
                string eClassDate = Convert.ToDateTime(formData.FRM002.EClassDate).ToString("yyyy-MM-dd HH:mm:ss");

                // 金額欄位處理，轉換失敗則為 0
                decimal classAmt = 0;
                decimal applySubsidy = 0;
                decimal accumulatedSubsidy = 0;
                decimal approvedSubsidy = 0;

                decimal.TryParse(formData.FRM002.ClassAmt, out classAmt);
                decimal.TryParse(formData.FRM002.ApplySubsidy, out applySubsidy);
                decimal.TryParse(formData.FRM002.AccumulatedSubsidy, out accumulatedSubsidy);
                decimal.TryParse(formData.FRM002.ApprovedSubsidy, out approvedSubsidy);


                // 插入 Edureport (使用參數化 SQL)
                ee.Execute(@"
                INSERT INTO TOPCO_EFORM.dbo.Edureport 
                (cocode, doc_no, doc_time, empno, empnamec, deptno, deptno_des, cmark, doc_no2, coursename,
                 institute, studyhour, date1, date2, fee1, fee2, fee3, fee4) 
                VALUES 
                (@cocode, @doc_no, @doc_time, @empno, @empnamec, @deptno, @deptno_des, @cmark, @doc_no2, @coursename,
                 @institute, @studyhour, @date1, @date2, @fee1, @fee2, @fee3, @fee4)",
                    new
                    {
                        cocode = val1,
                        doc_no = val2,
                        doc_time = formData.APP_EFORM_COMMON.ApplyDate,
                        empno = val3,
                        empnamec = val4,
                        deptno = val5,
                        deptno_des = val6,
                        cmark = "",
                        doc_no2 = "0",
                        coursename = val7,
                        institute = val8,
                        studyhour = val9,
                        date1 = sClassDate,
                        date2 = eClassDate,
                        fee1 = classAmt,
                        fee2 = applySubsidy,
                        fee3 = accumulatedSubsidy,
                        fee4 = approvedSubsidy
                    });

                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗, {0}, {1}", formData.APP_EFORM_COMMON.FormInstID, ex));
                return string.Empty;
            }
        }
    }

    //public string SetDataStationFinish(Form002Data formData)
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


    //            var val7 = formData.FRM002.ClassName ?? ""; // 避免 NULL 值
    //            var val8 = formData.FRM002.Unit ?? "";
    //            var val9 = formData.FRM002.ClassTime;//上課總時數



    //            string sClassDate = Convert.ToDateTime(formData.FRM002.SClassDate).ToString("yyyy-MM-dd HH:mm:ss");
    //            string eClassDate = Convert.ToDateTime(formData.FRM002.EClassDate).ToString("yyyy-MM-dd HH:mm:ss");

    //            // 如果是 decimal 類型的數字，直接轉換為字串
    //            string classAmt = formData.FRM002.ClassAmt; // 用 "0" 或其他格式來格式化數字



    //            string ApplySubsidy = formData.FRM002.ApplySubsidy;//申請補助金額
    //            string AccumulatedSubsidy = formData.FRM002.AccumulatedSubsidy;//累計補助金額
    //            string approvedSubsidy = formData.FRM002.ApprovedSubsidy;

    //            // 插入 Edureport 
    //            ee.Execute(string.Format(@"
    //            INSERT INTO TOPCO_EFORM.dbo.Edureport 
    //            (cocode, doc_no, doc_time, empno, empnamec, deptno, deptno_des, cmark, doc_no2, coursename,
    //            institute, studyhour, date1, date2, fee1, fee2,fee3,fee4) 
    //            VALUES 
    //            ('{0}', '{1}', '{2}', '{3}', '{4}', '{5}', '{6}', '{7}', '{8}', '{9}',
    //            '{10}', {11}, '{12}', '{13}', {14}, {15}, {16}, {17})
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
    //                formData.FRM002.ClassName ?? "", // 避免 NULL 值
    //                formData.FRM002.Unit ?? "",
    //                formData.FRM002.ClassTime,//上課總時數
    //                sClassDate,
    //                eClassDate,
    //                classAmt,
    //                ApplySubsidy,
    //                AccumulatedSubsidy,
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