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

        uceFormHeader.FormName = PageLangs.Get("eform177_FormName", "稽核結果通知單");
        hidFormName.Value = PageLangs.Get("eform177_FormName", "稽核結果通知單");
         
        lblFirstStageTitle.Text = PageLangs.Get("eform177_lblFirstStageTitle", "第一階段：稽核室填寫區塊");

        lblTopicTitle.Text = PageLangs.Get("eform177_lblTopicTitle", "主旨");
        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);

        lblAuditTypeTitle.Text = PageLangs.Get("eform177_lblAuditTypeTitle", "稽核類型");

        lblAuditCoCodeTitle.Text = PageLangs.Get("eform177_lblAuditCoCodeTitle", "受查公司");
        atcAuditCoCodeInfo.XDataBindText = atcAuditCoCodeInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditCoName");
        atcAuditCoCodeInfo.XDataBindValue = atcAuditCoCodeInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditCoCode");
        /// 自動完成-取得受查公司的SQL語法
        string CoCode = LoginUser.CoCode;
        var formData = GetFormData<Form177Data>();
        if (formData != null)
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode;
        }

        atcAuditCoCodeInfo.DataSource = srv.GetAuditCoCodeData();
        atcAuditCoCodeInfo.DataBind();
        foreach (AutoCompleteColumn column in atcAuditCoCodeInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform177_atcAuditCoCodeInfo_{0}", column.BaseFieldName), column.Title);
        }

        lblAuditDeptNoTitle.Text = PageLangs.Get("eform177_lblAuditDeptNoTitle", "受查部門");
        atcAuditDeptNoInfo.XDataBindText = atcAuditDeptNoInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditDeptName");
        atcAuditDeptNoInfo.XDataBindValue = atcAuditDeptNoInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditDeptNo");

        // 自動完成-取得受查部門的SQL語法
        atcAuditDeptNoInfo.DataSource = srv.GetAuditDeptNoData(CoCode);
        atcAuditDeptNoInfo.DataBind();
        foreach (AutoCompleteColumn column in atcAuditDeptNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform177_atcAuditDeptNoInfo_{0}", column.BaseFieldName), column.Title);
        }

        lblAuditPeriodTitle.Text = PageLangs.Get("eform177_lblAuditPeriodTitle", "查核期間");
        dtpAuditPeriodStart.XDataBind = dtpAuditPeriodStart.GetBPMBindingString(masterTable);
        dtpAuditPeriodEnd.XDataBind = dtpAuditPeriodEnd.GetBPMBindingString(masterTable);

        lblAuditEmpNoTitle.Text = PageLangs.Get("eform177_lblAuditEmpNoTitle", "受查部門之回覆人");//變數名稱待確認 2024 test


        atcAuditEmpNoInfo.XDataBindText = atcAuditEmpNoInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditEmpName");
        atcAuditEmpNoInfo.XDataBindValue = atcAuditEmpNoInfo.GetBPMBindingString(tableName: masterTable, colName: "AuditEmpNo");

        // 自動完成-取得指定人員的SQL語法
        //string formType = "";//預設不帶入，若表單為暫存/發起，查詢條件帶入人員離職條件
        //為了解決退件時如果該員工已離職，autocomplete會選不到的問題，需確認如何在後端取得退件狀態//2024 test
        //if (Request["did"] != null) formType = "draft";
        //if (Request["tid"] == null && Request["pid"] == null) formType = "apply";

        //atcAuditEmpNoInfo.DataSource = srv.GetAuditEmpNoData(CoCode, formType);//2024 test delete
        //atcAuditEmpNoInfo.DataBind();//2024 test delete
        foreach (AutoCompleteColumn column in atcAuditEmpNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform177_atcAuditEmpNoInfo_{0}", column.BaseFieldName), column.Title);
        }


        lblCycleTypeTitle.Text = PageLangs.Get("eform177_lblCycleTypeTitle", "循環別");

        lblOpMethodTitle.Text = PageLangs.Get("eform177_lblOpMethodTitle", "作業別");
        txtOpMethod.XDataBind = txtOpMethod.GetBPMBindingString(masterTable);

        lblReasonConfirmTitle.Text = PageLangs.Get("eform177_lblReasonConfirmTitle", "查核發現與原因確認");
        txtReasonConfirm.XDataBind = txtReasonConfirm.GetBPMBindingString(masterTable);


        lblRiskGradeTitle.Text = PageLangs.Get("eform177_lblRiskGradeTitle", "風險等級");
        lblRiskTypeTitle.Text = PageLangs.Get("eform177_lblRiskTypeTitle", "風險類型");


        lblReferenceClauseTitle.Text = PageLangs.Get("eform177_lblReferenceClauseTitle", "參照條款");
        txtReferenceClause.XDataBind = txtReferenceClause.GetBPMBindingString(masterTable);

        lblProposedImprovementTitle.Text = PageLangs.Get("eform177_lblProposedImprovementTitle", "建議改善");
        txtProposedImprovement.XDataBind = txtProposedImprovement.GetBPMBindingString(masterTable);

        lblReferenceListTitle.Text = PageLangs.Get("eform177_lblReferenceListTitle", "參照表單單號");
        txtReferenceList.XDataBind = txtReferenceList.GetBPMBindingString(masterTable);



        lblSecondStageTitle.Text = PageLangs.Get("eform177_lblSecondStageTitle", "第二階段：受查單位填寫區塊");

        lblAuditReplyTitle.Text = PageLangs.Get("eform177_lblAuditReplyTitle", "受查說明");
        uctAuditReply.XDataBind = uctAuditReply.GetBPMBindingString(masterTable);

        lblRemedyTitle.Text = PageLangs.Get("eform177_lblRemedyTitle", "矯正措施");
        uctRemedy.XDataBind = uctRemedy.GetBPMBindingString(masterTable);

        lblPreventionTitle.Text = PageLangs.Get("eform177_lblPreventionTitle", "預防機制");
        uctPrevention.XDataBind = uctPrevention.GetBPMBindingString(masterTable);


        lblRemedyScheduleDateTitle.Text = PageLangs.Get("eform177_lblRemedyScheduleDateTitle", "矯正指定完成日");
        lblRemedyScheduleDate.XDataBind = lblRemedyScheduleDate.GetBPMBindingString(masterTable);


        lblThirdStageTitle.Text = PageLangs.Get("eform177_lblThirdStageTitle", "第三階段：稽核室填寫區塊");

        lblRemedyCheckDateTitle.Text = PageLangs.Get("eform177_lblRemedyCheckDateTitle", "矯正覆查日期");
        hidRemedyCheckDate.XDataBind = hidRemedyCheckDate.GetBPMBindingString(masterTable);
        lblRemedyCheckDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidRemedyCheckDate.XDataBind);

        lblRemedyCheckExplainTitle.Text = PageLangs.Get("eform177_lblRemedyCheckExplainTitle", "矯正覆查說明");
        uctRemedyCheckExplain.XDataBind = uctRemedyCheckExplain.GetBPMBindingString(masterTable);

        lblRemedyCheckResultTitle.Text = PageLangs.Get("eform177_lblRemedyCheckResultTitle", "矯正覆查結果");
        lblRemedyCheckResultName.XDataBind = lblRemedyCheckResultName.GetBPMBindingString(masterTable);


        lblPreventionScheduleDateTitle.Text = PageLangs.Get("eform177_lblPreventionScheduleDateTitle", "預計追蹤預防機制成效日期");
        hidPreventionScheduleDate.XDataBind = hidPreventionScheduleDate.GetBPMBindingString(masterTable);
        lblPreventionScheduleDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidPreventionScheduleDate.XDataBind);


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        uceFormFileUpload.IsShowUploader = true;
        uceFormFileUpload.IsShowUploadTime = true;

        Bind(srv);//資料綁定autoComplete

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    /// 
    private void Bind(FRM177Service srv)
    {

        //取得稽核類型
        System.Data.DataTable dtAuditType = srv.GetAuditTypeData();
        foreach (System.Data.DataRow row in dtAuditType.Rows)
        {
            row["CatItemName"] = PageLangs.Get(row["TitleKey"].ToString(), row["CatItemName"].ToString()).ToString();
        }
        rptAuditType.DataSource = dtAuditType;
        rptAuditType.DataBind();

        //取得循環別
        System.Data.DataTable dtCycleType = srv.GetCycleTypeData();
        foreach (System.Data.DataRow row in dtCycleType.Rows)
        {
            row["CatItemName"] = PageLangs.Get(row["TitleKey"].ToString(), row["CatItemName"].ToString()).ToString();
        }
        rptCycleType.DataSource = dtCycleType;
        rptCycleType.DataBind();

        //取得風險等級
        System.Data.DataTable dtRiskType = srv.GetRiskTypeData();
        foreach (System.Data.DataRow row in dtRiskType.Rows)
        {
            row["CatItemName"] = PageLangs.Get(row["TitleKey"].ToString(), row["CatItemName"].ToString()).ToString();
        }
        rptRiskType.DataSource = dtRiskType;
        rptRiskType.DataBind();
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/moment.min.js"></script>
    <script src="../../scripts/eForm/eform177.js?20240806005"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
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
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <aspxform:XTextBox ID="txtTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--稽核類型--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAuditTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB tr-box">
                                <%--AuditType--%>
                                <asp:Repeater ID="rptAuditType" runat="server">
                                    <HeaderTemplate>
                                        <%--<table>--%>
                                        <%--<tr>--%>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <%--  <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">--%>
                                        <div class="form-check form-check-inline d-flex align-items-center ">
                                            <input class="form-check-input" type="checkbox" <%--id='<%# "chkWorkScopeApplyType1_1_" + Container.ItemIndex %>'--%>
                                                name='<%# "chkAuditType_" + (Container.ItemIndex+1) %>' value='<%# Eval("CatItemValue") %>' />
                                            <label class="mr-2" for='<%# "chkAuditType_" + (Container.ItemIndex +1)%>'><%# Eval("CatItemName") %></label>
                                        </div>
                                        <%--</td>--%>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        <%--</tr>--%>
                                        <%--</table>--%>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                        <%--受查公司--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAuditCoCodeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <cc1:AutoComplete ID="atcAuditCoCodeInfo" TextField="COABBV" ValueField="COCODE"
                                    runat="server" SearchField="COCODE,COABBV" OnClientSelectedValueChanged="atcAuditCoCodeInfoValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="COABBV" HorizontalAlign="Center" Width="100px" Title="公司簡稱" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                            <%--受查部門--%>
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAuditDeptNoTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <cc1:AutoComplete ID="atcAuditDeptNoInfo" TextField="DEPTABBV" ValueField="DEPTNO"
                                    runat="server" SearchField="DEPTNO,DEPTABBV" OnClientSelectedValueChanged="atcAuditDeptNoInfoValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" HorizontalAlign="Center" Width="100px" Title="部門代碼" />
                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" HorizontalAlign="Center" Width="100px" Title="部門簡稱" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                        </div>
                        <%--查核期間--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAuditPeriodTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpAuditPeriodStart" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <span class="d-flex align-items-center pl-2 pr-2">~</span>
                                <aspxform:XDateTimePicker ID="dtpAuditPeriodEnd" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>
                        <%--受查部門之回覆人--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAuditEmpNoTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div name="divL" class="col-12 tr-box">
                                    <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="0" id="rblAuditEmpNo0" name="rblAuditEmpNo" onclick="GetAuditEmpNo()">
                                        <label class="form-check-label" for="rblAuditEmpNo0" id="rblAuditEmpNo0Title">
                                            <%= PageLangs.Get("eform177_rblAuditEmpNo0","無") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center  ">
                                        <div class="col-auto">
                                            <input class="form-check-input" type="radio" value="1" id="rblAuditEmpNo1" name="rblAuditEmpNo" onclick="GetAuditEmpNo()">
                                            <label class="form-check-label" for="rblAuditEmpNo1">
                                                <%= PageLangs.Get("eform177_rblAuditEmpNo1","指定人員") %>
                                            </label>
                                        </div>
                                        <%--指定人員AutoComplete--%>
                                        <div class="col-7">
                                            <cc1:AutoComplete ID="atcAuditEmpNoInfo" TextField="EMPNAMEC" ValueField="EMPNO"
                                                runat="server" SearchField="DEPTABBV,EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcAuditEmpNoInfoValueChange">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" HorizontalAlign="Center" Width="100px" Title="部門簡稱" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="100px" Title="工號" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                        <%--循環別--%>
                        <div id="trCycleType" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblCycleTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB tr-box">
                                <%--CycleType--%>
                                <asp:Repeater ID="rptCycleType" runat="server">
                                    <HeaderTemplate>
                                        <%--<table>--%>
                                        <%--<tr>--%>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <%--  <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">--%>
                                        <div class="form-check form-check-inline d-flex align-items-center ">
                                            <input class="form-check-input" type="checkbox" <%--id='<%# "chkWorkScopeApplyType1_1_" + Container.ItemIndex %>'--%>
                                                name='<%# "chkCycleType_" + (Container.ItemIndex+1) %>' value='<%# Eval("CatItemValue") %>' />
                                            <label class="mr-2" for='<%# "chkCycleType_" + (Container.ItemIndex +1)%>'><%# Eval("CatItemName") %></label>
                                        </div>
                                        <%--</td>--%>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        <%--</tr>--%>
                                        <%--</table>--%>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                        <%--作業別--%>
                        <div id="trOpMethod" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblOpMethodTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOpMethod" runat="server" Rows="3" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--查核發現與原因確認--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblReasonConfirmTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtReasonConfirm" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--風險等級--%>
                        <div id="trRiskGrade" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblRiskGradeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div name="divL" class="col-12 tr-box">
                                    <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblRiskGradeValue1" name="rblRiskGrade">
                                        <label class="form-check-label" for="rblRiskGradeValue1">
                                            <%= PageLangs.Get("eform177_rblRiskGradeValue1","高") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblRiskGradeValue2" name="rblRiskGrade">
                                        <label class="form-check-label" for="rblRiskGradeValue2">
                                            <%= PageLangs.Get("eform177_rblRiskGradeValue2","中") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="3" id="rblRiskGradeValue3" name="rblRiskGrade">
                                        <label class="form-check-label" for="rblRiskGradeValue3">
                                            <%= PageLangs.Get("eform177_rblRiskGradeValue3","低") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="4" id="rblRiskGradeValue4" name="rblRiskGrade">
                                        <label class="form-check-label" for="rblRiskGradeValue4">
                                            <%= PageLangs.Get("eform177_rblRiskGradeValue4","提醒") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                        <a href="url" runat="server" id="ReferenceUrl"><%= PageLangs.Get("eform177_ReferenceUrl","風險等級定義與對應呈報主管參照") %></a>

                                    </div>
                                </div>
                            </div>
                        </div>
                        <%--風險類型--%>
                        <div id="trRiskType" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblRiskTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB tr-box">
                                <%--RiskType--%>
                                <asp:Repeater ID="rptRiskType" runat="server">
                                    <HeaderTemplate>
                                        <table>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr>
                                            <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">
                                                <div class="form-check form-check-inline d-flex align-items-center ">
                                                    <input class="form-check-input" type="checkbox" <%--id='<%# "chkWorkScopeApplyType1_1_" + Container.ItemIndex %>'--%>
                                                        name='<%# "chkRiskType_" + (Container.ItemIndex+1) %>' value='<%# Eval("CatItemValue") %>' />
                                                    <label class="mr-2" for='<%# "chkRiskType_" + (Container.ItemIndex +1)%>'><%# Eval("CatItemName") %></label>
                                                </div>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </table>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                        <%--參照條款--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblReferenceClauseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtReferenceClause" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--建議改善--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProposedImprovementTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProposedImprovement" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--參照表單單號--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblReferenceListTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtReferenceList" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--第二階段：受查單位填寫區塊--%>
                    <div id="divSecondStage" class="mt-4 d-none">
                        <%--第二階段：受查單位填寫區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblSecondStageTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--受查說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblAuditReplyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <uc3:ucHtmlText ID="uctAuditReply" runat="server" />
                                <%--<aspxform:XTextBox ID="txtAuditReply" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--矯正措施--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRemedyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="uctRemedy" runat="server" />
                                <%--<aspxform:XTextBox ID="txtRemedy" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--預防機制--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPreventionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="uctPrevention" runat="server" />
                                <%--<aspxform:XTextBox ID="txtPrevention" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--矯正指定完成日--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRemedyScheduleDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblRemedyScheduleDate" runat="server"></aspxform:XLabel>
                                <%--<aspxform:XDateTimePicker ID="dtpRemedyScheduleDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            </div>
                        </div>

                    </div>

                    <%--第三階段：稽核室填寫區塊--%>
                    <div id="divThirdStage" class="mt-4 d-none">
                        <%--第三階段：稽核室填寫區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblThirdStageTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--矯正覆查日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRemedyCheckDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <aspxform:XLabel ID="lblRemedyCheckDateInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidRemedyCheckDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <%--<aspxform:XDateTimePicker ID="dtpRemedyCheckDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            </div>
                        </div>
                        <%--矯正覆查說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRemedyCheckExplainTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <uc3:ucHtmlText ID="uctRemedyCheckExplain" runat="server" />
                                <%--<aspxform:XTextBox ID="txtRemedyCheckExplain" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--矯正覆查結果--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblRemedyCheckResultTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <aspxform:XLabel ID="lblRemedyCheckResultName" runat="server"></aspxform:XLabel>

                                <%--  <div name="divL" class="col-12 tr-box">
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

                                </div>--%>
                            </div>
                        </div>
                        <%--預計追蹤預防機制成效日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPreventionScheduleDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB p-1">
                                <aspxform:XLabel ID="lblPreventionScheduleDateInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidPreventionScheduleDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <%--<aspxform:XDateTimePicker ID="dtpPreventionScheduleDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            </div>
                        </div>

                    </div>

                    <div class="mt-4"></div>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }
            //TOPCO.FnAttachmentsReady = function () {
            //    //if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//退件
            //    TOPCO.showAllAttachDel(false);//關閉刪除檔案
            //    //}
            //}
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
                    lblRemedyScheduleDateTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRemedyScheduleDateTitleErrorValue", "矯正指定完成日為必填！") %>',

                    lblRemedyCheckDateTitleError1Value: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckDateTitleError1Value", "矯正覆查日期為必填！") %>',
                    lblRemedyCheckDateTitleError2Value: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckDateTitleError2Value", "矯正預定完成日不可小於簽核日期！") %>',
                    lblRemedyCheckExplainTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckExplainTitleErrorValue", "矯正覆查說明為必填！") %>',
                    lblRemedyCheckResultTitleErrorValue: '<%= PageLangs.Get("eform177_validate_lblRemedyCheckResultTitleErrorValue", "矯正覆查結果為必填！") %>',
                    lblPreventionScheduleDateTitleError1Value: '<%= PageLangs.Get("eform177_validate_lblPreventionScheduleDateTitle1ErrorValue", "預計追蹤預防機制成效日期為必填！") %>',
                    lblPreventionScheduleDateTitleError2Value: '<%= PageLangs.Get("eform177_validate_lblPreventionScheduleDateTitle2ErrorValue", "預計追蹤預防機制成效日期不可小於簽核日期！") %>',


                };
                init('apply');
                initRadioButton();
                initCheckBox();
                TOPCO.lockRejectForm();//須放在最後避免被解鎖

            });
        </script>
    </form>
</body>
</html>
