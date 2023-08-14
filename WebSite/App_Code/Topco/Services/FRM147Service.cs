using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM147Service 的摘要描述
/// </summary>
public class FRM147Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "147";
    public FRM147Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    //// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationA(Form147Data formData, UserInfoModel loginUser)
    //{
    //    var bpChainId = "supers-5";
    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}


    ///// <summary>
    ///// 取得階層主管的簽核資訊
    ///// </summary>
    ///// <param name="formData"></param>
    ///// <param name="loginUser"></param>
    ///// <returns></returns> 
    //public string GetAllUsersInStationA(Form147Data formData)
    //{
    //    var nextUser = "";
    //    var nextUsers = "";
    //    var nextUsersList = new List<string>();
    //    var bpChainId = "supers-5";//協理
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
    //    var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
    //    var appendUserId = "";
    //    var appendUserIdList = new List<string>();
    //    var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
    //    var bpchainnextuser = "";

    //    //預設簽核至集董
    //    appendUserIdList.Add(groupChairman);

    //    ////上呈集團董事長勾選需要(Y)：加簽該集團董事長
    //    //if (formData.FRM005.IsReportToChairman.Equals("Y"))
    //    //{
    //    //    appendUserIdList.Add(groupChairman);
    //    //}
    //    appendUserId = string.Join(";", appendUserIdList.ToArray());

    //    //撈取原本要簽核的人
    //    var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
    //    List<string> foodchainuserlist = foodchainuser.Split(';').ToList();
    //    //將撈取的人重新排序，這作法為了確保集董在最後一個簽核
    //    if (foodchainuserlist.Contains(groupChairman))
    //    {
    //        foodchainuserlist.RemoveAll(x => x == groupChairman);
    //        foodchainuserlist.Add(groupChairman);
    //    }
    //    //策略長室流程，先帶入申請人和階層主管原本簽核人的第一位
    //    bpchainnextuser = foodchainuserlist[0];
    //    nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
    //    nextUsersList.Add(nextUser);
    //    for (var i = 0; i < foodchainuserlist.Count(); i++)
    //    {
    //        //原本簽核人非最後一位簽核人，假設有ABC三個簽核人，就是要跑AB、再跑BC，一個是現在簽核人currentuser，另一個是下一位簽核人bpchainnextuser
    //        if (!i.Equals(foodchainuserlist.Count() - 1))
    //        {
    //            currentUser = foodchainuserlist[i];
    //            bpchainnextuser = foodchainuserlist[i + 1];
    //        }
    //        //原本簽核人為最後一位簽核人
    //        else
    //        {
    //            currentUser = foodchainuserlist[i];
    //            bpchainnextuser = "";
    //        }
    //        //將上述的值帶入跑策略長室流程
    //        nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
    //        //跑完後有下一位簽核人就加入
    //        if (!string.IsNullOrEmpty(nextUser))
    //        {
    //            nextUsersList.Add(nextUser);
    //        }
    //    }
    //    //上面已跑完原本簽核流程和策略長室流程，準備下面的條件判斷
    //    //若表單公司 = J10 or J17 且 下一位簽核人為董事長(就是簽核人有包含董事長的意思)
    //    if ((formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J17")) && nextUsersList.Contains(chairman))
    //    {
    //        // 下一位簽核人改為空 
    //        nextUsersList.RemoveAll(x => x == chairman);
    //    }

    //    //若最後簽核人非該公司董事長角色，加簽該公司董事長角色
    //    //然後將簽核人list做重複過濾
    //    nextUsersList = nextUsersList.Distinct().ToList();
    //    //再將列表做重新排序，公司董事長一定要在最後一個
    //    if (nextUsersList.Contains(chairman))
    //    {
    //        nextUsersList.RemoveAll(x => x == chairman);
    //        nextUsersList.Add(chairman);
    //    }

    //    //然後將簽核人list做重複過濾
    //    nextUsersList = nextUsersList.Distinct().ToList();
    //    //再將列表做重新排序，集董一定要在最後一個
    //    if (nextUsersList.Contains(groupChairman))
    //    {
    //        nextUsersList.RemoveAll(x => x == groupChairman);
    //        nextUsersList.Add(groupChairman);
    //    }
    //    //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
    //    nextUsers = string.Join(";", nextUsersList.ToArray());

    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}



    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form147Data formData)
    {
        var bpChainId = "supers-5";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        //var overseasGroupForm = new List<string>() { "T*", "Z*" };

        //if (!string.IsNullOrEmpty(formData.FRM021.DocType) && formData.FRM021.DocType.Equals("E"))
        //{
        //    bpChainId = "supers-1";
        //    if (!string.IsNullOrEmpty(formData.FRM021.GroupForm)
        //        && overseasGroupForm.Contains(formData.FRM021.GroupForm))
        //        appendUserId = chairman;
        //}
        //else if (!string.IsNullOrEmpty(formData.FRM021.NeedSeal) && formData.FRM021.NeedSeal.Equals("Y")
        //        && !string.IsNullOrEmpty(formData.FRM021.GroupForm) && formData.FRM021.GroupForm.Equals("T*"))
        //{
        //    bpChainId = "supers-2";
        //}
        //else if (!string.IsNullOrEmpty(formData.FRM021.ProjNo)
        //    || (GetIsSbu(formData) && !string.IsNullOrEmpty(formData.FRM021.GroupForm)
        //        && overseasGroupForm.Contains(formData.FRM021.GroupForm)))
        //{
        //    bpChainId = "supers-3";
        //}

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form147Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    public DataTable GetR2ProvideMaterial()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM147_R2 where Status = 'Y' 
        ");

            return ee.ExecuteDataTable(sql);

        }

    }



    public DataTable GetPreworksByCocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName from FRM147_R1 where Cocode = @cocode and Status = 'Y' order by JobSort";
            var sqlParas = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }

    public DataTable GetR3TYPE(string RequiredTypeVal)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM147_R3 where Status = 'Y' and RequiredType = '{0}'
        ", RequiredTypeVal);

            return ee.ExecuteDataTable(sql);

        }
        
    }


    public DataTable GetComputers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Category, Value, Text, Sort from FRM147_R4 where cocode in (@cocode, '*') order by Sort";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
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
    //public string GetDefaultCosignUsers(string cocode)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var dfCosignUsers = "";
    //        var sql = @"select distinct EmpNo, EmpName from FRM147_R2 where Cocode in (@cocode)";
    //        var sqlParams = new
    //        {
    //            cocode = cocode
    //        };
    //        IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
    //        //若特定公司沒有就去抓基本設定
    //        if (cosignUsers.Count() == 0)
    //        {
    //            sql = @"select distinct EmpNo, EmpName from FRM147_R2 where Cocode in ('*')";
    //            cosignUsers = ee.Query<CosignUser>(sql);
    //        }

    //        List<string> lstUsers = new List<string>();
    //        foreach (var cosignUser in cosignUsers)
    //        {
    //            lstUsers.Add(cosignUser.EmpNo);
    //        }
    //        dfCosignUsers = string.Join(",", lstUsers);
    //        return dfCosignUsers;
    //    }
    //}
    
    public DataTable GetFRM147_R1() //類別r1
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select * from FRM147_R1 where Status = 'Y'
");

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetTakerEmpno()
    {
        var sql = string.Format(@"
                        SELECT empno, empnamec 
                        from dcd003$master d003　
                          WHERE cocode IN ('J10') and quitdate is null 
                              AND deptno = '16200'
        ");

        // AND deptno = '11600' AND deptno = '16200' AND deptno = '01100'
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {


            //return !(DT == null || DT.Rows.Count.Equals(0));

            return ee.ExecuteDataTable(sql);
        }
    }

    // <summary>
    // 取得集董前一個簽核人
   // </summary>
    // <param name = "formData" ></ param >
    // < returns ></ returns >
    public string ReportToPreSigner(Form147Data formData)//ex005
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        //var loginUserID = userID;


        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }




    public string CompareLogin(Form147Data formData, string userID)
    {
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        var loginUserID = userID;

        string lastStationASigner = GetLastValue(stationASigners);

        //if (lastStationASigner != null && lastStationASigner.Equals(groupChairman))
        //{
        //    int index = stationASigners.IndexOf(lastStationASigner);
        //    if (index > 0)
        //    {
        //        return stationASigners[index - 1];
        //    }
        //}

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