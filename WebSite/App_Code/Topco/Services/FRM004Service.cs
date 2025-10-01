using iTextSharp.text.pdf.parser.clipper;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using NPOI.SS.Formula.Functions;
using Org.BouncyCastle.Ocsp;
using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Numerics;
using System.Text;
using System.Web;
using System.Web.UI.WebControls;
using System.Windows.Forms;
using System.Xml.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;
using UAParser;
using ZXing.OneD;

/// <summary>
/// FRM004Service 的摘要描述
/// </summary>
public class FRM004Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "004";
    public FRM004Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得人事承辦的簽核資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(string cocode)
    {
        var gresult = new List<string>();
        var nextUsers = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
        if (cocode.StartsWith("G"))
        {
            gresult.Add(_procSrv.GetBPRoleUser(cocode, "G_HR_Assist2"));
            gresult.Add(nextUsers);
            gresult = gresult.Distinct().ToList();
            nextUsers = string.Join(";", gresult.ToArray());
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得工地主任/專案經理的簽核資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="projectid"></param>
    /// <param name="smempno"></param>
    /// <param name="pmempno"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(string cocode,string projectid,string smempno,string pmempno)
    {
        var nextUsers = "";
        var projid = "";
        var LeaderList = new List<string>();
        if (projectid.Length >= 4)
            projid = projectid.Substring(3, 1);
        if (new List<string> { "H", "H01" }.Any(x => cocode == x) && new List<string> { "D", "Q" }.Any(x => projid == x))
        {
            nextUsers = "";
        }
        else
        {
            if (!string.IsNullOrWhiteSpace(smempno))
                LeaderList.Add(smempno);
            if (!string.IsNullOrWhiteSpace(pmempno))
                LeaderList.Add(pmempno);
            nextUsers = string.Join(";", LeaderList.ToArray());
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <param name="empno"></param>
    /// <param name="admrank"></param>
    /// <param name="leavehours"></param>
    /// <param name="IsManagementFee"></param>
    /// <param name="IsOfficialLeave"></param>
    /// <param name="overdeptcount"></param>
    /// <param name="lateform"></param>
    /// <param name="d1"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(string cocode,string deptno,string empno,string admrank,string date,string leavehours,string IsManagementFee,string IsOfficialLeave,string overdeptcount,string lateform,List<FRM004_D1> d1)
    {
        var emptsclist = getTSCData(empno);
        var countryname = emptsclist.FirstOrDefault().CountryName;
        var bpChainId = "";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(cocode, "Chairman"); //公司董事長
        var groupChairman = _procSrv.GetBPRoleUser(cocode, "GroupChairman"); //集團董事長
        var Financial_admin = _procSrv.GetBPRoleUser("A", "Financial_admin"); //崇越財務處主管
        var workhours = getWorkHours(date, empno);
        var leavedays = (int)Math.Round(Convert.ToDecimal(leavehours) / Convert.ToDecimal(workhours),0,MidpointRounding.AwayFromZero);
        int n;
        var admranknew = int.TryParse(admrank, out n) ? n : 0;
        if (cocode.Equals("J21"))
        {
            if (leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-5" : "supers-6";
            if (leavedays > 3 && leavedays <= 7) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
            if (leavedays > 7) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
        }
        else if (cocode.Equals("J23"))
        {
            if (admranknew > 6)
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                if (leavedays > 1 && leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
                if (leavedays > 3) bpChainId = overdeptcount.Equals("Y") ? "supers-0" : "supers-1";
            }
            if (admranknew >= 3 && admranknew <= 6)
            {
                if (leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-0" : "supers-1";
                if (leavedays > 3) bpChainId = "supers-0";
            }
            if (admranknew < 3) bpChainId = "supers-0";
        }
        else if (cocode.StartsWith("T"))
        {
            if (admranknew > 6)
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-4" : "supers-5";
                if (leavedays > 1 && leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                if (leavedays > 3) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
            }
            if (admranknew.Equals(5) && admranknew.Equals(6))
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                if (leavedays > 1) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
            }
            if (admranknew <= 4)
            {
                if (countryname.Equals("TW"))
                {
                    bpChainId = "supers-0";
                    appendUserId = groupChairman;
                }
                else bpChainId = overdeptcount.Equals("Y") ? "supers-0" : "supers-1";
            }
        }
        else if (cocode.StartsWith("Z"))
        {
            if (admranknew > 6)
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-4" : "supers-5";
                if (leavedays > 1) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
            }
            if (admranknew.Equals(5) && admranknew.Equals(6))
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                if (leavedays > 1) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
            }
            if (admranknew <= 4)
            {
                if (countryname.Equals("TW"))
                {
                    bpChainId = "supers-0";
                    appendUserId = groupChairman;
                }
                else bpChainId = overdeptcount.Equals("Y") ? "supers-0" : "supers-1";
            }
        }
        else if (cocode.Equals("003") && admranknew > 6 && IsOfficialLeave.Equals("Y"))
        {
            bpChainId = "supers-0";
            appendUserId = groupChairman;
        }
        else
        {
            if (admranknew > 6)
            {
                if (leavedays <= 1) bpChainId = overdeptcount.Equals("Y") ? "supers-5" : "supers-6";
                if (leavedays > 1 && leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-4" : "supers-5";
                if (leavedays > 3 && leavedays <= 5) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                if (leavedays > 5) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
            }
            if (admranknew.Equals(5) || admranknew.Equals(6))
            {
                if (IsManagementFee.Equals("Y"))
                {
                    if (leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-3" : "supers-4";
                    if (leavedays > 3) bpChainId = "supers-0";
                }
                else
                {
                    if (leavedays <= 3) bpChainId = overdeptcount.Equals("Y") ? "supers-2" : "supers-3";
                    if (leavedays > 3) bpChainId = overdeptcount.Equals("Y") ? "supers-1" : "supers-2";
                }
            }
            if (admranknew <= 4)
            {
                bpChainId = "supers-0";
                appendUserId = groupChairman;
            }
        }
        //逾期申請簽核層級
        if (lateform.Equals("Y"))
        {
            //表單公司別為建越H或建越台中H01或台北分公司(A01)或表單公司別為全越運動(J18)或表單公司別為生技(J07)或表單公司別為生活(J10)
            if (new List<string> { "H", "H01", "A01", "J18", "J07", "J10" }.Any(x => cocode == x))
                bpChainId = "supers-3";
            //表單公司別為運表協會(003)且申請假別無公假)(公假:公司別3碼+008)
            else if (cocode.Equals("003"))
            {
                if (!d1.Any(item => item.leave_type_code == cocode + "008"))
                {
                    bpChainId = "supers-3";
                }
            }
            //非上述狀況(含T*、Z*公司)
            else
                bpChainId = "supers-1";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocode, bpChainId, deptno, empno, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得通知對象的簽核資訊
    /// </summary>
    /// <param name="cosigns"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(List<APP_EFORM_COSIGN> cosigns)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(cosigns);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 通知董事長
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="leavehours"></param>
    /// <returns></returns>
    public string IsMailtoTChairman(string cocode,string empno,string date, string leavehours)
    {
        var result = "N";
        var workhours = getWorkHours(date,empno);
        var leavedays = (int)Math.Round(Convert.ToDecimal(leavehours) / Convert.ToDecimal(workhours), 0, MidpointRounding.AwayFromZero);
        if (cocode.StartsWith("T") && leavedays > 10)
            result = "Y";
        return result;
    }
    /// <summary>
    /// 取得員工年度特休及調休及特殊假及一般假的剩餘時數
    /// </summary>
    /// <param name="empguid"></param>
    /// <returns></returns> 
    public IEnumerable<EmployeeLeave> getEmployeeLeaveInfo(string empguid)
    {
        var empleave = new List<EmployeeLeave>();
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeLeave>();
        var getEmployeeLeave = new GetEmployeeLeave { pEmployeeId = empguid, pDate = DateTime.Now.ToString("yyyy/MM/dd") };
        listInputData.Add(getEmployeeLeave);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployeeLeaveInfo_forBPM004(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1];
            var list = obj["Result"];
            foreach (var item in list)
            {
                string leavetypeid = item["LeaveTypeId"] == null ? "" : item["LeaveTypeId"].ToString();
                string leavetypecode = item["LeaveTypeCode"] == null ? "" : item["LeaveTypeCode"].ToString();
                string leavetypename = item["LeaveTypeName"] == null ? "" : item["LeaveTypeName"].ToString();
                string begindate = item["BeginDate"] == null ? "" : item["BeginDate"].ToString();
                string enddate = item["EndDate"] == null ? "" : item["EndDate"].ToString();
                string totalamount = item["TotalAmount"] == null ? "" : item["TotalAmount"].ToString();
                string remainamount = item["RemainAmount"] == null ? "" : item["RemainAmount"].ToString();
                string actualamount = item["ActualAmount"] == null ? "" : item["ActualAmount"].ToString();
                empleave.Add(new EmployeeLeave { LeaveTypeId = leavetypeid, LeaveTypeCode = leavetypecode, LeaveTypeName = leavetypename, BeginDate = begindate, EndDate = enddate, TotalAmount = totalamount, RemainAmount = remainamount, ActualAmount = actualamount });
            }
        }
        return empleave;
    }
    /// <summary>
    /// 取得員工目前可用調休明細
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<EmpAttendanceOTAdjust> getAttendanceOTAdjust(string empno)
    {
        var attotajust = new List<EmpAttendanceOTAdjust>();
        var respContent = string.Empty;
        var listInputData = new List<GetHighEducation>();
        var getattotajust = new GetHighEducation { pEmpCode = empno };
        listInputData.Add(getattotajust);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetAttendanceOTAdjust(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1];
            var list = obj["Result"];
            JArray array = list is JArray ? (JArray)list : new JArray(list);
            foreach (var item in array)
            {
                attotajust.Add(new EmpAttendanceOTAdjust { AdjustBeginDate = item["AdjustBeginDate"].ToString(), AdjustDate = item["AdjustDate"].ToString(), AdjustHours = item["AdjustHours"].ToString(), Remain = item["Remain"].ToString(), ActualAdjustHours = item["ActualAdjustHours"].ToString() });
            }
        }
        return attotajust;
    }
    /// <summary>
    /// 抓同部門或自己下屬
    /// </summary>
    /// <param name="empno"></param>
    /// <param name="empnamec"></param>
    /// <returns></returns> 
    public IEnumerable<WorkList> getCoWorkList(string empno,string empnamec)
    {
        var worklist = new List<WorkList>();
        var respContent = string.Empty;
        var listInputData = new List<GetCoWorkList>();
        var getCoWorkList = new GetCoWorkList { pEmpno = empno };
        listInputData.Add(getCoWorkList);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetCoWorkList(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1];
            var list = obj["Result"];
            foreach (var item in list)
            {
                worklist.Add(new WorkList { code = item["code"].ToString(), cnName = item["cnName"].ToString() });
            }
        }
        else
            worklist.Add(new WorkList { code = empno, cnName = empnamec });
        return worklist;
    }
    /// <summary>
    /// 依員工編號取得員工基本資料
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<EmpDataList> getEmployeeData(string empno)
    {
        var empdatalist = new List<EmpDataList>();
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeData>();
        var getEmployeeData = new GetEmployeeData { pEmployeeCode = empno };
        listInputData.Add(getEmployeeData);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployeeData(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1]["EmployeeData"];
            empdatalist.Add(new EmpDataList { corporationcode = obj["CorporationCode"], corporationname = obj["CorporationName"], admrank = obj["adm_rank"], empguid = obj["EmployeeId"], employtypeid = obj["EmployTypeId"], grade = obj["Grade"], jobcode = obj["JobCode"], departmentcode = obj["DepartmentCode"] });
        }
        return empdatalist;
    }
    /// <summary>
    /// 撈取專案案號
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<Proj> GetProject(string empno)
    {
        var sql = string.Format(@"SELECT DISTINCT A.resaq001 AS PROJNO,A.resaq001 + ' ' + B.resao002 AS PROJNAME 
                      FROM resaq A LEFT JOIN resao B ON A.resaq001=B.resao001 WHERE A.resaq003=@empno");
        var sqlParams = new { empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                var result = ee.Query<Proj>(sql, sqlParams);
                return result;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
                return null;
            }
        }
    }
    /// <summary>
    /// 撈取工地主任
    /// </summary>
    /// <param name="projno"></param>
    /// <returns></returns> 
    public IEnumerable<ProjLeader> GetSmemp(string projno)
    {
        var sql = string.Format(@"SELECT A.resaq003 EMPNO, B.resak002 EMPNAMEC 
                      FROM resaq A , resak B 
                      WHERE A.resaq001 = @projno
                      AND A.resaq005 = '20'
                      AND A.resaq003 = B.resak001");
        var sqlParams = new { projno = projno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                var result = ee.Query<ProjLeader>(sql, sqlParams);
                return result;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
                return null;
            }
        }
    }
    /// <summary>
    /// 撈取專案經理
    /// </summary>
    /// <param name="projno"></param>
    /// <returns></returns> 
    public IEnumerable<ProjLeader> GetPmemp(string projno)
    {
        var sql = string.Format(@"SELECT A.resaq003 EMPNO, B.resak002 EMPNAMEC 
                      FROM resaq A , resak B 
                      WHERE A.resaq001 = @projno
                      AND A.resaq005 = '30'
                      AND A.resaq003 = B.resak001");
        var sqlParams = new { projno = projno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                var result = ee.Query<ProjLeader>(sql, sqlParams);
                return result;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
                return null;
            }
        }
    }
    /// <summary>
    /// 取得ESS可使用的假別資料
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<LeaveTypeList> getLeaveType(string empno,string cocode)
    {
        var leavetypelist = new List<LeaveTypeList>();
        var respContent = string.Empty;
        var listInputData = new List<GetLeaveType>();
        var getLeaveType = new GetLeaveType { pEmployeeCode = empno, pCoCode = cocode };
        listInputData.Add(getLeaveType);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetLeaveType(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1];
            var list = obj["LeaveTypeData"];
            foreach (var item in list)
            {
                leavetypelist.Add(new LeaveTypeList { AttendanceTypeId = item["AttendanceTypeId"] ,Code = item["Code"].ToString(), Name = item["Name"].ToString() });
            }
        }
        return leavetypelist;
    }
    /// <summary>
    /// 計算請假時數
    /// </summary>
    /// <param name="empguid"></param>
    /// <param name="leavetypeid"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <param name="comp"></param>
    /// <returns></returns> 
    public string getCalculateLeaveHours(string empguid,string leavetypeid,string begindate,string begintime,string enddate,string endtime,string comp)
    {
        var respContent = string.Empty;
        var listInputData = new List<CalculateLeaveHours>();
        var getCalculateLeaveHours = new CalculateLeaveHours { pEmployeeId = empguid, pLeaveTypeId = leavetypeid, pBeginDate = begindate, pBeginTime = begintime, pEndDate = enddate, pEndTime = endtime, pCompany = comp, pLanguage = "" };
        listInputData.Add(getCalculateLeaveHours);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.CalculateLeaveHours(listInputData, out respContent);
        if (leavetypeid.Equals("406"))
            result = hRMWebService.CalculateOTRestHours(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 撈取人事姓名及分機
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public IEnumerable<EmpTscList> getTSC(string cocode)
    {
        var emptsclist = new List<EmpTscList>();
        var empno = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
        emptsclist = getTSCData(empno).ToList();
        return emptsclist;
    }
    public IEnumerable<EmpTscList> getTSCData(string empno)
    {
        var emptsclist = new List<EmpTscList>();
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeModel>();
        var getEmployee = new GetEmployeeModel { pEmployeeCode = empno, pStrWhere = "" };
        listInputData.Add(getEmployee);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployee(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        var obj = data[0].@string[1]["diffgr:diffgram"]["NewDataSet"]["EmployeeData"];
        emptsclist.Add(new EmpTscList { CnName = Convert.ToString(obj["CnName"]), Telephone = Convert.ToString(obj["Telephone"]), CountryName = Convert.ToString(obj["CountryName"]) });
        return emptsclist;
    }
    /// <summary>
    /// 預設帶請假日期時呼叫
    /// </summary>
    /// <param name="employeeId"></param>
    /// <returns></returns> 
    public string getRecentBusinessDay(string employeeId)
    {
        var respContent = string.Empty; 
        var listInputData = new List<GetEmployeeAttendance>();
        var getRecentBusinessDay = new GetEmployeeAttendance { pEmployeeId = employeeId, pDate = DateTime.Now.ToString("yyyy/MM/dd") };
        listInputData.Add(getRecentBusinessDay);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetRecentBusinessDay(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 取得員工班次資料
    /// </summary>
    /// <param name="employeeId"></param>
    /// <param name="date"></param>
    /// <returns></returns> 
    public string getEmployeeAttendanceRank(string employeeId,string date)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeAttendance>();
        var getEmployeeAttendanceRank = new GetEmployeeAttendance { pEmployeeId = employeeId, pDate = date };
        listInputData.Add(getEmployeeAttendanceRank);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployeeAttendanceRank(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 取得員工班段資料
    /// </summary>
    /// <param name="employeeId"></param>
    /// <param name="date"></param>
    /// <returns></returns> 
    public string getEmployeeAttendanceRankRest(string employeeId,string date)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetEmployeeAttendance>();
        var getEmployeeAttendanceRankRest = new GetEmployeeAttendance { pEmployeeId = employeeId, pDate = date };
        listInputData.Add(getEmployeeAttendanceRankRest);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetEmployeeAttendanceRankRest(listInputData, out respContent);
        return respContent;
    }
    public DataTable getAllagentList(string empno, string cocode, string deptno)
    {
        var agentlist = getAgentList(empno, cocode, deptno); //預設代理人清單
        var odmeslist = getodmes007(empno); //代理人設定檔清單
        var result = agentlist.Union(odmeslist); //所有代理人清單
        var dt = result.ToDataTable();
        return dt;
    }
    /// <summary>
    /// 取得預設代理人清單
    /// </summary>
    /// <param name="empno"></param>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns> 
    public IEnumerable<WorkList> getAgentList(string empno, string cocode,string deptno)
    {
        var agentlist = new List<WorkList>();
        var respContent = string.Empty;
        var listInputData = new List<GetAgentList>();
        var getAgentList = new GetAgentList { pEmpCode = empno, pCoCode = cocode, pDeptNo = deptno };
        listInputData.Add(getAgentList);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetAgentList(listInputData, out respContent);
        dynamic data = JsonConvert.DeserializeObject(respContent);
        string issuccess = data[0].@string[0].ToString();
        if (issuccess.Equals("Y"))
        {
            var obj = data[0].@string[1];
            var list = obj["Result"];
            foreach (var item in list)
            {
                agentlist.Add(new WorkList { code = item["code"].ToString(), cnName = item["cnName"].ToString() });
            }
        }

        return agentlist.AsEnumerable();
    }
    /// <summary>
    /// 取得代理人設定檔清單
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    private IEnumerable<WorkList> getodmes007(string empno)
    {
        var sql = string.Format(@"select agent_id code,agent_idC cnName
            from odmes007_r4d01 where employee_id=@empno");
        var sqlParams = new { empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var result = ee.Query<WorkList>(sql, sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 取得最後可請假日期
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="date"></param>
    /// <returns></returns> 
    public string getAvailableBusinessDate(string cocode,string empno, string date)
    {
        var days = 3;
        if (cocode.Equals("H") || cocode.Equals("H01") || cocode.StartsWith("T") || cocode.StartsWith("Z"))
            days = 4;
        var respContent = string.Empty;
        var listInputData = new List<GetAvailableBusinessDate>();
        var getAvailableBusinessDate = new GetAvailableBusinessDate { pEmployeeCode = empno, pBusinessDays = days, pDate = date };
        listInputData.Add(getAvailableBusinessDate);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetAvailableBusinessDate(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 請假時間必須為連續
    /// </summary>
    /// <param name="empguid"></param>
    /// <param name="datetime1"></param>
    /// <param name="datetime2"></param>
    /// <returns></returns> 
    public string checkContinuousLeaveDateTime(string empguid,DateTime datetime1,DateTime datetime2)
    {
        var respContent = string.Empty;
        var listInputData = new List<CheckContinuousLeaveDateTime>();
        var checkContinuousLeaveDateTime = new CheckContinuousLeaveDateTime { pEmployeeId = empguid, pDateTime1 = datetime1, pDateTime2 = datetime2 };
        listInputData.Add(checkContinuousLeaveDateTime);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.CheckContinuousLeaveDateTime(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 取得請假人代理的表單
    /// </summary>
    /// <param name="empno"></param>
    /// <param name="begin"></param>
    /// <param name="end"></param>
    /// <returns></returns>
    public IEnumerable<FRM004Agent> getIsAgent(string empno,string begin,string end)
    {
        var sql = string.Format(@"select m.FormInstID,Empno,Empnamec,leave_type_name = STUFF((
        SELECT '/' + d.leave_type_name
        FROM TOPCO_BPM.dbo.frm004_d1 d
        WHERE d.TaskID = m.TaskID
        FOR XML PATH(''), TYPE
        ).value('.', 'nvarchar(max)'), 1, 1, ''),State,Leave_begin_date,Leave_begin_time,Leave_end_date,Leave_end_time,Set_eflow_agent,Set_weberp_agent from TOPCO_BPM.dbo.frm004 m 
            left join BPMDB.dbo.BPMInstTasks b on m.TaskID=b.TaskID 
            where Agentid =@empno and leave_begin_date+' '+ leave_begin_time<=@end and leave_end_date+' '+ leave_end_time>=@begin and b.State='Approved'
            group by m.TaskID,m.FormInstID,Empno,Empnamec,State,Leave_begin_date,Leave_begin_time,Leave_end_date,Leave_end_time,Set_eflow_agent,Set_weberp_agent");
        var sqlParams = new { empno = empno, begin = begin, end = end };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<FRM004Agent>(sql,sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 取得請假人正常工時
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns>
    private string getWorkHours(string date,string empno)
    {
        var sql = string.Format(@"select b.WorkHours from AttendanceEmpRank a left join AttendanceRank b on a.AttendanceRankId=b.AttendanceRankId where date=@date
        and employeeid=(select employeeid from employee where Code=@empno)");
        var sqlParams = new { date = date, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine("HRMDBConnString"))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得EF假別參數表中的需檢附證明及檢附證明最小時數
    /// </summary>
    /// <param name="leavetypecode"></param>
    /// <param name="leavehours"></param>
    /// <returns></returns>
    public IEnumerable<EFLeaveData> getEFLeaveIsHaveData(string leavetypecode,string leavehours)
    {
        var result = new List<EFLeaveData>().AsEnumerable();
        var sql = string.Format(@"SELECT  LeaveTypeCode, LeaveTypeName, NeedVoucher, NeedVoucherMinHours
                  FROM odmes007_r2
                  WHERE (NeedVoucher = 'Y') AND (Enabled = 'Y')
                  And LeaveTypeCode=@leavetypecode and NeedVoucherMinHours<=@leavehours");
        var sqlParams = new { leavetypecode = leavetypecode, leavehours = leavehours };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            result = ee.Query<EFLeaveData>(sql, sqlParams);
        }
        return result;
    }
    /// <summary>
    /// 請假時間必須為連續
    /// </summary>
    /// <param name="empguid"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    public string checkEmployeeAttendanceLeave(string empguid, string begindate,string begintime,string enddate,string endtime)
    {
        var respContent = string.Empty;
        var listInputData = new List<CheckEmployeeAttendanceLeave>();
        var checkEmployeeAttendanceLeave = new CheckEmployeeAttendanceLeave { pEmployeeId = empguid, pBeginDate = begindate, pBeginTime = begintime, pEndDate = enddate, pEndTime = endtime };
        listInputData.Add(checkEmployeeAttendanceLeave);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.CheckEmployeeAttendanceLeave(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 部門請假人數上限
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public string getDeptCount(string empno)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetHighEducation>();
        var getDeptCount = new GetHighEducation { pEmpCode = empno };
        listInputData.Add(getDeptCount);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetDeptCount(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 取得部門請假人數
    /// </summary>
    /// <param name="empguid"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    public string getDepartmentLeaveData(string empguid, string begindate, string begintime, string enddate, string endtime)
    {
        var respContent = string.Empty;
        var listInputData = new List<CheckEmployeeAttendanceLeave>();
        var getDepartmentLeaveData = new CheckEmployeeAttendanceLeave { pEmployeeId = empguid, pBeginDate = begindate, pBeginTime = begintime, pEndDate = enddate, pEndTime = endtime };
        listInputData.Add(getDepartmentLeaveData);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetDepartmentLeaveData(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 請假人已申請離職不可申請超過(含)2個工作天
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public bool getIsHaveStopDate(string cocode,string empno,string date, string leavehours)
    {
        var IsHaveStopDate = false;
        var workhours = getWorkHours(date, empno);
        var leavedays = (int)Math.Round(Convert.ToDecimal(leavehours) / Convert.ToDecimal(workhours), 0, MidpointRounding.AwayFromZero);
        var sql = string.Format(@"USE TOPCO_EFORM
        SELECT TOP 1 FormInstID, CONVERT(NVARCHAR,StopDate,112) AS StopDate FROM FRM026
        WHERE (Status <> 'DELETED' AND  Status <> 'TEMPORARY') AND Action <> 'REJECT'
        AND (YEAR(QuitDate2)=YEAR(DATEADD(YY,-1,GETDATE())) OR YEAR(QuitDate2)=YEAR(GETDATE()) 
        OR YEAR(QuitDate3)=YEAR(DATEADD(YY,-1,GETDATE())) OR YEAR(QuitDate3)=YEAR(GETDATE()))
        AND Cocode=@cocode and ApplyEmpno=@empno
        UNION ALL
        SELECT TOP 1 FormInstID, CONVERT(NVARCHAR,SLeaveDate,112) AS StopDate FROM FRM042
        WHERE (Status <> 'DELETED' AND Status <> 'TEMPORARY') AND Action <> 'REJECT'
        AND (YEAR(SLeaveDate)=YEAR(DATEADD(YY,-1,GETDATE())) OR YEAR(SLeaveDate)=YEAR(GETDATE()) 
        OR YEAR(ELeaveDate)=YEAR(DATEADD(YY,-1,GETDATE())) OR YEAR(ELeaveDate)=YEAR(GETDATE()))
        AND Cocode=@cocode and LeaveEmpno=@empno
        ORDER BY StopDate DESC");
        var sqlParams = new { cocode = cocode, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            //已申請離職不可申請超過(含)2個工作天
            if (result != null && leavedays >= 2)
                IsHaveStopDate = true;
        }
        return IsHaveStopDate;            
    }
    /// <summary>
    /// 判斷是否幕僚
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns> 
    public string getDepartment(string departmentcode)
    {
        var respContent = string.Empty;
        var listInputData = new List<GetDepartment>();
        var getDepartment = new GetDepartment { pDepartmentCode = departmentcode, pStrWhere = "" };
        listInputData.Add(getDepartment);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.GetDepartment(listInputData, out respContent);
        return respContent;
    }
    public string IsCUSTOMIZED(string cocode,string empno)
    {
        var IsCUSTOMIZED = "N";
        var sql = string.Format(@"select CustomizedApprovalPath from APP_BPAPPROVAL_CUSTOMIZED where CoCode=@cocode and eformid='004' and UserId=@empno");
        var sqlParams = new { cocode = cocode, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result != null)
                IsCUSTOMIZED = "Y";
        }
        return IsCUSTOMIZED;
    }
    /// <summary>
    /// 撈取最小時數
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns> 
    public IEnumerable<FRM004_R1> GetFRM004_R1(string cocode,string deptno,string leavetype)
    {
        var sql = string.Format(@"select MinLeaveHours from FRM004_R1 where cocode=@cocode and deptno=@deptno and AttendanceCode=@leavetype and status=1");
        var sqlParams = new { cocode = cocode, deptno = deptno, leavetype = leavetype };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<FRM004_R1>(sql, sqlParams);
            if (result.Count().Equals(0))
            {
                sql = string.Format(@"select MinLeaveHours from FRM004_R1 where cocode=@cocode and deptno='*' and AttendanceCode=@leavetype and status=1");
                result = ee.Query<FRM004_R1>(sql, sqlParams);
                if (result.Count().Equals(0))
                {
                    sql = string.Format(@"select MinLeaveHours from FRM004_R1 where cocode='*' and deptno='*' and AttendanceCode=@leavetype and status=1");
                    result = ee.Query<FRM004_R1>(sql, sqlParams);
                }
            }
            return result;
        }
    }
    /// <summary>
    /// 送件檢查資料合理性+請假單寫入資料庫
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string SaveLeaveData_forBPM004(string action,string forminstid,Form004Data formData)
    {
        var respContent = string.Empty;
        var listInputData = new List<SaveLeaveData>();
        var saveleavedata = new SaveLeaveData { pAction = action, pXmlLeaveData = GetXmlLeaveData(formData,forminstid)};
        listInputData.Add(saveleavedata);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.SaveLeaveData_forBPM004(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 歸檔確認/審核請假資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string SetLeaveApproveResult(Form004Data formData,int status,string loginuserid)
    {
        var respContent = string.Empty;
        var listInputData = new List<SetLeaveApproveResult>();
        var saveleaveapprovedata = new SetLeaveApproveResult { pXml = GetXmlApproveLeaveData(formData), pApproveEmployeeCode = loginuserid, pApproveStatus = status };
        listInputData.Add(saveleaveapprovedata);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.SetLeaveApproveResult(listInputData, out respContent);
        return respContent;
    }
    /// <summary>
    /// 歸檔執行點名
    /// </summary>
    /// <param name="empguid"></param>
    /// <param name="begndate"></param>
    /// <param name="enddate"></param>
    /// <returns></returns> 
    public string DoRollCall(string empguid,string begndate,string enddate)
    {
        var respContent = string.Empty;
        var listInputData = new List<DoRollCall>();
        var dorollcalldata = new DoRollCall { pEmployeeId = empguid, pBeginDate = Convert.ToDateTime(begndate), pEndDate = Convert.ToDateTime(enddate) };
        listInputData.Add(dorollcalldata);
        var hRMWebService = new HRMWebService();
        var result = hRMWebService.DoRollCall(listInputData, out respContent);
        return respContent;
    }
    public string GetXmlLeaveData(Form004Data formData,string forminstid)
    {
        var result = new StringBuilder();
        result.Append(@"<?xml version=""1.0"" encoding=""utf-8""?>
<DataSet>
<xs:schema id=""NewDataSet"" xmlns="""" xmlns:xs=""http://www.w3.org/2001/XMLSchema"" xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"">
<xs:element name=""NewDataSet"" msdata:IsDataSet=""true"" msdata:UseCurrentLocale=""true"">
<xs:complexType>
<xs:choice minOccurs=""0"" maxOccurs=""unbounded"">
<xs:element name=""Table1"" msdata:CaseSensitive=""False"" msdata:Locale=""zh-TW"">
<xs:complexType>
<xs:sequence>
<xs:element name=""odmes007d01001"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""odmes007d01002"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""odmes007d01003"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""leave_type_id"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""leave_type_code"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""leave_type_name"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""begin_date"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""begin_time"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""end_date"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""end_time"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""hours"" type=""xs:decimal"" minOccurs=""0"" />
<xs:element name=""TargetFormId"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""BeginDateTime"" type=""xs:dateTime"" minOccurs=""0"" />
<xs:element name=""EndDateTime"" type=""xs:dateTime"" minOccurs=""0"" />
<xs:element name=""hrm_employee_id"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""hrm_agent_id"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""remarks"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""forminstid"" type=""xs:string"" minOccurs=""0"" />
<xs:element name=""docseq"" type=""xs:string"" minOccurs=""0"" />
</xs:sequence>
</xs:complexType>
</xs:element>
</xs:choice>
</xs:complexType>
</xs:element>
</xs:schema>
<diffgr:diffgram xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"" xmlns:diffgr=""urn:schemas-microsoft-com:xml-diffgram-v1"">
<NewDataSet>"
        );

        var index = GetCodeIndex(forminstid);
        foreach (var item in formData.FRM004_D1)
        {
            result.AppendFormat(@"
<Table1 diffgr:id=""Table1{0}"" msdata:rowOrder=""{0}"" diffgr:hasChanges=""inserted"">
<odmes007d01001>{1}</odmes007d01001>
<odmes007d01002>{2}</odmes007d01002>
<odmes007d01003>{3}</odmes007d01003>
<leave_type_id>{4}</leave_type_id>
<leave_type_code>{5}</leave_type_code>
<leave_type_name>{6}</leave_type_name>
<begin_date>{7}</begin_date>
<begin_time>{8}</begin_time>
<end_date>{9}</end_date>
<end_time>{10}</end_time>
<hours>{11}</hours>
<TargetFormId />
<BeginDateTime>{12}</BeginDateTime>
<EndDateTime>{13}</EndDateTime>
<hrm_employee_id>{14}</hrm_employee_id>
<hrm_agent_id>{15}</hrm_agent_id>
<remarks>{16}</remarks>
<forminstid>{17}</forminstid>
<docseq>{18}</docseq>
</Table1>",

            index,
            "BPM004",
            forminstid,
            index.ToString("D4"),
            item.leave_type_Id,
            item.leave_type_code,
            item.leave_type_name,
            item.begin_date.Replace("/",""),
            item.begin_time.Replace(":", ""),
            item.end_date.Replace("/", ""),
            item.end_time.Replace(":", ""),
            item.hours,
            formatdatetime(item.begin_date+" "+item.begin_time),
            formatdatetime(item.end_date+" "+item.end_time),
            formData.FRM004.Hrm_employee_id,
            formData.FRM004.Hrm_agent_id,
            formData.FRM004.Remarks,
            forminstid,
            index
            );
            index++;
        }
        result.Append(@"</NewDataSet>
</diffgr:diffgram>
</DataSet>");
        return result.ToString();
    }
    public string GetXmlApproveLeaveData(Form004Data formData)
    {
        var result = new StringBuilder();
        result.Append(@"<?xml version=""1.0"" encoding=""utf-8""?> 
<DataSet>
  <xs:schema id=""NewDataSet"" xmlns="""" xmlns:xs=""http://www.w3.org/2001/XMLSchema"" 
             xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"">
    <xs:element name=""NewDataSet"" msdata:IsDataSet=""true"" msdata:UseCurrentLocale=""true"">
      <xs:complexType>
        <xs:choice minOccurs=""0"" maxOccurs=""unbounded"">
          <xs:element name=""Table1"">
            <xs:complexType>
              <xs:sequence>
                <xs:element name=""FormId"" type=""xs:string"" minOccurs=""0"" />
                <xs:element name=""SheetNo"" type=""xs:string"" minOccurs=""0"" />
                <xs:element name=""SerialNo"" type=""xs:string"" minOccurs=""0"" />
                <xs:element name=""LeaveTypeId"" type=""xs:string"" minOccurs=""0"" />
                <xs:element name=""TargetFormId"" type=""xs:string"" minOccurs=""0"" />
              </xs:sequence>
            </xs:complexType>
          </xs:element>
        </xs:choice>
      </xs:complexType>
    </xs:element>
  </xs:schema>

  <diffgr:diffgram xmlns:msdata=""urn:schemas-microsoft-com:xml-msdata"" 
                   xmlns:diffgr=""urn:schemas-microsoft-com:xml-diffgram-v1"">
    <NewDataSet>");

        var index = GetCodeIndex(formData.FRM004.FormInstID);
        foreach (var item in formData.FRM004_D1)
        {
            result.AppendFormat(@"
<Table1 diffgr:id=""Table1{0}"" msdata:rowOrder=""{0}"" diffgr:hasChanges=""inserted"">
<FormId>{1}</FormId>
        <SheetNo>{2}</SheetNo>
        <SerialNo>{3}</SerialNo>
        <LeaveTypeId>{4}</LeaveTypeId>
        <TargetFormId>{5}</TargetFormId>
</Table1>",

            index,
            "BPM004",
            formData.APP_EFORM_COMMON.FormInstID,
            index.ToString("D4"),
            item.leave_type_Id,
            GetLeaveId(item.leave_type_Id,formData.FRM004.Hrm_employee_id,item.begin_date,item.begin_time,item.end_date,item.end_time)
            );
            index++;
        }
        result.Append(@"</NewDataSet>
</diffgr:diffgram>
</DataSet>");
        return result.ToString();
    }
    private string formatdatetime(string datetimestr)
    {
        var localTime = DateTime.Parse(datetimestr);

        // 取得台灣時區資訊
        TimeZoneInfo taiwanTimeZone = TimeZoneInfo.FindSystemTimeZoneById("Taipei Standard Time");
        DateTimeOffset dto = new DateTimeOffset(localTime, taiwanTimeZone.GetUtcOffset(localTime));

        var isoString = dto.ToString("yyyy-MM-ddTHH:mm:sszzz");
        return isoString;
    }
    /// <summary>
    /// 防災假提醒
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="serino"></param>
    /// <returns></returns> 
    public string GetCreateAlert(string cocode,string serino)
    {
        var sql = string.Format(@"select createalert from odmes215 where odmes215001=@serino and cocode=@cocode");
        var sqlParams = new { cocode = cocode, serino = serino };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                var result = ee.ExecuteScalar(sql, sqlParams);
                return result != null ? result.ToString() : string.Empty;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
                return string.Empty;
            }
        }
    }
    /// <summary>
    /// 喪假簽核提醒
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <param name="companycode"></param>
    /// <returns></returns> 
    public string GetFirstSignerBer(Form004Data formData, UserInfoModel loginUser, string companycode)
    {
        var isalert = "N";
        foreach (var item in formData.FRM004_D1)
        {
            if (GetFirstSigner(formData.APP_EFORM_COMMON.Cocode, loginUser.UserID, formData.FRM004.DestinationUserC) && new List<string> { companycode + "103", companycode + "104", companycode + "105" }.Any(x => item.leave_type_code == x))
                isalert = "Y";
        }
        return isalert;
    }
    /// <summary>
    /// 病假簽核提醒
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <param name="companycode"></param>
    /// <returns></returns> 
    public string GetFirstSignerSick(Form004Data formData, UserInfoModel loginUser, string companycode)
    {
        var isalert = "N";
        var workhours = getWorkHours(formData.FRM004.Leave_begin_date, formData.FRM004.Empno);
        foreach (var item in formData.FRM004_D1)
        {
            var leavedays = (int)Math.Round(Convert.ToDecimal(item.hours) / Convert.ToDecimal(workhours), 0, MidpointRounding.AwayFromZero);
            if (GetFirstSigner(formData.APP_EFORM_COMMON.Cocode, loginUser.UserID, formData.FRM004.DestinationUserC) && new List<string> { companycode + "002", companycode + "003" }.Any(x => item.leave_type_code == x) && leavedays > 3)
                isalert = "Y";
        }
        return isalert;
    }
    /// <summary>
    /// 取得目前簽核者非集團董事長且第一位階層主管
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="destinationUserC"></param>
    /// <returns></returns> 
    private bool GetFirstSigner(string cocode,string empno,string destinationUserC)
    {
        var issigner = false;
        var groupChairman = _procSrv.GetBPRoleUser(cocode, "GroupChairman"); //集董
        List<string> stationCSigners = destinationUserC.Split(';').ToList();
        var firstsigner = stationCSigners[0];
        if (!empno.Equals(groupChairman) && empno.Equals(firstsigner))
            issigner = true;
        return issigner;
    }
    /// <summary>
    /// 階層主管關卡的最後1位主管簽核同意 且「電子代理流程」勾選"需要"，才寫入代理資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyempno"></param>
    /// <param name="loginuser"></param>
    /// <param name="destinationUserC"></param>
    /// <param name="setagent"></param>
    /// <param name="efagent"></param>
    /// <param name="weberpagent"></param>
    /// <param name="forminstid"></param>
    /// <param name="agentempno"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    public string InsertAgentData(string cocode,string applyempno,string loginuser,string destinationUserC, string setagent,string efagent,string weberpagent,string forminstid,string agentempno,string begindate,string begintime,string enddate,string endtime)
    {
        var agentlist = new List<string>();
        List<string> stationCSigners = destinationUserC.Split(';').ToList();
        var endsigner = stationCSigners[stationCSigners.Count - 1];
        var sql = string.Format(@"INSERT INTO APP_DELEGATION (CoCode, EmpNo, SysID, SetFrom, DelegateEmpNo, DelegateStartDate, DelegateEndDate, Status, XDatetime)
        VALUES (@CoCode, @EmpNo, @SysID, @SetFrom, @DelegateEmpNo, @DelegateStartDate, @DelegateEndDate, @Status, GETDATE())");
        if (loginuser.Equals(endsigner) && setagent.Equals("Y"))
        {
            if (efagent.Equals("Y"))
                agentlist.Add("eForm");
            if (weberpagent.Equals("Y"))
                agentlist.Add("WebERP");
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
            {
                try
                {
                    ee.BeginTransaction();
                    foreach (var item in agentlist)
                    {
                        ee.Execute(sql, new
                        {
                            CoCode = cocode,
                            EmpNo = applyempno,
                            SysID = item,
                            SetFrom = forminstid,
                            DelegateEmpNo = agentempno,
                            DelegateStartDate = begindate.Replace("/", "-") + " " + begintime,
                            DelegateEndDate = enddate.Replace("/", "-") + " " + endtime,
                            Status = "0"
                        });
                    }
                    ee.Commit();
                }
                catch (Exception ex)
                {
                    _logSrv.Log(LogLevel.Information, ex);
                }
            }
            if(efagent.Equals("Y"))
                InsertAgentDataEF(applyempno, agentempno, forminstid, begindate, begintime, enddate, endtime);
        }
        
        return "Y";
    }
    /// <summary>
    /// 階層主管關卡的最後1位主管簽核同意請假期間需代理的表單區有資料, 則再寫1組至代理資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyempno"></param>
    /// <param name="loginuser"></param>
    /// <param name="destinationUserC"></param>
    /// <param name="agentempno"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    public string InsertAgentDataNewAgent(string cocode, string applyempno, string loginuser, string destinationUserC,string agentempno, string begindate, string begintime, string enddate, string endtime, string efagent,string agenttransfer)
    {
        List<string> stationASigners = destinationUserC.Split(';').ToList();
        var endsigner = stationASigners[stationASigners.Count - 1];
        var sql = string.Format(@"insert into APP_DELEGATION(CoCode, EmpNo, SysID, SetFrom, DelegateEmpNo, DelegateStartDate, DelegateEndDate, Status, XDatetime)
        select CoCode, EmpNo, SysID, SetFrom, @NewAgent as DelegateEmpNo, DelegateStartDate, DelegateEndDate, Status, getdate() XDatetime from APP_DELEGATION 
        where DelegateEmpNo=@DelegateEmpNo and DelegateStartDate<=@DelegateEndDate and DelegateEndDate>=@DelegateStartDate and status=0");
        if (loginuser.Equals(endsigner) && agenttransfer.Equals("Y"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
            {
                try
                {
                    ee.BeginTransaction();
                    ee.Execute(sql, new
                    {
                        NewAgent = agentempno,
                        DelegateEmpNo = applyempno,
                        DelegateStartDate = begindate.Replace("/", "-") + " " + begintime,
                        DelegateEndDate = enddate.Replace("/", "-") + " " + endtime
                    });
                    ee.Commit();
                }
                catch (Exception ex)
                {
                    _logSrv.Log(LogLevel.Information, ex);
                }
            }
            UpdateAgentDataNewAgentEF(applyempno, agentempno, begindate, begintime, enddate, endtime);
        }

        return "Y";
    }
    /// <summary>
    /// 階層主管關卡的最後1位主管簽核同意 且「電子代理流程」勾選"需要"，才寫入代理資料，EF
    /// </summary>
    /// <param name="applyempno"></param>
    /// <param name="agentempno"></param>
    /// <param name="forminstid"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    private bool InsertAgentDataEF(string applyempno, string agentempno, string forminstid, string begindate, string begintime, string enddate, string endtime)
    {
        var rescasql = string.Format(@"select * from resca where resca086=2  and (resca089>@date or resca089 is null or resca089 ='')");
        var rescasqlParams = new { date = begindate.Replace("/","") };
        var insertrescksql = string.Format(@"insert into resck(resck001,resck002,resck003,resck004,resck005,resck006,resck007,resck008,resck009,resck010,COMPANY,CREATOR,USR_GROUP,CREATE_DATE,MODI_DATE,FLAG,resck069)
        values (@resck001,@resck002,@resck003,@resck004,@resck005,@resck006,'',@resck008,@resck009,'1','EFNETDB',@CREATOR,'0000',CONVERT(varchar, GETDATE(), 112),CONVERT(varchar, GETDATE(), 112),1,'1')");
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                var resca = ee.ExecuteDataTable(rescasql, rescasqlParams);
                foreach (DataRow row in resca.Rows)
                {
                    ee.BeginTransaction();
                    ee.Execute(insertrescksql, new
                    {
                        resck001 = applyempno,
                        resck002 = row["resca001"].ToString(),
                        resck003 = GetresckNo(applyempno, row["resca001"].ToString()),
                        resck004 = begindate.Replace("/", "") + begintime.Replace(":", "")+"00",
                        resck005 = enddate.Replace("/", "") + endtime.Replace(":", "")+"00",
                        resck006 = agentempno,
                        resck008 = "請假(" + forminstid + ")",
                        resck009 = forminstid,
                        CREATOR = applyempno
                    });
                    ee.Commit();
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
        }
            return true;
    }
    /// <summary>
    /// 階層主管關卡的最後1位主管簽核同意請假期間需代理的表單區有資料, 則再寫1組至代理資料，EF
    /// </summary>
    /// <param name="agentempno"></param>
    /// <param name="begindate"></param>
    /// <param name="begintime"></param>
    /// <param name="enddate"></param>
    /// <param name="endtime"></param>
    /// <returns></returns> 
    private bool UpdateAgentDataNewAgentEF(string applyempno,string agentempno, string begindate, string begintime, string enddate, string endtime)
    {
        var sql = string.Format(@"update resck set resck006=@newagentempno where resck006=@oldagentempno and resck004<=@resck004 and resck005>=@resck005");
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            try
            {
                ee.BeginTransaction();
                ee.Execute(sql, new
                {
                    oldagentempno = applyempno,
                    newagentempno = agentempno,
                    resck005 = begindate.Replace("/", "") + begintime.Replace(":", "") + "00",
                    resck004 = enddate.Replace("/", "") + endtime.Replace(":", "") + "00"
                });
                ee.Commit();
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
        }
        return true;
    }
    private string GetresckNo(string empno,string efid)
    {
        var sql = string.Format(@"SELECT ISNULL(MAX(CAST(resck003 AS INT)), 0) + 1 AS NextSerial
                  FROM resck
                  WHERE resck001 = @empno AND resck002 = @efid");
        var sqlParams = new { empno = empno, efid = efid };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            var resckNo = Convert.ToInt32(result).ToString("D4");
            return resckNo;
        }
    }
    private string GetLeaveId(string type,string empguid,string begindate,string begintime,string enddate,string endtime)
    {
        var sql = "";
        var sqlParams = new { EmployeeId = empguid, BeginDate = begindate, BeginTime = begintime, EndDate = enddate, EndTime = endtime };
        if (type.Equals("406"))
            sql = string.Format(@"select top 1 AttendanceOverTimeRestId as LeaveId from AttendanceOTRest where EmployeeId=@EmployeeId and BeginDate=@BeginDate and BeginTime=@BeginTime and EndDate=@EndDate and EndTime=@EndTime order by CreateDate desc");
        else if (type.Equals("408"))
            sql = string.Format(@"select top 1 TWALRegId as LeaveId from TWALReg where EmployeeId=@EmployeeId and BeginDate=@BeginDate and BeginTime=@BeginTime and EndDate=@EndDate and EndTime=@EndTime order by CreateDate desc");
        else
            sql = string.Format(@"select top 1 AttendanceLeaveId as LeaveId from AttendanceLeave where EmployeeId=@EmployeeId and BeginDate=@BeginDate and BeginTime=@BeginTime and EndDate=@EndDate and EndTime=@EndTime order by CreateDate desc");
        using (var ee = _dbSrv.CreateExecutionEngine("HRMDBConnString"))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
    public int GetCodeIndex(string forminstid)
    {
        var sql = string.Format(@"SELECT ISNULL((
        SELECT TOP 1 CAST(RIGHT(Code, 4) AS INT) + 1
        FROM AttendanceOTRest
        WHERE Code LIKE @code
        ORDER BY CAST(RIGHT(Code, 4) AS INT) DESC
        ), 1) AS CodeIndex;");
        var sqlParams = new { code = forminstid + "-%" };
        using (var ee = _dbSrv.CreateExecutionEngine("HRMDBConnString"))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            return Convert.ToInt32(result);
        }
    }
}

public class EFLeaveData
{
    public string LeaveTypeCode { get; set; }
    public string LeaveTypeName { get; set; }
    public string NeedVoucher { get; set; }
    public string NeedVoucherMinHours { get; set; }
}