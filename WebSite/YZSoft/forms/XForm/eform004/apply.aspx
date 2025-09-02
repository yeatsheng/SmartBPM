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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM004";
        var d1Table = "FRM004_D1";
        var srv = new FRM004Service(_dbSrv);
        var formData = GetFormData<Form004Data>();
        uceFormHeader.FormName = PageLangs.Get("eform004_FormName", "請假單");
        lblEmpTitle.Text = PageLangs.Get("eform004_Emp", "員工");
        lblRemarksTitle.Text = PageLangs.Get("EForm004_Remarks", "事由");
        lblAgentTitle.Text = PageLangs.Get("EForm004_Agent", "職務代理人");
        lblefAgentTitle.Text = PageLangs.Get("EForm004_efAgent", "電子代理流程");
        lblReplaceEmpTitle.Text = PageLangs.Get("eform004_ReplaceEmp", "【代填】");
        lblProjectTitle.Text = PageLangs.Get("EForm004_Project", "專案資訊");
        ucSelectCoSign.TitleName= PageLangs.Get("eform004_Notificaobj", "通知對象");

        hidCoCode.Value = LoginUser.CoCode;

        if (formData != null && formData.APP_EFORM_COMMON.IsBatchHandler == true)
        {
            hidIsBatchHandler.Text = "true";
            uceFormApply.HasSave = true;
            uceFormApply.HasApprove = false;
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }

        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        hidpreSiteURL.Value = preSiteURL;

        if (new List<string> { "J07", "J10", "J17" }.Any(x => LoginUser.CoCode == x))
        {
            var classAttr = divEmp.Attributes["class"] ?? "";
            var classes = classAttr.Split(' ');
            var newClasses = string.Join(" ",
            classes.Where(c => !string.IsNullOrEmpty(c) && c != "d-none"));
            divEmp.Attributes["class"] = newClasses;

            var CoWorkdata = srv.getCoWorkList(LoginUser.UserID, LoginUser.UserName);
            ddlEmpno.DataSource = CoWorkdata;
            ddlEmpno.DataBind();
            ddlEmpno.SelectedValue = LoginUser.UserID;
        }
        else
        {
            ddlEmpno.Items.Add(new ListItem(LoginUser.UserName, LoginUser.UserID));
        }

        if (LoginUser.CoCode.StartsWith("T") || LoginUser.CoCode.StartsWith("Z"))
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
            if (LoginUser.CoCode.StartsWith("Z"))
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
            var TscData = srv.getTSC(LoginUser.CoCode);
            HRDescData.InnerText = PageLangs.Get("eform004_Exp3_1", "3.累計時數請假區為及時紀錄，若您要申請婚假/喪假，請先聯絡 人事: ") + TscData.FirstOrDefault().CnName + PageLangs.Get("eform004_Exp3_2", " ， 分機: ") + TscData.FirstOrDefault().Telephone + PageLangs.Get("eform004_Exp3_3", " 設定。");
        }

        ddlBeginH.Items.Add(new ListItem("", ""));
        ddlBeginM.Items.Add(new ListItem("", ""));
        for (var i = 0; i < 24; i++)
            ddlBeginH.Items.Add(new ListItem(i.ToString("00"), i.ToString("00")));
        for (var i = 0; i < 60; i++)
            ddlBeginM.Items.Add(new ListItem(i.ToString("00"), i.ToString("00")));
        ddlEndH.Items.Add(new ListItem("", ""));
        ddlEndM.Items.Add(new ListItem("", ""));
        for (var i = 0; i < 24; i++)
            ddlEndH.Items.Add(new ListItem(i.ToString("00"), i.ToString("00")));
        for (var i = 0; i < 60; i++)
            ddlEndM.Items.Add(new ListItem(i.ToString("00"), i.ToString("00")));

        ddlEmpno.XDataBind = ddlEmpno.GetBPMBindingString(masterTable);
        hidEmpnamec.XDataBind = hidEmpnamec.GetBPMBindingString(masterTable);
        ddlProject_id.XDataBind = ddlProject_id.GetBPMBindingString(masterTable);
        hidProject_idc.XDataBind = hidProject_idc.GetBPMBindingString(masterTable);
        hidSmempno.XDataBind = hidSmempno.GetBPMBindingString(masterTable);
        lblSmempname.XDataBind = lblSmempname.GetBPMBindingString(masterTable);
        hidPmempno.XDataBind = hidPmempno.GetBPMBindingString(masterTable);
        lblPmempname.XDataBind = lblPmempname.GetBPMBindingString(masterTable);
        hidLeave_begin_date.XDataBind = hidLeave_begin_date.GetBPMBindingString(masterTable);
        hidLeave_begin_time.XDataBind = hidLeave_begin_time.GetBPMBindingString(masterTable);
        hidLeave_end_date.XDataBind = hidLeave_end_date.GetBPMBindingString(masterTable);
        hidLeave_end_time.XDataBind = hidLeave_end_time.GetBPMBindingString(masterTable);
        hidLeave_hours.XDataBind = hidLeave_hours.GetBPMBindingString(masterTable);
        txtRemarks.XDataBind = txtRemarks.GetBPMBindingString(masterTable);
        atcAgent.XDataBindText = atcAgent.GetBPMBindingString(tableName: masterTable, colName: "Agentidc");
        atcAgent.XDataBindValue = atcAgent.GetBPMBindingString(tableName: masterTable, colName: "Agentid");
        hidHrm_employee_id.XDataBind = hidHrm_employee_id.GetBPMBindingString(masterTable);
        hidHrm_agent_id.XDataBind = hidHrm_agent_id.GetBPMBindingString(masterTable);
        hidAdm_rank.XDataBind = hidAdm_rank.GetBPMBindingString(masterTable);
        hidIsNotifyHR.XDataBind = hidIsNotifyHR.GetBPMBindingString(masterTable);
        hidIsMailtoWelfareMember.XDataBind = hidIsMailtoWelfareMember.GetBPMBindingString(masterTable);
        hidRemotecreate_Serino.XDataBind = hidRemotecreate_Serino.GetBPMBindingString(masterTable);
        hidIsDisasterPrevention.XDataBind = hidIsDisasterPrevention.GetBPMBindingString(masterTable);
        hidLate_applied_form.XDataBind = hidLate_applied_form.GetBPMBindingString(masterTable);
        hidExceed_dept_limit.XDataBind = hidExceed_dept_limit.GetBPMBindingString(masterTable);
        hidIsManagementFee.XDataBind = hidIsManagementFee.GetBPMBindingString(masterTable);
        hidIsOfficialLeave.XDataBind = hidIsOfficialLeave.GetBPMBindingString(masterTable);

        //要express用的XDataBind
        dtpBeginDate.XDataBind = dtpBeginDate.GetBPMBindingString(masterTable);
        dtpEndDate.XDataBind = dtpEndDate.GetBPMBindingString(masterTable);
        rblBeginTime.XDataBind = rblBeginTime.GetBPMBindingString(masterTable);
        rblEndTime.XDataBind = rblEndTime.GetBPMBindingString(masterTable);
        rblSetagent.XDataBind = rblSetagent.GetBPMBindingString(masterTable);
        /////////////////////////

        tableD1.SetGridAttr(d1Table);
        lblleave_type_name.XDataBind = lblleave_type_name.GetBPMBindingString(d1Table);
        hidleave_type_Id.XDataBind = hidleave_type_Id.GetBPMBindingString(d1Table);
        hidleave_type_code.XDataBind = hidleave_type_code.GetBPMBindingString(d1Table);
        lblbegin_date.XDataBind = lblbegin_date.GetBPMBindingString(d1Table);
        lblbegin_time.XDataBind = lblbegin_time.GetBPMBindingString(d1Table);
        lblend_date.XDataBind = lblend_date.GetBPMBindingString(d1Table);
        lblend_time.XDataBind = lblend_time.GetBPMBindingString(d1Table);
        lblhours.XDataBind = lblhours.GetBPMBindingString(d1Table);
        hidbegin_week.XDataBind = hidbegin_week.GetBPMBindingString(d1Table);
        hidend_week.XDataBind = hidend_week.GetBPMBindingString(d1Table);

        lblReplaceEmpTitle.HiddenExpress = string.Format("javascript('ReplaceEmpValueChange',{0},{1})", ddlEmpno.XDataBind, hidRemotecreate_Serino.XDataBind);
        lblSmempname.HiddenExpress = string.Format("javascript('ProjectValueChange',{0})", ddlProject_id.XDataBind);
        lblBeginWeek.HiddenExpress = string.Format("javascript('BeginDateValueChange',{0})", dtpBeginDate.XDataBind);
        lblEndWeek.HiddenExpress = string.Format("javascript('EndDateValueChange',{0})", dtpEndDate.XDataBind);

        ddlProject_id.DisableExpress = string.Format("javascript('IsAutoValueChange',{0})", hidRemotecreate_Serino.XDataBind);
        txtRemarks.DisableExpress = string.Format("javascript('IsAutoValueChange',{0})", hidRemotecreate_Serino.XDataBind);
        rblSetagent.DisableExpress = string.Format("javascript('IsAutoValueChange',{0})", hidRemotecreate_Serino.XDataBind);
        if (!string.IsNullOrEmpty(hidRemotecreate_Serino.Text)) ucSelectCoSign.ReadOnly = true;

        dtpBeginDate.DisableCssClass = string.Format("javascript('IsAutoValueChange',{0})", hidRemotecreate_Serino.XDataBind);
        dtpEndDate.DisableCssClass = string.Format("javascript('IsAutoValueChange',{0})", hidRemotecreate_Serino.XDataBind);
        ddlBeginH.DisableExpress = string.Format("javascript('BeginTimeValueChange',{0})", rblBeginTime.XDataBind);
        ddlBeginM.DisableExpress = string.Format("javascript('BeginTimeValueChange',{0})", rblBeginTime.XDataBind);
        ddlEndH.DisableExpress = string.Format("javascript('EndTimeValueChange',{0})", rblEndTime.XDataBind);
        ddlEndM.DisableExpress = string.Format("javascript('EndTimeValueChange',{0})", rblEndTime.XDataBind);
        chkSetagent.DisableExpress = string.Format("javascript('SetagentValueChange',{0})", rblSetagent.XDataBind);

        foreach (ListItem listItem in rblBeginTime.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_Time_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblEndTime.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_Time_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblSetagent.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_rblSetagent_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkSetagent.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm004_chkSetagent_{0}", listItem.Value), listItem.Text);
        }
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <table class="table table-bordered">
                            <thead class="table-secondary">
                                <tr >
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
                        <div id="divEmp" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlEmpno" DataValueField="code" DataTextField="cnName" runat="server" CssClass="w-15"></aspxform:XDropDownList>
                                <aspxform:XLabel ID="lblReplaceEmpTitle" runat="server" CssClass="font-red"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidEmpnamec" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCorporationCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCorporationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidHrm_employee_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAdm_rank" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidEmployTypeId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGrade" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidJobCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidDepartmentCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsManagementFee" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="divproj" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblProjectTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlProject_id" DataValueField="PROJNO" DataTextField="PROJNAME" runat="server" CssClass="w-75"></aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidProject_idc" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_LeaveType", "假別")%>
                            </div>
                            <div class="col-10 pl-2 pt-2 pb-2">
                                <div class="row">
                                    <div class="col-11 ContentB d-flex justify-content-between align-items-center">
                                        <aspxform:XDropDownList ID="ddlLeaveType" DataValueField="Code" DataTextField="Name" runat="server" CssClass="w-50 pl-2"></aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidRemotecreate_Serino" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <a id="ReferenceUrl" href="#"><%=PageLangs.Get("EForm004_LeaveRegular", "請假相關規定")%></a>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12 text-start">
                                        <span id="spanovernote" class="font-red"></span>
                                        <span id="spanovercountnote" class="font-red"></span>
                                        <aspxform:XTextBox ID="hidLate_applied_form" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidExceed_dept_limit" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_BeginDateTime", "開始日期時間")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpBeginDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="lblBeginWeek" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidBeginWeek" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblBeginTime" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="全天"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="上午"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="下午"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <div style="width: 5%">
                                    <aspxform:XDropDownList ID="ddlBeginH" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                                </div>
                                ：
                                <div style="width: 5%">
                                 <aspxform:XDropDownList ID="ddlBeginM" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                                </div>
                                <aspxform:XTextBox ID="hidLeave_begin_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_begin_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsNotifyHR" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsMailtoWelfareMember" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsDisasterPrevention" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsOfficialLeave" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_EndDateTime", "結束日期時間")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="lblEndWeek" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidEndWeek" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblEndTime" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="全天"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="上午"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="下午"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <div style="width: 5%">
                                    <aspxform:XDropDownList ID="ddlEndH" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                                </div>
                                ：
                                <div style="width: 5%">
                                 <aspxform:XDropDownList ID="ddlEndM" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                                </div>
                                <aspxform:XTextBox ID="hidLeave_end_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeave_end_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm004_Hours", "請假時數")%>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblLeave_hours" runat="server" CssClass="me-3"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidLeave_hours" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <button class="btn btn-secondary mx-auto" type="button" onclick="addD1Row()"><%=PageLangs.Get("EForm004_Add", "新增")%></button>
                            </div>
                        </div>
                    </div>                    
                    <table id="tableD1" runat="server" class="table table-bordered mt-4" emptygrid="keepempty">
                        <thead class="table-secondary">
                            <tr>
                                <th class="d-none"></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_LeaveType", "假別") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_BeginDate", "開始日期") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_BeginTime", "開始時間") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_EndDate", "結束日期") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_EndTime", "結束時間") %></th>
                                <th class="TBborder bg-gray align-middle col-1"><%= PageLangs.Get("EForm004_Hours", "請假時數") %></th>
                                <th class="TBborder bg-gray align-middle col-1"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr id="rowD1" class="bg-white text-center">
                                <td class="Tb-middle TBborder" style="display: none">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblleave_type_name" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidleave_type_Id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidleave_type_code" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblbegin_date" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidbegin_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblbegin_time" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblend_date" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidend_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblend_time" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <aspxform:XLabel ID="lblhours" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-1">
                                    <a onclick="delD1Row(this);" style="cursor: pointer;">
                                        <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                    </a>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRemarksTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemarks" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblAgentTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 pl-2 pt-2 pb-2">
                            <div class="row">
                                <div class="col-2">
                                    <cc1:AutoComplete ID="atcAgent" TextField="cnName" ValueField="code"
                                        runat="server" SearchField="code,cnName" OnClientSelectedValueChanged="atcAgentValueChange">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="code" HorizontalAlign="Center" Width="100px"
                                                Title="工號" />
                                            <cc1:AutoCompleteColumn BaseFieldName="cnName" HorizontalAlign="Center" Width="120px"
                                                Title="姓名" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                    <aspxform:XTextBox ID="hidHrm_agent_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12 text-start">
                                    <span class="text-primary"><%=PageLangs.Get("EForm004_AgentText", "提醒：各級主管經上級直屬主管同意，得將部分業務授權下級人員決行，但仍應負相應責任。")%></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblefAgentTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-12 col-md-4 col-lg-3 col-xxl-2 ContentB">
                                    <aspxform:XRadioButtonList ID="rblSetagent" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-12 col-md-4 col-lg-3 col-xxl-2 ContentB">
                                    <aspxform:XCheckBoxList ID="chkSetagent" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" Text="電子表單"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="WebERP"></asp:ListItem>
                                    </aspxform:XCheckBoxList>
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
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"/>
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
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
                <input type="hidden" id="hidCoCode" runat="server">
                <input type="hidden" id="hidpreSiteURL" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		}

        TOPCO.FnBeforeSubmit = function (data, action) {
            return applyDoTransaction(data, action);
        }
		
        TOPCO.FnsReady.push(function () {
            if ($('#hidIsBatchHandler input').val() == 'true') {
                $('#Custom_Approve_XButton').removeClass('d-none');
            }

            var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
            var companycode = padCompanyCode(cocode); //公司別要3碼
            var url = $('#hidpreSiteURL').val() + '/BPM/YZSoft/Forms/XForm/eform004/' + companycode + '_LeaveRule.aspx';
            var commonurl = $('#hidpreSiteURL').val() + '/BPM/YZSoft/Forms/XForm/eform004/AXX_LeaveRule.aspx';
            $('#ReferenceUrl').on('click', function (e) {
                e.preventDefault(); // 暫時不要跳轉
                $.ajax({
                    url: url,
                    type: 'HEAD',
                    success: function () {
                        window.open(url, '_blank'); // 成功打開自己公司的請假相關規定
                    },
                    error: function () {
                        window.open(commonurl, '_blank'); // 找不到自己公司的找A公司的請假相關規定
                    }
                });
            });

            //if (agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined && $('#hidIsBatchHandler input').val() != 'true')
            //    $('a').css('pointer-events', 'none');

            var master = agent.FormTablesByName.FRM004.Rows[0];
            var Leave_hours = master['Leave_hours'];
            var Set_eflow_agent = master['Set_eflow_agent'];
            var Set_weberp_agent = master['Set_weberp_agent'];
            $('#ddlProject_id select').val(master['Project_id']);
            $('#hidProject_idc input').val(master['Project_idc']);
            ProjectValueChange(master['Project_id'], '', $('#lblSmempname'));
            if (master['Leave_begin_date'] !== undefined)
                BeginDateValueChange(master['Leave_begin_date'], '', $('#lblBeginWeek'));
            if (master['Leave_end_date'] !== undefined)
                EndDateValueChange(master['Leave_end_date'], '', $('#lblEndWeek'));
            $('#lblLeave_hours span').text(Leave_hours);
            $('#hidLeave_hours input').val(Leave_hours);
            if (master['Remotecreate_Serino'] === '') {
                GetIsLate(YZSoft.LoginUser.CoCode, master['Leave_begin_date']); //逾期申請
                GetIsOverDeptCount(master['Empno'], master['Leave_begin_date'], master['Leave_begin_time'], master['Leave_end_date'], master['Leave_end_time']); //超過部門人數上限
                GetIsAgent(master['Empno'], master['Leave_begin_date'], master['Leave_begin_time'], master['Leave_end_date'], master['Leave_end_time']); //取得請假人代理的表單
            }
            if (Set_eflow_agent === 'Y')
                $('#chkSetagent_0').prop('checked', true);
            if (Set_weberp_agent === 'Y')
                $('#chkSetagent_1').prop('checked', true);

            var d1length = agent.FormTablesByName.FRM004_D1.Rows.length;
            if (d1length === 1 && agent.FormTablesByName.FRM004_D1.Rows[0]['leave_type_code'] === companycode + '009')
                DisasterDataDisabled();
        });
            TOPCO.FnAfterPost = function (data) {
                if (data.success === false) return;
                var savedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=saveLeaveData&Action=Save&FormInstId=' + data.SN, TOPCO.tempData['FormData']);
                if (savedata[0]['string'][0] !== 'Y') {
                    alert(savedata[0]['string'][1]);
                    TOPCO.log(TOPCO.LogLevel.Information, savedata[0]['string'][1]);
                    return false;
                }
                return true;
            };
            validateMsg = {
                AdjustBeginDateTitle: '<%= PageLangs.Get("eform004_title_adjustbegindate","起始日期") %>',
                AdjustDateTitle: '<%= PageLangs.Get("eform004_title_adjustdate","截止日期") %>',
                AdjustHoursTitle: '<%= PageLangs.Get("eform004_title_adjusthours","可休時數") %>',
                RemainTitle: '<%= PageLangs.Get("eform004_title_remain","剩餘時數") %>',
                ActualAdjustHoursTitle: '<%= PageLangs.Get("eform004_title_actualadjusthours","已休時數") %>',
                ChooseProj: '<%= PageLangs.Get("eform004_validate_chooseproj","請依需要選擇專案...") %>',
                LeaveTypeExistsValue: '<%= PageLangs.Get("eform004_validate_existleavetype","此假別已存在！") %>',
                NoLeaveTypeValue: '<%= PageLangs.Get("eform004_validate_noleavetype","沒選擇假別不能新增！") %>',
                DateValue: '<%= PageLangs.Get("eform004_validate_date","請假日期的開始日期需小於結束日期！") %>',
                BeginTimeValue: '<%= PageLangs.Get("eform004_validate_begintime","上班時間不完整，請確認！") %>',
                EndTimeValue: '<%= PageLangs.Get("eform004_validate_endtime","下班時間不完整，請確認！") %>',
                RemarksValue: '<%= PageLangs.Get("eform004_validate_remarks","請填寫事由！") %>',
                OverNoteValue: '<%= PageLangs.Get("eform004_overnote","【逾期申請】") %>',
                OverCountNoteValue: '<%= PageLangs.Get("eform004_overcountnote","【超過部門人數上限】") %>',
                OverCountNoteValue1: '<%= PageLangs.Get("eform004_overcountnote1","已違反公司人數上限規定, 簽核流程將再上呈一階") %>',
                OverNotePassValue: '<%= PageLangs.Get("eform004_overnotepass","逾期不可送審") %>',
                OverNoteSupers1Value: '<%= PageLangs.Get("eform004_overnotesupers1","需簽核至執行長層級") %>',
                OverNoteSupers3Value: '<%= PageLangs.Get("eform004_overnotesupers3","需簽核至總經理層級") %>',
                OverNoteNoDataValue: '<%= PageLangs.Get("eform004_overnotenodata","無法取得您的排班日資料!") %>',
                SunDay: '<%= PageLangs.Get("eform004_sunday","日") %>',
                MonDay: '<%= PageLangs.Get("eform004_monday","一") %>',
                TuesDay: '<%= PageLangs.Get("eform004_tuesday","二") %>',
                WednesDay: '<%= PageLangs.Get("eform004_wednesday","三") %>',
                ThursDay: '<%= PageLangs.Get("eform004_thursday","四") %>',
                FriDay: '<%= PageLangs.Get("eform004_friday","五") %>',
                SaturDay: '<%= PageLangs.Get("eform004_saturday","六") %>',
                DisPre: '<%= PageLangs.Get("eform004_DisPre","防災假") %>',
                NoLeaveDataValue: '<%= PageLangs.Get("eform004_validate_NoLeaveDate","沒請假資料！") %>',
                CheckDateTimeValue: '<%= PageLangs.Get("eform004_validate_CheckDateTime","請假時間必須為連續！") %>',
                AttrankTimeValue1: '<%= PageLangs.Get("eform004_validate_AttrankTime1","您的班次為") %>',
                AttrankTimeValue2: '<%= PageLangs.Get("eform004_validate_AttrankTime2","，請先聯絡人事調班！") %>',
                AttrankTimeValue3: '<%= PageLangs.Get("eform004_validate_AttrankTime3","提醒您，您上班時間") %>',
                AttrankTimeValue4: '<%= PageLangs.Get("eform004_validate_AttrankTime4","，請確認請假時間是否足夠！") %>',
                AttrankTimeValue5: '<%= PageLangs.Get("eform004_validate_AttrankTime5","提醒您，您下班時間") %>',
                AttrankTimeValue6: '<%= PageLangs.Get("eform004_validate_AttrankTime6","請先調班為有固定休息時間的班次！") %>',
                WelfareValue: '<%= PageLangs.Get("eform004_validate_Welfare","請附加您今年度的健康檢查申請表！") %>',
                EFLeaveData1: '<%= PageLangs.Get("eform004_validate_EFLeaveData1","提醒您！申請") %>',
                EFLeaveData2: '<%= PageLangs.Get("eform004_validate_EFLeaveData2","請檢附證明！") %>',
                AgentIsFail1: '<%= PageLangs.Get("eform004_validate_AgentIsFail1","於") %>',
                AgentIsFail2: '<%= PageLangs.Get("eform004_validate_AgentIsFail2","請假，請選擇別的職務代理人！") %>',
                IsWelfare: '<%= PageLangs.Get("eform004_validate_IsWelfare","若您符合相關福委會之補助資格，請自行至電子表單/禮金暨專案補助申請單提出申請！") %>',
                NoSetAgent: '<%= PageLangs.Get("eform004_NoSetAgent","無") %>',
                SetAgent: '<%= PageLangs.Get("eform004_SetAgent","有") %>',
                NoApproved: '<%= PageLangs.Get("eform004_NoApproved","簽核中") %>',
                Approved: '<%= PageLangs.Get("eform004_Approved","已歸檔") %>',
                AgentValue: '<%= PageLangs.Get("eform004_validate_Agent","請選擇職務代理人！") %>',
                efAgentValue: '<%= PageLangs.Get("eform004_validate_efAgent","電子代理流程勾選需要請選擇電子表單或WebERP！") %>',
                agentValue1: '<%= PageLangs.Get("eform004_validate_Agent1","您需代理") %>',
                agentValue2: '<%= PageLangs.Get("eform004_validate_Agent2","的工作，請確認是否將代理工作移轉") %>',
                HaveStopDateValue: '<%= PageLangs.Get("eform004_validate_HaveStopDate","已申請離職，不可連續請假！") %>',
                CoCodeInValidValue1: '<%= PageLangs.Get("eform004_validate_CoCodeInValid1","您所屬公司別") %>',
                CoCodeInValidValue2: '<%= PageLangs.Get("eform004_validate_CoCodeInValid2","與表單公司別") %>',
                CoCodeInValidValue3: '<%= PageLangs.Get("eform004_validate_CoCodeInValid3","不符，請切換公司別！") %>',
                YearLeaveFirst: '<%= PageLangs.Get("eform004_YearLeaveFirst","請先休年假！") %>',
                SpecialLeaveFirst: '<%= PageLangs.Get("eform004_SpecialLeaveFirst","請先休特別假！") %>',
                MinLeave1: '<%= PageLangs.Get("eform004_MinLeave1","您的請假剩餘時數") %>',
                MinLeave2: '<%= PageLangs.Get("eform004_MinLeave2","低於請假基本時數") %>',
                MinLeave3: '<%= PageLangs.Get("eform004_MinLeave3","小時，請一次將剩餘時數請完！") %>',
                MinLeave4: '<%= PageLangs.Get("eform004_MinLeave4","請假時數必須>=最小時數") %>',
                MinLeave5: '<%= PageLangs.Get("eform004_MinLeave5","小時") %>',
                rblSetagentValue: '<%= PageLangs.Get("eform004_validate_Setagent","請選擇電子代理流程！") %>',
                ProjectValue: '<%= PageLangs.Get("eform004_validate_Project","請選擇專案資訊！") %>',
                NotDisPreValue: '<%= PageLangs.Get("eform004_validate_NotDisPre","所選假別非自動發起可選之假別！") %>',
                HaveLeaveDataValue: '<%= PageLangs.Get("eform004_validate_HaveLeaveData","已存在請假紀錄！") %>',
            };
        </script>
    </form>
</body>
</html>
