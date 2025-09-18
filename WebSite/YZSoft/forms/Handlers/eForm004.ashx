<%@ WebHandler Language="C#" Class="eForm004" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using System.Data;

public class eForm004 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM004Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm004()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM004Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form004Data>();
        var result = new FRM004DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (GetBPstation())
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData.APP_EFORM_COMMON.Cocode);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData.APP_EFORM_COMMON.Cocode, formData.FRM004.Project_id, formData.FRM004.Smempno, formData.FRM004.Pmempno);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.FRM004.Empno, formData.FRM004.Adm_rank,formData.FRM004.Leave_begin_date, formData.FRM004.Leave_hours, formData.FRM004.IsManagementFee, formData.FRM004.IsOfficialLeave,formData.FRM004.Exceed_dept_limit,formData.FRM004.Late_applied_form,formData.FRM004_D1);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData.APP_EFORM_COSIGN);
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData.APP_EFORM_COMMON.Cocode);
                result.IsMailtoTChairman = _frmSrv.IsMailtoTChairman(formData.APP_EFORM_COMMON.Cocode, formData.FRM004.Empno,formData.FRM004.Leave_begin_date, formData.FRM004.Leave_hours);
                result.IsCustomizedApprovalPath = _frmSrv.IsCUSTOMIZED(formData.APP_EFORM_COMMON.Cocode, formData.FRM004.Empno);
                break;
            case "I":
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData.APP_EFORM_COMMON.Cocode);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData.APP_EFORM_COMMON.Cocode, formData.FRM004.Project_id, formData.FRM004.Smempno, formData.FRM004.Pmempno);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.FRM004.Empno, formData.FRM004.Adm_rank,formData.FRM004.Leave_begin_date, formData.FRM004.Leave_hours, formData.FRM004.IsManagementFee, formData.FRM004.IsOfficialLeave,formData.FRM004.Exceed_dept_limit,formData.FRM004.Late_applied_form,formData.FRM004_D1);
                break;
            case "C":
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "FINISH":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData.APP_EFORM_COSIGN);
                break;
        }

        return result;
    }
    public object getProject(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Empno = yz.GetString("EmpNo");
        var result = _frmSrv.GetProject(Empno);
        return result;
    }
    public object getLeaveType(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Empno = yz.GetString("EmpNo");
        var Cocode = yz.GetString("CoCode");
        var result = _frmSrv.getLeaveType(Empno, Cocode);
        return result;
    }
    public object getCalculateLeaveHours(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var LeaveTypeId = yz.GetString("LeaveTypeId");
        var BeginDate = yz.GetString("BeginDate");
        var BeginTime = yz.GetString("BeginTime");
        var EndDate = yz.GetString("EndDate");
        var EndTime = yz.GetString("EndTime");
        var Comp = yz.GetString("Comp");
        var result = _frmSrv.getCalculateLeaveHours(EmployeeId, LeaveTypeId, BeginDate, BeginTime, EndDate, EndTime, Comp);
        return result;
    }
    public object getEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Empno = yz.GetString("EmpNo");
        var result = _frmSrv.getEmployeeData(Empno);
        return result;
    }
    public object getEmployeeLeaveInfo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var result = _frmSrv.getEmployeeLeaveInfo(EmployeeId);
        return result;
    }
    public object getAttendanceOTAdjust(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmpNo = yz.GetString("EmpNo");
        var result = _frmSrv.getAttendanceOTAdjust(EmpNo);
        return result;
    }
    public object getRecentBusinessDay(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var result = _frmSrv.getRecentBusinessDay(EmployeeId);
        return result;
    }
    public object getEmployeeAttendanceRank(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var Date = yz.GetString("Date");
        var result = _frmSrv.getEmployeeAttendanceRank(EmployeeId, Date);
        return result;
    }
    public object getEmployeeAttendanceRankRest(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var Date = yz.GetString("Date");
        var result = _frmSrv.getEmployeeAttendanceRankRest(EmployeeId,Date);
        return result;
    }
    public object getSmemp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Projno = yz.GetString("ProjNo");
        var result = _frmSrv.GetSmemp(Projno);
        return result;
    }
    public object getPmemp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Projno = yz.GetString("ProjNo");
        var result = _frmSrv.GetPmemp(Projno);
        return result;
    }
    public void getAgentList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var AtcAgentResult = yz.GetFromPostData<AtcAgentResult>();
        var result = _frmSrv.getAllagentList(AtcAgentResult.EmpNo, LoginUser.CoCode, LoginUser.UserDeptNo);
        HttpContext.Current.Session[AtcAgentResult.cacheName] = result;
    }
    public object getAvailableBusinessDate(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmpNo = yz.GetString("EmpNo");
        var Date = yz.GetString("Date");
        var result = _frmSrv.getAvailableBusinessDate(LoginUser.CoCode, EmpNo, Date);
        return result;
    }
    public object checkContinuousLeaveDateTime(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var Date1 = yz.GetDateTime("Date1");
        var Date2 = yz.GetDateTime("Date2");
        var result = _frmSrv.checkContinuousLeaveDateTime(EmployeeId, Date1, Date2);
        return result;
    }
    public object getEFLeaveIsHaveData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var LeaveTypeCode = yz.GetString("LeaveTypeCode");
        var Hours = yz.GetString("Hours");
        var result = _frmSrv.getEFLeaveIsHaveData(LeaveTypeCode, Hours);
        return result;
    }
    public object checkEmployeeAttendanceLeave(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var BeginDate = yz.GetString("BeginDate");
        var BeginTime = yz.GetString("BeginTime");
        var EndDate = yz.GetString("EndDate");
        var EndTime = yz.GetString("EndTIme");
        var result = _frmSrv.checkEmployeeAttendanceLeave(EmployeeId, BeginDate, BeginTime, EndDate, EndTime);
        return result;
    }
    public object getIsAgent(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmpNo = yz.GetString("EmpNo");
        var BeginDate = yz.GetString("BeginDate");
        var BeginTime = yz.GetString("BeginTime");
        var EndDate = yz.GetString("EndDate");
        var EndTime = yz.GetString("EndTIme");
        var Begin = BeginDate + " " + BeginTime;
        var End = EndDate + " " + EndTime;
        var result = _frmSrv.getIsAgent(EmpNo, Begin, End);
        return result;
    }
    public object getDeptCount(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmpNo = yz.GetString("EmpNo");
        var result = _frmSrv.getDeptCount(EmpNo);
        return result;
    }
    public object getIsHaveStopDate(HttpContext context)
    {
        var result = false;
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form004Data>();
        if (formData != null)
            result = _frmSrv.getIsHaveStopDate(formData.APP_EFORM_COMMON.Cocode, formData.FRM004.Empno, formData.FRM004.Leave_begin_date, formData.FRM004.Leave_hours);
        return new { result };
    }
    public object getDepartmentLeaveData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmployeeId = yz.GetString("EmployeeId");
        var BeginDate = yz.GetString("BeginDate");
        var BeginTime = yz.GetString("BeginTime");
        var EndDate = yz.GetString("EndDate");
        var EndTime = yz.GetString("EndTIme");
        var result = _frmSrv.getDepartmentLeaveData(EmployeeId, BeginDate, BeginTime, EndDate, EndTime);
        return result;
    }
    public object getDepartment(HttpContext context)
    {
        var yz = new YZRequest(context);
        var DepartmentCode = yz.GetString("DepartmentCode");
        var result = _frmSrv.getDepartment(DepartmentCode);
        return result;
    }
    public object getFRM004R1(HttpContext context)
    {
        var yz = new YZRequest(context);
        var LeaveType = yz.GetString("LeaveType");
        var result = _frmSrv.GetFRM004_R1(LoginUser.CoCode, LoginUser.UserDeptNo, LeaveType);
        return result;
    }
    public object saveLeaveData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var action = yzReq.GetString("Action");
        var forminstid = yzReq.GetString("FormInstId");
        var formData = yzReq.GetFromPostData<Form004Data>();
        var result = _frmSrv.SaveLeaveData_forBPM004(action, forminstid, formData);
        return result;
    }
    public object getCreateAlert(HttpContext context)
    {
        var yz = new YZRequest(context);
        var CoCode = yz.GetString("CoCode");
        var Serino = yz.GetString("Serino");
        var result = _frmSrv.GetCreateAlert(CoCode, Serino);
        return new { result };
    }
    public object getFirstSignerBer(HttpContext context)
    {
        var yz = new YZRequest(context);
        var formData = GetFormData<Form004Data>();
        var CoCode = yz.GetString("CoCode");
        var result = _frmSrv.GetFirstSignerBer(formData, LoginUser, CoCode);
        return new { result };
    }
    public object getFirstSignerSick(HttpContext context)
    {
        var yz = new YZRequest(context);
        var formData = GetFormData<Form004Data>();
        var CoCode = yz.GetString("CoCode");
        var result = _frmSrv.GetFirstSignerSick(formData,LoginUser, CoCode);
        return new { result };
    }
    public object InsertAgentData(HttpContext context)
    {
        var formData = GetFormData<Form004Data>();
        var result = _frmSrv.InsertAgentData(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, LoginUser.UserID, formData.FRM004.DestinationUserC, formData.FRM004.Setagent, formData.FRM004.Set_eflow_agent, formData.FRM004.Set_weberp_agent, formData.FRM004.FormInstID, formData.FRM004.Agentid, formData.FRM004.Leave_begin_date, formData.FRM004.Leave_begin_time, formData.FRM004.Leave_end_date, formData.FRM004.Leave_end_time);
        return new { result };
    }
    public object InsertAgentDataNewAgent(HttpContext context)
    {
        var formData = GetFormData<Form004Data>();
        var result = _frmSrv.InsertAgentDataNewAgent(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, LoginUser.UserID, formData.FRM004.DestinationUserC, formData.FRM004.Agentid, formData.FRM004.Leave_begin_date, formData.FRM004.Leave_begin_time, formData.FRM004.Leave_end_date, formData.FRM004.Leave_end_time, formData.FRM004.Set_eflow_agent, formData.FRM004.Agent_transfer);
        return new { result };
    }
    public object SetLeaveApproveResult(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Status = yz.GetInt32("Status");
        var formData = GetFormData<Form004Data>();
        var result = _frmSrv.SetLeaveApproveResult(formData, Status, LoginUser.UserID);
        return new { result };
    }
    public object DoRollCall(HttpContext context)
    {
        var formData = GetFormData<Form004Data>();
        var result = _frmSrv.DoRollCall(formData.FRM004.Hrm_employee_id, formData.FRM004.Leave_begin_date, formData.FRM004.Leave_end_date);
        return new { result };
    }
}