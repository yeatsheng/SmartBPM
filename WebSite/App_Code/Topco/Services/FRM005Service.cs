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
/// FRM005Service 的摘要描述
/// </summary>
public class FRM005Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "005";
    public FRM005Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form005Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(Form005Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        List<string> applylist = new List<string>();
        List<string> projempnolist = new List<string>();
        applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (GetProjectData(formData, loginUser).Contains("_"))
        {
            if (!string.IsNullOrEmpty(GetProjectData(formData, loginUser).Split('_')[1]))
            {
                return "API_" + GetProjectData(formData, loginUser).Split('_')[1];
            }
            else
            {
                projempnolist = GetProjectData(formData, loginUser).Split('_')[0].Split(';').ToList(); //專案簽核人員資料
            }
        }
        projempnolist = GetProjectData(formData, loginUser).Split(';').ToList(); //專案簽核人員資料

        List<string> stationASigners = GetAllUsersInStationA(formData,loginUser).Split(';').ToList(); //階層主管簽核人員資料
        var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
        projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
        var projempno = string.Join(";", projlist);
        if (!string.IsNullOrEmpty(formData.FRM005.ProjNo))
        {
            nextUser = projempno;
        }
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form005Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList= new List<string>();
        var bpChainId = "supers-1";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var appendUserId = "";
        var currentUser = loginUser.UserID;
        var bpchainnextuser = "";

        if (formData.FRM005.IsReportToChairman.Equals("Y"))
        {
            appendUserId = chairman;
        }
        else
        {
            if(formData.APP_EFORM_COMMON.Cocode.Equals("A"))
            {
                appendUserId = masterChairman;
            }
        }
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        if (!foodchainuserlist[foodchainuserlist.Count() - 1].Equals(loginUser.UserID))
        {
            bpchainnextuser = foodchainuser;
        }
        else
        {
            nextUsersList.Add(foodchainuser);
        }

        nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
        if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J17")) && nextUser.Equals(chairman))
        {
            if (formData.FRM005.IsReportToChairman.Equals("Y"))
            {
                nextUser = groupChairman;
            }
        }
        if (string.IsNullOrEmpty(nextUser) && formData.FRM005.IsReportToChairman.Equals("Y"))
        {
            if (currentUser.Equals(chairman) && !chairman.Equals(masterChairman) && !chairman.Equals(groupChairman) && (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("L") || formData.APP_EFORM_COMMON.Cocode.Equals("J16") || formData.APP_EFORM_COMMON.Cocode.Equals("J17") || formData.APP_EFORM_COMMON.Cocode.Equals("J19") || formData.APP_EFORM_COMMON.Cocode.Equals("A01") || formData.APP_EFORM_COMMON.Cocode.Equals("J18") || formData.APP_EFORM_COMMON.Cocode.Equals("M") || formData.APP_EFORM_COMMON.Cocode.Equals("P")))
            {
                nextUser = groupChairman;
            }
            else
            {
                nextUser = masterChairman;
            }
            if (currentUser.Equals(masterChairman) && !masterChairman.Equals(groupChairman))
            {
                nextUser = groupChairman;
            }
        }

        if (!string.IsNullOrEmpty(nextUser))
            nextUsersList.Add(nextUser);

        nextUsers = string.Join(";", nextUsersList.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得人事主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form005Data formData)
    {
        var hradmin1 = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin1"); //人事部主管
        var hradmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin"); //人事處主管
        var nextUsersList = new List<string>();
        if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G") || formData.APP_EFORM_COMMON.Cocode.Equals("P") || formData.APP_EFORM_COMMON.Cocode.Equals("H"))
        {
            nextUsersList.Add(hradmin);
        }
        else
        {
            nextUsersList = new List<string>() { hradmin1, hradmin };
        }
        var nextUsers = string.Join(";", nextUsersList.ToArray());
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得專案簽核人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetProjectData(Form005Data formData, UserInfoModel loginUser)
    {
        var empnos = "";
        var msg = "";
        var msgresult = "";
        List<string> list = new List<string>();
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
        object postdata = new { ProjNo = formData.FRM005.ProjNo };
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
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form005Data formData, UserInfoModel loginUser)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }
    #region UI Data
    /// <summary>
    /// 取得類別
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM005_R1> GetApplyType(string cocode)
    {
        var sql = "";
        var result = new List<FRM005_R1>().AsEnumerable();
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT ApplyType, ApplyTypeName, TitleKey, ApplyTypeTip, TipTitleKey
                  FROM FRM005_R1 
                  WHERE ((StartDate IS NULL AND EndDate IS NULL)
		          OR (StartDate IS NULL AND GETDATE() < EndDate)
		          OR (EndDate IS NULL AND GETDATE() > StartDate)
		          OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	              AND Status = 'Y' AND CoCode = @cocode 
                  ORDER BY OrderNo ASC");
            if (ee.Query<FRM005_R1>(sql, sqlParams).Count().Equals(0))
            {
                sql = string.Format(@"SELECT ApplyType, ApplyTypeName, TitleKey, ApplyTypeTip, TipTitleKey
                      FROM FRM005_R1 
                      WHERE ((StartDate IS NULL AND EndDate IS NULL)
		              OR (StartDate IS NULL AND GETDATE() < EndDate)
		              OR (EndDate IS NULL AND GETDATE() > StartDate)
		              OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND Status = 'Y' AND CoCode = '*' 
                      ORDER BY OrderNo ASC");
            }
            result = ee.Query<FRM005_R1>(sql, sqlParams);
        }

        return result;
    }
    public IEnumerable<CoSignDialogSelectModel> GetCoSign(string cocode)
    {
        var Account_Admin = _procSrv.GetBPRoleUser(cocode, "Account_Admin"); //會計
        var Financial_admin = _procSrv.GetBPRoleUser(cocode, "Financial_admin"); //財務
        var sql = "";
        var sqlParams = new { cocode = cocode };
        List<string> empno = new List<string>() { "'" + Account_Admin + "'", "'" + Financial_admin + "'" };
        var empnos = string.Join(",", empno.ToArray());
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            sql = string.Format(@"select B.deptabbv||' '||A.empnamec DisplayText, A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode=:cocode and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and A.empno in (" + empnos + ")");
            return ee.Query<CoSignDialogSelectModel>(sql,sqlParams);
        }
    }
    #endregion
}