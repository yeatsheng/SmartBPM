using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM049Service 的摘要描述
/// </summary>
public class FRM049Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "049";
    public FRM049Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form049Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得移出部門主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns>
    //public string GetAllUsersInStationB(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); // 集董
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"); // 執行長
    //    var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"); // 董事長

    //    var nextUsers = GetB_Data(formData);
    //    var Bdata = nextUsers.Split(';').ToList();
    //    List<string> stationDSigners = GetD_Data(formData, loginUser).Split(';').ToList();
    //    var gotoCList = new List<string> { ceo, chairman, groupChairman };

    //    // 檢查是否有簽核者在 gotoCList 中，將其移至 DestinationUserD，並從 Bdata 中移除
    //    List<string> destinationUserD = Bdata.Where(user => gotoCList.Contains(user)).ToList();
    //    Bdata = Bdata.Except(destinationUserD).ToList();

    //    // 將移入部門的會簽人員排除
    //    List<string> stationCSigners = GetC_Data(formData).Split(';').ToList();
    //    Bdata = Bdata.Except(stationCSigners).ToList();

    //    // 如果 stationDSigners 中的第一位簽核者是 groupChairman，且 Cdata 中沒有任何簽核者，將 Bdata 的最後一位簽核者移到階層主管簽核
    //    if (!stationCSigners.Any() && stationDSigners[0].Contains(groupChairman))
    //    {
    //        if (Bdata.Any())
    //        {
    //            Bdata.RemoveAt(Bdata.Count - 1);
    //        }
    //    }

    //    // 將集董放置為最後一位簽核者
    //    if (stationDSigners.Contains(groupChairman))
    //    {
    //        stationDSigners.Remove(groupChairman);
    //        stationDSigners.Add(groupChairman);
    //    }

    //    // 最後更新 nextUsers
    //    nextUsers = string.Join(";", Bdata);

    //    return nextUsers;
    //}




    public string GetAllUsersInStationB(Form049Data formData, UserInfoModel loginUser)
    {
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var nextUsers = GetB_Data(formData);
        var Bdata = nextUsers.Split(';').ToList();
        var Cdata = nextUsers.Split(';').ToList();
        List<string> stationDSigners = GetD_Data(formData, loginUser).Split(';').ToList();
        //移入部門關卡無簽核人，階層主管第一位簽核人是集董，則將移出部門關卡最後一位簽核人移至階層主管關卡簽核
        if (!Cdata.Any() && stationDSigners[0].Contains(groupChairman))
        {
            List<string> filtered = Bdata.Take(Bdata.Count() - 1).ToList();
            nextUsers = string.Join(";", filtered);
        }
        return nextUsers;
    }


    /// <summary>
    /// 取得移入部門主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form049Data formData, UserInfoModel loginUser)
    {
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); // 集董
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"); // 執行長
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"); // 董事長

        // STEP C1 和 C2: 使用 GetC_Data 獲取簽核資料並檢查重要簽核者
        var nextUsers = GetC_Data(formData);
        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }

        var importantSigners = new List<string> { ceo, chairman, groupChairman };
        var Cdata = nextUsers.Split(';').ToList();
        var destinationUserD = GetD_Data(formData, loginUser).Split(';').ToList();

        // STEP C3: 移除已存在於 destinationUserD 的重要簽核者
        foreach (var signer in importantSigners)
        {
            if (Cdata.Contains(signer) && !destinationUserD.Contains(signer))
            {
                destinationUserD.Add(signer);
                Cdata.Remove(signer);
            }
        }

        // STEP C4: 獲取簽核至董事長的所有簽核者，並移除 STEP C1 的簽核者
        var chairmanSigners = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman").Split(';').ToList();
        foreach (var signer in chairmanSigners)
        {
            if (Cdata.Contains(signer))
            {
                Cdata.Remove(signer);
            }
        }

        // STEP C5: 將所有董事長簽核者加入 destinationUserD
        foreach (var signer in chairmanSigners)
        {
            if (!destinationUserD.Contains(signer))
            {
                destinationUserD.Add(signer);
            }
        }

        // 更新 nextUsers
        nextUsers = string.Join(";", Cdata);

        // 返回 nextUsers 或其他需要返回的值
        return nextUsers;
    }

    //public string GetAllUsersInStationC(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
    //    var nextUsers = GetC_Data(formData);
    //    var Cdata = nextUsers.Split(';').ToList();
    //    List<string> stationDSigners = GetD_Data(formData,loginUser).Split(';').ToList();
    //    //階層主管第一位簽核人是集董，則將移入部門關卡最後一位簽核人移至階層主管關卡簽核
    //    if (stationDSigners[0].Contains(groupChairman))
    //    {
    //        List<string> filtered = Cdata.Take(Cdata.Count() - 1).ToList();
    //        nextUsers = string.Join(";", filtered);
    //    }
    //    return nextUsers;
    //}


    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    {
        var nextUsers = GetD_Data(formData, loginUser);
        var Bdata = GetB_Data(formData).Split(';').ToList();
        //var Cdata = GetC_Data(formData).Split(';').ToList();
        //GetCtoD_Data不排除CEO
        var Cdata = GetCtoD_Data(formData).Split(';').ToList();
        
        var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
        var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
        BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
        CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

        List<string> stationDSigners = nextUsers.Split(';').ToList();
        var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
        var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");

        // 檢查 Cdata 中是否有 CEO，如果有，移到 stationDSigners 並從 Cdata 中移除
        if (Cdata.Contains(ceo))
        {
            //stationDSigners.Add(ceo);
            //Cdata.Remove(ceo);
            Cdata.Remove(ceo);
            stationDSigners.Insert(0, ceo);
        }
        //STEP D1：「是否需要經集團董事長簽核」勾選需要 且 表單公司別非下述公司(J07(安永生技)、J10(安永生活)、
        //L(康寶生醫)、J15(鼎越)、J16(廬醫山)、J17(安永樂活)、H(建越)、H01(建越台中)、P(嘉益能源))
        if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
        {
            //STEP D2：申請人送單時，取得所有階層主管節點的簽核人員將值存入主表的{ DestinationUserD }
            stationDSigners.Add(chairman);

            //若有崇越董事長(公司別固定為A，簽核角色：Chairman)和集董，則移除崇越董事長和集董
            if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
            {
                stationDSigners.Remove(chairman);
                stationDSigners.Remove(groupChairman);
                stationDSigners.Add(chairman);
            }
        }
        else //STEP D1的ELSE
        {
            //配合測試案例9(1)、(2)
            if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
            {
                // 將 groupChairman 加入到 stationDSigners
                stationDSigners.Add(groupChairman);
            }
            else
            {
                if (IsNeedGroupChairmanApproval(formData)) {
                    stationDSigners.Remove(groupChairman);
                }
                
                //if (!excludedCompanies.Contains(formData.FRM049.NewCocode))
                //{
                //    stationDSigners.Remove(groupChairman);
                //}
            }


        }

        //if(!IsNeedGroupChairmanApproval(formData)) //STEP D1的ELSE
        //{
        //    stationDSigners.Remove(groupChairman);
        //}

        if (stationDSigners.Contains(groupChairman))
        {
            if (Cdata.Count == 1 && Cdata[Cdata.Count - 1].Equals(formData.APP_EFORM_COMMON.ApplyEmpNo) && string.IsNullOrEmpty(GetAllUsersInStationB(formData, loginUser)))
            {
                nextUsers = "";
            }
            else
            {
                nextUsers = BUser + CUser;
                nextUsers = nextUsers.TrimEnd(';');
            }
        }

        //// 將集董放置為最後一位簽核者
        //if (stationDSigners.Contains(groupChairman))
        //{
        //    stationDSigners.Remove(groupChairman);
        //    stationDSigners.Add(groupChairman);
        //}
        nextUsers = string.Join(";", stationDSigners);

        return nextUsers;
    }

    private bool IsNeedGroupChairmanApproval(Form049Data formData)
    {
        var val = formData.FRM049.IsReportToChairman;

        // 根据IsReportToChairman的值来进行判断
        if (val.HasValue)
        {
            // 如果IsReportToChairman有值，返回相应的布尔值
            return val.Value;
        }
        else
        {
            // 如果IsReportToChairman为null，假设不需要集团董事长签核
            return false;
        }

    }




    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetC_Data(formData).Split(';').ToList();
    //    var BUser = Bdata[Bdata.Count() - 1];
    //    var CUser = Cdata[Cdata.Count() - 1];
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); // 定義 groupChairman
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");

    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }

    //    if (stationDSigners.Contains(groupChairman))
    //    {
    //        if (Cdata.Count == 1 && Cdata[Cdata.Count - 1].Equals(formData.APP_EFORM_COMMON.ApplyEmpNo) && string.IsNullOrEmpty(GetAllUsersInStationB(formData, loginUser)))
    //        {
    //            nextUsers = "";
    //        }
    //        else
    //        {
    //            nextUsers = BUser + CUser;
    //            nextUsers = nextUsers.TrimEnd(';');
    //        }
    //    }

    //    // 將集董放置為最後一位簽核者
    //    if (stationDSigners.Contains(groupChairman))
    //    {
    //        stationDSigners.Remove(groupChairman);
    //        stationDSigners.Add(groupChairman);
    //    }
    //    nextUsers = string.Join(";", stationDSigners);

    //    return nextUsers;
    //}

    //private bool IsNeedGroupChairmanApproval(Form049Data formData)
    //{
    //    // 根據您的需求來實現具體的判斷邏輯
    //    // 假設有一個方法可以檢查某些條件來判斷是否需要經集團董事長簽核
    //    return true; // 或根據具體條件返回 true 或 false
    //}




    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
    //    var nextUsers = GetD_Data(formData,loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetC_Data(formData).Split(';').ToList();
    //    var BUser = Bdata[Bdata.Count() - 1];
    //    var CUser = Cdata[Cdata.Count() - 1];
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').ToList();
    //    //階層主管第一位簽核人是集董，則將移出部門或移入部門關卡最後一位簽核人加到階層主管關卡簽核
    //    if (stationDSigners[0].Contains(groupChairman))
    //    {
    //        //移入部門主管關卡只有一位簽核者且移入部門主管最後一位簽核者是發起人且移出部門主管關卡無簽核者
    //        if (Cdata.Count().Equals(1) && Cdata[Cdata.Count() - 1].Equals(formData.APP_EFORM_COMMON.ApplyEmpNo) && string.IsNullOrEmpty(GetAllUsersInStationB(formData, loginUser)))
    //        {
    //            nextUsers = "";
    //        }
    //        else
    //        {
    //            nextUsers = BUser + CUser;
    //            nextUsers = nextUsers.TrimEnd(';');
    //        }
    //    }        
    //    return nextUsers;
    //}


    /// <summary>
    /// 取得人事主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationE(Form049Data formData, UserInfoModel loginUser)
    {
        var sHRadmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin");
        var sHRadmin1= _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin1");
        var HRman = "";     
        if (formData.APP_EFORM_COMMON.Cocode.IndexOfAny(new char[] { 'X', 'T', 'Z', 'G' }) >= 0)
        {
            HRman = sHRadmin;
        }
        else
        {
            HRman = sHRadmin1;
        }
        if(loginUser.UserID.Equals(sHRadmin1) && !sHRadmin1.Equals(sHRadmin))
        {
            HRman = sHRadmin;
        }
        var nextUser = string.Join(";", HRman);
        if (string.IsNullOrEmpty(nextUser))
        {
            return string.Empty;
        }
        return nextUser;
    }
    /// <summary>
    /// 是否給集團董事長簽核判斷
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetIsGoToGPChairman(Form049Data formData, UserInfoModel loginUser)
    {
        var result = "0";
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var StationD_data = GetAllUsersInStationD(formData, loginUser); //階層主管過濾後的簽核人
        var D_data = GetD_Data(formData, loginUser); //階層主管原本的簽核人
        //是否需要經集團董事長簽核勾選"需要"或流程有集董，就表示要給集董簽核
        if (formData.FRM049.IsReportToChairman == true || (string.IsNullOrEmpty(StationD_data) && D_data.Contains(groupChairman)))
        {
            result = "1";
        }
        return result;
    }
    /// <summary>
    /// 是否顯示上呈按鈕判斷
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetIsReportTo(Form049Data formData, UserInfoModel loginUser)
    {
        var result = "0";
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var StationD_data = GetAllUsersInStationD(formData, loginUser); //階層主管過濾後的簽核人
        var D_data = GetD_Data(formData, loginUser); //階層主管原本的簽核人
        if (formData.FRM049.IsReportToChairman == false && !string.IsNullOrEmpty(StationD_data) && D_data.Contains(groupChairman))
        {
            result = "1";
        }
        return result;
    }
    /// <summary>
    /// 取得移出部門關卡簽核資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetB_Data(Form049Data formData)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "GroupChairman"),
        };
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.OutCocode, bpChainId,formData.FRM049.OutDeptno, formData.FRM049.ChangeEmpno);
        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }
        if (gotoCList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !gotoCList.Contains(x)));
        }
        //忽略在移入部門會簽核到的簽核人員
        List<string> stationCSigners = GetC_Data(formData).Split(';').ToList();
        if (stationCSigners.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !stationCSigners.Contains(x)));
        }

        return nextUsers;
    }
    /// <summary>
    /// 取得移入部門關卡簽核資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetC_Data(Form049Data formData)
    {
        var bpChainId = "supers-3";
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");

        var gotoCList = new List<string> { ceo, chairman, groupChairman };

        var nextUsers = formData.FRM049.NewLeaderEmpno + ";" +
                        _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);

        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }

        var nextUsersList = nextUsers.Split(';').ToList();
        var destinationUserD = new List<string>();

        foreach (var user in gotoCList)
        {
            if (nextUsersList.Contains(user))
            {
                destinationUserD.Add(user);
                nextUsersList.Remove(user);
            }
        }

        // 假設 DestinationUserD 是 Form049Data 中的屬性
        //formData.DestinationUserD = string.Join(";", destinationUserD);

        nextUsers = string.Join(";", nextUsersList);

        return nextUsers;
    }


    //private string GetC_Data(Form049Data formData)
    //{
    //    var bpChainId = "supers-3";
    //    var gotoCList = new List<string>
    //{
    //    _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
    //    _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
    //    _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"),
    //};
    //    var nextUsers = formData.FRM049.NewLeaderEmpno + ";" + _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);
    //    if (string.IsNullOrEmpty(nextUsers))
    //    {
    //        return string.Empty;
    //    }
    //    if (gotoCList.Any(x => nextUsers.Contains(x)))
    //    {
    //        nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !gotoCList.Contains(x)));
    //    }
    //    return nextUsers;
    //}

    //private string GetC_Data(Form049Data formData)
    //{
    //    var bpChainId = "supers-3";
    //    var gotoCList = new List<string>
    //    {
    //        _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
    //        _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
    //        _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"),
    //    };
    //    var nextUsers = formData.FRM049.NewLeaderEmpno + ";" + _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId,formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);
    //    if (string.IsNullOrEmpty(nextUsers))
    //    {
    //        return string.Empty;
    //    }
    //    if (gotoCList.Any(x => nextUsers.Contains(x)))
    //    {
    //        nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !gotoCList.Contains(x)));
    //    }
    //    return nextUsers;
    //}


    /// <summary>
    /// 取得階層主管關卡簽核資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    private string GetD_Data(Form049Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman");
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //母公司董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var appendUserId = chairman;
        var currentUser = loginUser.UserID;
        var signUsers = new List<string> { };
        var outCeo = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "CEO");
        var outChairman = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Chairman");
        List<string> stationBSigners = GetB_Data(formData).Split(';').ToList();
        List<string> stationCSigners = GetC_Data(formData).Split(';').ToList();

        if (formData.FRM049.NewCocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J10"))
        {
            appendUserId = formData.FRM049.IsReportToChairman == true ? groupChairman : string.Empty;
        }
        if (!formData.FRM049.OutDeptno.Equals(formData.FRM049.NewDeptno))
        {
            if (stationBSigners.Contains(outCeo) && !stationCSigners.Contains(outCeo))
            {
                nextUser = outCeo;
            }
            else if (stationBSigners.Contains(outChairman) && !stationCSigners.Contains(outChairman))
            {
                nextUser = outChairman;
            }

            if (nextUser.Equals(groupChairman))
            {
                nextUser = string.Empty;
            }
        }

     
        if (string.IsNullOrEmpty(nextUser))
        {
            //為什麼加入0003? appendUserId=>supers-1改成3
            List<string> foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, "supers-1",formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno, appendUserId).Split(';').ToList();
            nextUser = string.Join(";", foodchainuser.Where(x => !stationCSigners.Contains(x)));
            nextUser = _procSrv.ChangeToGChairman(formData.FRM049.NewCocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, nextUser, masterChairman, groupChairman);
        }

        if (formData.FRM049.IsReportToChairman == true)
        {
            if (string.IsNullOrEmpty(nextUser))
            {
                if (currentUser.Equals(chairman) && !chairman.Equals(masterChairman) && !chairman.Equals(groupChairman))
                {
                    if (formData.FRM049.NewCocode.Equals("J07") || formData.FRM049.NewCocode.Equals("J10") || formData.FRM049.NewCocode.Equals("J15") || formData.FRM049.NewCocode.Equals("J17") || formData.FRM049.NewCocode.Equals("H") || formData.FRM049.NewCocode.Equals("H01") || formData.FRM049.NewCocode.Equals("P"))
                    {
                        nextUser = groupChairman;
                    }
                    else
                    {
                        nextUser = masterChairman;
                    }
                }
                else if (currentUser.Equals(masterChairman) && !masterChairman.Equals(groupChairman))
                {
                    nextUser = groupChairman;
                }
            }
            else
            {
                if (formData.FRM049.NewCocode.Equals("J17") && nextUser.Equals(chairman))
                {
                    nextUser = groupChairman;
                }
            }
        }
        else
        {
            if (formData.FRM049.NewCocode.Equals("J17") && nextUser.Equals(chairman))
            {
                nextUser = string.Empty;
            }
        }

        if (!string.IsNullOrEmpty(nextUser) && !signUsers.Any(x => nextUser.Contains(x)))
        {
            signUsers.Add(nextUser);
        }

        var nextUsers = string.Join(";", signUsers.Distinct().Where(x => !formData.FRM049.ChangeEmpno.Equals(x)));

        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }
        return nextUsers;
    }
    /// <summary>
    /// 取得移入部門包含CEO寫入關卡D
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetCtoD_Data(Form049Data formData)
    {
        var bpChainId = "supers-3";
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");

        //var gotoCList = new List<string> { ceo, chairman, groupChairman };

        var nextUsers = formData.FRM049.NewLeaderEmpno + ";" +
                        _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);

        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }

        var nextUsersList = nextUsers.Split(';').ToList();
        //var destinationUserD = new List<string>();

        //foreach (var user in gotoCList)
        //{
        //    if (nextUsersList.Contains(user))
        //    {
        //        destinationUserD.Add(user);
        //        nextUsersList.Remove(user);
        //    }
        //}


        nextUsers = string.Join(";", nextUsersList);

        return nextUsers;
    }
    #region UI Data
    /// <summary>
    /// 表單載入時，逐一驗證申請人是否符合申請資格
    /// </summary>
    /// <param name="cocode">表單公司別</param>
    /// <param name="empno">申請人工號</param>
    /// <param name="date">申請日期</param>
    /// <param name="dclass">申請人職等</param>
    /// <returns></returns>
    public bool CheckUserIsOK(string cocode,string empno,string date,int dclass)
    {
        var result = false;
        var chairman = _procSrv.GetBPRoleUser(cocode, "Chairman");
        var chairmanA = _procSrv.GetBPRoleUser("A", "Chairman");
        if (dclass >= 6 && !empno.Equals(chairman) && !empno.Equals(chairmanA))
        {
            result = true;
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT * FROM FRM049_R2 WHERE CoCode=@CoCode AND Empno=@Empno AND ( @ApplyDate BETWEEN StartDateTime AND StopDateTime)");
            var sqlParams = new { CoCode = cocode, Empno = empno , ApplyDate=date};
            var dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
        }
        return result;
    }
    /// <summary>
    /// 取得Mail收件者的資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetReceiver(Form049Data formData)
    {
        var receiver = "";
        if(!formData.FRM049.OutCocode.Equals(formData.FRM049.NewCocode))
        {
            if(formData.FRM049.OutCocode.Equals("A"))
            {
                if(Convert.ToInt32(formData.FRM049.OutDClass) < 7)
                {
                    receiver= _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary");
                }
                else
                {
                    receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
                }
            }
            else
            {
                receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
            }
            if(formData.FRM049.NewCocode.Equals("A"))
            {
                if (Convert.ToInt32(formData.FRM049.NewDClass) < 7)
                {
                    receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary");
                }
                else
                {
                    receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary_Admin");
                }
            }
            else
            {
                receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary_Admin");
            }
        }
        else
        {
            if (formData.FRM049.OutCocode.Equals("A"))
            {
                if (Convert.ToInt32(formData.FRM049.OutDClass) < 7)
                {
                    receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary");
                }
                else
                {
                    receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
                }
            }
            else
            {
                receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
            }
        }
        return receiver;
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
            return ee.ExecuteDataTable(sql,sqlParams);
        }
    }
    /// <summary>
    /// 取得姓名(工號)資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public DataTable BindEmployee(string cocode, string empno = "")
    {
        var str = !string.IsNullOrEmpty(empno) ? " AND E.EMPNO=:EMPNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT E.COCODE,E.EMPNO,E.EMPNAMEC,E.EMPNAMEC||'('||E.EMPNO||')' EMPLOYEE, E.DEPTNO, D.DEPTABBV, E.LEADER, E.DUTYSCRIPT, E.DCLASS, 
                                    E.JOB_TYPE FROM DCD003$MASTER E, DCD002$MASTER D 
                                    WHERE E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                                    AND E.DEPTNO NOT LIKE '*%' AND E.QUITDATE IS NULL AND E.ESTATUS <> '3' AND 
                                    E.EMPNO NOT IN ('00002','00003') 
                                    AND E.EMPNO NOT LIKE '?%' AND E.EMPNO NOT LIKE '*%' AND E.EMPNO NOT LIKE '#%' 
                                    AND E.EMPNO NOT LIKE '!%' AND E.EMPNO NOT LIKE '*%' 
                                    AND E.COCODE=:COCODE" + str + "ORDER BY E.DEPTNO, E.EMPNO");
            var sqlParams = new { COCODE = cocode, EMPNO = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得單位部門資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetDeptnoDataTable(string cocode = "",string deptno = "")
    {
        var str = string.Empty;
        str += !string.IsNullOrEmpty(cocode) ? " AND D.COCODE=:COCODE " : " ";
        str += !string.IsNullOrEmpty(deptno) ? " AND D.DEPTNO=:DEPTNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT D.COCODE, D.DEPTNO, D.DEPTABBV, REPLACE(D.LEADER,'?','0') LEADER,E.EMPNAMEC FROM DCD002$MASTER D, DCD003$MASTER E WHERE
                                    D.COCODE=E.COCODE AND D.LEADER=E.EMPNO AND D.STATUS='1'" + str + "ORDER BY D.DEPTNO");
            var sqlParams = new { COCODE = cocode , DEPTNO=deptno };
            return ee.ExecuteDataTable(sql,sqlParams);
        }
    }
    /// <summary>
    /// 取得職務類別資料
    /// </summary>
    public string GetJobTypeNamec(int JobType)
    {
        string[] array = { "", "行政", "業務", "工程" };
        return array[JobType];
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
    ///// <summary>
    ///// 取得職等資料
    ///// </summary>
    //public DataTable DCLASSInitialize()
    //{
    //    DataTable dt = new DataTable();
    //    dt.Columns.Add("Value", typeof(string));
    //    dt.Columns.Add("Text", typeof(string));
    //    DataRow row = null;
    //    string Tempi = "";

    //    for (int i = 0; i <= 14; i++)
    //    {
    //        row = dt.NewRow();
    //        if (i < 10)
    //            Tempi = i.ToString().PadLeft(2, '0');
    //        else
    //            Tempi = i.ToString();
    //        row["Value"] = Tempi;
    //        row["Text"] = GetDClassNamec(i)+"職等";
    //        dt.Rows.Add(row);
    //    }
    //    return dt;
    //}
    /// <summary>
    /// 取得職稱資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable ddlDutyBind(string cocode)
    {
        var str = cocode.Equals("Z") ? " Cocode IN ('" + cocode + "') " : " Cocode IN ('*','" + cocode + "') ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT DutyScript FROM FRM049_R1 WHERE " + str + " AND XStatus='Y' ORDER BY SortID");
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 將數字職等轉成中文職等
    /// </summary>
    public string GetDClassNamec(int DCalss)
    {
        string[] array = { "零", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四" };
        return array[DCalss];
    }
    /// <summary>
    /// 取得上層主管資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetLeaderDataTable(string cocode = "")
    {
        var str = !string.IsNullOrEmpty(cocode) ? " and cocode=:cocode " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select empno,empnamec from dcd003$master where 1=1" + str + "and quitdate is null and empno not like '*%' and empno not like '?%' and empno not like '#%' and empno not like '!%'");
            var sqlParams = new { cocode = cocode};
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    #endregion
}