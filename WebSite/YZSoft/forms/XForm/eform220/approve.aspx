<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM220";
        var d1Table = "FRM220_D1";
        var srv = new FRM220Service(_dbSrv);
        var formData = GetFormData<Form220Data>();
        uceFormHeader.FormName = PageLangs.Get("eform220_formname", "銷假單");

        hidApplyEmpno.Value = formData.APP_EFORM_COMMON.ApplyEmpNo;
        hidEmpno.Value = formData.FRM220.EmpCode;

        var formType = string.Empty;
        //補登類別        
        switch (formData.FRM220.FormName)
        {
            case "請假單":
                formType = "004";
                break;
            case "加班單(多人多時段)":
                formType = "009";
                break;
            case "出勤補登單":
                formType = "008";
                break;
            default:
                break;
        }
        hidFormType.Value = formType;

        hidEmpCode.XDataBind = hidEmpCode.GetBPMBindingString(masterTable, colName: "EmpCode");
        lblEmployee.XDataBind = lblEmployee.GetBPMBindingString(masterTable, colName: "EmpName");
        lblFormType.XDataBind = lblFormType.GetBPMBindingString(masterTable, colName: "FormName");
        lblEssNo.XDataBind = lblEssNo.GetBPMBindingString(masterTable, colName: "EssNo");
        lblStartDate.XDataBind = lblStartDate.GetBPMBindingString(masterTable, colName: "leave_begin_date");
        lblEndDate.XDataBind = lblEndDate.GetBPMBindingString(masterTable, colName: "leave_end_date");
        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable, colName: "Remark");

        if (formType == "008")
        {
            tableD1.Visible = false;
            divTo.Visible = false;

            tableD2.SetGridAttr(d1Table);
            lblEmpNo_Reg.XDataBind = lblEmpNo.GetBPMBindingString(d1Table, colName: "EmpCode");
            lblEmpName_Reg.XDataBind = lblEmpName.GetBPMBindingString(d1Table, colName: "EmpName");
            lblRegReason.XDataBind = lblRegReason.GetBPMBindingString(d1Table, colName: "at_type_name");
            lblRegType.XDataBind = lblRegType.GetBPMBindingString(d1Table, colName: "class_code");
            lblRegDate.XDataBind = lblRegDate.GetBPMBindingString(d1Table, colName: "leave_date");
            lblRegTime.XDataBind = lblRegTime.GetBPMBindingString(d1Table, colName: "begin_time");
            lblEmployeeid_Reg.XDataBind = lblEmployeeid_Reg.GetBPMBindingString(d1Table, colName: "Employeeid");
            lblHrm_at_type_id_reg.XDataBind = lblHrm_at_type_id_reg.GetBPMBindingString(d1Table, colName: "hrm_at_type_id");
            lblHrm_source_form_id_reg.XDataBind = lblHrm_source_form_id_reg.GetBPMBindingString(d1Table, colName: "hrm_source_form_id");
            lblHrm_source_form_detail_id_reg.XDataBind = lblHrm_source_form_detail_id_reg.GetBPMBindingString(d1Table, colName: "hrm_source_form_detail_id");
        }
        else
        {
            tableD2.Visible = false;

            tableD1.SetGridAttr(d1Table);
            lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table, colName: "EmpCode");
            lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table, colName: "EmpName");
            lblLeaveType.XDataBind = lblLeaveType.GetBPMBindingString(d1Table, colName: "at_type_name");
            lblLeaveDate.XDataBind = lblLeaveDate.GetBPMBindingString(d1Table, colName: "leave_date");
            lblBeginTime.XDataBind = lblBeginTime.GetBPMBindingString(d1Table, colName: "begin_time");
            lblEndTime.XDataBind = lblEndTime.GetBPMBindingString(d1Table, colName: "end_time");
            lblHours.XDataBind = lblHours.GetBPMBindingString(d1Table, colName: "hours");
            lblUnit.XDataBind = lblUnit.GetBPMBindingString(d1Table, colName: "leave_unit");
            lblEmployeeid.XDataBind = lblEmployeeid.GetBPMBindingString(d1Table, colName: "Employeeid");
            lblHrm_at_type_id.XDataBind = lblHrm_at_type_id.GetBPMBindingString(d1Table, colName: "hrm_at_type_id");
            lblHrm_source_form_id.XDataBind = lblHrm_source_form_id.GetBPMBindingString(d1Table, colName: "hrm_source_form_id");
            lblHrm_source_form_detail_id.XDataBind = lblHrm_source_form_detail_id.GetBPMBindingString(d1Table, colName: "hrm_source_form_detail_id");
        }

        PageInit(srv);
    }
    protected void PageInit(FRM220Service srv)
    {
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform220_formname", "銷假單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform220.js?20250509003"></script>
    <style>
        .Title1 {
            background-color: #f0ffff;
        }

        .Title2 {
            background-color: #DAF0F2;
            text-align: left !important;
        }

        .tr-box {
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <setion class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform220_employee", "銷假員工")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidEmpCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblEmployee" runat="server"></aspxform:XLabel>
                            <div id="divIsAgent">
                                <p class="TableText font-red" style="margin-top: 0.5rem">【<%=PageLangs.Get("eform220_Agent_Title", "代填")%>】</p>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform220_essno", "原假勤單號")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFormType" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblEssNo" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform220_leave_period", "原假勤期間")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblStartDate" runat="server"></aspxform:XLabel>
                            <div id="divTo" runat="server" class="symbol" style="margin: 0 1rem;"><%=PageLangs.Get("eform220_To", "至")%></div>
                            <aspxform:XLabel ID="lblEndDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform220_leave_remark", "銷假事由")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRemark" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <br />
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_empno_title", "工號") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_empname_title", "姓名") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_formtype_title", "銷假假別") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_leavedate_title", "銷假日期") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_begintime_title", "開始時間") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_endtime_title", "結束時間") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_leave_hours", "銷假時數") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_unit", "單位") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEmpNo" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEmpName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblLeaveType" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblLeaveDate" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblBeginTime" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEndTime" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblHours" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblUnit" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky d-none">
                                    <aspxform:XLabel ID="lblEmployeeid" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_at_type_id" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_source_form_id" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_source_form_detail_id" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <table class="table table-bordered" id="tableD2" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_empno_title", "工號") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_empname_title", "姓名") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_regreason_title", "補登原因") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_regtype_title", "補登類別") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_regdate_title", "補登日期") %></th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px"><%= PageLangs.Get("eform220_regtime_title", "補登時間") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEmpNo_Reg" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEmpName_Reg" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblRegReason" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblRegType" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblRegDate" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblRegTime" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky d-none">
                                    <aspxform:XLabel ID="lblEmployeeid_Reg" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_at_type_id_reg" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_source_form_id_reg" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblHrm_source_form_detail_id_reg" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <br />
                    <div>
                        <p class="ListText font-red"><%=PageLangs.Get("eform220_rule_1", "說明:")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform220_rule_2", "1. 只可選擇「已審核且未關帳」之請假單、加班單、補登單進行撤銷。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform220_rule_3", "2. 撤銷單將依原始表單簽核者重新簽核。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform220_rule_4", "3. 撤銷後如需重新申請加班, 仍依公司規定受發單期限限制, 超過則無法申請。")%></p>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </setion>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidFormType" runat="server">
                <input type="hidden" id="hidApplyEmpno" runat="server">
                <input type="hidden" id="hidEmpno" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            TOPCO.FnBeforeSubmit = function (data) {
                return approveDoTransaction(data);
            }
            TOPCO.FnAfterRecedeApply = function (data) {
                return recedeApplyHandle();
            };

            TOPCO.FnsReady.push(function () {
                $('#divIsAgent').hide();

                var applyempno = $("#hidApplyEmpno").val();
                var empno = $('#hidEmpno').val();
                if (applyempno != empno) {
                    $('#divIsAgent').show();
                }

                ConvertGridClassCode();
            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform220_formname", "銷假單") %>',
                RegClass_1: '<%= PageLangs.Get("eform008_Worktimes", "上班") %>',
                RegClass_2: '<%= PageLangs.Get("eform008_Worktimee", "下班") %>',
                RegClass_3: '<%= PageLangs.Get("eform008_Resttimes", "休息開始") %>',
                RegClass_4: '<%= PageLangs.Get("eform008_Resttimee", "休息結束") %>'
            };
            validateMsg = {
                empnoEmpty: '<%= PageLangs.Get("eform220_leave_emp_require", "銷假員工為必填！") %>',
                forminstidEmpty: '<%= PageLangs.Get("eform220_leave_essno_require", "原假勤單號為必填！") %>',
                enddateEmpty: '<%= PageLangs.Get("eform220_leave_period_require", "原假勤期間為必填！") %>',
                remarkEmpty: '<%= PageLangs.Get("eform220_leave_remark_require", "銷假事由為必填！") %>',
                noFormFlow: '<%= PageLangs.Get("eform220_no_form_flow", "查無原表單簽核歷程, 不可送審!") %>',
                overtimeWarning: '<%= PageLangs.Get("eform220_overtime_waring", "取消加班若重新申請, 仍需依公司規定發單期限內送審, 否則無法送出!") %>',
                attendanceClosed: '<%= PageLangs.Get("eform220_attendance_closed", "考勤期間已關帳, 不可送審或歸檔!") %>',
                callHRMFailed: '<%= PageLangs.Get("eform220_call_hrm_fail", "呼叫HRM WebService時發生錯誤, 不可送審或歸檔!") %>',
            };
        </script>
    </form>
</body>
</html>
