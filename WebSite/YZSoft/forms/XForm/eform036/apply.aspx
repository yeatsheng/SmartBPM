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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform036/UcAtcCostCentre.ascx" TagPrefix="uc3" TagName="UcAtcCostCentre" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform036/UcAtcDocType.ascx" TagPrefix="uc3" TagName="UcAtcDocType" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM036";
        var d1Table = "FRM036_D1";
        var d2Table = "FRM036_D2";
        var srv = new FRM036Service(_dbSrv);

        hidCoCode.Value = LoginUser.CoCode;

        ddlSystemId.DataSource = srv.GetSystem(LoginUser.CoCode);
        ddlSystemId.DataBind();
        ddlSystemId.Items.Insert(0, "");

        ddlPlatFormId.DataSource = srv.GetPlatForm(LoginUser.CoCode);
        ddlPlatFormId.DataBind();
        ddlPlatFormId.Items.Insert(0, new ListItem(PageLangs.Get("EForm_Msg_PleaseSelect1","請選擇..."), ""));


        UcAtcSource.CoCode = LoginUser.CoCode;
        UcAtcSource.DataBind();
        UcAtcChange.CoCode = LoginUser.CoCode;
        UcAtcChange.DataBind();


        //登入者為建越公司人員，動態加入建越工程日誌選項
        if (LoginUser.CoCode.Equals("H"))
            rblReportClass.Items.Add(new ListItem("建越工程日誌", "3"));

        //登入者為蘇州崇越人員，動態加入蘇州工程日誌選項
        if (LoginUser.CoCode.Equals("Z"))
            rblReportClass.Items.Add(new ListItem("蘇州工程日誌", "4"));

        //登入者為光宇公司人員，動態加入光宇工程日誌選項
        if(LoginUser.CoCode.Equals("J23"))
            rblReportClass.Items.Add(new ListItem("光宇工程日誌", "3"));

        // 多國語處理
        InitializeLang();

        ddlSystemId.XDataBind = ddlSystemId.GetBPMBindingString(masterTable);
        hidSystemName.XDataBind = hidSystemName.GetBPMBindingString(masterTable);
        hidFinishDate.XDataBind = hidFinishDate.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
        rblReportClass.XDataBind = rblReportClass.GetBPMBindingString(masterTable);
        hidReportClassName.XDataBind = hidReportClassName.GetBPMBindingString(masterTable);
        ddlPlatFormId.XDataBind = ddlPlatFormId.GetBPMBindingString(masterTable);
        hidPlatFormName.XDataBind = hidPlatFormName.GetBPMBindingString(masterTable);

        //ddlSystemId.HiddenExpress = string.Format("javascript('GetDocType',{0})", ddlSystemId.XDataBind);

        hidSystemName.HiddenExpress = string.Format("javascript('SystemValueChange',{0})", ddlSystemId.XDataBind);
        //hidReportClassName.Express = string.Format("javascript('ReportClassValueChange',{0})", rblReportClass.XDataBind);
        hidReportClassName.HiddenExpress = string.Format("javascript('ReportClassValueChange',{0})", rblReportClass.XDataBind);
        txtPlatFormName.HiddenExpress = string.Format("javascript('ControlTypeValueChange',{0})", ddlPlatFormId.XDataBind);
        hidPlatFormName.HiddenExpress = string.Format("javascript('PlatValueChange',{0})", ddlPlatFormId.XDataBind);

        ucSelectCoSign.DialogSource = srv.GetCoSign(LoginUser.CoCode);

        tableD1.SetGridAttr(d1Table);
        hidFormCoCode.XDataBind = hidFormCoCode.GetBPMBindingString(d1Table);
        hidFormDocNo.XDataBind = hidFormDocNo.GetBPMBindingString(d1Table);
        hidFormFolio.XDataBind = hidFormFolio.GetBPMBindingString(d1Table);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(d1Table);
        hidProjectNo.XDataBind = hidProjectNo.GetBPMBindingString(d1Table);
        lblChangeInfo.XDataBind = lblChangeInfo.GetBPMBindingString(d1Table);
        hidOldDocDate.XDataBind = hidOldDocDate.GetBPMBindingString(d1Table);
        hidNewDocDate.XDataBind = hidNewDocDate.GetBPMBindingString(d1Table);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(d1Table);
        hidDocTypeName.XDataBind = hidDocTypeName.GetBPMBindingString(d1Table);
        hidReportNo.XDataBind = hidReportNo.GetBPMBindingString(d1Table);
        hidReportDesc.XDataBind = hidReportDesc.GetBPMBindingString(d1Table);
        tableD2.SetGridAttr(d2Table);
        ddlChangeColumnType.XDataBind = ddlChangeColumnType.GetBPMBindingString(d2Table);
        hidChangeColumnName.XDataBind = hidChangeColumnName.GetBPMBindingString(d2Table);
        hidChangeColumnKey.XDataBind = hidChangeColumnKey.GetBPMBindingString(d2Table);
        hidOldCDeptNo.XDataBind = hidOldCDeptNo.GetBPMBindingString(d2Table);
        hidOldCDeptAbbv.XDataBind = hidOldCDeptAbbv.GetBPMBindingString(d2Table);
        hidNewCDeptNo.XDataBind = hidNewCDeptNo.GetBPMBindingString(d2Table);
        hidNewCDeptAbbv.XDataBind = hidNewCDeptAbbv.GetBPMBindingString(d2Table);

        txtSource.XDataBind = txtSource.GetBPMBindingString(d2Table);
        txtChange.XDataBind = txtChange.GetBPMBindingString(d2Table);
        ddlSourceData.XDataBind = ddlSourceData.GetBPMBindingString(d2Table);
        ddlChangeData.XDataBind = ddlChangeData.GetBPMBindingString(d2Table);

        hidOldJobType.XDataBind = hidOldJobType.GetBPMBindingString(d2Table);
        hidNewJobType.XDataBind = hidNewJobType.GetBPMBindingString(d2Table);
        ddlOldWorkType.XDataBind = ddlOldWorkType.GetBPMBindingString(d2Table);
        hidNewWorkType.XDataBind = hidNewWorkType.GetBPMBindingString(d2Table);
        hidOldWeek.XDataBind = hidOldWeek.GetBPMBindingString(d2Table);
        hidNewWeek.XDataBind = hidNewWeek.GetBPMBindingString(d2Table);
        hidOldProjectNo.XDataBind = hidOldProjectNo.GetBPMBindingString(d2Table);
        hidNewProjectNo.XDataBind = hidNewProjectNo.GetBPMBindingString(d2Table);
        hidNewSetNo.XDataBind = hidNewSetNo.GetBPMBindingString(d2Table);
        hidReportSeriNo.XDataBind = hidReportSeriNo.GetBPMBindingString(d2Table);
        hidReportSeq.XDataBind = hidReportSeq.GetBPMBindingString(d2Table);
        hidFormDocNoD.XDataBind = hidFormDocNoD.GetBPMBindingString(d2Table);
        hidDocTypeD.XDataBind = hidDocTypeD.GetBPMBindingString(d2Table);





        txtSource.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"TextBox\")", ddlChangeColumnType.XDataBind);
        lblSource.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"Label\")", ddlChangeColumnType.XDataBind);
        rblSource.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"Radio\")", ddlChangeColumnType.XDataBind);
        chkSource.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"Check\")", ddlChangeColumnType.XDataBind);
        //dtpSource.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"CalendarPicker\")", ddlChangeColumnType.XDataBind);
        ddlSourceData.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"DropDownList\")", ddlChangeColumnType.XDataBind);
        txtChange.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"TextBox\")", ddlChangeColumnType.XDataBind);
        lblChange.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"Label\")", ddlChangeColumnType.XDataBind);
        rblChange.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"Radio\")", ddlChangeColumnType.XDataBind);
        chkChange.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"Check\")", ddlChangeColumnType.XDataBind);
        ddlChangeData.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"DropDownList\")", ddlChangeColumnType.XDataBind);
        hidChangeColumnName.HiddenExpress = string.Format("javascript('ChangeColumnTypeValueChange',{0})", ddlChangeColumnType.XDataBind);
        hidChangeColumnKey.HiddenExpress = string.Format("javascript('ChangeColumnTypeValueChange1',{0})", ddlChangeColumnType.XDataBind);
        hidFormDocNoD.HiddenExpress = string.Format("javascript('ChangeColumnTypeValueChange2',{0})", ddlChangeColumnType.XDataBind);
        hidDocTypeD.HiddenExpress = string.Format("javascript('ChangeColumnTypeValueChange3',{0})", ddlChangeColumnType.XDataBind);

        ddlOldWorkType.HiddenExpress = string.Format("javascript('SourceValueChange',{0},'')", ddlSourceData.XDataBind);
        if (LoginUser.CoCode.Equals("Z"))
            ddlSourceData3.HiddenExpress = string.Format("javascript('SourceValueChange1',{0})", ddlOldWorkType.XDataBind);
        else
            ddlSourceData3.HiddenExpress = string.Format("javascript('SourceValueChange1',{0})", ddlSourceData.XDataBind);
        ddlNewWorkType0.HiddenExpress = string.Format("javascript('ChangeValueChange',{0})", ddlChangeData.XDataBind);

        hidOldJobType.Express = string.Format("javascript('JobTypeValueChange',{0})", ddlSourceData.XDataBind);
        hidOldJobType.HiddenExpress = string.Format("javascript('JobTypeValueChange',{0})", ddlSourceData.XDataBind);
        hidSourceData1.Express = string.Format("javascript('SourceTextValueChange',{0})", ddlSourceData.XDataBind);
        hidSourceData1.HiddenExpress = string.Format("javascript('SourceTextValueChange',{0})", ddlSourceData.XDataBind);
        hidData.Express = string.Format("javascript('SourceTextValueChange1',{0})", ddlSourceData.XDataBind);
        hidData.HiddenExpress = string.Format("javascript('SourceTextValueChange1',{0})", ddlSourceData.XDataBind);
        hidReportSeriNo.HiddenExpress = string.Format("javascript('SerinoSeqValueGet',{0},\"serino\")", ddlSourceData.XDataBind);
        hidReportSeq.HiddenExpress = string.Format("javascript('SerinoSeqValueGet',{0},\"seq\")", ddlSourceData.XDataBind);
        hidSourceData2.Express = string.Format("javascript('OldWorkTypeValueChange',{0})", ddlOldWorkType.XDataBind);
        hidSourceData2.HiddenExpress = string.Format("javascript('OldWorkTypeValueChange',{0})", ddlOldWorkType.XDataBind);
        hidNewJobType.Express = string.Format("javascript('JobTypeValueChange',{0})", ddlChangeData.XDataBind);
        hidNewJobType.HiddenExpress = string.Format("javascript('JobTypeValueChange',{0})", ddlChangeData.XDataBind);
        hidChangeData1.Express = string.Format("javascript('ChangeTextValueChange',{0})", ddlChangeData.XDataBind);
        hidChangeData1.HiddenExpress = string.Format("javascript('ChangeTextValueChange',{0})", ddlChangeData.XDataBind);
        hidNewWeek.Express = string.Format("javascript('NewWeekValueChange',{0})", ddlChangeData.XDataBind);
        hidNewWeek.HiddenExpress = string.Format("javascript('NewWeekValueChange',{0})", ddlChangeData.XDataBind);
        hidNewProjectNo.Express = string.Format("javascript('NewProjectValueChange',{0})", ddlChangeData.XDataBind);
        hidNewProjectNo.HiddenExpress = string.Format("javascript('NewProjectValueChange',{0})", ddlChangeData.XDataBind);

        hidSourceData1.XDataBind = hidSourceData1.GetBPMBindingString(d2Table);
        hidSourceData2.XDataBind = hidSourceData2.GetBPMBindingString(d2Table);
        ddlSourceData3.XDataBind = ddlSourceData3.GetBPMBindingString(d2Table);
        hidChangeData1.XDataBind = hidChangeData1.GetBPMBindingString(d2Table);
        hidChangeData2.XDataBind = hidChangeData2.GetBPMBindingString(d2Table);
        ddlChangeData3.XDataBind = ddlChangeData3.GetBPMBindingString(d2Table);

        hidData.XDataBind = hidData.GetBPMBindingString(d2Table);

        lblData.HiddenExpress = string.Format("javascript('ToHtmlbr',{0})", hidData.XDataBind);
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("EFormName_036", "資料異動申請單");
        lblSystemTitle.Text = PageLangs.Get("EForm031_SysClass", "系統類別");
        lblGistTitle.Text = PageLangs.Get("EForm031_Gist", "主旨");
        lblRemarkTitle.Text = PageLangs.Get("EForm036_Remark", "原因說明");
        lblDateTitle.Text = PageLangs.Get("EForm036_ChangeDate", "欲調整日期");
        lblWeekTitle.Text = PageLangs.Get("EForm036_ChangeWeek", "欲調整週數");
        ucSelectCoSign.DialogBtnText = PageLangs.Get("EForm005_staff unit", "會簽幕僚單位");
        btnAddD2.Text = PageLangs.Get("EForm036_AddApply", "加入異動資料");
        foreach (ListItem listItem in ddlSystemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm036_SysClass_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlPlatFormId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm036_PlatForm_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblReportClass.Items)
        {
            if (listItem.Value.Equals("3"))
                listItem.Text = PageLangs.Get("EForm036_Report_" + LoginUser.CoCode, PageLangs.Get(string.Format("EForm036_Report_{0}", listItem.Value), listItem.Text));
            else
                listItem.Text = PageLangs.Get(string.Format("EForm036_Report_{0}", listItem.Value), listItem.Text);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform036.min.js?20241216001"></script>

    <style>
        .btnStyle{
            width:122px;
            height:38px;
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-12 ContentB bg-gray fw-bolder">
                            <%=PageLangs.Get("EForm036_StepA", "Step 1. 依需求選取系統類別")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblSystemTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlSystemId" DataValueField="SystemId" DataTextField="SystemName" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidSystemName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm036_FinishDate", "需求完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <%--<aspxform:XDateTimePicker ID="dtpFinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            <div class="DateElement">
                                <span class="datepicker-toggle">
                                    <span class="datepicker-toggle-button"></span>
                                    <input id="dtpFinishDate" type="date" class="datepicker-input" show-button-bar="false" onchange="SetDate(this)">
                                </span>
                            </div>
                            <aspxform:XTextBox ID="hidFinishDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="col-12 ContentB bg-gray fw-bolder">
                            <%=PageLangs.Get("EForm036_StepB", "Step 2. 填寫異動主旨與說明")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblGistTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRemarkTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="1000"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div id="divStep3" class="row TBborder mt-4 d-none">
                        <div class="col-12 ContentB bg-gray fw-bolder">
                            <%=PageLangs.Get("EForm036_StepC", "Step 3. 填寫異動內容")%>
                        </div>
                    </div>
                    <div>
                        <div class="row TBborder EForm d-none">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_EFormID", "表單類別")%>
                            </div>
                            <div class="col-10 ContentB" id="divAtcDocType">
                                <uc3:UcAtcDocType runat="server" ID="UcAtcDocType" />
                            </div>
                        </div>
                        <div class="row TBborder EForm d-none">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_EF_DocID", "表單編號")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XTextBox ID="txtFormInstID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EFormApplyDate", "表單發起日")%>
                            </div>
                            <div class="col-6 ContentB">
                                <div class="DateChange DateElement">
                                    <span class="datepicker-toggle">
                                        <span class="datepicker-toggle-button"></span>
                                        <input id="dtpStartDate" type="date" class="datepicker-input" show-button-bar="false" onchange="SetNewDate(this)">
                                    </span>
                                </div>
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <div class="DateChange DateElement">
                                    <span class="datepicker-toggle">
                                        <span class="datepicker-toggle-button"></span>
                                        <input id="dtpEndDate" type="date" class="datepicker-input" show-button-bar="false" onchange="SetNewDate(this)">
                                    </span>
                                </div>
                                <button class="btn btn-secondary" type="button" onclick="GetFormData();"><%=PageLangs.Get("Query", "查詢")%></button>
                            </div>
                        </div>
                        <div class="row TBborder Report d-none">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_ReportClass", "日/週報")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblReportClass" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="日報" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="週報"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidReportClassName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divWeekNoShow" class="row TBborder Report d-none">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblDateTitle" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblWeekTitle" runat="server" CssClass="d-none"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="DateChange DateElement">
                                    <span class="datepicker-toggle">
                                        <span class="datepicker-toggle-button"></span>
                                        <input id="dtpReportDate" type="date" class="datepicker-input" show-button-bar="false">
                                    </span>
                                </div>
                                <aspxform:XDropDownList ID="ddlWeek" runat="server" CssClass="w-50 d-none"></aspxform:XDropDownList>
                                <button class="btn btn-secondary" type="button" onclick="GetFormData();"><%=PageLangs.Get("Query", "查詢")%></button>
                            </div>
                        </div>
                        <div class="row TBborder ERPTT d-none">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlPlatFormId" DataValueField="PlatFormId" DataTextField="PlatFormName" runat="server" CssClass="w-50"></aspxform:XDropDownList>
                                <aspxform:XTextBox ID="txtPlatFormName" runat="server" CssClass="w-50 pl-3" BorderColor="#DCDCDC" BorderWidth="1" onchange="SetPlatFormName(this)"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidPlatFormName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divData" class="row TBborder TitleTleft d-none">
                            <div id="divD1" class="col-12 d-none">
                                <table id="tableData" class="table table-bordered">
                                    <tr class="table-secondary">
                                            <td>
                                                <span class="fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "原資料(請依查詢結果選擇異動表單)")%></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <div id="divNoData" class="col-12 d-none">
                                                    <p class="ListText font-red text-center">
                                                        <%=PageLangs.Get("NoData", "查無資料！")%>
                                                    </p>
                                                </div>
                                                <div id="divFormData">
                                                    <aspxform:XDropDownList ID="ddlFormInstID" runat="server" CssClass="w-75"></aspxform:XDropDownList>
                                                    <button class="btn btn-secondary" type="button" onclick="addD1Row();"><%=PageLangs.Get("EForm036_Choose", "選擇")%></button>
                                                    <div id="divworkitem" class="d-none" runat="server"></div>
                                                    <div id="divworktype" class="d-none" runat="server"></div>
                                                    <div id="divprojdata" class="d-none"></div>
                                                </div>
                                            </td>
                                        </tr>
                                </table>
                                <table class="table table-bordered" id="tableD1" runat="server">
                                    <thead class="table-secondary">
                                        <tr class="table-warning">
                                            <td class="d-none"></td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-12">
                                                        <span class="font-red">*</span>
                                                        <span class="fw-bolder"><%=PageLangs.Get("EForm036_ChangeData", "異動資料")%></span>
                                                        <span id="weberpexp" class="d-none"><%=PageLangs.Get("EForm036_ChangeDataInfo", "(成本中心異動, 將提報原始及異動後之單位主管簽核)")%></span>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="d-none">
                                                <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                            <td style="padding:0px 0px 0px 0px;">
                                                <div id="divChangeInfo" class="row bg-yellow" style="margin-left:2px;margin-right:2px;">
                                                    <div class="col-12 pt-2 pb-2">
                                                        <button class="btn btn-danger" style="height: 38px;" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("EForm036_Remove", "移除")%></button>
                                                        <aspxform:XLabel ID="lblChangeInfo" runat="server"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidOldDocDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidNewDocDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidDocType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidDocTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidReportNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidReportDesc" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidFormCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidFormDocNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidFormFolio" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidOldWeekNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidProjectNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <div id="divdata" class="d-none"></div>   
                                                    </div>
                                                </div>
                                                <table class="table table-bordered h-100" id="tableD2" runat="server">
                                                    <thead class="table-secondary">
                                                        <tr>
                                                            <td class="table-warning" style="width:4%;"></td>
                                                            <td class="table-warning fw-bolder text-center w-15"><%=PageLangs.Get("EForm036_ChangeColumn", "異動欄位")%></td>
                                                            <td class="table-secondary fw-bolder text-center" style="width:38%;"><%=PageLangs.Get("EForm036_OriginalData", "原始資料")%></td>
                                                            <td class="table-danger fw-bolder text-center" style="width:38%;"><%=PageLangs.Get("EForm036_ChangeData", "異動資料")%></td>
                                                            <td></td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <tr>
                                                            <td class="bg-yellow align-middle">
                                                                <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                            <td class="bg-yellow">
                                                                <aspxform:XDropDownList ID="ddlChangeColumnType" runat="server"></aspxform:XDropDownList>
                                                                <aspxform:XTextBox ID="txtChangeColumnName" runat="server" CssClass="w-100 d-none" BorderColor="#DCDCDC" BorderWidth="1" onchange="SetChangeColumnName(this)"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidChangeColumnName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidChangeColumnKey" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                            </td>
                                                            <td class="table-light">
                                                                <aspxform:XTextBox ID="txtSource" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" onchange="SetSourceData(this)"></aspxform:XTextBox>
                                                                <aspxform:XLabel ID="lblSource" runat="server" Text=""></aspxform:XLabel>
                                                                <aspxform:XTextBox ID="hidData" runat="server" HiddenInput="true" TextMode="MultiLine"></aspxform:XTextBox>
                                                                <aspxform:XLabel ID="lblData" runat="server" Text=""></aspxform:XLabel>
                                                                <aspxform:XDropDownList ID="ddlSourceData" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                                                <aspxform:XRadioButtonList ID="rblSource" runat="server" RepeatDirection="Horizontal">
                                                                </aspxform:XRadioButtonList>
                                                                <aspxform:XCheckBox ID="chkSource" runat="server" Value="" Text="" />
                                                                <div id="divAtcSourceData">
                                                                    <uc3:UcAtcCostCentre runat="server" ID="UcAtcSource" />
                                                                </div>

                                                                <div class="DateSource DateElement d-none">
                                                                    <span class="datepicker-toggle">
                                                                        <span class="datepicker-toggle-button"></span>
                                                                        <input id="dtpSource" type="date" class="datepicker-input" show-button-bar="false" onchange="SetOldDate(this)">
                                                                    </span>
                                                                </div>

                                                                <aspxform:XDropDownList ID="ddlOldWorkType" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                                                <aspxform:XDropDownList ID="ddlSourceData3" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                                                <aspxform:XTextBox ID="hidSourceData1" runat="server" HiddenInput="true" TextMode="MultiLine"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidSourceData2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidOldCDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidOldCDeptAbbv" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidOldJobType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidOldWeek" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidOldProjectNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidReportSeriNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidReportSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidFormDocNoD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidDocTypeD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                            </td>
                                                            <td class="bg-red">
                                                                <aspxform:XTextBox ID="txtChange" runat="server" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" onchange="SetChangeData(this)"></aspxform:XTextBox>
                                                                <aspxform:XLabel ID="lblChange" runat="server" Text=""></aspxform:XLabel>
                                                                <aspxform:XDropDownList ID="ddlChangeData" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                                                <aspxform:XRadioButtonList ID="rblChange" runat="server" RepeatDirection="Horizontal">
                                                                </aspxform:XRadioButtonList>
                                                                <aspxform:XCheckBox ID="chkChange" runat="server" Value="" Text="" />
                                                                <div id="divAtcChangeData">
                                                                    <uc3:UcAtcCostCentre runat="server" ID="UcAtcChange" />
                                                                </div>

                                                                <div class="DateChange DateElement d-none">
                                                                    <span class="datepicker-toggle">
                                                                        <span class="datepicker-toggle-button"></span>
                                                                        <input id="dtpChange" type="date" class="datepicker-input" show-button-bar="false" onchange="SetNewDate(this)">
                                                                    </span>
                                                                </div>


                                                                <aspxform:XDropDownList ID="ddlNewWorkType0" runat="server" CssClass="w-100" onchange="SetNewWTValue(this)"></aspxform:XDropDownList>
                                                                <aspxform:XDropDownList ID="ddlChangeData3" runat="server" CssClass="w-100 d-none"></aspxform:XDropDownList>
                                                                <aspxform:XTextBox ID="hidChangeData1" runat="server" HiddenInput="true" TextMode="MultiLine"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidChangeData2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewCDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewCDeptAbbv" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewJobType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewWorkType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewWeek" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewProjectNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidNewSetNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                            </td>
                                                            <td class="align-middle">
                                                                <a onclick="TOPCO.deleteblock('FRM036_D2',this)" style="cursor: pointer;">
                                                                    <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                                </a>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                    <tfoot>
                                                        <tr id="tradd" class="text-center">
                                                            <td colspan="5">
                                                                <aspxform:XAddBlockButton ID="btnAddD2" CssClass="btn btn-secondary btnStyle" runat="server" TableName="FRM036_D2" DataSource="Topco_BPM"></aspxform:XAddBlockButton>
                                                            </td>
                                                        </tr>
                                                    </tfoot>
                                                </table>
                                            </td>
                                        </tr>
                                    </tbody>
                                    <tfoot>
                                    </tfoot>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform011_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_A", "1.原因說明欄請詳填修改理由。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_B", "2.選取表單異動時，")%><span class="fw-bolder"><%=PageLangs.Get("EForm036_Remark_C", "僅能異動自己發起且已歸檔的表單")%></span><%=PageLangs.Get("EForm036_Remark_D", "，可透過查詢功能查詢欲異動的表單，並選擇為異動資料。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_E", "3.選取表單異動時，此資料異動申請除原應簽核人員外，另將送至原表單的簽核人員進行簽核。")%>
                            </p>
                        </div>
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
                <input type="hidden" id="hidStatus" value="Temp">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                var now = new Date(); //當前日期
                var today = formatInputDate(now);

                TOPCO.lockRejectForm();

                if (YZSoft.LoginUser.CoCode === 'H' || YZSoft.LoginUser.CoCode === 'J23' || YZSoft.LoginUser.CoCode === 'Z') {
                    if (YZSoft.LoginUser.CoCode === 'H' || YZSoft.LoginUser.CoCode === 'J23')
                        GetAllWorkItemData();
                    GetAllWorkTypeData();
                }

                var master = agent.FormTablesByName.FRM036.Rows[0];
                var systemid = master['SystemId'];
                var systemsubid = master['ReportClass'];
                var platformid = master['PlatFormId'];
                var finishdate = master['FinishDate'];
                var d1length = agent.FormTablesByName.FRM036_D1.Rows.length;
                var d2length = agent.FormTablesByName.FRM036_D2.Rows.length;
                var changecolumn = [];
                var changecolumnname = [];
                var sourcedata1 = [];
                var sourcedata2 = [];
                var sourcedata3 = [];
                var changedata1 = [];
                var changedata3 = [];
                var oldjobtype = [];
                var oldworktype = [];
                var newjobtype = [];
                var newworktype = [];
                var newweek = [];
                var newproj = [];
                var newsetno = [];
                var reportserino = [];
                var reportseq = [];
                if (finishdate === undefined || undefined === '') {
                    $('#dtpFinishDate').val(today.replaceAll("/", "-"));
                    $('#hidFinishDate input').val(today);
                }
                else {
                    $('#dtpFinishDate').val(formatInputDate(new Date(finishdate)).replaceAll("/", "-"));
                }
                $('input[name="btnAddD2"]').attr('onclick', 'GetControl(this)');
                if ((systemid === '0' || systemid === '6') && platformid === '0')
                    $('#txtPlatFormName input').val(master['PlatFormName']);
                if (d1length > 0) {
                    //GetDocType(agent.FormTablesByName.FRM036.Rows[0]['SystemId'], YZSoft.LoginUser.CoCode, '', '', true);
                    if (systemid === '2' || systemid === '1' || systemid === '4')
                        GetFormData(agent.FormTablesByName.FRM036.Rows[0]['DocType'], 'Y', true);                    

                    if (systemid === '3') {
                        if (systemsubid == '3' || systemsubid == '4') {
                            for (var i = 0; i < d1length; i++) {
                                var row = agent.FormTablesByName.FRM036_D1.Rows[i];
                                var projdate = row['OldDocDate'];
                                var projno = row['ProjectNo'];
                                var reportno = row['ReportNo'];
                                GetProjData(projdate, '暫存載入', true);
                                GetWorkData(projdate, projno, $("div[id=divdata]").eq(i), reportno, true);
                            }           
                        }       
                    }
                }
                if (d2length > 0) {
                    for (var i = 0; i < d2length; i++) {
                        var row = agent.FormTablesByName.FRM036_D2.Rows[i];
                        changecolumn.push(row['ChangeColumnType']);
                        changecolumnname.push(row['ChangeColumnName']);
                        sourcedata1.push(row['SourceData1']);
                        sourcedata2.push(row['SourceData2']);
                        sourcedata3.push(row['SourceData3']);
                        changedata1.push(row['ChangeData1']);
                        changedata3.push(row['ChangeData3']);
                        oldjobtype.push(row['OldJobType']);
                        oldworktype.push(row['OldWorkType']);
                        newjobtype.push(row['NewJobType']);
                        newworktype.push(row['NewWorkType']);
                        newweek.push(row['NewWeek']);
                        newproj.push(row['NewProjectNo']);
                        newsetno.push(row['NewSetNo']);
                        reportserino.push(row['ReportSeriNo']);
                        reportseq.push(row['ReportSeq']);
                    }
                    GetControl($('#tableD2'), changecolumn, changecolumnname, sourcedata1, sourcedata2, sourcedata3, changedata1, changedata3, oldjobtype, newjobtype, oldworktype, newworktype, newweek, newproj, systemid, systemsubid, reportserino, reportseq, newsetno, true);
                }
            });
            validateMsg = {
                FormSameValue: '<%= PageLangs.Get("EForm036_Msg_30","該表單已經選擇過！") %>',
                ReportSameValue: '<%= PageLangs.Get("EForm036_Msg_26","該日報已經選擇過！") %>',
                WeekReportSameValue: '<%= PageLangs.Get("EForm036_Msg_40","該週報已經選擇過！") %>',
                ddlSystemValue: '<%= PageLangs.Get("EForm036_Msg_36","系統類別為必填！") %>',
                txtGistValue: '<%= PageLangs.Get("EForm036_Msg_37","主旨為必填！") %>',
                txtRemarkValue: '<%= PageLangs.Get("EForm036_Msg_38","原因說明為必填！") %>',
                SameValue: '<%= PageLangs.Get("EForm036_validate_Same","原始資料與異動資料不可相同！") %>',
                ChooseDataValue: '<%= PageLangs.Get("EForm036_validate_Choose","請選擇異動資料！") %>',
                NoChooseDataValue: '<%= PageLangs.Get("eform036_validate_NoChooseData","請選擇要異動的資料！") %>',
                Choose: '<%= PageLangs.Get("EForm_Msg_PleaseSelect1","請選擇...") %>',
                NoChoose: '<%= PageLangs.Get("EForm036_validate_NoChoose","請選擇表單！") %>',
                the: '<%= PageLangs.Get("the","第") %>',
                Number: '<%= PageLangs.Get("EForm036_validate_Number","組編號") %>',
                CompletedValue: '<%= PageLangs.Get("EForm036_validate_Completed","原始資料與異動資料必須填寫完整！") %>',
                ddlNoDataValue: '<%= PageLangs.Get("eform039_validate_NoData","無資料！") %>',
                NoChangeName: '<%= PageLangs.Get("eform036_validate_NoChangeName","異動欄位為必填！") %>',
                SameChangeName: '<%= PageLangs.Get("eform036_validate_SameChangeName","異動欄位不能重複！") %>',
                gistMaxLen: '<%= PageLangs.Get("eform036_validate_gistMaxLen","主旨的輸入上限為100，您目前的輸入為：") %>',
                remarkMaxLen: '<%= PageLangs.Get("eform036_validate_remarkMaxLen","原因說明的輸入上限為1000，您目前的輸入為：") %>'
            };
        </script>
    </form>
</body>
</html>
