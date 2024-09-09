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
        var supers0NO6 = "00006";

        // STEP C1 和 C2: 使用 GetC_Data 獲取簽核資料並檢查重要簽核者
        var nextUsers = GetC_Data(formData);
        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }

        var importantSigners = new List<string> { ceo, supers0NO6,chairman, groupChairman };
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
        var Cdata = GetCtoD_Data(formData).Split(';').ToList();

        var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
        var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
        BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
        CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

        List<string> stationDSigners = nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
        var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
        var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
        var supers0NO6 = "00006";

        var loginCocodeVal = formData.APP_EFORM_COMMON.Cocode;
        // 檢查異動後公司別是否等於 "A"，如果是則將 chairman 加入 nextUsers
        var NewCocodeVal = formData.FRM049.NewCocode;
        if ((loginCocodeVal == "A" || NewCocodeVal == "A") && !nextUsers.Contains(chairman))
        {
            nextUsers += ";" + chairman;
        }

        // 移除 GetAllUsersInStationC 的工號
        var stationCSigners = GetAllUsersInStationC(formData, loginUser).Split(';').ToList();
        stationDSigners = stationDSigners.Except(stationCSigners).ToList();

        // 檢查 nextUsers 是否包含特定成員，並加入 stationDSigners
        if (nextUsers.Contains(ceo) && !stationDSigners.Contains(ceo))
        {
            stationDSigners.Add(ceo);
        }
        if (nextUsers.Contains(supers0NO6) && !stationDSigners.Contains(supers0NO6))
        {
            stationDSigners.Add(supers0NO6);
        }
        if (nextUsers.Contains(chairman) && !stationDSigners.Contains(chairman))
        {
            stationDSigners.Add(chairman);
        }
        if (nextUsers.Contains(groupChairman) && !stationDSigners.Contains(groupChairman))
        {
            stationDSigners.Add(groupChairman);
        }

        // 處理是否需要 groupChairman
        if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
        {
            if (!stationDSigners.Contains(groupChairman))
            {
                stationDSigners.Add(groupChairman);
            }

            // 檢查是否同時存在 chairman 和 groupChairman，並調整
            if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
            {
                stationDSigners.Remove(chairman);
                stationDSigners.Remove(groupChairman);
                stationDSigners.Add(chairman);//如果勾選需要，又不在excludedCompanies名單內就加入崇越董事長
            }
        }
        else
        {
            if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
            {
                if (!stationDSigners.Contains(groupChairman))
                {
                    stationDSigners.Add(groupChairman);
                }
            }
            else
            {
                if (IsNeedGroupChairmanApproval(formData))
                {
                    stationDSigners.Remove(groupChairman);
                }
            }
        }

        // 確保其他成員在 ceo 之前的順序，並將 groupChairman 排在最後
        stationDSigners = stationDSigners.OrderBy(x =>
        {
            if (x == groupChairman) return 5; // 設定較高的值以確保排在最後
            if (x == ceo) return 2;
            if (x == supers0NO6) return 3;
            if (x == chairman) return 4;
            return 1; // 其他成員
        }).ToList();
        // 再次確認 groupChairman 在最後
        if (stationDSigners.Contains(groupChairman))
        {
            stationDSigners.Remove(groupChairman);
            stationDSigners.Add(groupChairman);
        }


        // 確保無重複並組合成字串
        nextUsers = string.Join(";", stationDSigners.Distinct());

        // 最後排除掉 stationCSigners
        var finalUsersList = nextUsers.Split(';').Except(stationCSigners).ToList();
        nextUsers = string.Join(";", finalUsersList);
        return nextUsers;
    }



    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetCtoD_Data(formData).Split(';').ToList();

    //    var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
    //    var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
    //    var supers0NO6 = "00006";

    //    // 移除 GetAllUsersInStationC 的工號
    //    var stationCSigners = GetAllUsersInStationC(formData, loginUser).Split(';').ToList();
    //    stationDSigners = stationDSigners.Except(stationCSigners).ToList();

    //    // 檢查 nextUsers 是否包含 ceo, supers0NO6, chairman, groupChairman
    //    if (nextUsers.Contains(ceo) || nextUsers.Contains(supers0NO6) || nextUsers.Contains(chairman) || nextUsers.Contains(groupChairman))
    //    {
    //        // 將其他成員插入，需在 ceo 之前
    //        var otherMembers = Cdata.Except(new List<string> { ceo, supers0NO6, chairman, groupChairman }).ToList();
    //        foreach (var member in otherMembers)
    //        {
    //            if (!stationDSigners.Contains(member))
    //            {
    //                stationDSigners.Add(member);
    //            }
    //        }

    //        // 插入 ceo、supers0NO6 和 chairman，確保順序
    //        if (!stationDSigners.Contains(ceo)) stationDSigners.Add(ceo);
    //        if (!stationDSigners.Contains(supers0NO6)) stationDSigners.Add(supers0NO6);
    //        if (!stationDSigners.Contains(chairman)) stationDSigners.Add(chairman);
    //    }

    //    // 處理是否需要 groupChairman
    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        if (!stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Add(groupChairman);
    //        }

    //        // 檢查是否同時存在 chairman 和 groupChairman，並調整
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }
    //    else
    //    {
    //        if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
    //        {
    //            if (!stationDSigners.Contains(groupChairman))
    //            {
    //                stationDSigners.Add(groupChairman);
    //            }
    //        }
    //        else
    //        {
    //            if (IsNeedGroupChairmanApproval(formData))
    //            {
    //                stationDSigners.Remove(groupChairman);
    //            }
    //        }
    //    }

    //    // 確保其他成員在 ceo 之前的順序
    //    stationDSigners = stationDSigners.OrderBy(x =>
    //    {
    //        if (x == ceo) return 2;
    //        if (x == supers0NO6) return 3;
    //        if (x == chairman) return 4;
    //        return 1; // 其他成員
    //    }).ToList();

    //    // 確保無重複並組合成字串
    //    nextUsers = string.Join(";", stationDSigners.Distinct());

    //    // 最後排除掉 stationCSigners
    //    var finalUsersList = nextUsers.Split(';').Except(stationCSigners).ToList();
    //    nextUsers = string.Join(";", finalUsersList);
    //    return nextUsers;
    //}


    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetCtoD_Data(formData).Split(';').ToList();

    //    var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
    //    var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
    //    var supers0NO6 = "00006";

    //    // 移除 GetAllUsersInStationC 的工號
    //    var stationCSigners = GetAllUsersInStationC(formData, loginUser).Split(';').ToList();
    //    stationDSigners = stationDSigners.Except(stationCSigners).ToList();

    //    // 將其他成員插入，需在 ceo 之前
    //    var otherMembers = Cdata.Except(new List<string> { ceo, supers0NO6, chairman, groupChairman }).ToList();
    //    foreach (var member in otherMembers)
    //    {
    //        if (!stationDSigners.Contains(member))
    //        {
    //            stationDSigners.Add(member);
    //        }
    //    }

    //    // 插入 ceo、supers0NO6 和 chairman，確保順序
    //    if (!stationDSigners.Contains(ceo)) stationDSigners.Add(ceo);
    //    if (!stationDSigners.Contains(supers0NO6)) stationDSigners.Add(supers0NO6);
    //    if (!stationDSigners.Contains(chairman)) stationDSigners.Add(chairman);

    //    // 處理是否需要 groupChairman
    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        if (!stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Add(groupChairman);
    //        }

    //        // 檢查是否同時存在 chairman 和 groupChairman，並調整
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }
    //    else
    //    {
    //        if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
    //        {
    //            if (!stationDSigners.Contains(groupChairman))
    //            {
    //                stationDSigners.Add(groupChairman);
    //            }
    //        }
    //        else
    //        {
    //            if (IsNeedGroupChairmanApproval(formData))
    //            {
    //                stationDSigners.Remove(groupChairman);
    //            }
    //        }
    //    }

    //    // 確保其他成員在 ceo 之前的順序
    //    stationDSigners = stationDSigners.OrderBy(x =>
    //    {
    //        if (x == ceo) return 2;
    //        if (x == supers0NO6) return 3;
    //        if (x == chairman) return 4;
    //        return 1; // 其他成員
    //    }).ToList();

    //    // 確保無重複並組合成字串
    //    nextUsers = string.Join(";", stationDSigners.Distinct());

    //    // 最後排除掉 stationCSigners
    //    var finalUsersList = nextUsers.Split(';').Except(stationCSigners).ToList();
    //    nextUsers = string.Join(";", finalUsersList);

    //    return nextUsers;
    //}



    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetCtoD_Data(formData).Split(';').ToList();

    //    var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
    //    var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
    //    var supers0NO6 = "00006";

    //    // 移除 GetAllUsersInStationC 的工號
    //    var stationCSigners = GetAllUsersInStationC(formData, loginUser).Split(';').ToList();
    //    stationDSigners = stationDSigners.Except(stationCSigners).ToList();

    //    // 將其他成員插入，需在ceo之前
    //    var otherMembers = Cdata.Except(new List<string> { ceo, supers0NO6, chairman, groupChairman }).ToList();
    //    foreach (var member in otherMembers)
    //    {
    //        if (!stationDSigners.Contains(member))
    //        {
    //            stationDSigners.Add(member);
    //        }
    //    }

    //    // 插入 ceo、supers0NO6 和 chairman，確保順序
    //    if (!stationDSigners.Contains(ceo)) stationDSigners.Add(ceo);
    //    if (!stationDSigners.Contains(supers0NO6)) stationDSigners.Add(supers0NO6);
    //    if (!stationDSigners.Contains(chairman)) stationDSigners.Add(chairman);

    //    // 處理是否需要 groupChairman
    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        if (!stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Add(groupChairman);
    //        }

    //        // 檢查是否同時存在 chairman 和 groupChairman，並調整
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }
    //    else
    //    {
    //        if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
    //        {
    //            if (!stationDSigners.Contains(groupChairman))
    //            {
    //                stationDSigners.Add(groupChairman);
    //            }
    //        }
    //        else
    //        {
    //            if (IsNeedGroupChairmanApproval(formData))
    //            {
    //                stationDSigners.Remove(groupChairman);
    //            }
    //        }
    //    }

    //    // 確保其他成員在 ceo 之前的順序
    //    stationDSigners = stationDSigners.OrderBy(x =>
    //    {
    //        if (x == ceo) return 2;
    //        if (x == supers0NO6) return 3;
    //        if (x == chairman) return 4;
    //        return 1; // 其他成員
    //    }).ToList();

    //    // 確保無重複並組合成字串
    //    nextUsers = string.Join(";", stationDSigners.Distinct());
    //    return nextUsers;
    //}







    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetCtoD_Data(formData).Split(';').ToList();

    //    var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
    //    var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
    //    var supers0NO6 = "00006";

    //    // 優先處理 Cdata 中的 ceo、chairman、groupChairman、supers0NO6，並依序排列
    //    var priorityUsers = new List<string> { ceo, supers0NO6, chairman, groupChairman };
    //    foreach (var user in priorityUsers)
    //    {
    //        if (Cdata.Contains(user))
    //        {
    //            Cdata.Remove(user);
    //            stationDSigners.Insert(0, user);
    //        }
    //    }

    //    // STEP D1：「是否需要經集團董事長簽核」勾選需要且表單公司別非下述公司
    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        stationDSigners.Add(chairman);

    //        // 若有崇越董事長和集董，則移除崇越董事長和集董
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }
    //    else
    //    {
    //        // 配合測試案例9(1)、(2)
    //        if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
    //        {
    //            stationDSigners.Add(groupChairman);
    //        }
    //        else
    //        {
    //            if (IsNeedGroupChairmanApproval(formData))
    //            {
    //                stationDSigners.Remove(groupChairman);
    //            }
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

    //    // 去除重複並重新組合
    //    var uniqueUsers = new HashSet<string>(stationDSigners);
    //    nextUsers = string.Join(";", uniqueUsers);

    //    return nextUsers;
    //}



    //public string GetAllUsersInStationD(Form049Data formData, UserInfoModel loginUser)
    //{
    //    var nextUsers = GetD_Data(formData, loginUser);
    //    var Bdata = GetB_Data(formData).Split(';').ToList();
    //    var Cdata = GetCtoD_Data(formData).Split(';').ToList();

    //    var BUser = Bdata.Count > 0 ? Bdata[Bdata.Count() - 1] : "";
    //    var CUser = Cdata.Count > 0 ? Cdata[Cdata.Count() - 1] : "";
    //    BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
    //    CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

    //    List<string> stationDSigners = nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
    //    var excludedCompanies = new List<string> { "J07", "J10", "L", "J15", "J16", "J17", "H", "H01", "P" };
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
    //    var chairman = _procSrv.GetBPRoleUser("A", "Chairman");
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
    //    var supers0NO6 = "00006";

    //    // 移除不需要的角色，並將他們按順序插入 stationDSigners
    //    stationDSigners = stationDSigners.Where(x => x != supers0NO6 && x != ceo && x != chairman && x != groupChairman).ToList();

    //    // 按正確順序插入
    //    if (!stationDSigners.Contains("00579")) stationDSigners.Add("00579");
    //    if (!stationDSigners.Contains(ceo)) stationDSigners.Add(ceo);
    //    if (!stationDSigners.Contains(supers0NO6)) stationDSigners.Add(supers0NO6);
    //    if (!stationDSigners.Contains(chairman)) stationDSigners.Add(chairman);

    //    // 處理是否需要 groupChairman
    //    if (IsNeedGroupChairmanApproval(formData) && !excludedCompanies.Contains(formData.FRM049.NewCocode))
    //    {
    //        if (!stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Add(groupChairman);
    //        }

    //        // 檢查是否同時存在 chairman 和 groupChairman，並調整
    //        if (stationDSigners.Contains(chairman) && stationDSigners.Contains(groupChairman))
    //        {
    //            stationDSigners.Remove(chairman);
    //            stationDSigners.Remove(groupChairman);
    //            stationDSigners.Add(chairman);
    //        }
    //    }
    //    else
    //    {
    //        if (!IsNeedGroupChairmanApproval(formData) && formData.FRM049.NewCocode == "J10")
    //        {
    //            if (!stationDSigners.Contains(groupChairman))
    //            {
    //                stationDSigners.Add(groupChairman);
    //            }
    //        }
    //        else
    //        {
    //            if (IsNeedGroupChairmanApproval(formData))
    //            {
    //                stationDSigners.Remove(groupChairman);
    //            }
    //        }
    //    }

    //    // 按順序排列
    //    var orderedSigners = new List<string> { "00579", ceo, supers0NO6, chairman };
    //    var resultSigners = orderedSigners.Where(x => stationDSigners.Contains(x)).ToList();

    //    // 確保無重複並組合成字串
    //    nextUsers = string.Join(";", resultSigners.Distinct());
    //    return nextUsers;
    //}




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
            //HRman = sHRadmin1;
            // 使用 "+" 號或 string.Concat 來組合 sHRadmin 和 sHRadmin1
            HRman = sHRadmin1 + ";" + sHRadmin;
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
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form049Data formData, UserInfoModel loginUser)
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
        
        var bpChainId = "supers-3";//總經理
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
        var supers0NO6 = "00006";

        var gotoCList = new List<string> { ceo, supers0NO6, chairman, groupChairman };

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
            //STEP C4：依據異動後公司別和異動後上層主管，取得簽核至董事長(簽核角色：Chairman)的所有簽核者，結果再移除STEP C1的所有簽核者
            //20240903改：STEP C4：依據異動後公司別和異動後上層主管，取得簽核至(supers-0)董事長+董事長(簽核角色：Chairman)的所有簽核人員結果再移除STEP C1的所有簽核人員
            List<string> foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, "supers-0",formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno, appendUserId).Split(';').ToList();
            nextUser = string.Join(";", foodchainuser.Where(x => !stationCSigners.Contains(x)));
            nextUser = _procSrv.ChangeToGChairman(formData.FRM049.NewCocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, nextUser, masterChairman, groupChairman);

            //ChangeToGChairman這個FINCTION會加上masterChairman(00003)返回值
            //名單內包含 groupChairman 時才會移除 masterChairman
            List<string> nextUserList = nextUser.Split(';').ToList();
            if (nextUserList.Contains(groupChairman))
            {
                nextUserList.Remove(masterChairman);
            }
            nextUser = string.Join(";", nextUserList);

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
    //private string GetCtoD_Data(Form049Data formData)
    //{
    //    // STEP C4：依據異動後公司別和異動後上層主管，取得簽核至董事長(簽核角色：Chairman)的所有簽核者，結果再移除STEP C1的所有簽核者
    //    var bpChainId = "supers-0"; // 20240902改董事長級
    //    var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"); // ceo = "00103"
    //    var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"); // chairman = "00003"
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); // groupChairman = "02970"
    //    var supers0NO6 = "00006"; // supers0NO6 = "00006"

    //    var nextUsers = formData.FRM049.NewLeaderEmpno + ";" +
    //                    _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);

    //    if (string.IsNullOrEmpty(nextUsers))
    //    {
    //        return string.Empty;
    //    }

    //    var nextUsersList = nextUsers.Split(';').ToList();

    //    // 新建列表，按順序加入特定角色的用戶
    //    var orderedUsers = new List<string>();

    //    // 按順序檢查角色是否存在於列表中，並按順序加入到 orderedUsers
    //    if (!string.IsNullOrEmpty(chairman) && nextUsersList.Contains(chairman))
    //    {
    //        orderedUsers.Add(chairman);
    //        nextUsersList.Remove(chairman);
    //    }
    //    if (nextUsersList.Contains(supers0NO6))
    //    {
    //        orderedUsers.Add(supers0NO6);
    //        nextUsersList.Remove(supers0NO6);
    //    }
    //    if (!string.IsNullOrEmpty(ceo) && nextUsersList.Contains(ceo))
    //    {
    //        orderedUsers.Add(ceo);
    //        nextUsersList.Remove(ceo);
    //    }
    //    if (!string.IsNullOrEmpty(groupChairman) && nextUsersList.Contains(groupChairman))
    //    {
    //        orderedUsers.Add(groupChairman);
    //        nextUsersList.Remove(groupChairman);
    //    }

    //    // 將剩餘的 nextUsersList 保持在前面，orderedUsers 放在後面
    //    nextUsersList.AddRange(orderedUsers);

    //    // 將列表轉換為字符串並返回
    //    return string.Join(";", nextUsersList);
    //}




    private string GetCtoD_Data(Form049Data formData)
    {
        //STEP C4：依據異動後公司別和異動後上層主管，取得簽核至董事長(簽核角色：Chairman)的所有簽核者，結果再移除STEP C1的所有簽核者
        var bpChainId = "supers-0";//20240902改董事長級
        var ceo = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman");
        var supers0NO6 = "00006";

        //var gotoCList = new List<string> { ceo, chairman, groupChairman };

        var nextUsers = formData.FRM049.NewLeaderEmpno + ";" +
                        _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);

        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }


        var nextUsersList = nextUsers.Split(';').ToList();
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

        // 預設：異動前公司別的薪資主管 + 異動後公司別的薪資主管
        receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin") + "," +
                   _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary_Admin");

        // 條件：異動前公司別或異動後公司別為 A，且異動前職等或異動後職等 < 7
        bool isCocodeA = formData.FRM049.OutCocode.Equals("A") || formData.FRM049.NewCocode.Equals("A");
        bool isDClassLessThan7 = Convert.ToInt32(formData.FRM049.OutDClass) < 7 || Convert.ToInt32(formData.FRM049.NewDClass) < 7;

        if (isCocodeA && isDClassLessThan7)
        {
            receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary") + "," +
                       _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary");
        }

        return receiver;
    }

    //public string GetReceiver(Form049Data formData)
    //{
    //    var receiver = "";
    //    if(!formData.FRM049.OutCocode.Equals(formData.FRM049.NewCocode))
    //    {
    //        if(formData.FRM049.OutCocode.Equals("A"))
    //        {
    //            if(Convert.ToInt32(formData.FRM049.OutDClass) < 7)
    //            {
    //                receiver= _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary");
    //            }
    //            else
    //            {
    //                receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
    //            }
    //        }
    //        else
    //        {
    //            receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
    //        }
    //        if(formData.FRM049.NewCocode.Equals("A"))
    //        {
    //            if (Convert.ToInt32(formData.FRM049.NewDClass) < 7)
    //            {
    //                receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary");
    //            }
    //            else
    //            {
    //                receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary_Admin");
    //            }
    //        }
    //        else
    //        {
    //            receiver = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Salary_Admin");
    //        }
    //    }
    //    else
    //    {
    //        if (formData.FRM049.OutCocode.Equals("A"))
    //        {
    //            if (Convert.ToInt32(formData.FRM049.OutDClass) < 7)
    //            {
    //                receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary");
    //            }
    //            else
    //            {
    //                receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
    //            }
    //        }
    //        else
    //        {
    //            receiver = _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Salary_Admin");
    //        }
    //    }
    //    return receiver;
    //}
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