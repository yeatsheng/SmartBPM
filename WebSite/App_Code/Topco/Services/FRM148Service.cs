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

    //public bool result { get; private set; }

    public FRM148Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }

    /// <summary>
    /// 取得階層主管的簽核資訊D
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationD(Form148Data formData)
    //{
    //    var bpChainId = "supers-1";
    //    var appendUserId = "";
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}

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
        var bpChainId = "supers-1";//執行長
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

        ////上呈集團董事長勾選需要(Y)：加簽該集團董事長
        //if (formData.FRM148.IsReportToChairman.Equals("Y"))
        //{
        //    appendUserIdList.Add(groupChairman);
        //}
        //appendUserId = string.Join(";", appendUserIdList.ToArray());

        if (checkVal == "Y")//勾選集團專案要簽核崇越董事長
        {
            appendUserId = _procSrv.GetBPRoleUser("A", "Chairman");
        }
            

        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        //if (checkVal == "Y")//勾選集團專案要簽核崇越董事長
        //{
        //    // 將 masterChairman 加入 foodchainuserlist
        //    foodchainuserlist.Add(masterChairman);
        //    if (foodchainuserlist.Contains(masterChairman))//檢查foodchainuserlist裡面是否有崇越董事長(masterChairman)
        //    {
        //        foodchainuserlist.RemoveAll(x => x == masterChairman);
        //        foodchainuserlist.Add(masterChairman);//如果有放到最後一個
        //    }
        //}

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
        //上面已跑完原本簽核流程和策略長室流程，準備下面的條件判斷
        //若表單公司 = J10 or J17 且 下一位簽核人為董事長(就是簽核人有包含董事長的意思)
        if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J17")) && nextUsersList.Contains(chairman))
        {
            // 下一位簽核人改為空 
            nextUsersList.RemoveAll(x => x == chairman);
        }

        //若最後簽核人非該公司董事長角色，加簽該公司董事長角色
        ////然後將簽核人list做重複過濾
        //nextUsersList = nextUsersList.Distinct().ToList();
        ////再將列表做重新排序，公司董事長一定要在最後一個
        //if (nextUsersList.Contains(chairman))
        //{
        //    nextUsersList.RemoveAll(x => x == chairman);
        //    nextUsersList.Add(chairman);
        //}

        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，集董一定要在最後一個
        if (nextUsersList.Contains(groupChairman))
        {
            nextUsersList.RemoveAll(x => x == groupChairman);
            nextUsersList.Add(groupChairman);
        }

        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    //public string GetAllUsersInStationP(Form148Data formData, UserInfoModel loginUser)
    //{
    //    var nextUser = "";
    //    List<string> applylist = new List<string>();
    //    List<string> projempnolist = new List<string>();
    //    applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);

    //    if (!string.IsNullOrEmpty(formData.FRM148.ProjNo))
    //    {
    //        string projData = GetProjectData(formData, loginUser);

    //        if (projData.Contains("_"))
    //        {
    //            string projDataEmpnoList = projData.Split('_')[0];
    //            string projDataMSG = projData.Split('_')[1];
    //            if (!string.IsNullOrEmpty(projDataMSG))
    //            {
    //                return "API_" + projDataMSG;
    //            }
    //            else
    //            {
    //                projempnolist = projDataEmpnoList.Split(';').ToList(); //專案簽核人員資料
    //            }
    //        }

    //        projempnolist = projData.Split(';').ToList(); //專案簽核人員資料

    //        List<string> stationASigners = GetAllUsersInStationD(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
    //        var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
    //        projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
    //        var projempno = string.Join(";", projlist);

    //        nextUser = projempno;
    //    }

    //    if (string.IsNullOrEmpty(nextUser)) return string.Empty;
    //    return nextUser;
    //}


    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(Form148Data formData, UserInfoModel loginUser)
    {
        var nextUser = string.Empty;

        if (!string.IsNullOrEmpty(formData.FRM148.ProjNo))
        {
            List<string> applylist = new List<string>();
            List<string> projempnolist = new List<string>();
            applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
            var projectData = GetProjectData(formData, loginUser);
            if (projectData.Contains("_"))
            {
                var projectInfo = projectData.Split('_');
                if (!string.IsNullOrEmpty(projectInfo[1]))
                {
                    return "API_" + projectInfo[1];
                }
            }
            else
            {
                projempnolist = projectData.Split(';').ToList(); //專案簽核人員資料
            }

            List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
            var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
            projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
            nextUser = string.Join(";", projlist);
        }

        return nextUser;
    }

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


    public DataTable GetDeptList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT DEPTNO, DEPTNO || DEPTABBV AS DEPTABBV FROM DCD002$MASTER WHERE COCODE=:COCODE AND STATUS='1' ORDER BY DEPTNO";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetEmpnoList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"SELECT B.DEPTABBV as deptname, A.EMPNO, A.EMPNAMEC
FROM DCD003$MASTER A, DCD002$MASTER B 
WHERE A.COCODE = B.COCODE AND A.DEPTNO = B.DEPTNO AND A.COCODE=:COCODE
AND A.QUITDATE IS NULL
AND SUBSTR(EMPNO, 1,1) NOT IN  (' ', '!', '#', '*', '?', '@')
AND A.ESTATUS <> 3
ORDER BY A.EMPNO";
            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }


    // <summary>
    // 取得集董前一個簽核人
    // </summary>
    // <param name = "formData" ></ param >
    // < returns ></ returns >
    //public string ReportToPreSigner(Form148Data formData)//ex005
    //{
    //    var reporttopresigner = "";
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
    //    List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
    //    //var loginUserID = userID;


    //    for (var i = 0; i < stationASigners.Count; i++)
    //    {
    //        if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
    //            reporttopresigner = stationASigners[i - 1];
    //    }
    //    return reporttopresigner;
    //}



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


    public string CompareLogin(Form148Data formData, string userID)
    {
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        var loginUserID = userID;

        string lastStationASigner = GetLastValue(stationASigners);


        if (loginUserID == lastStationASigner)
        {
            return loginUserID;

        }
        else {
            return null;
        }
        //return null; // 或者根據您的需求返回合適的值
    }
    public string GetLastValue(List<string> list)
    {
        if (list.Count > 1)
        {
            return list[list.Count - 2]; // 获取倒数第二个值
        }
        else if (list.Count == 1)
        {
            return list[0]; // 如果只有一个元素，则返回这个元素
        }
        else
        {
            return null; // 或者根据您的需求返回合适的值
        }
    }


}