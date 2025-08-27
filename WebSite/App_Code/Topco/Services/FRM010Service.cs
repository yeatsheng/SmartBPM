using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.IO;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Web.UI.DataVisualization.Charting;
/// <summary>
/// FRM010Service 的摘要描述
/// </summary>
public class FRM010Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "010";
    private readonly ProjectService _projSrv;

    public FRM010Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _projSrv = new ProjectService();
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form010Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        string HRID = "";       
        string SealID = "";
        string CDL = "";
        if (formData.APP_EFORM_COMMON.Cocode == "T")
        {
            DataTable BPRoleHR = GetBPRoleHR(formData.APP_EFORM_COMMON.Cocode);
            if (BPRoleHR.Rows.Count > 0)
            {
                HRID = BPRoleHR.Rows[0]["MemberEmpNo"].ToString().Trim();
            }
        }

        if (formData.APP_EFORM_COMMON.Cocode == "T")
        {
            DataTable BPRoleCDL = GetBPRoleCDL(formData.APP_EFORM_COMMON.Cocode);
            if (BPRoleCDL.Rows.Count > 0)
            {
                CDL = BPRoleCDL.Rows[0]["MemberEmpNo"].ToString().Trim();
            }
        }

        DataTable BPRoleSeal = GetBPRoleSeal(formData.APP_EFORM_COMMON.Cocode);
        if (BPRoleSeal.Rows.Count > 0)
        {
            SealID = BPRoleSeal.Rows[0]["MemberEmpNo"].ToString().Trim();
        }

         var LSID = formData.FRM010.LegalEmpNo;
         var SalesmanEmpNo = formData.FRM010.SalesmanEmpNo;

        if (string.IsNullOrEmpty(nextUser))
            return string.Empty;

        // 將 nextUser 按照分號分割成清單
        List<string> userList = new List<string>(nextUser.Split(';'));


        // 將 LSID、SealID 和 HRID 插入到指定位置
        //先檢查並插入 HRID，接著是SalesmanEmpNo、 LSID，最後是 SealID，SealID 會被最後插入到最前面，最終排列順序會是 SealID、LSID、SalesmanEmpNo、HRID
        // 先插入 CDL
        if (userList.Contains(CDL))
        {
            userList.Remove(CDL);
            userList.Insert(0, CDL);
        }

        if (userList.Contains(HRID))
        {
            userList.Remove(HRID);
            userList.Insert(0, HRID);
        }
        if (userList.Contains(SalesmanEmpNo))
        {
            userList.Remove(SalesmanEmpNo);
            userList.Insert(0, SalesmanEmpNo);
        }
        if (userList.Contains(LSID))
        {
            userList.Remove(LSID);
            userList.Insert(0, LSID);
        }
        if (userList.Contains(SealID))
        {
            userList.Remove(SealID);
            userList.Insert(0, SealID);
        }

        // 過濾掉空值，並將清單重新組合成字符串
        nextUser = string.Join(";", userList.Where(user => !string.IsNullOrEmpty(user)));

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name = "formData" ></ param >
    /// < param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form010Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList = new List<string>();
        var bpChainId = "supers-1";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var originalChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//所屬公司董事長
        var ParentCompanyCFO = _procSrv.GetBPRoleUser("A", "CFO");//母公司財務長
        var FinancialAdmin = _procSrv.GetBPRoleUser("A", "Financial_admin");//母公司財務處主管
        var originalGM = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GM");//所屬公司總經理
        var appendUserId = "";
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";


        if (formData.APP_EFORM_COMMON.Cocode == "P" || formData.APP_EFORM_COMMON.Cocode == "J10" || formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "B" || formData.APP_EFORM_COMMON.Cocode == "T03" || formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
        {
            if (formData.APP_EFORM_COMMON.Cocode == "P")
            {
                bpChainId = "supers-0";

                //文件信質為: NVOICE、影本發票(7)投資抵減(9)稅務文件(10)簽核至「supers -6(部經理級)」
                if (formData.FRM010.DocumentTypeId == "7" || formData.FRM010.DocumentTypeId == "9" || formData.FRM010.DocumentTypeId == "10")
                {
                    bpChainId = "supers-6";
                }
                ////文件性質：銀行往來-財會人員專用(15)=>移除。 SealTypeId=財務印鑑3 簽核至「supers-4(副總級)」
                //if (formData.FRM010.SealTypeId == "3")
                //{
                //    bpChainId = "supers-4";
                //}
            }
            if (formData.APP_EFORM_COMMON.Cocode == "J10")
            {
                bpChainId = "supers-0";

                //發票章(11)簽核至「supers -6(部經理級)」
                if (formData.FRM010.SealTypeId == "11")
                {
                    bpChainId = "supers-6";
                }
                ////文件性質：銀行往來-財會人員專用(15)=>移除。 SealTypeId=財務印鑑3 簽核至「supers-4(副總級)」
                //if (formData.FRM010.SealTypeId == "3")
                //{
                //    bpChainId = "supers-4";
                //}
                //20250617新增文件性質：銀行往來-財會人員專用(17)supers-0(董事長級)
                if (formData.FRM010.DocumentTypeId == "17")
                {
                    bpChainId = "supers-0";
                }
            }

            if (formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "B" || formData.APP_EFORM_COMMON.Cocode == "T03")
            {
                bpChainId = "supers-1";

                //文件信質: 法律檔合同、經銷代理合同(v2.1.a)關係企業間背書保證(v2.1.f)訴訟文書(v2.7)、銀行往來合同(v2.1.b)
                if (formData.FRM010.DocumentTypeId == "v2.1.a" || formData.FRM010.DocumentTypeId == "v2.1.f" || formData.FRM010.DocumentTypeId == "v2.7" || formData.FRM010.DocumentTypeId == "v2.1.b")
                {
                    bpChainId = "supers-0";
                }
                //文件性質：業務類合同RMB 100萬（含）以下、非業務類合同RMB 20萬（含）以下(v2.1.d)財務稅務、對外行文(v2.3)人事管理(v2.9)
                if (formData.FRM010.DocumentTypeId == "v2.1.d" || formData.FRM010.DocumentTypeId == "v2.3" || formData.FRM010.DocumentTypeId == "v2.9")
                {
                    bpChainId = "supers-3";
                }
                //文件性質：非業務類合同RMB 1萬（含）以下(v2.1.e)報關報檢委託書(v2.6)
                if (formData.FRM010.DocumentTypeId == "v2.1.e" || formData.FRM010.DocumentTypeId == "v2.6")
                {
                    bpChainId = "supers-4";
                }
                //文件性質：外匯收入確認書(v2.4)
                if (formData.FRM010.DocumentTypeId == "v2.4")
                {
                    bpChainId = "supers-5";
                }
                //文件性質：報關文件(v2.5)
                if (formData.FRM010.DocumentTypeId == "v2.5")
                {
                    bpChainId = "supers-6";
                }
            }

            if (formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode == "T04" || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
            {
                bpChainId = "supers-3";

                //文件性質：財會稅務 - 本票及匯票退回申請(Z.4)財會稅務 - 開具外經證相關文件(Z.5)財會稅務 - 項目登記、發票開立相關文件(Z.6)進出口報關用(Z.9)
                if (formData.FRM010.DocumentTypeId == "Z.4" || formData.FRM010.DocumentTypeId == "Z.5" || formData.FRM010.DocumentTypeId == "Z.6" || formData.FRM010.DocumentTypeId == "Z.9")
                {
                    bpChainId = "supers-6";
                }
                //文件性質：合約(Z.1)銀行往來用(Z.7)登錄註冊用(Z.8)對外行文用(Z.10)訴訟文書(Z.13)
                if (formData.FRM010.DocumentTypeId == "Z.1" || formData.FRM010.DocumentTypeId == "Z.7" || formData.FRM010.DocumentTypeId == "Z.8" || formData.FRM010.DocumentTypeId == "Z.10" || formData.FRM010.DocumentTypeId == "Z.13")
                {
                    bpChainId = "supers-1";
                }

                //銀行往來合同(Z.14)
                if (formData.FRM010.DocumentTypeId == "Z.14")
                {
                    bpChainId = "supers-0";
                }

            }

            
        }
        else
        {//預設公司

            //文件信質為：合約簽訂(1) 非合約文件 - 董事長核准(2)背書保證合約(5)產品物質保證(15)職業安全類文件(16)簽核至「supers -0(執行長級)」和董事長
            if (formData.FRM010.DocumentTypeId == "1" || formData.FRM010.DocumentTypeId == "2" || formData.FRM010.DocumentTypeId == "5" || formData.FRM010.DocumentTypeId == "15" || formData.FRM010.DocumentTypeId == "16")
            {
                bpChainId = "supers-0";
            }
            //文件信質為: NVOICE、影本發票(7)投資抵減(9)稅務文件(10)簽核至「supers -6(部經理級)」
            if (formData.FRM010.DocumentTypeId == "7" || formData.FRM010.DocumentTypeId == "9" || formData.FRM010.DocumentTypeId == "10")
            {
                bpChainId = "supers-6";
            }
            //文件信質為: 行政庶務性非業務性質合約(13) 簽核至「supers-1(執行長級)」
            if (formData.FRM010.DocumentTypeId == "13")
            {
                bpChainId = "supers-1";
            }
            ////文件性質：銀行往來-財會人員專用(15)=>20250617移除。留下SealTypeId=財務印鑑3 簽核至「supers-4(副總級)」
            //if (formData.FRM010.SealTypeId == "3")
            //{
            //    bpChainId = "supers-4";
            //}
            //20250617新增，預設：簽核至「supers-1(執行長級)」
            if (formData.FRM010.DocumentTypeId == "17")
            {
                bpChainId = "supers-1";

            }
        }

        //集團專案"勾選是，階層主管流程一律簽至該公司董事長
        if (formData.FRM010.IsGroupProject.Equals("1"))
        {
            bpChainId = "supers-0";
        }

            //文件信質為以下條件增加該公司董事長:
        if (formData.APP_EFORM_COMMON.Cocode == "P" || formData.APP_EFORM_COMMON.Cocode == "J10" || formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "B" || formData.APP_EFORM_COMMON.Cocode == "T03" || formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
        {
            if (formData.APP_EFORM_COMMON.Cocode == "P")
            {
                if (formData.FRM010.DocumentTypeId == "7" || formData.FRM010.DocumentTypeId == "9" || formData.FRM010.DocumentTypeId == "10")
                {

                }
                else
                {                    
                    appendUserId += originalChairman + ";";
                }
            }
            if (formData.APP_EFORM_COMMON.Cocode == "J10")
            {
                if (formData.FRM010.SealTypeId == "11")
                {

                }
                else if (formData.FRM010.DocumentTypeId == "17" && formData.FRM010.SealTypeId == "3") {
                    //文件性質選擇「銀行往來-財會人員專用」=> 移除加入公司董事長
                    //20250617加入公司董事長
                    appendUserId += originalChairman + ";";
                }
                else
                {
                    appendUserId += originalChairman + ";";
                }
            }
            if (formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "B" || formData.APP_EFORM_COMMON.Cocode == "T03")
            {
                if (formData.FRM010.DocumentTypeId == "v2.1.a" || formData.FRM010.DocumentTypeId == "v2.1.f" || formData.FRM010.DocumentTypeId == "v2.7" || formData.FRM010.DocumentTypeId == "v2.1.b")
                {
                    appendUserId += originalChairman + ";";
                }
                else
                {

                }
            }
            if (formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode == "T04" || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
            {
                //銀行往來合同(Z.14)
                if (formData.FRM010.DocumentTypeId == "Z.14")
                {
                    appendUserId += ParentCompanyCFO + ";";
                    appendUserId += originalChairman + ";";
                }
            }
        }
        else
        {//預設公司

            if (formData.FRM010.DocumentTypeId == "1" || formData.FRM010.DocumentTypeId == "2" || formData.FRM010.DocumentTypeId == "5" || formData.FRM010.DocumentTypeId == "15" || formData.FRM010.DocumentTypeId == "16")
            {
                if ((formData.FRM010.IsGroupProject.Equals("1") && formData.APP_EFORM_COMMON.Cocode == "A")) //選擇「集團專案」已有加簽崇越董事長，碰到A公司不用再處理避免重複
                {
                }
                else
                {
                    appendUserId += originalChairman + ";";
                }
            }
        }

        //有選擇「集團專案」：加簽崇越董事長
        if (formData.FRM010.IsGroupProject.Equals("1"))
        {
            if (!string.IsNullOrEmpty(appendUserId))
            {
                appendUserId += masterChairman+";";
            }
            else
            {
                appendUserId += masterChairman;
            }
        }
        else
        {

        }



        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();

        //20250617新增：預設公司別、嘉益能源、生活(J10)，文件性質：銀行往來-財會人員專用(17)
        //如果foodchainuserlist裡面有FinancialAdmin=>ParentCompanyCFO的排序，將ParentCompanyCFO的排序替換為FinancialAdmin

        if (formData.APP_EFORM_COMMON.Cocode == "P" || formData.APP_EFORM_COMMON.Cocode == "J10")
        {
            if (formData.FRM010.DocumentTypeId == "17")
            {

                int indexCFO = foodchainuserlist.IndexOf(ParentCompanyCFO);//母公司財務長00569
                int indexAdmin = foodchainuserlist.IndexOf(FinancialAdmin);//母公司財務處主管00148

                // 確保兩者都存在，且 FinancialAdmin 在 ParentCompanyCFO 前面
                if (indexAdmin >= 0 && indexCFO > indexAdmin)
                {
                    // 將 ParentCompanyCFO 移除
                    foodchainuserlist.RemoveAt(indexCFO);

                    // 確保 FinancialAdmin 取代原本 CFO 的排序
                    // 可以先移除 FinancialAdmin 再插入新的位置，以防重複
                    foodchainuserlist.RemoveAt(indexAdmin);
                    foodchainuserlist.Insert(indexCFO - 1, FinancialAdmin); // 插入原本 CFO 的位置
                    foodchainuserlist.Add(originalChairman);//簽核至「supers-0(董事長級)」和董事長。

                }
            }
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "B" || formData.APP_EFORM_COMMON.Cocode == "T03" || formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode == "T04") { 
        
        }
        else
        { //預設公司別

            if (formData.FRM010.DocumentTypeId == "17")
            {

                int indexCFO = foodchainuserlist.IndexOf(ParentCompanyCFO);
                int indexAdmin = foodchainuserlist.IndexOf(FinancialAdmin);

                // 確保兩者都存在，且 FinancialAdmin 在 ParentCompanyCFO 前面
                if (indexAdmin >= 0 && indexCFO > indexAdmin)
                {
                    // 將 ParentCompanyCFO 移除
                    foodchainuserlist.RemoveAt(indexCFO);

                    // 確保 FinancialAdmin 取代原本 CFO 的排序
                    // 可以先移除 FinancialAdmin 再插入新的位置，以防重複
                    foodchainuserlist.RemoveAt(indexAdmin);
                    foodchainuserlist.Insert(indexCFO - 1, FinancialAdmin); // 插入原本 CFO 的位置
                }
            }
        }



        //將撈取的人重新排序，這作法為了確保集董在最後一個簽核
        if (foodchainuserlist.Contains(groupChairman))
        {
            foodchainuserlist.RemoveAll(x => x == groupChairman);
            foodchainuserlist.Add(groupChairman);
        }

        //Z開頭公司以及T01、T02、T03，銀行往來合同(Z.14)，母公司財務長須排在總經理跟董事長之前
        if (formData.APP_EFORM_COMMON.Cocode == "T01" || formData.APP_EFORM_COMMON.Cocode == "T02" || formData.APP_EFORM_COMMON.Cocode == "T04" || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
        {
            //銀行往來合同(Z.14)
            if (formData.FRM010.DocumentTypeId == "Z.14")
            {
                
                if (foodchainuserlist.Contains(ParentCompanyCFO))
                {
                 
                    foodchainuserlist.RemoveAll(x => x == ParentCompanyCFO);
                }

                // 找到 originalGM 
                int index = foodchainuserlist.IndexOf(originalGM);

                // 檢查 originalGM 是否在列表中
                if (index != -1)
                {
                    // 在 originalGM 之前插入 ParentCompanyCFO
                    foodchainuserlist.Insert(index, ParentCompanyCFO);
                }
                else
                {
                    // 如果 originalGM 不在列表中，則將 ParentCompanyCFO 加到列表末尾
                    foodchainuserlist.Add(ParentCompanyCFO);
                }
            }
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
      

        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，集董一定要在最後一個
        if (nextUsersList.Contains(groupChairman))
        {

            // 安永除了直屬郭董的同仁外，一律不給郭董簽核
            if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x))
            {
                if (foodchainuserleaderlist[0].Contains(groupChairman))
                {
                    nextUsersList.RemoveAll(x => x == groupChairman);
                    nextUsersList.Add(groupChairman);
                }
                else
                {
                    nextUsersList.RemoveAll(x => x == groupChairman);
                }
            }
            else
            {
                nextUsersList.RemoveAll(x => x == groupChairman);
                nextUsersList.Add(groupChairman);
            }
        }

        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());
        

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;


        return nextUsers;

    }

    /// <summary>
    /// 檢查申請人直屬主管是否為集董
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool CheckSupervisorGC(Form010Data formData, UserInfoModel loginUser)
    {
        var result = true;
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var bpChainId = "supers-1";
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
    public string ReportToPreSigner(Form010Data formData, UserInfoModel loginUser)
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


    public DataTable GetSealType(string cocode,string DeptNo) 
    {
        if(cocode =="A" || cocode == "P" || cocode == "L" || cocode == "T" || cocode == "B" || cocode == "T03" || cocode == "T01" || cocode == "T02" || cocode == "T04" || cocode.StartsWith("Z"))
        {
            if(cocode.StartsWith("Z"))
            {
                cocode = "Z*";
            }
        }
        else
        {
            cocode = "*";//預設公司
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "";
            //表單公司別為崇越(A) 且 申請部門為會計處(00220)、會計一部(00221)、會計二部(00222)、會計三部(00223)、行政總務部(00140)、財務長室(00264)或投資管理處(00164)、總管理處(00267)：「用印種類」顯示其它(請說明)
            if (cocode == "A" && (DeptNo == "00220" || DeptNo == "00221" || DeptNo == "00222" || DeptNo == "00223" || DeptNo == "00140" || DeptNo == "00264" || DeptNo == "00164" || DeptNo == "00267"))
            {
                sql = string.Format(@"
                        select SealTypeId,SealType from FRM010_R1 where CoCode ='{0}' and Status ='Y' group by SealTypeOrderNo,SealTypeId,SealType order by SealTypeOrderNo
                                     ", cocode);
            }
            else
            {
                 sql = string.Format(@"
                        select SealTypeId,SealType from FRM010_R1 where CoCode ='{0}' and Status ='Y' and SealTypeId <>'7' group by SealTypeOrderNo,SealTypeId,SealType order by SealTypeOrderNo
                                     ", cocode);
            }

            return ee.ExecuteDataTable(sql);

        }

    }
    
    public DataTable GetDocumentType(string cocode,string SealTypeId)
    {
        if (cocode == "A" || cocode == "P" || cocode == "L" || cocode == "T" || cocode == "B" || cocode == "T03" || cocode == "T01" || cocode == "T02" || cocode == "T04" || cocode.StartsWith("Z"))
        {
            if (cocode.StartsWith("Z"))
            {
                cocode = "Z*";
            }
        }
        else
        {
            cocode = "*";
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select DocumentTypeId,DocumentType from FRM010_R1 where CoCode ='{0}' and Status ='Y'  and SealTypeId ='{1}' order by DocumentTypeOrderNo
                                     ", cocode, SealTypeId);

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetBPMContractCode(string cocode, string FormInstID)
    {
        if (!BPMTableExists("FRM106"))
        {          
            return new DataTable();
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ContractCode from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2ContractCode(string cocode, string FormInstID)
    {
        
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ContractCode from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select contractcode from odmga106 where (cocode ='HXX' or cocode ='H01') and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetBPMContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select COUNT(*) AS CNT FROM FRM010,BPMDB.dbo.BPMInstTasks,TOPCO_BPM.dbo.APP_EFORM_COMMON
                        where 1=1
                        and FRM010.TaskID = BPMInstTasks.TaskID
                        and FRM010.TaskID =　APP_EFORM_COMMON.TaskID
                        and BPMInstTasks.State <>'Deleted'
                        and FRM010.CoCode ='{0}'
                        and APP_EFORM_COMMON.AttachForm ='{1}' 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable Getk2ContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        
              SELECT COUNT(*) AS CNT FROM FRM010 
              WHERE COCODE='{0}' AND AttachList='{1}' AND (Status <> 'DELETED' AND Status <> 'TEMPORARY')
 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        
              SELECT COUNT(*) AS CNT FROM odmga011,resda
              WHERE cocode='{0}' AND attachlist='{1}' 
             and odmga011.odmga011001 = resda.resda001
             and odmga011.odmga011002 = resda.resda002
             and resda.resda021 <>'4'
 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }



    public DataTable ChecklatestContract(string cocode, string AttachForm, string ContractCode)
    {
        if (!BPMTableExists("FRM106"))
        {
            return new DataTable();
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select TOP 1* from (
                                 SELECT  FRM106.FormInstID,SDateTime FROM FRM106,BPMDB.dbo.BPMInstTasks,TOPCO_BPM.dbo.APP_EFORM_COMMON 
                                 WHERE 1=1 
                                 AND FRM106.TaskID=BPMInstTasks.TaskID 
                                 AND FRM106.TaskID=APP_EFORM_COMMON.TaskID 
                                 AND BPMInstTasks.State <>'Deleted' 
                                 AND FRM106.CoCode='{0}' 
                                 AND FRM106.ContractCode='{2}'
                                 union all
                         SELECT  FORMINSTID,SDateTime FROM TOPCO_EFORM.dbo.FRM106 
                                 WHERE Status='FILED' AND CoCode='{0}' AND ContractCode='{2}'
                                  )a
                             where 1=1
                            ORDER BY SDateTime DESC
                                     ", cocode, AttachForm, ContractCode);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable CheckEFlatestContract(string cocode, string AttachForm, string ContractCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select TOP 1 odmga106002 as FormInstID from odmga106,resda 

                        where 1=1
                        and odmga106.cocode ='{0}'
                        and odmga106.odmga106001 = resda.resda001
                        and odmga106.odmga106002 = resda.resda002                      
                        and odmga106.contractcode ='{2}'
                        and resda.resda021<>'4'
                        ORDER　by odmga106.CREATE_DATE DESC
                                     ", cocode, AttachForm, ContractCode);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetBPMLegal(string cocode, string FormInstID)
    {
        if (!BPMTableExists("FRM106"))
        {
            return new DataTable();
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select LegalEmpNo as LSID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetBPMSales(string cocode, string FormInstID)
    {
        if (!BPMTableExists("FRM106"))
        {
            return new DataTable();
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select SalesmanEmpNo as SalesID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2Legal(string cocode, string FormInstID)
    {
       
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select AssignUser as LSID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2Sales(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ApplyEmpno as SalesID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFLegal(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select assignuser as LSID from odmga106,resak where (odmga106.cocode ='HXX' or odmga106.cocode ='H01') 
                                                               and odmga106.assignuser = resak.resak001　and (resak.resak898 IS NULL OR resak.resak898 = '' OR resak.resak898 > CONVERT(varchar(12) , getdate(), 112)) 
                                                               and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFSales(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select sempno as SalesID from odmga106 where (cocode ='HXX' or cocode ='H01') and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable UpDateConTract(string cocode,string ContractCode,string SignetStatus)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        UPDATE TOPCO_CONTRACT.dbo.CONTRACT_CONTRACT SET SignetStatus='{2}' 
                        WHERE Code='{1}' AND COCODE='{0}'
 
                                     ", cocode, ContractCode, SignetStatus);
            return ee.ExecuteDataTable(sql);
        }
    }

    public bool Checklegal(string cocode, string EMPNO)
    {
        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"
                        select DEPTNO
                             from dcd003$master where EMPNO ='{0}' and COCODE='A' and DEPTNO ='00192'
                                     ", EMPNO, cocode);//固定帶A公司避免其他公司無法務虛擬工號問題

            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
            return result;
        }
    }

    public DataTable GetBPRoleSeal(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                        SELECT         MemberEmpNo  FROM   APP_BPROLE
                        WHERE          (BPRoleID = 'Seal') AND (CoCode = 'A') 
                                     ", cocode);
            return ee.ExecuteDataTable(sql);
        }
    }
    
    public DataTable GetBPRoleHR(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                        SELECT         MemberEmpNo  FROM   APP_BPROLE
                        WHERE          (BPRoleID = 'HR_Assist1') AND (CoCode = 'T') 
                                     ", cocode);
            return ee.ExecuteDataTable(sql);
        }
    }
    public DataTable GetBPRoleCDL(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                        SELECT         MemberEmpNo  FROM   APP_BPROLE
                        WHERE          (BPRoleID = 'CustomsDeptLeader') AND (CoCode = 'T') 
                                     ", cocode);
            return ee.ExecuteDataTable(sql);
        }

        //Chairman
        //CustomsDeptLeader
        //string CustomsDeptLeader = _procSrv.GetBPRoleUser(cocode, "CustomsDeptLeader");

        //DataTable dt = new DataTable();
        //dt.Columns.Add("MemberEmpNo", typeof(string));

        //if (!string.IsNullOrEmpty(CustomsDeptLeader))
        //{
        //    dt.Rows.Add(CustomsDeptLeader);
        //}

        //return dt;
    }

    public DataTable GetCOSIGN(string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        SELECT     *    FROM   APP_EFORM_COSIGN
                        WHERE          FormInstID  = '{0}'
                                     ", FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public string GetBPRoleFinAdmin(string cocode)
    {
        string result = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                        SELECT         MemberEmpNo  FROM   APP_BPROLE
                        WHERE          (BPRoleID = 'Financial_admin') AND (CoCode = '{0}') 
                                     ", cocode);
            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = dt.Rows[0]["MemberEmpNo"].ToString().Trim();
            }
            return result;
        }
    }

    public string GetBPRoleFinEndorsementAdmin(string cocode)
    {
        string result = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var sql = string.Format(@"
                        SELECT         MemberEmpNo  FROM   APP_BPROLE
                        WHERE          (BPRoleID = 'Financial_endorsement_admin') AND (CoCode = '{0}') 
                                     ", cocode);
            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = dt.Rows[0]["MemberEmpNo"].ToString().Trim();
            }
            return result;
        }
    }

    private bool BPMTableExists(string tableName)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var checkTableSql = string.Format("SELECT COUNT(*) FROM information_schema.tables WHERE table_name = '{0}'", tableName);
            var count = (int)ee.ExecuteScalar(checkTableSql);
            return count > 0;
        }
    }

    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(Form010Data formData, params string[] removeValues)
    {
        var nextUser = _projSrv.GetSignUsers(new ProjectQueryModel
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode,
            ProjId = formData.FRM010.ProjNo
        }, FORM_ID);

        return nextUser.RemoveRepeatSigner(removeValues);
    }

    /// <summary>
    /// 取得專案簽核人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetProjectData(Form010Data formData, UserInfoModel loginUser)
    {
        var empnos = "";
        var msg = "";
        var msgresult = "";
        List<string> list = new List<string>();
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
        object postdata = new { ProjNo = formData.FRM010.ProjNo };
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
    /// 取得蘇州專案簽核人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetZProjectData(Form010Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        List<string> applylist = new List<string>();
        List<string> projempnolist = new List<string>();
        applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
        string projData = "";
        if (!string.IsNullOrEmpty(formData.FRM010.ProjNo))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SJDBConnString))
            {
                var sql = string.Format(@"
                        SELECT DISTINCT A.PROJNO, A.EMPNO, C.EMPNAMEC, A.ADM_RANK 
                         FROM DPJ236 A, DPJ200 B, DCD003 C 
                          WHERE A.COCODE=B.COCODE AND A.PROJNO=B.PROJNO 
                            AND A.COCODE=C.COCODE AND A.EMPNO=C.EMPNO 
                            AND (RTRIM(C.QUITDATE) IS NULL OR C.QUITDATE >=TO_CHAR(SYSDATE,'YYYYMMDD')) 
                            AND B.STATUS='N' AND RTRIM(B.ACLOSEDATE) IS NULL 
                            AND A.ADM_RANK IN ('2','3') 
                            AND A.START_DATE <= TO_CHAR(SYSDATE,'YYYYMMDD') 
                            AND (RTRIM(A.END_DATE) IS NULL OR A.END_DATE >= TO_CHAR(SYSDATE,'YYYYMMDD')) 
                            AND A.STATUS='N' 
                            AND A.PROJNO='{0}' 
                                     ", formData.FRM010.ProjNo);

                var dt = ee.ExecuteDataTable(sql);

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        if (!string.IsNullOrEmpty(dt.Rows[i]["EMPNO"].ToString().Trim()))
                        {
                            projData += dt.Rows[i]["EMPNO"].ToString().Trim() + ";";
                        }
                    }

                }

                projempnolist = projData.Split(';').ToList(); //專案簽核人員資料

                List<string> stationASigners = GetAllUsersInStationD(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
                var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
                projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
                var projempno = string.Join(";", projlist);
                nextUser = projempno;
            }
         
        }

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

}