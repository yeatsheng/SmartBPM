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
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var nextUsers = GetC_Data(formData);
        var Cdata = nextUsers.Split(';').ToList();
        List<string> stationDSigners = GetD_Data(formData,loginUser).Split(';').ToList();
        //階層主管第一位簽核人是集董，則將移入部門關卡最後一位簽核人移至階層主管關卡簽核
        if (stationDSigners[0].Contains(groupChairman))
        {
            List<string> filtered = Cdata.Take(Cdata.Count() - 1).ToList();
            nextUsers = string.Join(";", filtered);
        }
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
        var groupChairman = _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董
        var nextUsers = GetD_Data(formData,loginUser);
        var Bdata = GetB_Data(formData).Split(';').ToList();
        var Cdata = GetC_Data(formData).Split(';').ToList();
        var BUser = Bdata[Bdata.Count() - 1];
        var CUser = Cdata[Cdata.Count() - 1];
        BUser = !Cdata.Any() && !string.IsNullOrEmpty(BUser) ? BUser + ";" : "";
        CUser = !string.IsNullOrEmpty(CUser) ? CUser + ";" : "";

        List<string> stationDSigners = nextUsers.Split(';').ToList();
        //階層主管第一位簽核人是集董，則將移出部門或移入部門關卡最後一位簽核人加到階層主管關卡簽核
        if (stationDSigners[0].Contains(groupChairman))
        {
            //移入部門主管關卡只有一位簽核者且移入部門主管最後一位簽核者是發起人且移出部門主管關卡無簽核者
            if (Cdata.Count().Equals(1) && Cdata[Cdata.Count() - 1].Equals(formData.APP_EFORM_COMMON.ApplyEmpNo) && string.IsNullOrEmpty(GetAllUsersInStationB(formData, loginUser)))
            {
                nextUsers = "";
            }
            else
            {
                nextUsers = BUser + CUser;
                nextUsers = nextUsers.TrimEnd(';');
            }
        }        
        return nextUsers;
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
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"),
        };
        var nextUsers = formData.FRM049.NewLeaderEmpno + ";" + _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId,formData.FRM049.NewDeptno, formData.FRM049.NewLeaderEmpno);
        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }
        if (gotoCList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !gotoCList.Contains(x)));
        }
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