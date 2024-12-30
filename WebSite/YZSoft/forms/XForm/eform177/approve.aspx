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
        var srv = new FRM177Service(_dbSrv);
        var masterTable = "FRM177";

        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        var url = string.Format("{0}/{1}", preSiteURL, "BPM/YZSoft/Forms/XForm/eform177/RiskGradeReference.aspx");
        hidPreSiteURL.Value = preSiteURL;
        ReferenceUrl.HRef = url;

        uceFormHeader.FormName = PageLangs.Get("eform177_FormName", "稽核結果通知單");
        hidFormName.Value = PageLangs.Get("eform177_FormName", "稽核結果通知單");

        lblFirstStageTitle.Text = PageLangs.Get("eform177_lblFirstStageTitle", "第一階段：稽核室填寫區塊");

        lblTopicTitle.Text = PageLangs.Get("eform177_lblTopicTitle", "主旨");
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);

        lblAuditTypeTitle.Text = PageLangs.Get("eform177_lblAuditTypeTitle", "稽核類型");
        hidAuditTypeName.XDataBind = hidAuditTypeName.GetBPMBindingString(masterTable);
        lblAuditTypeNameInfo.HiddenExpress = string.Format("javascript('GetFormatSymbol',{0})", hidAuditTypeName.XDataBind);

        lblAuditCoCodeTitle.Text = PageLangs.Get("eform177_lblAuditCoCodeTitle", "受查公司");
        hidAuditCoCode.XDataBind = hidAuditCoCode.GetBPMBindingString(masterTable);
        lblAuditCoName.XDataBind = lblAuditCoName.GetBPMBindingString(masterTable);

        lblAuditDeptNoTitle.Text = PageLangs.Get("eform177_lblAuditDeptNoTitle", "受查部門");
        hidAuditDeptNo.XDataBind = hidAuditDeptNo.GetBPMBindingString(masterTable);
        lblAuditDeptName.XDataBind = lblAuditDeptName.GetBPMBindingString(masterTable);

        lblAuditPeriodTitle.Text = PageLangs.Get("eform177_lblAuditPeriodTitle", "查核期間");
        hidAuditPeriodStart.XDataBind = hidAuditPeriodStart.GetBPMBindingString(masterTable);
        lblAuditPeriodStartInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAuditPeriodStart.XDataBind);

        hidAuditPeriodEnd.XDataBind = hidAuditPeriodEnd.GetBPMBindingString(masterTable);
        lblAuditPeriodEndInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAuditPeriodEnd.XDataBind);

        lblAuditEmpNoTitle.Text = PageLangs.Get("eform177_lblAuditEmpNoTitle", "受查部門之回覆人");
        hidAuditEmpNo.XDataBind = hidAuditEmpNo.GetBPMBindingString(masterTable);
        lblAuditEmpName.XDataBind = lblAuditEmpName.GetBPMBindingString(masterTable);
        lblAuditEmpNameNone.Text = PageLangs.Get("eform177_lblAuditEmpNameNull", "無");

        lblCycleTypeTitle.Text = PageLangs.Get("eform177_lblCycleTypeTitle", "循環別");
        hidCycleTypeName.XDataBind = hidCycleTypeName.GetBPMBindingString(masterTable);
        lblCycleTypeNameInfo.HiddenExpress = string.Format("javascript('GetFormatSymbol',{0})", hidCycleTypeName.XDataBind);

        lblOpMethodTitle.Text = PageLangs.Get("eform177_lblOpMethodTitle", "作業別");
        uctOpMethod.XDataBind = uctOpMethod.GetBPMBindingString(masterTable);

        lblReasonConfirmTitle.Text = PageLangs.Get("eform177_lblReasonConfirmTitle", "查核發現與原因確認");
        uctReasonConfirm.XDataBind = uctReasonConfirm.GetBPMBindingString(masterTable);


        lblRiskGradeTitle.Text = PageLangs.Get("eform177_lblRiskGradeTitle", "風險等級");
        hidRiskGrade.XDataBind = hidRiskGrade.GetBPMBindingString(masterTable);
        lblRiskGradeName.XDataBind = lblRiskGradeName.GetBPMBindingString(masterTable);

        lblRiskTypeTitle.Text = PageLangs.Get("eform177_lblRiskTypeTitle", "風險類型");
        hidRiskTypeName.XDataBind = hidRiskTypeName.GetBPMBindingString(masterTable);
        lblRiskTypeNameInfo.HiddenExpress = string.Format("javascript('GetFormatNewLine',{0})", hidRiskTypeName.XDataBind);

        lblReferenceClauseTitle.Text = PageLangs.Get("eform177_lblReferenceClauseTitle", "參照條款");
        uctReferenceClause.XDataBind = uctReferenceClause.GetBPMBindingString(masterTable);

        lblProposedImprovementTitle.Text = PageLangs.Get("eform177_lblProposedImprovementTitle", "建議改善");
        uctProposedImprovement.XDataBind = uctProposedImprovement.GetBPMBindingString(masterTable);

        lblReferenceListTitle.Text = PageLangs.Get("eform177_lblReferenceListTitle", "參照表單單號");
        lblReferenceList.XDataBind = lblReferenceList.GetBPMBindingString(masterTable);


        //第二階段
        lblSecondStageTitle.Text = PageLangs.Get("eform177_lblSecondStageTitle", "第二階段：受查單位填寫區塊");
        lblAuditReplyTitle.Text = PageLangs.Get("eform177_lblAuditReplyTitle", "受查說明");
        txtAuditReply.XDataBind = txtAuditReply.GetBPMBindingString(masterTable);//受查說明
        uctAuditReply.XDataBind = uctAuditReply.GetBPMBindingString(masterTable);//受查說明

        lblRemedyTitle.Text = PageLangs.Get("eform177_lblRemedyTitle", "矯正措施");
        txtRemedy.XDataBind = txtRemedy.GetBPMBindingString(masterTable);//矯正措施
        uctRemedy.XDataBind = uctRemedy.GetBPMBindingString(masterTable);//矯正措施

        lblPreventionTitle.Text = PageLangs.Get("eform177_lblPreventionTitle", "預防機制");
        txtPrevention.XDataBind = txtPrevention.GetBPMBindingString(masterTable);//預防機制
        uctPrevention.XDataBind = uctPrevention.GetBPMBindingString(masterTable);//預防機制

        lblRemedyScheduleDateTitle.Text = PageLangs.Get("eform177_lblRemedyScheduleDateTitle", "矯正預定完成日");
        if (Array.IndexOf(new string[] { "B" }, GetBPstation()) != -1)
        {
            txtAuditReply.Visible = true;
            uctAuditReply.Visible = false;

            txtRemedy.Visible = true;
            uctRemedy.Visible = false;

            txtPrevention.Visible = true;
            uctPrevention.Visible = false;

            dtpRemedyScheduleDate.Visible = true;
            dtpRemedyScheduleDate.XDataBind = dtpRemedyScheduleDate.GetBPMBindingString(masterTable);//矯正預定完成日
        }
        else
        {
            txtAuditReply.Visible = false;
            uctAuditReply.Visible = true;

            txtRemedy.Visible = false;
            uctRemedy.Visible = true;

            txtPrevention.Visible = false;
            uctPrevention.Visible = true;

            dtpRemedyScheduleDate.Visible = false;
            hidRemedyScheduleDate.XDataBind = hidRemedyScheduleDate.GetBPMBindingString(masterTable);//矯正指定完成日
            lblRemedyScheduleDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidRemedyScheduleDate.XDataBind);
        }


        //第三階段
        lblThirdStageTitle.Text = PageLangs.Get("eform177_lblThirdStageTitle", "第三階段：稽核室填寫區塊");
        lblRemedyCheckDateTitle.Text = PageLangs.Get("eform177_lblRemedyCheckDateTitle", "矯正覆查日期");


        lblRemedyCheckExplainTitle.Text = PageLangs.Get("eform177_lblRemedyCheckExplainTitle", "矯正覆查說明");
        txtRemedyCheckExplain.XDataBind = txtRemedyCheckExplain.GetBPMBindingString(masterTable);//矯正覆查說明
        uctRemedyCheckExplain.XDataBind = uctRemedyCheckExplain.GetBPMBindingString(masterTable);//矯正覆查說明
        lblRemedyCheckResultTitle.Text = PageLangs.Get("eform177_lblRemedyCheckResultTitle", "矯正覆查結果");
        lblRemedyCheckResultName.XDataBind = lblRemedyCheckResultName.GetBPMBindingString(masterTable);//矯正覆查結果

        lblPreventionScheduleDateTitle.Text = PageLangs.Get("eform177_lblPreventionScheduleDateTitle", "預計追蹤預防機制成效日期");
        if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        {
            txtRemedyCheckExplain.Visible = true;
            uctRemedyCheckExplain.Visible = false;

            dtpRemedyCheckDate.Visible = true;
            dtpRemedyCheckDate.XDataBind = dtpRemedyCheckDate.GetBPMBindingString(masterTable);//矯正覆查日期

            lblRemedyCheckResultName.Visible = false;

            dtpPreventionScheduleDate.Visible = true;
            dtpPreventionScheduleDate.XDataBind = dtpPreventionScheduleDate.GetBPMBindingString(masterTable);//預計追蹤預防機制成效日期

        }
        else
        {
            txtRemedyCheckExplain.Visible = false;
            uctRemedyCheckExplain.Visible = true;

            dtpRemedyCheckDate.Visible = false;
            hidRemedyCheckDate.XDataBind = hidRemedyCheckDate.GetBPMBindingString(masterTable);//矯正覆查日期
            lblRemedyCheckDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidRemedyCheckDate.XDataBind);

            lblRemedyCheckResultName.Visible = true;

            dtpPreventionScheduleDate.Visible = false;
            hidPreventionScheduleDate.XDataBind = hidPreventionScheduleDate.GetBPMBindingString(masterTable);//預計追蹤預防機制成效日期
            lblPreventionScheduleDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidPreventionScheduleDate.XDataBind);
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }

        uceFormFileUpload.IsShowUploader = true;
        uceFormFileUpload.IsShowUploadTime = true;
        if (Array.IndexOf(new string[] { "D" }, GetBPstation()) != -1)
        {
            uceFormApply.HasUnderstand = true;//顯示同意和瞭解按鈕
        }
        //檢查是否為稽核人員
        bool checkAuditType = srv.GetCheckAuditEmpNo(LoginUser.CoCode, LoginUser.UserID, LoginUser.UserDeptNo);
        hidAuditType.Value = checkAuditType == true ? "true" : "false";
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/moment.min.js"></script>
    <script src="../../scripts/eForm/eform177.min.js?20241206004"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <%--第一階段：稽核室填寫區塊--%>
                    <div class="mt-4">
                        <%--第一階段：稽核室填寫區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblFirstStageTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--主旨--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <aspxform:XLabel ID="lblTopic" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--稽核類型--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <%--AuditType--%>
                                <aspxform:XTextBox ID="hidAuditTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditTypeNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--受查公司--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditCoCodeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="hidAuditCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditCoName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <%--受查部門--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditDeptNoTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="hidAuditDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditDeptName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--查核期間--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditPeriodTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidAuditPeriodStart" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditPeriodStartInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <span class="d-flex align-items-center pl-2 pr-2">~</span>
                                <aspxform:XTextBox ID="hidAuditPeriodEnd" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditPeriodEndInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--受查部門之回覆人--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditEmpNoTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidAuditEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAuditEmpNameNone" runat="server" CssClass="text-break d-none"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblAuditEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--循環別--%>
                        <div id="trCycleType" class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCycleTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <%--CycleType--%>
                                <aspxform:XLabel ID="lblCycleTypeNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidCycleTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--作業別--%>
                        <div id="trOpMethod" class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblOpMethodTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctOpMethod" runat="server" />
                            </div>
                        </div>
                        <%--查核發現與原因確認--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblReasonConfirmTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctReasonConfirm" runat="server" />
                            </div>
                        </div>
                        <%--風險等級--%>
                        <div id="trRiskGrade" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRiskGradeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidRiskGrade" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblRiskGradeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                    <a href="url" runat="server" id="ReferenceUrl" target="_blank"><%= PageLangs.Get("eform177_ReferenceUrl","風險等級定義與對應呈報主管參照") %></a>
                                </div>
                            </div>
                        </div>
                        <%--風險類型--%>
                        <div id="trRiskType" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRiskTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <%--RiskType--%>
                                <aspxform:XTextBox ID="hidRiskTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblRiskTypeNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--參照條款--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblReferenceClauseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctReferenceClause" runat="server" />
                            </div>
                        </div>
                        <%--建議改善--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProposedImprovementTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctProposedImprovement" runat="server" />
                            </div>
                        </div>
                        <%--參照表單單號--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblReferenceListTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblReferenceList" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>

                    </div>

                    <%--第二階段：受查單位填寫區塊--%>
                    <div id="divSecondStage" class="mt-4">
                        <%--第二階段：受查單位填寫區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <span id="spanSecondStage" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblSecondStageTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--受查說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanlblAuditReply" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblAuditReplyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB  p-2 d-flex align-items-center">
                                <aspxform:XTextBox ID="txtAuditReply" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                <uc3:ucHtmlText ID="uctAuditReply" runat="server" />
                            </div>
                        </div>
                        <%--矯正措施--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanlblRemedy" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblRemedyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2 d-flex align-items-center">
                                <aspxform:XTextBox ID="txtRemedy" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                <uc3:ucHtmlText ID="uctRemedy" runat="server" />
                            </div>
                        </div>
                        <%--預防機制--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanPrevention" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblPreventionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2 d-flex align-items-center">
                                <aspxform:XTextBox ID="txtPrevention" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                <uc3:ucHtmlText ID="uctPrevention" runat="server" />
                            </div>
                        </div>
                        <%--矯正預定完成日--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanRemedyScheduleDate" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblRemedyScheduleDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2">
                                <aspxform:XDateTimePicker ID="dtpRemedyScheduleDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="lblRemedyScheduleDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidRemedyScheduleDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--第三階段：稽核室填寫區塊--%>
                    <div id="divThirdStage" class="mt-4">
                        <%--第三階段：稽核室填寫區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <span id="spanThirdStage" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblThirdStageTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--矯正覆查日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanRemedyCheckDate" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblRemedyCheckDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2">
                                <aspxform:XDateTimePicker ID="dtpRemedyCheckDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="lblRemedyCheckDateInfo" runat="server" CssClass="text-break pl-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidRemedyCheckDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--矯正覆查說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanRemedyCheckExplain" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblRemedyCheckExplainTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2 d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctRemedyCheckExplain" runat="server" />
                                <aspxform:XTextBox ID="txtRemedyCheckExplain" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--矯正覆查結果--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanRemedyCheckResult" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblRemedyCheckResultTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2">
                                <aspxform:XLabel ID="lblRemedyCheckResultName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <div id="divRemedyCheckResult" name="divL" class="col-12 tr-box d-none">
                                    <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="N" id="rblRemedyCheckResultValueN" name="rblRemedyCheckResult">
                                        <label class="form-check-label" for="rblRemedyCheckResultValueN">
                                            <%= PageLangs.Get("eform177_rblRemedyCheckResultValueN","未結案") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="Y" id="rblRemedyCheckResultValueY" name="rblRemedyCheckResult">
                                        <label class="form-check-label" for="rblRemedyCheckResultValueY">
                                            <%= PageLangs.Get("eform177_rblRemedyCheckResultValueY","已結案") %>
                                        </label>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <%--預計追蹤預防機制成效日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanPreventionScheduleDate" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblPreventionScheduleDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-2">
                                <aspxform:XDateTimePicker ID="dtpPreventionScheduleDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="lblPreventionScheduleDateInfo" runat="server" CssClass="text-break pl-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidPreventionScheduleDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>




                    <div class="mt-4"></div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidPreSiteURL" runat="server">
                <input type="hidden" id="hidAuditType" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {

                    PermissionError1Value: '<%= PageLangs.Get("eform177_validate_PermissionError1Value", "提醒您，稽核結果通知單僅能由稽核室相關人員發起，謝謝！") %>',
                    atcAuditDeptNoError1Value: '<%= PageLangs.Get("eform177_validate_atcAuditDeptNoError1Value", "請先選擇受查公司！") %>',

                    lblTopicTitleError1Value: '<%= PageLangs.Get("eform177_validate_lblTopicTitleError1Value", "主旨為必填！") %>',
                    lblAuditTypeTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblAuditTypeTitleErrorValue", "稽核類型為必填！") %>',
                    lblAuditCoCodeTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblAuditCoCodeTitleErrorValue", "受查公司為必填！") %>',
                    lblAuditDeptNoTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblAuditDeptNoTitleErrorValue", "受查部門為必填！") %>',
                    lblAuditPeriodTitleError1Value: '<%= PageLangs.Get("eform177_validate_lblAuditPeriodTitleError1Value", "查核期間為必填！") %>',
                    lblAuditPeriodTitleError2Value: '<%= PageLangs.Get("eform177_validate_lblAuditPeriodTitleError2Value", "查核期間的起始日期不可大於結束日期！") %>',
                    lblAuditEmpNoTitleError1Value: '<%= PageLangs.Get("eform177_validate_lblAuditEmpNoTitleError1Value", "受查部門之回覆人為必填！") %>',
                    lblAuditEmpNoTitleError2Value: '<%= PageLangs.Get("eform177_validate_lblAuditEmpNoTitleError2Value", "若有選擇指定回覆人員時，風險等級無法選擇提醒！") %>',
                    lblCycleTypeTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblCycleTypeTitleErrorValue", "循環別為必填！") %>',
                    lblOpMethodTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblOpMethodTitleErrorValue", "作業別為必填！") %>',
                    lblReasonConfirmTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblReasonConfirmTitleErrorValue", "查核發現與原因確認為必填！") %>',
                    lblRiskGradeTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRiskGradeTitleErrorValue", "風險等級為必填！") %>',
                    lblRiskTypeTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRiskTypeTitleErrorValue", "風險類型為必填！") %>',

                    lblAuditReplyTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblAuditReplyTitleErrorValue", "受查說明為必填！") %>',
                    lblRemedyTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRemedyTitleErrorValue", "矯正措施為必填！") %>',
                    lblPreventionTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblPreventionTitleErrorValue", "預防機制為必填！") %>',
                    lblRemedyScheduleDateTitle1: '<%= PageLangs.Get("eform177_validate_lblRemedyScheduleDateTitle1", "矯正預定完成日為必填！") %>',
                    lblRemedyScheduleDateTitle2: '<%= PageLangs.Get("eform177_validate_lblRemedyScheduleDateTitle2", "矯正預定完成日不可小於簽核日期！") %>',

                    lblRemedyCheckDateTitle1: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckDateTitle1", "矯正覆查日期為必填！") %>',
                    lblRemedyCheckExplainTitle: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckExplainTitle", "矯正覆查說明為必填！") %>',
                    lblRemedyCheckResultTitle: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckResultTitle", "矯正覆查結果為必填！") %>',
                    lblPreventionScheduleDateTitle1: '<%= PageLangs.Get("eform177_validate_lblPreventionScheduleDateTitle1", "預計追蹤預防機制成效日期為必填！") %>',
                    lblPreventionScheduleDateTitle2: '<%= PageLangs.Get("eform177_validate_lblPreventionScheduleDateTitle2", "預計追蹤預防機制成效日期不可小於簽核日期！") %>',


                };
                init('approve');
                initRadioButton();
            });
            TOPCO.FnAfterRecedeBackOptions = function () {
                initReturnSteps(); //指定退件人篩選 
            };
            //檔案刪除控制
            TOPCO.FnAttachmentsReady = function () {
                TOPCO.showAllAttachDel(false);
            }
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
