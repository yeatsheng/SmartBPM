using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Xml.Serialization;

namespace HRMWebServiceModel
{
    public class HRMWebServiceOutput
    {
        public virtual List<object> String { get; set; }
    }
    public class CheckATMonthClosedInput
    {
        public string pEmployeeCode { get; set; }
        public DateTime pBeginDate { get; set; }
        public DateTime pEndDate { get; set; }
    }
    public class GetAttendanceReasonCountInput
    {
        public string pReasonCode { get; set; }
        public string pEmpCode { get; set; }
        public string pRegStartYear { get; set; }
        public string pRegStartMonth { get; set; }
    }
    public class GetAttendanceReasonDataInput
    {
        public string pEmpCode { get; set; }
        public string pRegStartDateTime { get; set; }
        public string pClassCode { get; set; }
    }
    public class GetAttendanceReasonDataOutput
    {
        public IEnumerable<GetAttendanceReasonDataData> Result { get; set; }
    }
    public class GetAttendanceReasonDataOutput2
    {
        public GetAttendanceReasonDataData Result { get; set; }
    }
    public class GetAttendanceReasonDataData
    {
        public string Code { get; set; }
        public string CnName { get; set; }
        public string Date { get; set; }
        public string ClassCode { get; set; }
        public string ReasonCode { get; set; }
        public string Name { get; set; }
        public string Remark { get; set; }
    }
    public class GetAttendanceReasonsInput
    {
        public string pCocode { get; set; }
    }
    public class GetAttendanceReasonsOutput
    {
        public IEnumerable<GetAttendanceReasonsData> Result { get; set; }
    }
    public class GetAttendanceReasonsData
    {
        public string Code { get; set; }
        public string regreason { get { return Code; } }
        public string Name { get; set; }
        public string regreasonname { get { return Name; } }
    }
    public class GetAttesterListInput
    {
        public string pCocode { get; set; }
        public string pHighLeader { get; set; }
    }
    public class GetAttesterListOutput
    {
        public IEnumerable<GetAttesterListData> Result { get; set; }
    }
    public class GetAttesterListOutput2
    {
        public GetAttesterListData Result { get; set; }
    }
    public class GetAttesterListData
    {
        public string name { get; set; }
        public string code { get; set; }
        public string cnname { get; set; }
    }
    public class GetAvailableBusinessDateInput
    {
        public string pEmployeeCode { get; set; }
        public string pBusinessDays { get; set; }
        public string pDate { get; set; }
    }
    public class GetCoWorkListInput
    {
        public string pEmpno { get; set; }
    }
    public class GetCoWorkListOutput
    {
        public IEnumerable<GetCoWorkListData> Result { get; set; }
    }
    public class GetCoWorkListData
    {
        public string code { get; set; }
        public string empno { get { return code; } }
        public string cnname { get; set; }
        public string empname { get { return cnname; } }
    }
    public class GetEmployeeOvertimeTypeInput
    {
        public string pEmployeeId { get; set; }
        public string pActualDate { get; set; }
    }
    public class GetEmployeeOvertimeTypeOutput
    {
        public GetEmployeeOvertimeTypeData Result { get; set; }
    }
    public class GetEmployeeOvertimeTypeData
    {
        public string OTTypeId { get; set; }
        public string OTTypeCode { get; set; }
        public string OTTypeName { get; set; }
        public string IsSalesRank { get; set; }
        public string AllownRestMinutes { get; set; }
    }
    public class GetEmployeeDataInput
    {
        public string pEmployeeCode { get; set; }
    }
    public class GetEmployeeDataOutput
    {
        public GetEmployeeDataData EmployeeData { get; set; }
    }
    public class GetEmployeeDataData
    {
        public string EmployeeId { get; set; }
        public string EmployeeCode { get; set; }
        public string EmployeeName { get; set; }
        public string AgentId { get; set; }
        public string AgentCode { get; set; }
        public string AgentName { get; set; }
        public string DepartmentCode { get; set; }
        public string DepartmentName { get; set; }
        public string CorporationId { get; set; }
        public string CorporationCode { get; set; }
        public string CorporationName { get; set; }
        public string EmploymentDate { get; set; }
        public string SeniorityBeginDate { get; set; }
        public string JobCode { get; set; }
        public string JobTitle { get; set; }
        public string CostTypeId { get; set; }
        public string CostTypeName { get; set; }
        public string adm_rank { get; set; }
        public string EmployeeStateId { get; set; }
        public string EmployeeStateTypeId { get; set; }
        public string Email { get; set; }
        public string VerificationCodeSendMode { get; set; }
        public string MobilePhone { get; set; }
        public string Grade { get; set; }
        public string Telephone { get; set; }
        public string IsSend { get; set; }
    }
    public class IsHolidayInput
    {
        public string pEmpCode { get; set; }
        public string pDate { get; set; }
    }
    public class AddAttendanceCardInput
    {
        public string pEmployeeId { get; set; }
        public DateTime pDateTime { get; set; }
        public string pCorporationCode { get; set; }
        public string pClassCode { get; set; }
        public string pDocNo { get; set; }
        public string pMachineCode { get; set; }
        public string pAttTypeId { get; set; }
        public string pStateId { get; set; }
    }
    public class UpdateAttendanceCardInput
    {
        public string pStateId { get; set; }
        public string pApproveResultId { get; set; }
        public string pDocNo { get; set; }
    }
    public class IsStaffInput
    {
        public string pEmpCode { get; set; }
    }
    public class HasAttendanceFullSalaryInput
    {
        public string pEmpCode { get; set; }
    }
    public class GetFormId_forBPM220Input
    {
        public string pFormName { get; set; }
        public string pEmpNo { get; set; }
    }
    public class GetFormId_forBPM220Data
    {
        public string EssNo { get; set; }
        public string FormName { get; set; }
        public string leave_begin_date { get; set; }
        public string leave_end_date { get; set; }
        public string Remark { get; set; }
    }
    public class GetDetailId_forBPM220Input
    {
        public string pFormName { get; set; }
        public string pDocNo { get; set; }
    }
    public class GetDetailId_forBPM220Data
    {
        public string EmpCode { get; set; }
        public string EmpNamec { get; set; }
        public string at_type_name { get; set; }
        public DateTime leave_date { get; set; }
        public string begin_time { get; set; }
        public string end_time { get; set; }
        public float Hours { get; set; }
        public string leave_unit { get; set; }
        public string hrm_at_type_id { get; set; }
        public string hrm_source_form_id { get; set; }
        public string hrm_source_form_detail_id { get; set; }
        public string EmployeeId { get; set; }
        public string ClassCode { get; set; }
    }
    public class SetRevokeResultInput
    {
        public string pFormId { get; set; }
        public string pSheetNo { get; set; }
        public string pXmlRevokeData { get; set; }
        public string pAction { get; set; }
        public string pApproveEmployeeCode { get; set; }
        public string pRevokeRemark { get; set; }
    }
    public class DoRollCallInput
    {
        public string pEmployeeId { get; set; }
        public DateTime pBeginDate { get; set; }
        public DateTime pEndDate { get; set; }
    }
}