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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM220";
        var d1Table = "FRM220_D1";

        var srv = new FRM220Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform220_formname", "銷假單");
        cocode = LoginUser.CoCode;

        if (!new List<string> { "J07", "J10", "J17" }.Contains(cocode))
        {
            atcEmpNo.Enabled = false;
        }

        hidCocode.Value = LoginUser.CoCode;
        hidCoName.Value = LoginUser.CoAbbv;
        hidApplyEmpno.Value = LoginUser.UserID;
        hidEmpno.Value = LoginUser.UserID;
        hidEmpName.Value = LoginUser.UserName;

        atcEmpNo.XDataBindValue = atcEmpNo.GetBPMBindingString(masterTable, colName: "EmpCode");
        atcEmpNo.XDataBindText = atcEmpNo.GetBPMBindingString(masterTable, colName: "EmpName");
        hidCancelEssNo.XDataBind = hidCancelEssNo.GetBPMBindingString(masterTable, colName: "EssNo");
        hidCancelType.XDataBind = hidCancelType.GetBPMBindingString(masterTable, colName: "FormName");
        hidLeaveBeginDate.XDataBind = hidLeaveBeginDate.GetBPMBindingString(masterTable, colName: "leave_begin_date");
        hidLeaveEndDate.XDataBind = hidLeaveEndDate.GetBPMBindingString(masterTable, colName: "leave_end_date");
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable, colName: "Remark");

        tableD1.SetGridAttr(d1Table);
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table, colName: "EmpCode");
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table, colName: "EmpName");
        lblLeaveType.XDataBind = lblLeaveType.GetBPMBindingString(d1Table, colName: "at_type_name");
        lblLeaveDate.XDataBind = lblLeaveDate.GetBPMBindingString(d1Table, colName: "leave_date");
        lblWeek.XDataBind = lblWeek.GetBPMBindingString(d1Table, colName: "week");
        lblBeginTime.XDataBind = lblBeginTime.GetBPMBindingString(d1Table, colName: "begin_time");
        lblEndTime.XDataBind = lblEndTime.GetBPMBindingString(d1Table, colName: "end_time");
        lblHours.XDataBind = lblHours.GetBPMBindingString(d1Table, colName: "hours");
        lblUnit.XDataBind = lblUnit.GetBPMBindingString(d1Table, colName: "leave_unit");
        lblClassCode.XDataBind = lblClassCode.GetBPMBindingString(d1Table, colName: "class_code");
        lblHRMFormId.XDataBind = lblHRMFormId.GetBPMBindingString(d1Table, colName: "hrm_source_form_id");
        lblHRMFormDetailId.XDataBind = lblHRMFormDetailId.GetBPMBindingString(d1Table, colName: "hrm_source_form_detail_id");
        lblHRMAtTypeId.XDataBind = lblHRMAtTypeId.GetBPMBindingString(d1Table, colName: "hrm_at_type_id");
        lblEmployeeId.XDataBind = lblEmployeeId.GetBPMBindingString(d1Table, colName: "Employeeid");

        PageInit(srv);
    }

    protected void PageInit(FRM220Service srv)
    {
        var formData = GetFormData<Form220Data>();
        //員工
        var emplist = srv.GetEmployees(LoginUser.CoCode, LoginUser.UserID, LoginUser.UserName);
        atcEmpNo.DataSource = emplist;
        atcEmpNo.DataBind();
        
        if (Request["did"] != null)//草稿
        {
            var detailIDs = string.Join(";", formData.FRM220_D1.Select(s => s.hrm_source_form_detail_id));
            hidDraftId.Value = Request["did"].ToString();

            hidEssNo_Draft.Value = formData.FRM220.EssNo;
            hidDetailId_Draft.Value = detailIDs;

            hidEmpno.Value = formData.FRM220.EmpCode;
            hidEmpName.Value = formData.FRM220.EmpName;
        }

        if (Request["tid"] != null) //退件
        {
            var detailIDs = string.Join(";", formData.FRM220_D1.Select(s => s.hrm_source_form_detail_id));
            hidTaskId.Value = Request["tid"].ToString();
            hidEssNo_Draft.Value = formData.FRM220.EssNo;
            hidDetailId_Draft.Value = detailIDs;
            hidLocked.Value = "Y";

            hidEmpno.Value = formData.FRM220.EmpCode;
            hidEmpName.Value = formData.FRM220.EmpName;
        }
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
    <script src="../../scripts/eForm/eform220.js?20250612001"></script>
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

        .notFilled {
            color: red;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div id="empnoTitle" class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform220_employee", "銷假員工")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <cc1:AutoComplete ID="atcEmpNo" TextField="empname" ValueField="empno" runat="server" SearchField="empno,empname" class="yz-xform-field-wrap" OnClientSelectedValueChanged="empnoChange">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                        Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empname" HorizontalAlign="Center" Width="120px"
                                        Title="姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <div id="divIsAgent">
                                <p class="TableText font-red" style="margin-top: 0.5rem">【<%=PageLangs.Get("eform220_Agent_Title", "代填")%>】</p>
                            </div>
                        </div>
                    </div>
                    <div id="divData" class="row TBborder TitleTleft">
                        <div id="divD1" class="col-12">
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <span><%=PageLangs.Get("eform220_formtpye", "銷假類別")%></span>
                                </div>
                                <div class="col-10 ContentB">
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="All" id="rblCancelType0" name="rblCancelType" checked onclick="CancelTypeChange();">
                                        <label class="form-check-label" for="rblCancelType0">
                                            <%=PageLangs.Get("eform220_all", "全部")%>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="004" id="rblCancelType1" name="rblCancelType" onclick="CancelTypeChange();">
                                        <label class="form-check-label" for="rblCancelType1">
                                            <%=PageLangs.Get("eform220_cancel_leave", "撤銷請假")%>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="009" id="rblCancelType2" name="rblCancelType" onclick="CancelTypeChange();">
                                        <label class="form-check-label" for="rblCancelType2">
                                            <%=PageLangs.Get("eform220_cancel_overtime", "撤銷加班")%>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="008" id="rblCancelType3" name="rblCancelType" onclick="CancelTypeChange();">
                                        <label class="form-check-label" for="rblCancelType3">
                                            <%=PageLangs.Get("eform220_cancel_reg", "撤銷補登")%>
                                        </label>
                                    </div>
                                </div>
                                <table id="tableCancelForm" class="table table-bordered">
                                    <thead class="table-secondary">
                                        <tr>
                                            <th colspan="2"><%=PageLangs.Get("eform220_formname_title", "表單名稱")%></th>
                                            <th><%=PageLangs.Get("eform220_essno_title", "表單單號")%></th>
                                            <th><%=PageLangs.Get("eform220_startdate_title", "開始日期時間")%></th>
                                            <th><%=PageLangs.Get("eform220_enddate_title", "結束日期時間")%></th>
                                            <th><%=PageLangs.Get("eform220_remark", "原因")%></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                            <div class="row TBborder" id="divCancelRecords">
                                <div class="col-2 Title bg-gray">
                                    <span><%=PageLangs.Get("eform220_select_records", "請選擇銷假日期/時間")%></span>
                                </div>
                                <div class="col-10 ContentB bg-gray">
                                </div>
                                <table id="tableCancelRecord" class="table table-bordered">
                                    <thead class="table-secondary">
                                        <tr>
                                            <th style="text-align: center; vertical-align: middle">
                                                <input type="checkbox" name="selectAll" onclick="toggleSelectAll(this);">
                                            </th>
                                            <th class="d-none"></th>
                                            <th><%=PageLangs.Get("eform220_empname", "員工姓名")%></th>
                                            <th><%=PageLangs.Get("eform220_formtype_title", "假別名稱")%></th>
                                            <th><%=PageLangs.Get("eform220_leavedate_title", "請假日期")%></th>
                                            <th><%=PageLangs.Get("eform220_begintime_title", "開始時間")%></th>
                                            <th><%=PageLangs.Get("eform220_endtime_title", "結束時間")%></th>
                                            <th><%=PageLangs.Get("eform220_hours", "請假時數")%></th>
                                            <th><%=PageLangs.Get("eform220_unit", "單位")%></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                                <table id="tableCancelRecord_FRM008" class="table table-bordered">
                                    <thead class="table-secondary">
                                        <tr>
                                            <th style="text-align: center; vertical-align: middle">
                                                <input type="checkbox" name="selectAll" onclick="toggleSelectAll(this);">
                                            </th>
                                            <th class="d-none"></th>
                                            <th><%=PageLangs.Get("eform220_empname", "員工姓名")%></th>
                                            <th><%=PageLangs.Get("eform220_regtype_title", "補登類型")%></th>
                                            <th><%=PageLangs.Get("eform220_regdate_title", "補登日期")%></th>
                                            <th><%=PageLangs.Get("eform220_begintime_title", "開始時間")%></th>
                                            <th><%=PageLangs.Get("eform220_regreason_title", "補登原因")%></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                            <th class="d-none"></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div id="remarkTitle" class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform220_leave_remark", "銷假事由")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />
                    <table class="table table-bordered d-none" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">No</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">EmpCode</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">EmpName</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">at_type_name</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">leave_date</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">begin_time</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">end_time</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">hours</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">leave_unit</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">week</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">class_code</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">hrm_source_form_id</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">hrm_source_form_detail_id</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">hrm_at_type_id</th>
                                <th class="tg-0pky TBborder bg-gray" style="padding: 10px">Employeeid</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="tg-0pky">
                                    <aspxform:XGridLineNo ID="XGridLineNo1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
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
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblWeek" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblClassCode" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblHRMFormId" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblHRMFormDetailId" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblHRMAtTypeId" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblEmployeeId" runat="server"></aspxform:XLabel>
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
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <div style="display: none;">
                        <aspxform:XTextBox ID="hidCancelEssNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidCancelType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidLeaveBeginDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidLeaveEndDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidBeginDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidEndDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidTaskId" runat="server">
                <input type="hidden" id="hidDraftId" runat="server">
                <input type="hidden" id="hidEssNo_Draft" runat="server">
                <input type="hidden" id="hidDetailId_Draft" runat="server">
                <input type="hidden" id="hidLocked" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidCoName" runat="server">
                <input type="hidden" id="hidApplyEmpno" runat="server">
                <input type="hidden" id="hidEmpno" runat="server">
                <input type="hidden" id="hidEmpName" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }
        TOPCO.FnAfterPost = function (data) {
            if (data.success === false) return false;
            return afterPostDoTransaction(TOPCO.tempData, data);
        };
        TOPCO.FnsReady.push(function () {
            $('#divIsAgent').hide();
            $('#divCancelRecords').hide();

            var applyempno = $("#hidApplyEmpno").val();
            var empno = $('#hidEmpno').val();
            var empname = $('#hidEmpName').val();
            if ($('#hidTaskId').val() == '') {
                $("#atcEmpNo_xtxt_Value input").val(empno);
                $("#atcEmpNo_xtxt_Text input").val(empname);
            }
            SearchCancelForms();
            if (applyempno != empno) {
                $('#divIsAgent').show();
            }

            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
        });
        Common = {
            FormTitle: '<%= PageLangs.Get("eform220_formname", "銷假單") %>',
            To: '<%= PageLangs.Get("eform220_To", "至") %>',
            Cancel: '<%= PageLangs.Get("eform220_cancel", "取消") %>'
        };
        validateMsg = {
            empnoEmpty: '<%= PageLangs.Get("eform220_leave_emp_require","銷假員工為必填！") %>',
            remarkEmpty: '<%= PageLangs.Get("eform220_leave_remark_require","銷假事由為必填！") %>',
            essnoEmpty: '<%= PageLangs.Get("eform220_leave_essno_require","銷假表單為必填！") %>',
            noCheckedDetail: '<%= PageLangs.Get("eform220_leave_detail_require","銷假明細資料至少要有一筆資料！") %>',
            noFormFlow: '<%= PageLangs.Get("eform220_no_form_flow","查無原表單簽核歷程, 不可送審!") %>',
            overtimeWarning: '<%= PageLangs.Get("eform220_overtime_waring","取消加班若重新申請, 仍需依公司規定發單期限內送審, 否則無法送出!") %>',
            attendanceClosed: '<%= PageLangs.Get("eform220_attendance_closed","考勤期間已關帳, 不可送審或歸檔!") %>',
            corpNotMatched: '<%= PageLangs.Get("eform220_validate_corpNotMatched", "您所屬公司別{0}與表單公司{1}不符, 請切換公司！")%>',
        };
    </script>
</body>
</html>
