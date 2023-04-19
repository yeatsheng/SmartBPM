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
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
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
        
        if (!string.IsNullOrEmpty(formData.FRM005.ProjNo))
        {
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

            List<string> stationASigners = GetAllUsersInStationA(formData, loginUser).Split(';').ToList(); //階層主管簽核人員資料
            var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
            projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
            var projempno = string.Join(";", projlist);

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
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";

        //上呈集團董事長勾選需要(Y)：加簽該公司董事長
        if (formData.FRM005.IsReportToChairman.Equals("Y"))
        {
            appendUserId = chairman;
        }
        else
        {
            //勾選不需要(N)：表單公司別 = A，加簽崇越董事長，其餘公司別無須加簽
            if (formData.APP_EFORM_COMMON.Cocode.Equals("A"))
            {
                appendUserId = masterChairman;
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
            if(!i.Equals(foodchainuserlist.Count()-1))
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
                //上呈集團董事長勾選需要(Y)
                if (formData.FRM005.IsReportToChairman.Equals("Y"))
                {
                    //若目前簽核人為董事長(表示簽核人list有包含董事長) 且 董事長 <> 崇越董事長 且 董事長 <> 集團董事長 且 表單公司別 = J07 or J10 or L or J16 or J17 or J19 or A01 or J18 or M or P
                    //加簽集團董事長
                    if (nextUsersList.Contains(chairman) && !chairman.Equals(masterChairman) && !chairman.Equals(groupChairman))
                    {
                        if(new List<string> { "J07", "J10","L","J16", "J17","J19","A01","J18","M","P" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x))                        
                            nextUsersList.Add(groupChairman);
                        //否則加簽崇越董事長
                        else
                            nextUsersList.Add(masterChairman);
                    }
                   
                    //若目前簽核人為崇越董事長(表示簽核人list有包含崇越董事長) 且 崇越董事長 <> 集團董事長，則加簽集團董事長
                    if (nextUsersList.Contains(masterChairman) && !masterChairman.Equals(groupChairman))
                    {
                        nextUsersList.Add(groupChairman);
                    }
                }
            }
        }
        //上面已跑完原本簽核流程和策略長室流程，準備下面的條件判斷
        //若表單公司 = J10 or J17 且 下一位簽核人為董事長(就是簽核人有包含董事長的意思)
        if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J17")) && nextUsersList.Contains(chairman))
        {
            //上呈集團董事長勾選需要(Y)，下一位簽核人改為集團董事長(就是將董事長改成集董的意思)
            //勾選不需要(N)：下一位簽核人改為空
            //不管(Y)和(N)都要把董事長移掉，(Y)加入集董
            nextUsersList.RemoveAll(x => x == chairman);
            if (formData.FRM005.IsReportToChairman.Equals("Y"))
            {
                nextUsersList.Add(groupChairman);
            }
        }
        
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
    public string GetMailReceiver(Form005Data formData)
    {
        var hradmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin");
        var erpmis = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "ERP_MIS");
        var webmis = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Web_MIS");
        var MailList = new List<string>() { hradmin, erpmis, webmis };
        MailList= MailList.Distinct().ToList();
        var MailUsers = string.Join(";", MailList.ToArray());
        return MailUsers;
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
        var sql = string.Format(@"select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec DisplayText, A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode='A' and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and B.deptno in ('00230','00210','00192','00220','00180')");
        if (cocode.Equals("T"))
            sql = string.Format(@"select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec DisplayText, A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode='T' and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and B.deptno in ('S3000','S2000','S3020','S2010')");
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.Query<CoSignDialogSelectModel>(sql);
        }
    }
    #endregion
}