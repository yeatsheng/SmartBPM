using BPM.Client;
using HRMWebServiceModel;
using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection;
using System.Web;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM008Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly HRMWebService _hrmSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "008";
    public FRM008Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _hrmSrv = new HRMWebService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form008Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationF(Form008Data formData)
    {
        var bpChainId = "supers-6";
        var applicantAdmRank = GetAdmRank(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var regdays = GetDaysBetweenDate(formData.FRM008.regdates, formData.FRM008.regdatee);
        var isDelay = formData.FRM008.isdelayed == "Y";
        var isStaff = formData.FRM008.isstaff == "Y";
        var appendChairman = false;
        switch (formData.APP_EFORM_COMMON.Cocode)
        {
            case "H":
                if (applicantAdmRank > 6)
                {
                    if (regdays <= 1)
                    {
                        bpChainId = "supers-6";
                    }
                    if (regdays >= 2 && regdays <= 5)
                    {
                        bpChainId = "supers-5";
                    }
                    if (5 < regdays)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (4 <= applicantAdmRank && applicantAdmRank <= 6)
                {
                    if (regdays > 3)
                    {
                        bpChainId = "supers-0";
                    }
                }
                if (1 <= applicantAdmRank && applicantAdmRank <= 3)
                {
                    if (regdays > 3)
                    {
                        bpChainId = "supers-0";
                    }
                }
                break;
            case "M":
                if (applicantAdmRank > 6)
                {
                    if (regdays > 3 || isDelay)
                    {
                        bpChainId = "supers-3";
                    }
                    else if (regdays <= 3)
                    {
                        bpChainId = "supers-4";
                    }
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    bpChainId = "supers-3";
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-1";
                }
                break;
            case "T":
            case "Z":
                if (isDelay)
                {
                    bpChainId = "supers-3";
                }
                else
                {
                    bpChainId = "supers-5";
                }
                break;
            case "P":
                if (applicantAdmRank > 6)
                {
                    bpChainId = "supers-3";
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    if (regdays > 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-0";
                        }
                        else
                        {
                            bpChainId = "supers-2";
                        }
                    }
                    else if (regdays <= 3)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-0";
                    appendChairman = true;
                }
                break;
            default:
                if (applicantAdmRank > 6)
                {
                    if (regdays <= 1)
                    {
                        bpChainId = "supers-6";
                    }
                    if (regdays > 1 && regdays <= 3)
                    {
                        bpChainId = "supers-5";
                    }
                    if (regdays > 3 && regdays <= 5)
                    {
                        bpChainId = "supers-4";
                    }
                    if (regdays > 5)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    if (regdays <= 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-4";
                        }
                        else
                        {
                            bpChainId = "supers-3";
                        }
                    }
                    if (regdays > 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-0";
                        }
                        else
                        {
                            bpChainId = "supers-2";
                        }
                    }
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-0";
                    appendChairman = true;
                }

                break;
        }



        if (isDelay)
        {
            if (new List<string> { "supers-6", "supers-5", "supers-4" }.Contains(bpChainId))
            {
                bpChainId = "supers-3";
            }
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (appendChairman)
        {
            var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
            if (!nextUsers.Contains(chairman))
            {
                nextUsers += ";" + chairman;
            }
        }

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name = "formData" ></ param >
    /// < returns ></ returns >
    public string ReportToPreSigner(Form008Data formData)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationFSigners = formData.FRM008.DestinationUserF.Split(';').ToList(); //階層主管簽核人員資料

        for (var i = 0; i < stationFSigners.Count; i++)
        {
            if (stationFSigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationFSigners[i - 1];
        }
        return reporttopresigner;
    }
    public string GetOpenDay(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select openday from FRM008_R1 where cocode = @cocode";
            var sqlParams = new
            {
                cocode = cocode
            };
            return Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    public DataTable GetCoWorkList(string cocode, string empno, string empname)
    {
        if (new List<string> { "J07", "J10", "J17" }.Contains(cocode))
        {
            var emplst = _hrmSrv.GetCoWorkList(empno);
            return ConvertToDataTable(emplst);
        }
        else
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("empno");
            dt.Columns.Add("empname");
            DataRow dr = dt.NewRow();
            dr["empno"] = empno;
            dr["empname"] = empname;
            dt.Rows.Add(dr);
            dt.AcceptChanges();
            return dt;
        }
    }
    public IEnumerable<GetAttendanceReasonsData> GetAttendanceReasons(string cocode)
    {
        return _hrmSrv.GetAttendanceReasons(cocode).OrderByDescending(o => o.regreason.Contains("201")).ThenByDescending(o => o.regreason.Contains("1002")).ThenByDescending(o => o.regreason.Contains("203"));
    }
    public DataTable GetAttesterList(string cocode, string includeHigh)
    {
        cocode = cocode.Length == 3 ? cocode : cocode.ToUpper() + "XX";
        var attesterList = _hrmSrv.GetAttesterList(cocode, includeHigh);
        return attesterList != null ? ConvertToDataTable(attesterList) : new DataTable();
    }
    public List<string> GetDuplicateForms(string empno, string regdates, string regdatee, string classcode)
    {
        var formIDs = new List<string>();

        var dtRegdates = Convert.ToDateTime(regdates);
        var dtRegdatee = Convert.ToDateTime(regdatee);
        do
        {
            var attendanceReasonDatas = _hrmSrv.GetAttendanceReasonData(empno, dtRegdates.ToString("yyyy/MM/dd HH:mm:ss"), classcode);
            if (attendanceReasonDatas != null)
            {
                foreach (var attendanceReasonData in attendanceReasonDatas)
                {
                    formIDs.Add(attendanceReasonData.Remark);
                }
            }
            dtRegdates = dtRegdates.AddDays(1);
        }
        while (dtRegdates <= dtRegdatee);

        return formIDs;
    }
    public bool CheckRegdateIncludeHoliday(string empno, string regdates, string regdatee)
    {
        var dtRegdates = Convert.ToDateTime(regdates);
        var dtRegdatee = Convert.ToDateTime(regdatee);
        do
        {
            if (_hrmSrv.IsHoliday(empno, dtRegdates.ToString("yyyy/MM/dd")) == "Y")
            {
                return true;
            }
            dtRegdates = dtRegdates.AddDays(1);
        }
        while (dtRegdates <= dtRegdatee);

        return false;
    }
    public string CheckIsDelayed(string empno, string openday, string regdate)
    {
        var applydate = DateTime.Now.ToString("yyyy/MM/dd");
        var lastRegdate = _hrmSrv.GetAvailableBusinessDate(empno, openday, regdate);
        if (lastRegdate != null)
        {
            if (Convert.ToDateTime(applydate) > Convert.ToDateTime(lastRegdate))
            {
                return "Y";
            }
        }
        else
        {
            return "尚未設定可補登天數!";
        }

        return "N";
    }
    public string CheckIsSales(string empno, string regdates, string regdatee)
    {
        var isSaleRank = "N";
        var hrmEmpData = _hrmSrv.GetEmployeeData(empno);
        var dtRegdates = Convert.ToDateTime(regdates);
        var dtRegdatee = Convert.ToDateTime(regdatee);
        if (hrmEmpData != null)
        {
            do
            {
                var overtimeType = _hrmSrv.GetEmployeeOvertimeType(hrmEmpData.EmployeeId, dtRegdates.ToString("yyyy/MM/dd"));
                if (overtimeType != null)
                {
                    isSaleRank = overtimeType.IsSalesRank;
                    break;
                }
                else
                {
                    isSaleRank = null;
                }

                dtRegdates = dtRegdates.AddDays(1);
            }
            while (dtRegdates <= dtRegdatee);

            if (string.IsNullOrEmpty(isSaleRank))
            {
                return "無法取得您的排班資料!";
            }
        }
        else
        {
            return "無法取得HRM人事資料!";
        }
        return isSaleRank;
    }
    public string CheckATMonthClosed(string empno, string regdates, string regdatee)
    {
        return _hrmSrv.CheckATMonthClosed(empno, regdates, regdatee);
    }
    public void AddAttendanceCard(string empno, string regdates, string regtime, string cocode, string classcode, string docno, string regreason)
    {
        cocode = cocode.Length == 3 ? cocode : cocode.ToUpper() + "XX";
        var hrmEmpData = _hrmSrv.GetEmployeeData(empno);
        var dtRegdates = Convert.ToDateTime(regdates);
        if (_hrmSrv.AddAttendanceCard(hrmEmpData.EmployeeId, string.Format("{0} {1}:00", regdates, regtime), cocode, classcode, docno, "007", regreason, "PlanState_002") == "Y")
        {
            _logSrv.Log(LogLevel.Information, string.Format("呼叫HRM AddAttendanceCard 完成, EmpId= {0}, regDate= {1}, cocode= {2}, classcode= {3}, forminstid= {4}, regreason= {5}"
                , hrmEmpData.EmployeeId, string.Format("{0} {1}:00", regdates, regtime), cocode, classcode, docno, regreason));
        }
        else
        {
            _logSrv.Log(LogLevel.Warning, string.Format("呼叫HRM AddAttendanceCard 失敗, EmpId= {0}, regDate= {1}, cocode= {2}, classcode= {3}, forminstid= {4}, regreason= {5}"
                , hrmEmpData.EmployeeId, string.Format("{0} {1}:00", regdates, regtime), cocode, classcode, docno, regreason));
        }
    }
    public void UpdateAttendanceCard(string stateid, string approveresultid, string forminstid)
    {
        if (_hrmSrv.UpdateAttendanceCard(stateid, approveresultid, forminstid) == "Y")
        {
            _logSrv.Log(LogLevel.Information, string.Format("呼叫HRM UpdateAttendanceCard 完成, stateid= {0}, approveresultid= {1}, forminstid= {2}", stateid, approveresultid, forminstid));
        }
        else
        {
            _logSrv.Log(LogLevel.Warning, string.Format("呼叫HRM UpdateAttendanceCard 失敗, stateid= {0}, approveresultid= {1}, forminstid= {2}", stateid, approveresultid, forminstid));
        }
    }
    public bool CheckIsHoliday(string empno, string regdate)
    {
        return _hrmSrv.IsHoliday(empno, regdate) == "Y";
    }
    public bool CheckIsStaff(string empno)
    {
        return _hrmSrv.IsStaff(empno) == "幕僚人員";
    }
    public string GetMonthRegCount(string reasoncode, string empno, string year, string month)
    {
        return _hrmSrv.GetAttendanceReasonCount(reasoncode, empno, year, month);
    }
    public bool IsScheduler(string empno)
    {
        return _hrmSrv.HasAttendanceFullSalary(empno) == "Y";
    }
    public bool IsMatcheCorp(string cocode, string empno, out string empCorpAbbv)
    {
        var hrmEmpData = _hrmSrv.GetEmployeeData(empno);
        empCorpAbbv = hrmEmpData.CorporationName;
        return cocode == hrmEmpData.CorporationCode.Replace("XX", "");
    }
    public DataTable GetEFProjects(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = @"SELECT DISTINCT resao.resao001 AS PROJNO, resao.resao002 AS PROJNAME
FROM resao INNER JOIN resaq ON resao.resao001 = resaq.resaq001
WHERE ((ISNULL(resao.resao898, N'') = N'') OR
 (resao.resao898 > @sysdate)) AND (resaq.resaq003 = @empno) AND (resaq.c_resaq003 IS NULL)
ORDER BY resao001";
            var sqlParams = new
            {
                sysdate = DateTime.Now.ToString("yyyyMMdd"),
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetEFProjectsInfo(string projectNo, string dutyNo)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = @"SELECT resaq.resaq003 EMPNO, resak.resak002 EMPNAMEC 
FROM resaq INNER JOIN resak ON resaq.resaq003 = resak.resak001
WHERE (resaq.resaq005 = @dutyNo) AND (resaq.resaq001 = @projectNo)  
 and resaq.c_resaq002 <= GETDATE() and resaq.c_resaq003 IS NULL 
 AND (resak.resak898 >= GETDATE() OR
 resak.resak898 IS NULL OR
 resak.resak898 = '')
ORDER BY resaq.resaq003";
            var sqlParams = new
            {
                projectNo = projectNo,
                dutyNo = dutyNo
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public List<ListItem> GetHours()
    {
        var returnValues = new List<ListItem>();
        for (int i = 0; i < 24; i++)
        {
            returnValues.Add(new ListItem { Value = i.ToString("00"), Text = i.ToString("00") });
        }
        return returnValues;
    }
    public List<ListItem> GetMinutes()
    {
        var returnValues = new List<ListItem>();
        for (int i = 0; i < 60; i++)
        {
            returnValues.Add(new ListItem { Value = i.ToString("00"), Text = i.ToString("00") });
        }
        return returnValues;
    }
    public DataTable ConvertToDataTable<T>(IEnumerable<T> models)
    {
        DataTable table = new DataTable();

        if (models.Any())
        {
            PropertyInfo[] properties = typeof(T).GetProperties();

            foreach (var property in properties)
            {
                table.Columns.Add(property.Name);
            }
            foreach (var model in models)
            {
                DataRow row = table.NewRow();
                foreach (var property in properties)
                {
                    row[property.Name] = property.GetValue(model);
                }
                table.Rows.Add(row);
            }
        }

        return table;
    }
    public int GetAdmRank(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"select adm_rank from dcd003$master where cocode = :cocode and empno = :empno";
            var sqlParams = new
            {
                cocode = cocode,
                empno = empno
            };
            var i = 9;
            int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out i);
            return i;
        }
    }
    public int GetDaysBetweenDate(string startDate, string endDate)
    {
        // 將字串轉換成DateTime物件
        DateTime start = DateTime.ParseExact(startDate, "yyyy/MM/dd", null);
        DateTime end = DateTime.ParseExact(endDate, "yyyy/MM/dd", null);

        // 計算兩個日期之間的TimeSpan
        TimeSpan difference = end.Date - start.Date;

        // 總天數 = 間隔天數 + 1 (包含起訖日)
        return Math.Abs((int)difference.TotalDays) + 1;
    }
    public string GetOwnerAccount(int? taskid, string bpStation, string loginUser)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select OwnerAccount from BPMDB.dbo.BPMInstProcSteps 
where TaskID = @taskid and NodeName like @bpstation + '-%' and AgentAccount = @loginuser";
            var sqlParams = new
            {
                taskid = taskid,
                bpstation = bpStation,
                loginuser = loginUser
            };

            var owners = ee.Query<string>(sql, sqlParams);
            if (owners.Any())
            {
                foreach (var owner in owners)
                {
                    loginUser = owner;
                }
            }

            return loginUser;
        }
    }
}