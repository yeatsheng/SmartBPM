using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM093Service 的摘要描述
/// </summary>
public class FRM093Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "093";
    public FRM093Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form093Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form093Data formData, UserInfoModel loginUser)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList = new List<string>();
        var bpChainId = "supers-6";//部經理
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";
        //需要簽核至總經理
        if (formData.APP_EFORM_COMMON.Cocode.Equals("H") || formData.APP_EFORM_COMMON.Cocode.Equals("H01"))
        {
            bpChainId = "supers-3";//總經理
        }
        //需要簽核至董事長
        if (formData.FRM093.IsReportToChairman.Equals("1")|| formData.FRM093.IsReportToChairman.Equals("true"))
        {
            bpChainId = "supers-0";//董事長
        }
        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        //需要簽核至董事長時,若最後簽核人非該公司董事長角色，加簽該公司董事長角色
        if (bpChainId.Equals("supers-0"))
        {
            if (foodchainuserlist.LastOrDefault() != chairman)
                foodchainuserlist.Add(chairman);
        }
        ////將撈取的人重新排序，這作法為了確保集董在最後一個簽核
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

        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，公司董事長一定要在最後一個
        if (nextUsersList.Contains(chairman))
        {
            nextUsersList.RemoveAll(x => x == chairman);
            nextUsersList.Add(chairman);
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
    /// 取得請假假別 資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public DataTable GetAbs()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {


            var sql = string.Format(@"SELECT * FROM FRM093_R1 WHERE GETDATE() between Convert(datetime, SDate, 111) and Convert(datetime, EDate, 111)");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得課程名稱 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetClassNo()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT ClassName, FORMAT(ClassDateS, 'yyyy/MM/dd tt hh:mm:ss') AS ClassDateS, FORMAT(ClassDateE, 'yyyy/MM/dd tt hh:mm:ss') AS ClassDateE, id, IsReportToChairman,StartDateTime,EndDateTime, 
                                        convert(varchar, ClassDateS, 111) ClassDateStart,convert(varchar, ClassDateE, 111) ClassDateEnd,
                                        convert(varchar, ClassDateS, 108) ClassDateStartTime,convert(varchar, ClassDateE, 108) ClassDateEndTime
                                        FROM TOPCO.dbo.Conference
                                        WHERE GETDATE() BETWEEN Convert(nvarchar(10), StartDateTime, 112 ) AND Convert(nvarchar(10), EndDateTime, 112 )");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form093Data formData, UserInfoModel loginUser)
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
   
}