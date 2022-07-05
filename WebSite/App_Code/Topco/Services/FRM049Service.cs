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
    /// 取得表單申請送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="bpStation"></param>
    public string GetNextUserFromApply(Form049Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var nextUser = string.Empty;
        var station = string.Empty;

        nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);
        #region D-會簽人員
        if (!string.IsNullOrEmpty(nextUser))
        {
            bpStation = station;
            return nextUser;
        }
        #endregion
        nextUser = GetNextUserInStationB(formData, LoginUser.UserID, out station);
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationC(formData, LoginUser.UserID, out station);
            if (string.IsNullOrEmpty(nextUser))
            {
                #region D-階層主管
                nextUser = GetNextUserInStationD(formData, LoginUser.UserID, out station);
                bpStation = station;
                return nextUser;
                #endregion
            }
            #region C-移入部門主管
            bpStation = station;
            return nextUser;
            #endregion
        }
        #region B-移出部門主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    // <summary>
    /// 取得會簽送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationA(Form049Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);

        #region D-會簽人員
        if (!string.IsNullOrEmpty(nextUser))
        {
            bpStation = station;
            return nextUser;
        }
        #endregion;
        nextUser = GetNextUserInStationB(formData, LoginUser.UserID, out station);
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationC(formData, LoginUser.UserID, out station);
            if (string.IsNullOrEmpty(nextUser))
            {
                #region D-階層主管
                nextUser = GetNextUserInStationD(formData, LoginUser.UserID, out station);
                bpStation = station;
                return nextUser;
                #endregion
            }
            #region C-移入部門主管
            bpStation = station;
            return nextUser;
            #endregion
        }
        #region B-移出部門主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    private string GetNextUserInStationA(Form049Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = _procSrv.GetBPCoSignNextUser(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "A";
        return nextUser;
    }
    /// <summary>
    /// 取得移出部門主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationB(Form049Data formData, string currentUserId, out string bpStation)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.OutCocode, "Chairman"),
        };
        var nextUser = _procSrv.GetFoodChainNextUser(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);
        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }
        else
        {
            if(gotoCList.Any(x => x == nextUser))
            {
                bpStation = "D";
            }
            bpStation = "B";
            return nextUser;
        }     
    }
    /// <summary>
    /// 取得移入部門主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationC(Form049Data formData, string currentUserId, out string bpStation)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "Chairman"),
        };
        var nextUser = _procSrv.GetFoodChainNextUser(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);
        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }
        else
        {
            if (gotoCList.Any(x => x == nextUser))
            {
                bpStation = "D";
            }
            bpStation = "C";
            return nextUser;
        }
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationD(Form049Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = "";
        var CocodeJ10 = "J10";
        var CocodeJ17 = "J17";
        bpStation = "D";
        if(formData.FRM049.CoCode.Equals(CocodeJ10) || formData.FRM049.NewCocode.Equals(CocodeJ10))
        {
            if(nextUser== _procSrv.GetBPRoleUser(CocodeJ10, "Chairman"))
            {
                nextUser= _procSrv.GetBPRoleUser(CocodeJ10, "GroupChairman");
            }
        }
        if(formData.FRM049.NewCocode.Equals(CocodeJ17) && nextUser == _procSrv.GetBPRoleUser(CocodeJ17, "Chairman"))
        {
            nextUser = _procSrv.GetBPRoleUser(CocodeJ17, "GroupChairman");
        }
        if (formData.FRM049.NewCocode.Equals("J07") || formData.FRM049.NewCocode.Equals("J10") || formData.FRM049.NewCocode.Equals("J15") || formData.FRM049.NewCocode.Equals("J17") || formData.FRM049.NewCocode.Equals("H") || formData.FRM049.NewCocode.Equals("H01")|| formData.FRM049.NewCocode.Equals("P"))
        {
            nextUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        }
        else
        {
            nextUser = _procSrv.GetBPRoleUser("A", "Chairman");
        }
        return nextUser;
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
    /// <param name="currentUserId"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationE(Form049Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = "";
        bpStation = "E";
        nextUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin");
        if (formData.FRM049.CoCode.IndexOfAny(new char[] { 'X', 'T', 'Z', 'G' }) < 0 && string.IsNullOrEmpty(nextUser))
        {
            nextUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Admin1");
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
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, formData.FRM049.ChangeEmpno);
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
    /// <summary>
    /// 取得職等資料
    /// </summary>
    public DataTable DCLASSInitialize()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("Value", typeof(string));
        dt.Columns.Add("Text", typeof(string));
        DataRow row = null;
        string Tempi = "";

        for (int i = 0; i <= 14; i++)
        {
            row = dt.NewRow();
            if (i < 10)
                Tempi = i.ToString().PadLeft(2, '0');
            else
                Tempi = i.ToString();
            row["Value"] = Tempi;
            row["Text"] = GetDClassNamec(i)+"職等";
            dt.Rows.Add(row);
        }
        return dt;
    }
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