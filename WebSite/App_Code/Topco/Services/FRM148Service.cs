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
/// FRM148Service 的摘要描述
/// </summary>
public class FRM148Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "148";
    private readonly ProjectService _projSrv;
    public FRM148Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _projSrv = new ProjectService();
    }

    /// <summary>
    /// 取得階層主管的簽核資訊D
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form148Data formData, UserInfoModel loginUser)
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

        var checkVal = formData.FRM148.IsGroupProject;//是否勾選集團專案
        //預設簽核至董事長
        //appendUserIdList.Add(chairman);

        var DocumentTypeIdVal = formData.FRM148.DocumentTypeId;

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
        ////上面已跑完原本簽核流程和策略長室流程，準備下面的條件判斷
        ////若表單公司 = J10 or J17 且 下一位簽核人為董事長(就是簽核人有包含董事長的意思)
        //if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J17")) && nextUsersList.Contains(chairman))
        //{
        //    // 下一位簽核人改為空 
        //    nextUsersList.RemoveAll(x => x == chairman);

        //}

        //if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10")))
        //{
        //    /// 再將列表做重新排序，集董一定要在最後一個
        //    if (nextUsersList.Contains(groupChairman))
        //    {
        //        // 先將集董添加到最後
        //        nextUsersList.Remove(groupChairman);
        //        nextUsersList.Add(groupChairman);
        //        // 移除排序後的第一個集董（即之前的第一個位置）
        //        nextUsersList.Remove(groupChairman);
        //    }

        //}

        //3. 下一位簽核人是集董且集董不等於該公司董事長且目前簽核人不是該公司董事長，符合以上條件階層主管如有集董須跳過並加簽該公司董事長。
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10"))
        {
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);

            // 如果集董不等於公司董事長且目前簽核人不是公司董事長，且下一位簽核人是集董(改成列表中有集董)
            if (groupChairman != chairman && currentUser != chairman && nextUsersList.Contains(groupChairman))
            {
                // 跳過集董，並加簽公司董事長
                nextUsersList.Remove(groupChairman);
                nextUsersList.Add(chairman); // 加簽公司董事長
            }
            if (nextUsersList.Contains(masterChairman))//如列表中有崇越董事長移到最後一位
            {
                nextUsersList.Remove(masterChairman);
                nextUsersList.Add(masterChairman);
            }
        }
        else
        {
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
    public string GetAllUsersInStationP(Form148Data formData, params string[] removeValues)
    {
        var nextUser = _projSrv.GetSignUsers(new ProjectQueryModel
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode,
            ProjId = formData.FRM148.ProjNo
        }, FORM_ID);

        return nextUser.RemoveRepeatSigner(removeValues);
    }

//public string GetAllUsersInStationP(Form148Data formData, UserInfoModel loginUser)
//{
//    var nextUser = string.Empty;

//    if (!string.IsNullOrEmpty(formData.FRM148.ProjNo))
//    {
//        List<string> applylist = new List<string>();
//        List<string> projempnolist = new List<string>();
//        applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
//        var projectData = GetProjectData(formData, loginUser);
//        if (projectData.Contains("_"))
//        {
//            var projectInfo = projectData.Split('_');
//            if (!string.IsNullOrEmpty(projectInfo[1]))
//            {
//                return "API_" + projectInfo[1];
//            }
//        }
//        else
//        {
//            projempnolist = projectData.Split(';').ToList(); //專案簽核人員資料
//        }

//        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
//        var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
//        projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
//        nextUser = string.Join(";", projlist);
//    }

//    return nextUser;
//}

/// <summary>
/// 取得專案簽核人員資料
/// </summary>
/// <param name="formData"></param>
/// <returns></returns> 
private string GetProjectData(Form148Data formData, UserInfoModel loginUser)
    {
        var empnos = "";
        var msg = "";
        var msgresult = "";
        List<string> list = new List<string>();
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
        object postdata = new { ProjNo = formData.FRM148.ProjNo };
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
    public string GetAllUsersInStationA(Form148Data formData)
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
    public string ReportToPreSigner(Form148Data formData, UserInfoModel loginUser)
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