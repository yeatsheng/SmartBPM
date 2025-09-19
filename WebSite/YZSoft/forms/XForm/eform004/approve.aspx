<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM004";
        var d1Table = "FRM004_D1";
        var appcommon = "APP_EFORM_COMMON";
        var srv = new FRM004Service(_dbSrv);
        var formData = GetFormData<Form004Data>();
        var bpStation = GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform004_FormName", "請假單");
        ucSelectCoSign.TitleName= PageLangs.Get("eform004_Notificaobj", "通知對象");
        lblReplaceEmpTitle.Text = PageLangs.Get("eform004_ReplaceEmp", "【代填】");

        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
        {
            T1.Visible = true;
            T2.Visible = true;
            T3.Visible = true;
            T4.Visible = true;
            TZ1.Visible = true;
            TZ2.Visible = true;
            N1.Visible = false;
            N2.Visible = false;
            Z3.Visible = false;
            HRDescData.Visible = false;
            if (formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
            {
                Z3.Visible = true;
                T3.Visible = false;
            }
        }
        else
        {
            T1.Visible = false;
            T2.Visible = false;
            T3.Visible = false;
            T4.Visible = false;
            TZ1.Visible = false;
            TZ2.Visible = false;
            N1.Visible = true;
            N2.Visible = true;
            Z3.Visible = false;
            HRDescData.Visible = true;
            var TscData = srv.getTSC(formData.APP_EFORM_COMMON.Cocode);
            HRDescData.InnerText = PageLangs.Get("eform004_Exp3_1", "3.累計時數請假區為及時紀錄，若您要申請婚假/喪假，請先聯絡 人事: ") + TscData.FirstOrDefault().CnName + PageLangs.Get("eform004_Exp3_2", " ， 分機: ") + TscData.FirstOrDefault().Telephone + PageLangs.Get("eform004_Exp3_3", " 設定。");
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation;
        }

        hidApplyEmpNo.XDataBind = hidApplyEmpNo.GetBPMBindingString(appcommon);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(masterTable);
        hidEmpno.XDataBind = hidEmpno.GetBPMBindingString(masterTable);
        hidEmpnamec.XDataBind = hidEmpnamec.GetBPMBindingString(masterTable);
        hidHrm_employee_id.XDataBind = hidHrm_employee_id.GetBPMBindingString(masterTable);
        hidAdm_rank.XDataBind = hidAdm_rank.GetBPMBindingString(masterTable);
        hidLeave_hours.XDataBind = hidLeave_hours.GetBPMBindingString(masterTable);
        hidIsManagementFee.XDataBind = hidIsManagementFee.GetBPMBindingString(masterTable);
        hidIsOfficialLeave.XDataBind = hidIsOfficialLeave.GetBPMBindingString(masterTable);
        uctRemarks.XDataBind = uctRemarks.GetBPMBindingString(masterTable);
        lblAgentidc.XDataBind = lblAgentidc.GetBPMBindingString(masterTable);
        rblSetagent.XDataBind = rblSetagent.GetBPMBindingString(masterTable);
        hidSet_eflow_agent.XDataBind = hidSet_eflow_agent.GetBPMBindingString(masterTable);
        hidSet_weberp_agent.XDataBind = hidSet_weberp_agent.GetBPMBindingString(masterTable);
        hidProject_id.XDataBind = hidProject_id.GetBPMBindingString(masterTable);
        lblProject_idc.XDataBind = lblProject_idc.GetBPMBindingString(masterTable);
        hidSmempno.XDataBind = hidSmempno.GetBPMBindingString(masterTable);
        lblSmempname.XDataBind = lblSmempname.GetBPMBindingString(masterTable);
        hidPmempno.XDataBind = hidPmempno.GetBPMBindingString(masterTable);
        lblPmempname.XDataBind = lblPmempname.GetBPMBindingString(masterTable);
        hidRemotecreate_Serino.XDataBind = hidRemotecreate_Serino.GetBPMBindingString(masterTable);
        hidLeave_begin_date.XDataBind = hidLeave_begin_date.GetBPMBindingString(masterTable);
        hidLeave_begin_time.XDataBind = hidLeave_begin_time.GetBPMBindingString(masterTable);
        hidLeave_end_date.XDataBind = hidLeave_end_date.GetBPMBindingString(masterTable);
        hidLeave_end_time.XDataBind = hidLeave_end_time.GetBPMBindingString(masterTable);
        hidLate_applied_form.XDataBind = hidLate_applied_form.GetBPMBindingString(masterTable);
        hidExceed_dept_limit.XDataBind = hidExceed_dept_limit.GetBPMBindingString(masterTable);
        hidAgent_transfer.XDataBind = hidAgent_transfer.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblleave_type_name.XDataBind = lblleave_type_name.GetBPMBindingString(d1Table);
        hidbegin_date.XDataBind = hidbegin_date.GetBPMBindingString(d1Table);
        hidbegin_time.XDataBind = hidbegin_time.GetBPMBindingString(d1Table);
        hidend_date.XDataBind = hidend_date.GetBPMBindingString(d1Table);
        hidend_time.XDataBind = hidend_time.GetBPMBindingString(d1Table);
        lblhours.XDataBind = lblhours.GetBPMBindingString(d1Table);
        hidbegin_week.XDataBind = hidbegin_week.GetBPMBindingString(d1Table);
        hidend_week.XDataBind = hidend_week.GetBPMBindingString(d1Table);

        lblEmpnamec.HiddenExpress = string.Format("javascript('EmpnamecValue',{0},{1})", hidEmpno.XDataBind, hidEmpnamec.XDataBind);
        lblReplaceEmpTitle.HiddenExpress = string.Format("javascript('ReplaceEmpValueChange1',{0},{1})", hidEmpno.XDataBind, hidApplyEmpNo.XDataBind);
        lblbegin_dateweektime.HiddenExpress = string.Format("javascript('BeginDateWeekTimeValue',{0},{1},{2})", hidbegin_date.XDataBind,hidbegin_week.XDataBind,hidbegin_time.XDataBind);
        lblend_dateweektime.HiddenExpress = string.Format("javascript('EndDateWeekTimeValue',{0},{1},{2})", hidend_date.XDataBind,hidend_week.XDataBind,hidend_time.XDataBind);

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

        foreach (ListItem listItem in rblSetagent.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_rblSetagent_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkSetagent.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_chkSetagent_{0}", listItem.Value), listItem.Text);
        }

        //顯示瞭解按鈕
        if (bpStation.Equals("H")) uceFormApply.HasUnderstand = true;

        if(bpStation.Equals("FINISH")) uceFormFileUpload.ReadOnly = false;
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform004_FormName", "請假單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform004.min.js?20250725001"></script>

    <style>
        /* 預設顯示右箭頭 ⯈ */
        [data-bs-target="#detailRow406"][aria-expanded="false"] .icon-expand {
            display: inline;
        }

        [data-bs-target="#detailRow406"][aria-expanded="false"] .icon-collapse {
            display: none;
        }

        /* 展開時顯示下箭頭 ⯆ */
        [data-bs-target="#detailRow406"][aria-expanded="true"] .icon-expand {
            display: none;
        }

        [data-bs-target="#detailRow406"][aria-expanded="true"] .icon-collapse {
            display: inline;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <table class="table table-bordered">
                            <thead class="table-secondary">
                                <tr>
                                    <th colspan="6" class="TBborder bg-gray text-left"><%= PageLangs.Get("EForm004_EmpLeaveInfo", "累計請假時數") %></th>
                                </tr>
                                <tr>
                                    <th class="d-none"></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_LeaveType", "假別") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_BeginDate", "起始日期") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_EndDate", "截止日期") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_TotalAmount", "可休時數") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_RemainAmount", "剩餘時數") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_ActualAmount", "已休時數") %><br /><%= PageLangs.Get("EForm004_InApply", "(含申請中)") %></th>
                                </tr>
                            </thead>
                            <tbody id="empleaveinfo" style="border-top: none;">
                            </tbody>
                        </table>
                    </div>
                    <div class="mt-4">
                        <div id="divEmp" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform004_Emp", "員工")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblEmpnamec" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblReplaceEmpTitle" runat="server" CssClass="font-red"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidEmpnamec" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidHrm_employee_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidApplyEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAdm_rank" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_hours" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsManagementFee" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsOfficialLeave" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidRemotecreate_Serino" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_begin_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_begin_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_end_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_end_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="divproj" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_Project", "專案資訊")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblProject_idc" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidProject_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="divsmepme" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_Smemp", "工地主任")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblSmempname" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidSmempno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_Pmemp", "專案經理")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblPmempname" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidPmempno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>     
                        <div id="divspan" class="row TBborder d-none">
                            <div class="col-12 ContentB bg-gray">
                                <span id="spanovernote" class="font-red"></span>
                                <span id="spanovercountnote" class="font-red"></span>
                                <span id="spanagentnote" class="font-red"></span>
                                <aspxform:XTextBox ID="hidLate_applied_form" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidExceed_dept_limit" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAgent_transfer" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <table id="tableD1" runat="server" class="table table-bordered mt-4" emptygrid="keepempty">
                        <thead class="table-secondary">
                            <tr>
                                <th class="d-none"></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_LeaveType", "假別") %></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_BeginDate", "開始日期") %></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_EndDate", "結束日期") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_Hours", "請假時數") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr id="rowD1" class="bg-white text-center">
                                <td class="Tb-middle TBborder" style="display: none">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblleave_type_name" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblbegin_dateweektime" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidbegin_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidbegin_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidbegin_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblend_dateweektime" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidend_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidend_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidend_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblhours" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                             <%=PageLangs.Get("EForm004_Remarks", "事由")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemarks" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_Agent", "職務代理人")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-2 pl-3 ContentB">
                                    <aspxform:XLabel ID="lblAgentidc" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12 ml-2 text-start">
                                    <span class="text-primary"><%=PageLangs.Get("EForm004_AgentText", "提醒：各級主管經上級直屬主管同意，得將部分業務授權下級人員決行，但仍應負相應責任。")%></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_efAgent", "電子代理流程")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-12 col-md-4 col-lg-3 col-xxl-2 ContentB">
                                    <aspxform:XRadioButtonList ID="rblSetagent" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                        <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-12 col-md-4 col-lg-3 col-xxl-2 ContentB">
                                    <aspxform:XCheckBoxList ID="chkSetagent" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                        <asp:ListItem Value="1" Text="電子表單"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="WebERP"></asp:ListItem>
                                    </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="hidSet_eflow_agent" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidSet_weberp_agent" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12 ml-2 text-start">
                                    <span class="text-primary"><%=PageLangs.Get("EForm004_SetagentText", "(若需要電子代理時,請選擇代理項目)")%></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                    </div>
                    <div id="divAgent" class="mt-4 d-none">
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform004_AgentDesc", "請假同仁於請假期間需代理的請假表單如下：")%>
                            </h2>
                        </div>
                        <table id="tableAgent" class="table table-bordered">
                            <thead class="table-secondary">
                                <tr>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_FormInstId", "表單單號") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_EmpNo", "請假人員") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_LeaveType", "假別") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_BeginDateTime", "請假時間(起)") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_EndDateTime", "請假時間(迄)") %></th>
                                    <th class="TBborder bg-gray align-middle col-1"><%= PageLangs.Get("EForm004_AgentSignOff", "代理簽核") %></th>
                                    <th class="TBborder bg-gray align-middle col-1"><%= PageLangs.Get("EForm004_FormStatus", "表單狀態") %></th>
                                </tr>
                            </thead>
                            <tbody id="agentinfo" style="border-top: none;">
                            </tbody>
                        </table>
                    </div>
                    <div class="col-12 mt-4">
                        <h2 class="SubTitle"><%=PageLangs.Get("eform004_Desc", "備註")%>：
                        </h2>
                        <p class="ListText font-red" id="T1" runat="server">
                            <span>1.</span>
                            <%=PageLangs.Get("eform004_ExpT1", "所有休假需事先申請，除『病假』或遇緊急狀況時，得於當日口頭告知主管，並在三個工作日內補請。")%>
                        </p>
                        <p class="ListText font-red" id="T2" runat="server">
                            <span>2.</span>
                            <%=PageLangs.Get("eform004_ExpT2", "未依規定請假者為[曠職]。")%>
                        </p>
                        <p class="ListText font-red" id="T3" runat="server">
                            <span>3.</span>
                            <%=PageLangs.Get("eform004_ExpT3", "年假以半日為最小計算單位，年假剩餘時數不足4小時者，得以剩餘時數一次請完。")%>
                        </p>
                        <p class="ListText font-red" id="Z3" runat="server">
                            <span>3.</span>
                            <%=PageLangs.Get("eform004_ExpZ3", "年假以半日為一申請單位。")%>
                        </p>
                        <p class="ListText font-red" id="T4" runat="server">
                            <span>4.</span>
                            <%=PageLangs.Get("eform004_ExpT4", "職務代理人得為同部門同工作性質同仁或主管。")%>
                        </p>
                        <p class="ListText font-red">
                            <span id="N1" runat="server">1.</span><span id="TZ1" runat="server">5.</span>
                            <%=PageLangs.Get("eform004_Exp1", "歸檔作業由人事經辦人收件匣收到後立即執行(若遇例假日則順延至上班第一日執行)。若請假表單在人事經辦人尚未歸檔前時需變更或取消，發起人務必通知人事單位「退件」後，再重起簽核流程。")%>
                        </p>
                        <p class="ListText font-red">
                            <span id="N2" runat="server">2.</span><span id="TZ2" runat="server">6.</span>
                            <%=PageLangs.Get("eform004_Exp2", "請注意！「歸檔」後將自動連接人事系統統計請假時數。若請假需變更或取消，發起人需填寫「銷假單」變更。")%>
                        </p>
                        <p class="ListText font-red" runat="server" id="HRDescData"></p>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                 <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		};

		TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
            GetEmpLeaveInfo($('#hidHrm_employee_id input').val(), $('#hidEmpno input').val());
            GetIsAgent($('#hidEmpno input').val(), $('#hidLeave_begin_date input').val(), $('#hidLeave_begin_time input').val(), $('#hidLeave_end_date input').val(), $('#hidLeave_end_time input').val());
            if ($('#hidBpStation').val() === 'C') {
                GetFirstSignerBer($('#hidCoCode input').val());
                GetFirstSignerSick($('#hidCoCode input').val());
            }
            var d1length = agent.FormTablesByName.FRM004_D1.Rows.length;
            //FINISH-人事關卡時，請假明細中有需要檢附證明且大於超過需檢附證明時數之假別，不論是否有附附件，開啟請假卡時一律提醒假別需要檢附證明
            if ($('#hidBpStation').val() === 'FINISH') {
                var hasdata = false;
                for (var i = 0; i < d1length; i++) {
                    var row = agent.FormTablesByName.FRM004_D1.Rows[i];
                    var leavetypecode = row['leave_type_code'];
                    var hours = row['hours'];
                    var efleavedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEFLeaveIsHaveData&LeaveTypeCode=' + leavetypecode + '&Hours=' + hours);
                    if (efleavedata.length > 0) {
                        hasdata = true;
                        break; // 找到就跳出循環
                    }
                }
                if (hasdata)
                    alert(efleavedata[0]['LeaveTypeName'] + validateMsg["EFLeaveData"] + '\n');
            }

            if ($('#hidSet_eflow_agent input').val() === 'Y')
                $('#chkSetagent_0').prop('checked', true);
            if ($('#hidSet_weberp_agent input').val() === 'Y')
                $('#chkSetagent_1').prop('checked', true);

            if ($('#lblProject_idc span').text() === '')
                $('#divproj').hide();
            if ($('#lblSmempname span').text() === '' && $('#lblPmempname span').text() === '')
                $('#divsmepme').hide();
            //逾期申請
            if ($('#hidLate_applied_form input').val() === 'Y') {
                var cocode = $('#hidCoCode input').val();
                var str = validateMsg["OverNoteValue"];
                $('#divspan').removeClass('d-none');
                $('#spanovernote').text(str);
                if (cocode === '003') {
                    var has008 = false;
                    for (var i = 0; i < d1length; i++) {
                        var row = agent.FormTablesByName.FRM004_D1.Rows[i];
                        var leavetypecode = row['leave_type_code'];
                        if (leavetypecode === '008') {
                            has008 = true;
                            break; // 找到就跳出循環
                        }
                    }
                }
                if (cocode === 'H' || cocode === 'H01' || cocode === 'A01' || cocode === 'J18' || cocode === 'J07' || cocode === 'J10' || (cocode === '003' && has008)) {
                    $('#spanovernote').text(str + validateMsg["OverNoteSupers3Value"]);
                    alert(str + validateMsg["OverNoteSupers3Value"]); //總經理層級
                }
                else {
                    $('#spanovernote').text(str + validateMsg["OverNoteSupers1Value"]);
                    alert(str + validateMsg["OverNoteSupers1Value"]); //執行長層級
                } 
            }
            //超過部門人數上限
            if ($('#hidExceed_dept_limit input').val() === 'Y') {
                $('#divspan').removeClass('d-none');
                $('#spanovercountnote').text(validateMsg['OverCountNoteValue']);
                alert(validateMsg['OverCountNoteValue1']);
            }
            //移轉代理工作
            if ($('#hidAgent_transfer input').val() === 'Y') {
                $('#divspan').removeClass('d-none');
                $('#spanagentnote').text(validateMsg['AgentTranValue']);
            }
        });
		TOPCO.FnAfterPost = function (data) {
            if (data.success === false) return;
            if (agent.StepName.split('-')[0] === 'FINISH') {
                var dResult = FinishHandle(data);
                return dResult;
            }         
        };
		TOPCO.FnAfterRecedeApply = function (data) {
            SetLeaveApproveResult(0);  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
            };
            validateMsg = {
                AdjustBeginDateTitle: '<%= PageLangs.Get("eform004_title_adjustbegindate","起始日期") %>',
                AdjustDateTitle: '<%= PageLangs.Get("eform004_title_adjustdate","截止日期") %>',
                AdjustHoursTitle: '<%= PageLangs.Get("eform004_title_adjusthours","可休時數") %>',
                RemainTitle: '<%= PageLangs.Get("eform004_title_remain","剩餘時數") %>',
                ActualAdjustHoursTitle: '<%= PageLangs.Get("eform004_title_actualadjusthours","已休時數") %>',
                SunDay: '<%= PageLangs.Get("eform004_sunday","日") %>',
                MonDay: '<%= PageLangs.Get("eform004_monday","一") %>',
                TuesDay: '<%= PageLangs.Get("eform004_tuesday","二") %>',
                WednesDay: '<%= PageLangs.Get("eform004_wednesday","三") %>',
                ThursDay: '<%= PageLangs.Get("eform004_thursday","四") %>',
                FriDay: '<%= PageLangs.Get("eform004_friday","五") %>',
                SaturDay: '<%= PageLangs.Get("eform004_saturday","六") %>',
                NoSetAgent: '<%= PageLangs.Get("eform004_NoSetAgent","無") %>',
                SetAgent: '<%= PageLangs.Get("eform004_SetAgent","有") %>',
                NoApproved: '<%= PageLangs.Get("eform004_NoApproved","簽核中") %>',
                Approved: '<%= PageLangs.Get("eform004_Approved","已歸檔") %>',
                BerValue: '<%= PageLangs.Get("eform004_Ber","該同仁請喪假，建議主管表達慰問之意！") %>',
                SickValue: '<%= PageLangs.Get("eform004_Sick","該同仁請病假超過三天，建議主管表達關心之意！") %>',
                OverNoteValue: '<%= PageLangs.Get("eform004_overnote","【逾期申請】") %>',
                OverCountNoteValue: '<%= PageLangs.Get("eform004_overcountnote","【超過部門人數上限】") %>',
                OverCountNoteValue1: '<%= PageLangs.Get("eform004_overcountnote1","已違反公司人數上限規定, 簽核流程將再上呈一階") %>',
                AgentTranValue: '<%= PageLangs.Get("eform004_AgentTran","【移轉代理工作】") %>',
                OverNoteSupers1Value: '<%= PageLangs.Get("eform004_overnotesupers1","需簽核至執行長層級") %>',
                OverNoteSupers3Value: '<%= PageLangs.Get("eform004_overnotesupers3","需簽核至總經理層級") %>',
                EFLeaveData: '<%= PageLangs.Get("eform004_validate_EFLeaveData","需要檢附證明！") %>',
            };
        </script>
    </form>
</body>
</html>
