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
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form049Data formData)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Chairman"),
        };
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.OutCocode, bpChainId, formData.FRM049.ChangeEmpno);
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
    /// 取得移入部門主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form049Data formData)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
        };
        var nextUsers = formData.FRM049.NewLeaderEmpno + ";" + _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM049.NewCocode, bpChainId, formData.FRM049.NewLeaderEmpno);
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
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form049Data formData)
    {
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //母公司董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var nextUser = "";
        var ChangeToGChairman = "";
        var CocodeJ10 = "J10";
        var CocodeJ17 = "J17";
        //var ChangeToGChairman = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode,formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyEmpNo,masterChairman,groupChairman);
        var signUsers = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
        };
        if(!string.IsNullOrEmpty(ChangeToGChairman) && !signUsers.Any(x => ChangeToGChairman.Contains(x)))
        {
            signUsers.Add(ChangeToGChairman);
        }
        
        if(formData.APP_EFORM_COMMON.Cocode.Equals(CocodeJ10) || formData.APP_EFORM_COMMON.Cocode.Equals(CocodeJ10))
        {
            if(nextUser== _procSrv.GetBPRoleUser(CocodeJ10, "Chairman"))
            {
                nextUser = string.Empty;
            }
        }
        if(formData.APP_EFORM_COMMON.Cocode.Equals(CocodeJ17) && nextUser == _procSrv.GetBPRoleUser(CocodeJ17, "Chairman"))
        {
            nextUser = _procSrv.GetBPRoleUser(CocodeJ17, "GroupChairman");
        }
        if (!(formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J10") || formData.APP_EFORM_COMMON.Cocode.Equals("J15") || formData.APP_EFORM_COMMON.Cocode.Equals("J17") || formData.APP_EFORM_COMMON.Cocode.Equals("H") || formData.APP_EFORM_COMMON.Cocode.Equals("H01")|| formData.APP_EFORM_COMMON.Cocode.Equals("P")))
        {
            nextUser = _procSrv.GetBPRoleUser("A", "Chairman");
        }

        if(!string.IsNullOrEmpty(nextUser) && !signUsers.Any(x => nextUser.Contains(x)))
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
    /// 取得集團董事長的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationG(Form049Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "G";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
    }
    /// <summary>
    /// 取得人事主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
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
    /// 取得財會主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationF(Form049Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "F";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Account_Admin");
    }
    /// <summary>
    /// 取得異動人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationJ(Form049Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "J";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist1");
    }
    /// <summary>
    /// 取得機票負責人的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationI(Form049Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "I";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "TicketClerk");
    }
    /// <summary>
    /// 取得人事承辦的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <param name="Station"></param>
    /// <returns></returns> 
    private string GetNextUserInStationHR(Form049Data formData, string currentUserId, out string bpStation,string Station)
    {
        bpStation = Station;
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist1");
    }

    #region UI Data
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
    ///// <summary>
    ///// 將數字職等轉成中文職等
    ///// </summary>
    //public string GetDClassNamec(int DCalss)
    //{
    //    string[] array = { "零", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四" };
    //    return array[DCalss];
    //}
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