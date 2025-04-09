using System;
using System.Collections.Generic;
using System.Data;
using Topco.DAL.Services.DB;
using System.Linq;
using Topco.Utility.Services;
using Topco.Utility.Service.Authentication;

using Newtonsoft.Json;
using System.Web;
using System.IO;
using Topco.DAL;
using System.Web.UI.DataVisualization.Charting;
using System.Windows.Forms;

/// <summary>
/// FRM044Service 的摘要描述
/// </summary>
public class FRM044Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private const string FORM_ID = "044";
    private readonly ILogService _logSrv;
    public FRM044Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form044Data formData)
    {
        var bpChainId = "";
        var nextUser = "";
        //var nextUsers = "";
        var nextUsersList = new List<string>();

        var ceo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        var supers0NO6 = "00006";
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var Grade = "01";

        var appendUserId = "";
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";

        // 確保 BackDClass 不為 null 或空字串且長度足夠進行 Substring
        if (!string.IsNullOrEmpty(formData.FRM044.BackDClass) && formData.FRM044.BackDClass.Length >= 2)
        {
            Grade = formData.FRM044.BackDClass.Substring(0, 2);
        }

        int gradeValue;
        if (int.TryParse(Grade, out gradeValue) && gradeValue > 6)
        {
            bpChainId = "supers-0"; // 董事長
        }
        else
        {
            bpChainId = "supers-3"; // 總經理
        }

        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J07"))
        {
            if (int.TryParse(Grade, out gradeValue) && gradeValue > 6)
            {
                bpChainId = "supers-0"; // 董事長
            }
            else
            {
                bpChainId = "supers-3"; // 總經理
            }
        }

        // 獲取 nextUsers
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

        // 將 nextUsers 分割為列表
        var userList = nextUsers.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();

        //新增判斷預設公司別職等大於6要加入chairman、groupChairman
        if (int.TryParse(Grade, out gradeValue) && gradeValue > 6)
        {
            // 加入 chairman 和 groupChairman
            if (!string.IsNullOrEmpty(chairman)) userList.Add(chairman); //+董事長
            if (!string.IsNullOrEmpty(groupChairman)) userList.Add(groupChairman); //+集董
        }
        else
        {
            // 預設公司別職等小於等於6加入 chairman
            if (!string.IsNullOrEmpty(chairman)) userList.Add(chairman); //+董事長
        }
        //// 加入 chairman 和 groupChairman
        //if (!string.IsNullOrEmpty(chairman)) userList.Add(chairman); //+董事長
        //if (!string.IsNullOrEmpty(groupChairman)) userList.Add(groupChairman); //+集董




        // 去除重複的使用者
        userList = userList.Distinct().ToList();

        //// 確保 groupChairman 在最後
        //if (!string.IsNullOrEmpty(groupChairman))
        //{
        //    userList.Remove(groupChairman); // 移除現有位置的 groupChairman
        //    userList.Add(groupChairman);   // 將 groupChairman 加到最後
        //}


        //撈取原本要簽核的人
        //var foodchainuser = userList;
        //List<string> foodchainuserlist = foodchainuser.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries).ToList();
        //var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        //List<string> foodchainuserlist = foodchainuser.Split(';').ToList();
        List<string> foodchainuserlist = userList.ToList();

        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();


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
            //若無下一位簽核人，依照下列判斷加入對應的簽核人
            else
            {

            }
        }


        ////然後將簽核人list做重複過濾
        //nextUsersList = nextUsersList.Distinct().ToList();
        ////再將列表做重新排序，集董一定要在最後一個
        //if (nextUsersList.Contains(groupChairman))
        //{

        //    // 安永除了直屬郭董的同仁外，一律不給郭董簽核
        //    if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x))
        //    {
        //        if (foodchainuserleaderlist[0].Contains(groupChairman))
        //        {
        //            nextUsersList.RemoveAll(x => x == groupChairman);
        //            nextUsersList.Add(groupChairman);
        //        }
        //        else
        //        {
        //            nextUsersList.RemoveAll(x => x == groupChairman);
        //        }
        //    }
        //    else
        //    {
        //        nextUsersList.RemoveAll(x => x == groupChairman);
        //        nextUsersList.Add(groupChairman);
        //    }
        //}

        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());


        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;


        return nextUsers;




        // 合併為字串返回
        //return string.Join(";", userList);
    }



    //public string GetAllUsersInStationA(Form044Data formData)
    //{
    //    var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
    //    var bpChainId = "";

    //    if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z") || formData.APP_EFORM_COMMON.Cocode.StartsWith("P"))
    //    {
    //        if (formData.FRM044.AreaId.Equals("1"))
    //        {
    //            bpChainId = "supers-3";
    //        }
    //        else if (formData.FRM044.AreaId.Equals("2"))
    //        {
    //            bpChainId = "supers-1";
    //        }
    //    }
    //    else if (formData.APP_EFORM_COMMON.Cocode.StartsWith("M"))
    //    {
    //        bpChainId = "supers-3";
    //    }
    //    else
    //    {
    //        bpChainId = "supers-1";
    //    }

    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}


    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form044Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得公司別資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetCocodeDataTable(string cocode = "")
    {
        var str = !string.IsNullOrEmpty(cocode) ? " AND COCODE=:COCODE " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT COCODE, COABBV FROM DCD001$MASTER WHERE EIP_ACTIVE='Y'" + str + "ORDER BY COCODE");
            var sqlParams = new { COCODE = cocode };
            //var result = ee.ExecuteScalar(sql, sqlParams);
            //return result.ToString();
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    


    /// <summary>
    /// 取得復職職稱
    /// </summary>
    /// <returns></returns>
    public DataTable GetBackDutyNo()//pageload databind
    {
        var duty_type = "2";
        var sql = @"
            select DUTYNAME,DUTYNO,DUTYNO||'-'||DUTYNAME AS NEWTYPE 
            from dcd004$master
            where duty_type =: duty_type
        ";
        var sqlParams = new { duty_type = duty_type };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
            //return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 取得復職職務類別
    /// </summary>
    /// <returns></returns>
    public DataTable GetBackBackDutyTypeDT(string cocode, string dutyno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            var sql = @"SELECT duty_type
                    FROM dcd004$master 
                    WHERE dutyno = :dutyno AND cocode = :cocode
and ducode='O' and isactive='1'

                    order by dutyno,dutyname,rank
";
            var sqlParams = new { dutyno = dutyno, cocode = cocode };

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得復職職稱
    /// </summary>
    /// <returns></returns>
    public DataTable GetBackDutyNoDataTable(string cocode, string duty_type)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            //var sql = @"SELECT DUTYNO,DUTYNAME,DUTYNO||'-'||DUTYNAME AS NEWTYPE 
            //        FROM dcd004$master 
            //        WHERE isactive = :isactive AND cocode = :cocode";
            var sql = @"SELECT DUTYNO,DUTYNAME,rank,DUTYNO||'-'||DUTYNAME AS NEWTYPE 
                    FROM dcd004$master 
                    WHERE duty_type = :duty_type AND cocode = :cocode
and ducode='O' and isactive='1'

                    order by dutyno,dutyname,rank
";
            var sqlParams = new { duty_type = duty_type, cocode = cocode };

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    /// <summary>
    /// 取得復職職等
    /// </summary>
    /// <returns></returns>
    public DataTable GetBackDClassDataTable(string cocode, string dutyno)//pageload databind
    {

        var sql = @"
            select rank
            from dcd004$master
            where dutyno =: dutyno and cocode=:cocode
        ";
        var sqlParams = new { dutyno = dutyno, cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
            //return ee.ExecuteDataTable(sql);
        }
    }
    public DataTable GetBackDutyNo1()
    {
        var cocode = "A";
        var empno = "00578";
        var duty_type = "2";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            // 修正 SQL 語句，移除多餘的 AND 並正確使用占位符
            var sql = @"SELECT *
                    FROM dcd004$master 
                    WHERE DUTY_TYPE = :DUTY_TYPE"; // 正確的 SQL 語法
            var sqlParams = new { DUTY_TYPE = duty_type };

            // 返回查詢結果的 DataTable
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public DataTable GetAttachForm042(string empno, string cocode)
    {
        return _sharedSrv.GetFormHistoryList(cocode, empno, new List<string> { "042" });
    }

    public DataTable GetForm042ServiceFormHistoryList(string cocode, string empno, IEnumerable<string> assignForms = null)
    {
        var dt = new DataTable();
        var dtFoodchn = new DataTable();
        var dtLeaveFormInstID = new DataTable();

        string foodchnList = string.Empty;
        string foodchnList_QuitNot = string.Empty;
        string excludeFormInstIDs1 = string.Empty;

        // 若有指定表單類型，組合查詢條件
        string extraBPMSQL = string.Empty;
        string extraK2SQL = string.Empty;
        string extraEFSQL = string.Empty;

        if (assignForms != null && assignForms.Any())
        {
            string formatData = string.Join(",", assignForms.Select(x => string.Format("'{0}'", x)));
            extraBPMSQL = " and ISNULL(e.docType,SUBSTRING(REPLACE(e.FormInstID,e.cocode+'.',''),1,3)) in (" + formatData + ")";
            extraK2SQL = " and DocID in (" + formatData + ")";
            extraEFSQL = " and 1 <> 1 ";
        }

        using (var exeEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        using (var exeEngineEForm = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            // 查詢主管轄下所有人員（包含已離職）
            string sql = @"
            SELECT DISTINCT a.empno 
            FROM groupfoodchn a, dcd003$master b
            WHERE a.supervisor = :empno 
            AND a.cocode = :cocode 
            AND a.cocode = b.cocode 
            AND a.empno = b.empno 
            AND b.estatus <> '3'";
            dtFoodchn = exeEngine.ExecuteDataTable(sql, new { empno, cocode });

            foodchnList = string.Join(",", dtFoodchn.AsEnumerable().Select(row => string.Format("'{0}'", row["empno"])));

            // 查詢主管轄下所有在職人員
            sql = @"
            SELECT DISTINCT a.empno 
            FROM groupfoodchn a, dcd003$master b
            WHERE a.supervisor = :empno 
            AND a.cocode = :cocode 
            AND a.cocode = b.cocode 
            AND a.empno = b.empno 
            AND b.estatus <> '3' 
            AND a.quitdate IS NULL";
            dtFoodchn = exeEngine.ExecuteDataTable(sql, new { empno, cocode });

            foodchnList_QuitNot = string.Join(",", dtFoodchn.AsEnumerable().Select(row => string.Format("'{0}'", row["empno"])));

            // 取得要排除的表單 ID
            using (var exeEngineBPMDB = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
            {
                sql = @"
                SELECT FRM044.leaveForminstid 
                FROM TOPCO_BPM.dbo.FRM044 FRM044 
                JOIN BPMDB.dbo.BPMInstTasks BPMInstTasks ON FRM044.TaskID = BPMInstTasks.TaskID 
                JOIN TOPCO_BPM.dbo.APP_EFORM_COMMON COMMON ON FRM044.TaskID = COMMON.TaskID 
                WHERE BPMInstTasks.State <> 'Deleted'";
                DataTable dtExcludedLeaveFormInstID = exeEngineBPMDB.ExecuteDataTable(sql);

                excludeFormInstIDs1 = string.Join(",", dtExcludedLeaveFormInstID.AsEnumerable()
                    .Select(row => string.Format("'{0}'", row["leaveForminstid"])));
            }

            // 查詢歷史紀錄 SQL
            sql = string.Format(@"
            SELECT t1.*, hist.ItemClient, hist.eFormStatus, hist.eFormAction 
            FROM (
                -- 留職停薪表單
                SELECT cocode + '_' + forminstid AS selectvalue, forminstid, leaveempno AS empno, 
                       leaveempname AS empnamec, folio, cocode, LeaveScript, AccountReserved, 
                       LeavesReserved, SLeaveDate, ELeaveDate, HireDate, LeaveDClass, 
                       LeaveDutyScript, LeaveDeptno, LeaveDeptName, LeaveDutyNo 
                FROM TOPCO_EFORM.dbo.frm042 
                WHERE cocode = @Cocode
                AND (applyempno = @Empno OR applyempno IN ({0})) 
                AND status = 'FILED' 
                AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eLeaveDate, 112)
                AND cocode + '_' + forminstid NOT IN ({2})

                UNION 

                -- 離職申請
                SELECT cocode + '_' + forminstid AS selectvalue, forminstid, applyempno AS empno, 
                       applyempname AS empnamec, folio, cocode, QuitScript, Account_Reserved, 
                       Leaves_Reserved, SstopDate, EstopDate, hiredate, Dclass, 
                       Title AS LeaveDutyScript, ApplyDeptno AS LeaveDeptno, ApplyDeptName AS LeaveDeptName, NULL AS LeaveDutyNo 
                FROM TOPCO_EFORM.dbo.frm026 
                WHERE cocode = @Cocode
                AND applyempno IN ({0}) 
                AND quittype = '3' 
                AND status = 'FILED' 
                AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eStopDate, 112) 
                AND cocode + '_' + forminstid NOT IN ({2})

            ) t1 
            LEFT JOIN (
                SELECT ItemClient, eFormInstID, CoCode, eFormStatus, eFormAction, SUser 
                FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
                WHERE eFormAction = 'START' AND eFormStatus = 'FILED'
            ) hist 
            ON hist.CoCode = t1.cocode 
            AND hist.eFormInstID = t1.forminstid 
            AND hist.SUser = t1.empno 
            AND ISNULL(hist.SUser, '') = ISNULL(t1.empno, '')
            ORDER BY t1.empno", foodchnList, foodchnList_QuitNot, excludeFormInstIDs1);

            // 執行 SQL 並獲取資料
            dtLeaveFormInstID = exeEngineEForm.ExecuteDataTable(sql, new { Cocode = cocode, Empno = empno });

        }

        // 合併查詢結果
        if (dtLeaveFormInstID != null && dtLeaveFormInstID.Rows.Count > 0)
        {
            dt.Merge(dtLeaveFormInstID);
        }

        return dt;
    }


    public DataTable GetForm042Service(string empno, string cocode)
    {
        //return GetForm042ServiceFormHistoryList(cocode, empno, new List<string> { "042" });
        return GetForm042ServiceFormHistoryList(cocode, empno, new List<string> { "042", "026" });
    }



    //public DataTable GetForm042ServiceFormHistoryList(string cocode, string empno, IEnumerable<string> assignForms = null)
    //{
    //    var dt = new DataTable();

    //    var foodchnList = string.Empty;
    //    var foodchnList_QuitNot = string.Empty;
    //    DataTable dtFoodchn = new DataTable();
    //    DataTable dtLeaveFormInstID = new DataTable();

    //    var extraBPMSQL = string.Empty;
    //    var extraK2SQL = string.Empty;
    //    var extraEFSQL = string.Empty;
    //    var excludeFormInstIDs1 = string.Empty;

    //    if (assignForms != null && assignForms.Any())
    //    {
    //        var formatData = string.Join(",", assignForms.Select(x => string.Format("'{0}'", x)));
    //        extraBPMSQL += " and ISNULL(e.docType,SUBSTRING(REPLACE(e.FormInstID,e.cocode+'.',''),1,3)) in (" + formatData + ")";
    //        extraK2SQL += " and DocID in (" + formatData + ")";
    //        extraEFSQL += " and 1 <> 1 ";
    //    }

    //    //using (var exeEngineBPMDB = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
    //    using (var exeEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    using (var exeEngineEForm = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
    //    {
    //        // 查詢發起主管下所有人員（不排除已離職）
    //        var sql = @"
    //            SELECT DISTINCT a.empno 
    //            FROM groupfoodchn a, dcd003$master b
    //            WHERE a.supervisor =:empno AND a.cocode =:cocode AND a.cocode = b.cocode AND a.empno = b.empno AND b.estatus <> '3'";
    //        dtFoodchn = exeEngine.ExecuteDataTable(sql, new { empno = empno, cocode = cocode });

    //        foodchnList = string.Join(",", dtFoodchn.AsEnumerable().Select(row => string.Format("'{0}'", row["empno"])));

    //        // 查詢發起主管下所有在職人員
    //        sql = @"
    //            SELECT DISTINCT a.empno 
    //            FROM groupfoodchn a, dcd003$master b
    //            WHERE a.supervisor =:empno AND a.cocode =:cocode AND a.cocode = b.cocode AND a.empno = b.empno AND b.estatus <> '3' AND a.quitdate IS NULL";
    //        dtFoodchn = exeEngine.ExecuteDataTable(sql, new { Empno = empno, Cocode = cocode });

    //        foodchnList_QuitNot = string.Join(",", dtFoodchn.AsEnumerable().Select(row => string.Format("'{0}'", row["empno"])));


    //        sql = string.Format(@"
    //            SELECT t1.*, hist.ItemClient, hist.eFormStatus, hist.eFormAction 
    //FROM (
    //    -- 原始查詢代碼
    //	    SELECT 
    //        cocode + '_' + forminstid AS selectvalue, 
    //        forminstid, 
    //        leaveempno AS empno, 
    //        leaveempname AS empnamec, 
    //        folio, 
    //        cocode, 
    //        LeaveScript, 
    //        AccountReserved, 
    //        LeavesReserved, 
    //        SLeaveDate, 
    //        ELeaveDate, 
    //        HireDate, 
    //        LeaveDClass, 
    //        LeaveDutyScript, 
    //        LeaveDeptno, 
    //        LeaveDeptName, 
    //        LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.frm042 
    //    WHERE cocode = @Cocode
    //      AND (applyempno = @Empno OR applyempno IN ({0})) 
    //      AND status = 'FILED' 
    //      AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eLeaveDate, 112)
    //--AND forminstid NOT IN (SELECT LeaveFormInstID FROM TOPCO_BPM.dbo.FRM044)  -- 排除已存在的記錄
    //AND forminstid NOT IN ({2})


    //    UNION 

    //    SELECT 
    //        cocode + '_' + forminstid AS selectvalue, 
    //        forminstid, 
    //        applyempno AS empno, 
    //        applyempname AS empnamec, 
    //        folio, 
    //        cocode, 
    //        QuitScript, 
    //        Account_Reserved, 
    //        Leaves_Reserved, 
    //        SstopDate, 
    //        EstopDate, 
    //        hiredate, 
    //        Dclass, 
    //        Title AS LeaveDutyScript, 
    //        NULL AS LeaveDeptno, 
    //        NULL AS LeaveDeptName, 
    //        NULL AS LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.frm026 
    //    WHERE cocode = @Cocode
    //      AND applyempno IN ({0}) 
    //      AND quittype = '3' 
    //      AND status = 'FILED' 
    //      AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eStopDate, 112) 
    //      AND applyempno NOT IN ({0})
    //--AND forminstid NOT IN (SELECT LeaveFormInstID FROM TOPCO_BPM.dbo.FRM044)  -- 排除已存在的記錄

    //    UNION 

    //    SELECT 
    //        a2.selectvalue, 
    //        a2.forminstid, 
    //        a2.empno, 
    //        a2.empnamec, 
    //        a2.folio, 
    //        a2.cocode, 
    //        NULL AS LeaveScript, 
    //        NULL AS AccountReserved, 
    //        NULL AS LeavesReserved, 
    //        NULL AS SLeaveDate, 
    //        NULL AS ELeaveDate, 
    //        NULL AS HireDate, 
    //        NULL AS LeaveDClass, 
    //        NULL AS LeaveDutyScript, 
    //        NULL AS LeaveDeptno, 
    //        NULL AS LeaveDeptName, 
    //        NULL AS LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.FRM044_R1 a1
    //    INNER JOIN (
    //        SELECT DISTINCT 
    //            cocode + '_' + forminstid AS selectvalue, 
    //            forminstid, 
    //            applyempno AS empno, 
    //            applyempname AS empnamec, 
    //            folio, 
    //            cocode,
    //            QuitScript, 
    //            Account_Reserved, 
    //            Leaves_Reserved, 
    //            SstopDate, 
    //            EstopDate, 
    //            hiredate, 
    //            Dclass, 
    //            Title AS LeaveDutyScript, 
    //            NULL AS LeaveDeptno, 
    //            NULL AS LeaveDeptName, 
    //            NULL AS LeaveDutyNo 
    //        FROM TOPCO_EFORM.dbo.frm026 
    //        WHERE status = 'FILED'

    //        UNION 

    //        SELECT DISTINCT 
    //            cocode + '_' + forminstid AS selectvalue, 
    //            forminstid, 
    //            applyempno AS empno, 
    //            applyempname AS empnamec, 
    //            folio, 
    //            cocode,
    //            LeaveScript, 
    //            AccountReserved, 
    //            LeavesReserved, 
    //            SLeaveDate, 
    //            ELeaveDate, 
    //            HireDate, 
    //            LeaveDClass, 
    //            LeaveDutyScript, 
    //            LeaveDeptno, 
    //            LeaveDeptName, 
    //            LeaveDutyNo 
    //        FROM TOPCO_EFORM.dbo.frm042 
    //        WHERE status = 'FILED'
    //    ) a2 
    //    ON a1.cocode = @Cocode 
    //       AND a1.empno = @Empno 
    //       AND (GETDATE() BETWEEN ISNULL(a1.startdatetime, GETDATE()) AND ISNULL(a1.stopdatetime, GETDATE()))
    //       AND a1.assigncocode = a2.cocode 
    //       AND a1.assignforminstid = a2.forminstid
    //) t1 
    //LEFT JOIN (
    //    SELECT 
    //        ItemClient, 
    //        eFormInstID, 
    //        CoCode, 
    //        eFormStatus, 
    //        eFormAction, 
    //        SUser 
    //    FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
    //    WHERE eFormAction = 'START' 
    //      AND eFormStatus = 'FILED'
    //) hist 
    //ON hist.CoCode = t1.cocode 
    //   AND hist.eFormInstID = t1.forminstid 
    //   AND hist.SUser = t1.empno 
    //ORDER BY t1.empno



    //", foodchnList, foodchnList_QuitNot, excludeFormInstIDs1);

    //        var sql2 = "";
    //        DataTable dtExcludedLeaveFormInstID = new DataTable();
    //        using (var exeEngineBPMDB = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
    //        {
    //            var sqlExclude = @"
    //    SELECT FRM044.leaveForminstid 
    //    FROM TOPCO_BPM.dbo.FRM044 FRM044 
    //    JOIN BPMDB.dbo.BPMInstTasks BPMInstTasks ON FRM044.TaskID = BPMInstTasks.TaskID 
    //    JOIN TOPCO_BPM.dbo.APP_EFORM_COMMON COMMON ON FRM044.TaskID = COMMON.TaskID 
    //    WHERE BPMInstTasks.State <> 'Deleted'";

    //            dtExcludedLeaveFormInstID = exeEngineBPMDB.ExecuteDataTable(sqlExclude);
    //        }

    //        // 將查詢結果轉換為 SQL NOT IN 條件
    //        string excludeFormInstIDs = string.Join(",", dtExcludedLeaveFormInstID.AsEnumerable()
    //.Select(row => "'" + row["leaveForminstid"].ToString() + "'"));


    //        if (!string.IsNullOrEmpty(excludeFormInstIDs))
    //        {
    //            //sql += " AND forminstid NOT IN (" + excludeFormInstIDs + ")";

    //            excludeFormInstIDs1 = excludeFormInstIDs;



    //            sql2 = string.Format(@"
    //            SELECT t1.*, hist.ItemClient, hist.eFormStatus, hist.eFormAction 
    //FROM (
    //    -- 原始查詢代碼
    //	    SELECT 
    //        cocode + '_' + forminstid AS selectvalue, 
    //        forminstid, 
    //        leaveempno AS empno, 
    //        leaveempname AS empnamec, 
    //        folio, 
    //        cocode, 
    //        LeaveScript, 
    //        AccountReserved, 
    //        LeavesReserved, 
    //        SLeaveDate, 
    //        ELeaveDate, 
    //        HireDate, 
    //        LeaveDClass, 
    //        LeaveDutyScript, 
    //        LeaveDeptno, 
    //        LeaveDeptName, 
    //        LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.frm042 
    //    WHERE cocode = @Cocode
    //      AND (applyempno = @Empno OR applyempno IN ({0})) 
    //      AND status = 'FILED' 
    //      AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eLeaveDate, 112)
    //--AND forminstid NOT IN (SELECT LeaveFormInstID FROM TOPCO_BPM.dbo.FRM044)  -- 排除已存在的記錄
    //AND LeaveFormInstID NOT IN ({2})



    //    UNION 

    //    SELECT 
    //        cocode + '_' + forminstid AS selectvalue, 
    //        forminstid, 
    //        applyempno AS empno, 
    //        applyempname AS empnamec, 
    //        folio, 
    //        cocode, 
    //        QuitScript, 
    //        Account_Reserved, 
    //        Leaves_Reserved, 
    //        SstopDate, 
    //        EstopDate, 
    //        hiredate, 
    //        Dclass, 
    //        Title AS LeaveDutyScript, 
    //        NULL AS LeaveDeptno, 
    //        NULL AS LeaveDeptName, 
    //        NULL AS LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.frm026 
    //    WHERE cocode = @Cocode
    //      AND applyempno IN ({0}) 
    //      AND quittype = '3' 
    //      AND status = 'FILED' 
    //      AND CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eStopDate, 112) 
    //      AND applyempno NOT IN ({0})
    //--AND forminstid NOT IN (SELECT LeaveFormInstID FROM TOPCO_BPM.dbo.FRM044)  -- 排除已存在的記錄

    //    UNION 

    //    SELECT 
    //        a2.selectvalue, 
    //        a2.forminstid, 
    //        a2.empno, 
    //        a2.empnamec, 
    //        a2.folio, 
    //        a2.cocode, 
    //        NULL AS LeaveScript, 
    //        NULL AS AccountReserved, 
    //        NULL AS LeavesReserved, 
    //        NULL AS SLeaveDate, 
    //        NULL AS ELeaveDate, 
    //        NULL AS HireDate, 
    //        NULL AS LeaveDClass, 
    //        NULL AS LeaveDutyScript, 
    //        NULL AS LeaveDeptno, 
    //        NULL AS LeaveDeptName, 
    //        NULL AS LeaveDutyNo 
    //    FROM TOPCO_EFORM.dbo.FRM044_R1 a1
    //    INNER JOIN (
    //        SELECT DISTINCT 
    //            cocode + '_' + forminstid AS selectvalue, 
    //            forminstid, 
    //            applyempno AS empno, 
    //            applyempname AS empnamec, 
    //            folio, 
    //            cocode,
    //            QuitScript, 
    //            Account_Reserved, 
    //            Leaves_Reserved, 
    //            SstopDate, 
    //            EstopDate, 
    //            hiredate, 
    //            Dclass, 
    //            Title AS LeaveDutyScript, 
    //            NULL AS LeaveDeptno, 
    //            NULL AS LeaveDeptName, 
    //            NULL AS LeaveDutyNo 
    //        FROM TOPCO_EFORM.dbo.frm026 
    //        WHERE status = 'FILED'

    //        UNION 

    //        SELECT DISTINCT 
    //            cocode + '_' + forminstid AS selectvalue, 
    //            forminstid, 
    //            applyempno AS empno, 
    //            applyempname AS empnamec, 
    //            folio, 
    //            cocode,
    //            LeaveScript, 
    //            AccountReserved, 
    //            LeavesReserved, 
    //            SLeaveDate, 
    //            ELeaveDate, 
    //            HireDate, 
    //            LeaveDClass, 
    //            LeaveDutyScript, 
    //            LeaveDeptno, 
    //            LeaveDeptName, 
    //            LeaveDutyNo 
    //        FROM TOPCO_EFORM.dbo.frm042 
    //        WHERE status = 'FILED'
    //    ) a2 
    //    ON a1.cocode = @Cocode 
    //       AND a1.empno = @Empno 
    //       AND (GETDATE() BETWEEN ISNULL(a1.startdatetime, GETDATE()) AND ISNULL(a1.stopdatetime, GETDATE()))
    //       AND a1.assigncocode = a2.cocode 
    //       AND a1.assignforminstid = a2.forminstid
    //) t1 
    //LEFT JOIN (
    //    SELECT 
    //        ItemClient, 
    //        eFormInstID, 
    //        CoCode, 
    //        eFormStatus, 
    //        eFormAction, 
    //        SUser 
    //    FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
    //    WHERE eFormAction = 'START' 
    //      AND eFormStatus = 'FILED'
    //) hist 
    //ON hist.CoCode = t1.cocode 
    //   AND hist.eFormInstID = t1.forminstid 
    //   AND hist.SUser = t1.empno 
    //ORDER BY t1.empno



    //", foodchnList, foodchnList_QuitNot, excludeFormInstIDs);

    //        }

    //        dtLeaveFormInstID = exeEngineEForm.ExecuteDataTable(sql2, new { Cocode = cocode, Empno = empno });
    //    }





    //    // 合併查詢結果
    //    if (dtLeaveFormInstID != null && dtLeaveFormInstID.Rows.Count > 0)
    //    {
    //        dt.Merge(dtLeaveFormInstID);
    //    }

    //    return dt;
    //}




    #region GetForm042ServiceFormHistoryList測試備註


    //public DataTable GetForm042ServiceFormHistoryList(string cocode, string empno, IEnumerable<string> assignForms = null)
    //{
    //    var extraBPMSQL = string.Empty;
    //    var extraK2SQL = string.Empty;
    //    var extraEFSQL = string.Empty;
    //    var dt = new DataTable();

    //    // 新增：定義所需的資料表與查詢變數
    //    DataTable dtFoodchn = new DataTable();
    //    DataTable dtLeaveFormInstID = new DataTable();
    //    string foodchnList = string.Empty;
    //    string foodchnList_QuitNot = string.Empty;

    //    if (assignForms != null && assignForms.Any())
    //    {
    //        var formatData = assignForms.Select(x => string.Format("'{0}'", x));
    //        extraBPMSQL += string.Format(" and ISNULL(e.docType,SUBSTRING(REPLACE(e.FormInstID,e.cocode+'.',''),1,3)) in ({0})", string.Join(",", formatData));
    //        extraK2SQL += string.Format(" and DocID in ({0})", string.Join(",", formatData));
    //        extraEFSQL += " and 1 <> 1 ";
    //    }

    //    var sql = string.Empty;

    //    try
    //    {
    //        // 新增：取得留停表單資料的邏輯
    //        using (var exeEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        using (var exeEngineEForm = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
    //        //using (var exeEngine = ExecutionEngine.CreateNewExecutionEngine(AppSetting.JPSServer, AppSetting.JPSConnString))
    //        //using (var exeEngineEForm = ExecutionEngine.CreateNewExecutionEngine(AppSetting.EFORMDBServer, AppSetting.EFORMDBConnString))
    //        {
    //            var eQuery = new ExecutionQuery();
    //            var sbQuery = new StringBuilder();

    //            // 取得發起主管下的所有人員，不排除已離職人員
    //            sbQuery.Append(" select distinct a.empno from groupfoodchn a,dcd003$master b ")
    //                   .Append(string.Format(" where a.supervisor='{0}' and a.cocode='{1}' and a.cocode=b.cocode and a.empno=b.empno and b.estatus<>'3' ", empno, cocode));
    //            eQuery.Query = sbQuery.ToString();
    //            dtFoodchn = exeEngine.ExecuteDataTable(eQuery);
    //            if (dtFoodchn != null && dtFoodchn.Rows.Count > 0)
    //                foreach (DataRow dr in dtFoodchn.Rows)
    //                    foodchnList += dr["empno"].ToString() + ",";
    //            if (!string.IsNullOrEmpty(foodchnList))
    //                foodchnList = foodchnList.TrimEnd(',');

    //            // 取得發起主管下的所有在職人員
    //            sbQuery.Clear();
    //            sbQuery.Append(" select distinct a.empno from groupfoodchn a,dcd003$master b ")
    //                   .Append(string.Format(" where a.supervisor='{0}' and a.cocode='{1}' and a.cocode=b.cocode and a.empno=b.empno and b.estatus<>'3' and a.quitdate is null ", empno, cocode));
    //            eQuery.Query = sbQuery.ToString();
    //            dtFoodchn = exeEngine.ExecuteDataTable(eQuery);
    //            if (dtFoodchn != null && dtFoodchn.Rows.Count > 0)
    //                foreach (DataRow dr in dtFoodchn.Rows)
    //                    foodchnList_QuitNot += dr["empno"].ToString() + ",";
    //            if (!string.IsNullOrEmpty(foodchnList_QuitNot))
    //                foodchnList_QuitNot = foodchnList_QuitNot.TrimEnd(',');

    //            // 整理留停表單資料
    //            sbQuery.Clear();
    //            sbQuery.Append(" select t1.* from ( ")
    //                   .Append(" select cocode+'_'+forminstid as selectvalue, forminstid,leaveempno as empno,leaveempname as empnamec,folio, cocode ")
    //                   .Append(" from frm042 ")
    //                   .Append(string.Format(" where cocode='{0}' and (applyempno='{1}' or applyempno in ('{2}') ) and status='FILED' and CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eLeaveDate, 112) ",
    //                           cocode, empno, foodchnList.Replace(",", "','")))
    //                   .Append(" union ")
    //                   .Append(" select cocode+'_'+forminstid as selectvalue, forminstid,applyempno as empno,applyempname as empnamec,folio, cocode ")
    //                   .Append(" from frm026 ")
    //                   .Append(string.Format(" where cocode='{0}' and applyempno in ('{1}') and quittype='3' and status='FILED' and CONVERT(CHAR(8), GETDATE(), 112) <= CONVERT(CHAR(8), eStopDate, 112) and applyempno not in ('{2}') ",
    //                           cocode, foodchnList.Replace(",", "','"), foodchnList_QuitNot.Replace(",", "','")))
    //                   .Append(" ) t1 ");
    //            eQuery.Query = sbQuery.ToString();
    //            dtLeaveFormInstID = exeEngineEForm.ExecuteDataTable(eQuery);
    //        }

    //        // 原始的BPM & K2邏輯
    //        #region BPM & K2
    //        sql = string.Format(@"
    //        set transaction isolation level snapshot;
    //        with BPM_BASE as (
    //         SELECT e.TaskID,e.Cocode, e.FormInstID,CONVERT(varchar(20), SDateTime, 120) + ' ' + e.ApplyEmpName+':: '+ + e.Folio as Folio,SDateTime
    //         FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
    //         inner join BPMInstTasks t on t.TaskID = e.TaskID
    //         WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0}
    //        ),
    //        BPM_STEP as (
    //         select s.TaskID,max(s.StepID) as StepID
    //         from BPM_BASE
    //         inner join BPMInstProcSteps s on BPM_BASE.TaskID = s.TaskID
    //         group by s.TaskID
    //        ),
    //        BPM as (
    //         select BPM_BASE.Cocode as 'CoCode',BPM_BASE.FormInstID,BPM_BASE.Folio,BPM_BASE.SDateTime,'/BPM/yzsoft/forms/Read.aspx?tid=' + Convert(varchar,BPM_BASE.TaskID)  as 'ItemClient'
    //         from BPM_BASE
    //         inner join BPM_STEP on BPM_BASE.TaskID = BPM_STEP.TaskID
    //        ),
    //        K2 as (
    //         SELECT CoCode,eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+CoCode as 'ItemClient'
    //         FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
    //         WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser {1}
    //        )
    //        select * from BPM
    //        union
    //        select * from K2
    //    ", extraBPMSQL, extraK2SQL);
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
    //        {
    //            dt = ee.ExecuteDataTable(sql, new
    //            {
    //                Cocode = cocode,
    //                SUser = empno
    //            });

    //            if (!dt.Columns.Contains("SDateTime"))
    //            {
    //                _logSrv.Log(LogLevel.Information, string.Format("附加表單BPM & K2查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}", cocode, empno, sql));
    //            }
    //        }
    //        #endregion


    //        #region EF 原始的EF邏輯
    //        sql = string.Format(@"
    //                    with A as (
    //                     SELECT DISTINCT 
    //                            replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak1.resak015 else resda.resda065 END,1,3),'XX','') as cocode,
    //                      resdd001 DocID,
    //                      CASE WHEN substring(resdd001, 1, 3) = 'TEI' THEN resda031 ELSE resda031 END eFormInstFolio,
    //                      resdd002 eFormInstID,
    //                      replace(replace(replace(replace(replace(replace(resdd001,'TEI',''),'_ODMHXX1','H'),'_ODMHXX','H'),'_ODM1','J'),'_ODM','J'),'ODM','')+'.'+SUBSTRING(resdd.CREATE_DATE,3,2)+'.'+SUBSTRING(resdd002,len(resdd002)-7,8) as formatEFormInstID,
    //                      resdd003 flowNo,
    //                      resdd004 branchNo,
    //                      resdd005 serialNo,
    //                      resdd006 ApproveNo,
    //                            resak1.resak002 AS SUserName,
    //                      Convert(DateTime, resda015) SDateTime
    //                     FROM resdd AS resdd with(nolock)    
    //                     INNER JOIN resda AS resda ON resdd001 = resda001 AND resdd002 = resda002
    //                     LEFT JOIN resak AS resak1 ON resda016 = resak1.resak001
    //                     WHERE (resak1.resak001 = @USERID) AND (resda021 IN ('2','3','4')) {0}
    //                    )
    //                    SELECT 
    //                    cocode as CoCode,formatEFormInstID AS 'FormInstID' ,CONVERT(varchar(20), max(SDateTime), 120)+' '+max(SUserName)+'::'+max(A.eFormInstFolio) AS 'Folio' ,
    //                    max(SDateTime) AS 'SDateTime','/EFNET/sso/sso_entry.aspx?Action=EIP&FormStatus=Display&ProgramId='+max(A.DocID)+'&SheetNo='+eFormInstID as 'ItemClient'
    //                    FROM A
    //                    where LEN(isnull(formatEFormInstID,'')) > 0 AND A.cocode = @Cocode
    //                    GROUP BY A.DocID,A.eFormInstID,A.formatEFormInstID,cocode  
    //                ", extraEFSQL);

    //        using (var ee = _dbSrv.CreateExecutionEngine("EasyFlowConnString"))
    //        {
    //            var dtEF = ee.ExecuteDataTable(sql, new
    //            {
    //                Cocode = cocode,
    //                USERID = empno
    //            });

    //            dt.Columns["FormInstID"].MaxLength = 200;
    //            dt.Columns["ItemClient"].MaxLength = 500;
    //            dt.Merge(dtEF);

    //            if (!dt.Columns.Contains("SDateTime"))
    //            {
    //                _logSrv.Log(LogLevel.Information, string.Format("附加表單EasyFlow查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}",
    //                    cocode, empno, sql));
    //            }
    //        }
    //        #endregion

    //        // 合併留停表單資料
    //        if (dtLeaveFormInstID != null && dtLeaveFormInstID.Rows.Count > 0)
    //        {
    //            dt.Merge(dtLeaveFormInstID);
    //        }

    //        var dv = dt.DefaultView;
    //        if (dt.Columns.Contains("SDateTime")) dv.Sort = "SDateTime DESC";

    //        return dv.ToTable();
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    return dt;
    //}



    //public DataTable GetForm042ServiceFormHistoryList(string cocode, string empno, IEnumerable<string> assignForms = null)
    //{
    //    var extraBPMSQL = string.Empty;
    //    var extraK2SQL = string.Empty;
    //    var extraEFSQL = string.Empty;
    //    var dt = new DataTable();

    //    if (assignForms != null && assignForms.Any())
    //    {
    //        var formatData = assignForms.Select(x => string.Format("'{0}'", x));
    //        extraBPMSQL += string.Format(" and ISNULL(e.docType,SUBSTRING(REPLACE(e.FormInstID,e.cocode+'.',''),1,3)) in ({0})", string.Join(",", formatData));
    //        extraK2SQL += string.Format(" and DocID in ({0})", string.Join(",", formatData));
    //        //extraEFSQL += string.Format(" and resdd001 in ({0})", string.Join(",", formatData));
    //        extraEFSQL += " and 1 <> 1 ";
    //    }

    //    var sql = string.Empty;

    //    try
    //    {
    //        #region BPM & K2
    //        sql = string.Format(@"
    //        set transaction isolation level snapshot;
    //        with BPM_BASE as (
    //         SELECT e.TaskID,e.Cocode, e.FormInstID,CONVERT(varchar(20), SDateTime, 120) + ' ' + e.ApplyEmpName+':: '+ + e.Folio as Folio,SDateTime
    //         FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
    //         inner join BPMInstTasks t on t.TaskID = e.TaskID
    //         WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0}
    //        ),
    //        BPM_STEP as (
    //         select s.TaskID,max(s.StepID) as StepID
    //         from BPM_BASE
    //         inner join BPMInstProcSteps s on BPM_BASE.TaskID = s.TaskID
    //         group by s.TaskID
    //        ),
    //        BPM as (
    //         select BPM_BASE.Cocode as 'CoCode',BPM_BASE.FormInstID,BPM_BASE.Folio,BPM_BASE.SDateTime,'/BPM/yzsoft/forms/Read.aspx?tid=' + Convert(varchar,BPM_BASE.TaskID)  as 'ItemClient'
    //         from BPM_BASE
    //         inner join BPM_STEP on BPM_BASE.TaskID = BPM_STEP.TaskID
    //        ),
    //        K2 as (
    //         SELECT CoCode,eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+CoCode as 'ItemClient'
    //         FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
    //         WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser {1}
    //        )
    //        select * from BPM
    //        union
    //        select * from K2
    //    ", extraBPMSQL, extraK2SQL);
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
    //        {
    //            dt = ee.ExecuteDataTable(sql, new
    //            {
    //                Cocode = cocode,
    //                SUser = empno
    //            });

    //            if (!dt.Columns.Contains("SDateTime"))
    //            {
    //                _logSrv.Log(LogLevel.Information, string.Format("附加表單BPM & K2查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}", cocode, empno, sql));
    //            }
    //        }
    //        #endregion

    //        #region EF
    //        sql = string.Format(@"
    //            with A as (
    //             SELECT DISTINCT 
    //                    replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak1.resak015 else resda.resda065 END,1,3),'XX','') as cocode,
    //              resdd001 DocID,
    //              CASE WHEN substring(resdd001, 1, 3) = 'TEI' THEN resda031 ELSE resda031 END eFormInstFolio,
    //              resdd002 eFormInstID,
    //              replace(replace(replace(replace(replace(replace(resdd001,'TEI',''),'_ODMHXX1','H'),'_ODMHXX','H'),'_ODM1','J'),'_ODM','J'),'ODM','')+'.'+SUBSTRING(resdd.CREATE_DATE,3,2)+'.'+SUBSTRING(resdd002,len(resdd002)-7,8) as formatEFormInstID,
    //              resdd003 flowNo,
    //              resdd004 branchNo,
    //              resdd005 serialNo,
    //              resdd006 ApproveNo,
    //                    resak1.resak002 AS SUserName,
    //              Convert(DateTime, resda015) SDateTime
    //             FROM resdd AS resdd with(nolock)    
    //             INNER JOIN resda AS resda ON resdd001 = resda001 AND resdd002 = resda002
    //             LEFT JOIN resak AS resak1 ON resda016 = resak1.resak001
    //             WHERE (resak1.resak001 = @USERID) AND (resda021 IN ('2','3','4')) {0}
    //            )
    //            SELECT 
    //            cocode as CoCode,formatEFormInstID AS 'FormInstID' ,CONVERT(varchar(20), max(SDateTime), 120)+' '+max(SUserName)+'::'+max(A.eFormInstFolio) AS 'Folio' ,
    //            max(SDateTime) AS 'SDateTime','/EFNET/sso/sso_entry.aspx?Action=EIP&FormStatus=Display&ProgramId='+max(A.DocID)+'&SheetNo='+eFormInstID as 'ItemClient'
    //            FROM A
    //            where LEN(isnull(formatEFormInstID,'')) > 0 AND A.cocode = @Cocode
    //            GROUP BY A.DocID,A.eFormInstID,A.formatEFormInstID,cocode  
    //        ", extraEFSQL);
    //        using (var ee = _dbSrv.CreateExecutionEngine("EasyFlowConnString"))
    //        {
    //            var dtEF = ee.ExecuteDataTable(sql, new
    //            {
    //                Cocode = cocode,
    //                USERID = empno
    //            });

    //            dt.Columns["FormInstID"].MaxLength = 200;
    //            dt.Columns["ItemClient"].MaxLength = 500;
    //            dt.Merge(dtEF);

    //            if (!dt.Columns.Contains("SDateTime"))
    //            {
    //                _logSrv.Log(LogLevel.Information, string.Format("附加表單EasyFlow查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}",
    //                    cocode, empno, sql));
    //            }
    //        }
    //        #endregion

    //        var dv = dt.DefaultView;

    //        if (dt.Columns.Contains("SDateTime")) dv.Sort = "SDateTime DESC";

    //        return dv.ToTable();
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    return dt;
    //}
    #endregion

    /// <summary>
    /// 取得復職部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public DataTable GetDeptData(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            string sqla;

            // 檢查是否符合指定公司別
            if (new[] { "M", "H", "K", "P", "L", "R" }.Contains(cocode))
            {
                // 使用指定的部門號碼進行查詢
                var deptnos = new[] { "06100", "06200", "06300", "06400", "06500", "06600" };

                foreach (var deptno in deptnos)
                {
                    sqla = @"
                select :DeptNo deptno, b.coabbv as deptabbv, 
                       :DeptNo || ' ' || b.coabbv as CombinedField, 
                       b.coabbv as deptnamec 
                from dcd002$master a 
                inner join dcd001$master b on a.cocode = b.cocode 
                where a.cocode = :CoCode and rownum = 1";

                    var sqlParams = new { DeptNo = deptno, CoCode = cocode };
                    Console.WriteLine("Executing SQL: " + sqla); // 輸出查詢語句以檢查
                    DataTable tempDt = ee.ExecuteDataTable(sqla, sqlParams);
                    dt.Merge(tempDt);
                }
            }
            else
            {
                // 如果不符合指定公司別，使用常規查詢
                sqla = @"
                select deptno, deptabbv, 
                       deptno || ' ' || deptabbv as CombinedField
                from dcd002$master
                where cocode = :CoCode and status = '1'
                order by deptno";
                dt = ee.ExecuteDataTable(sqla, new { CoCode = cocode });
            }
        }

        return dt;
    }
    /// <summary>
    /// 判斷是否國際管理部
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string GetIsEligibleEmpNo(string empno, string cocode)
    {
        //if (empno == null)
        //{
        //    return "N"; // 如果 empno 為空，直接回傳 N
        //}

        var sql = string.Format(@"
        SELECT cocode, empno, empnamec, location, quitdate, estatus
        FROM dcd003
        WHERE cocode = '{0}'
          AND empno = '{1}'
          AND empno NOT LIKE 'T%'
          AND empno NOT LIKE 'A%'
          AND estatus <> '3'
          AND (quitdate IS NULL OR quitdate = '')",
            cocode, empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return (result != null) ? "Y" : "N"; // 若存在符合條件的資料則回傳 Y，否則回傳 N
        }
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
    /// 取得Mail收件者的資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetReceiver(Form044Data formData)
    {
        var receiver = "";
        //預設值，將發起表單的主管(DestinationUserA)加至通知人員名單內
        receiver = formData.FRM044.BackEmpno;
        //取得FRM026_R2設定，取值規則(系統時間皆於設定起迄區間內，職等設定介於最大及最小區間中，並於歸檔時，所設定的人員)



        //// 預設：異動前公司別的薪資主管 + 異動後公司別的薪資主管
        //receiver = _procSrv.GetBPRoleUser(formData.FRM044.CoCode, "Salary_Admin") + ";" +
        //           _procSrv.GetBPRoleUser(formData.FRM044.CoCode, "Salary_Admin");

        //隱藏
        //// 條件：異動前公司別或異動後公司別為 A，且異動前職等或異動後職等 < 7
        //bool isCocodeA = formData.FRM049.OutCocode.Equals("A") || formData.FRM049.NewCocode.Equals("A");
        //bool isDClassLessThan7 = Convert.ToInt32(formData.FRM049.OutDClass) < 7 || Convert.ToInt32(formData.FRM049.NewDClass) < 7;

        //if (isCocodeA && isDClassLessThan7)
        //{
        //    receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary") + ";" +
        //               _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary");
        //}

        return receiver;
    }



    /// <summary>
    /// 取得Mail收件者的資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetReminderReceiver(Form044Data formData)
    {
        List<string> receiverList = new List<string>();

        //預設值，將發起表單的主管加至通知人員名單內
        if (!string.IsNullOrEmpty(formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            receiverList.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
        }

        // 檢查 DestinationUserA 是否為 null，避免 NullReferenceException
        if (formData.FRM044.DestinationUserA != null)
        {
            //receiverList = formData.FRM044.DestinationUserA
            //    .Split(new char[] { ';' }, StringSplitOptions.RemoveEmptyEntries)
            //    .ToList();
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = @"SELECT bproleid, empno FROM TOPCO_EFORM.dbo.frm026_r2
                    WHERE cocode = @cocode 
                    AND CONVERT(nvarchar(10), GETDATE(), 112) 
                        BETWEEN CONVERT(nvarchar(10), startdate, 112) 
                        AND CONVERT(nvarchar(10), stopdate, 112) 
                    AND @dclass BETWEEN dclass1 AND dclass2
AND actiontype='FINISH'
";

            var sqlParams = new
            {
                cocode = formData.FRM044.CoCode,
                dclass = formData.FRM044.BackDClass
            };

            var results = ee.Query<dynamic>(sql, sqlParams);

            foreach (var row in results)
            {
                // 取得 BPRoleUser，並確認是否已經在通知名單中
                if (row.bproleid != null)
                {
                    string tmpBPRoleID = _procSrv.GetBPRoleUser(formData.FRM044.CoCode, row.bproleid.ToString());
                    if (!receiverList.Contains(tmpBPRoleID))
                    {
                        receiverList.Add(tmpBPRoleID);
                    }
                }

                // 直接判斷 empno 是否已在清單內
                if (row.empno != null && !receiverList.Contains(row.empno.ToString()))
                {
                    receiverList.Add(row.empno.ToString());
                }
            }
        }

        return string.Join(";", receiverList);
    }
    public bool CheckPermission(string cocode,string empno)
    {
        string sql = @"
        SELECT DISTINCT a.empno 
        FROM groupfoodchn a
        JOIN dcd003$master b ON a.empno = b.empno AND a.cocode = b.cocode
        WHERE a.supervisor = :empno 
        AND a.cocode = :cocode
        AND b.estatus <> '3'
    ";

        try
        {
            using (var exeEngine = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                DataTable dt = exeEngine.ExecuteDataTable(sql, new { empno, cocode });

                if (dt == null || dt.Rows.Count == 0)
                {
                    //MessageBox.Show("您沒有權限");
                    return false;
                }

                return true;
            }
        }
        catch (Exception ex)
        {
            //MessageBox.Show($"權限檢查錯誤: {ex.Message}");
            return false;
        }
    }





}