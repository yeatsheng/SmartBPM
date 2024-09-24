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
        var srv = new FRM215Service(_dbSrv);
        var masterTable = "FRM215";
        var d1Table = "FRM215_D1";
        uceFormHeader.FormName = PageLangs.Get("eform215_FormName", "育兒津貼彙總表");
        hidFormName.Value = PageLangs.Get("eform215_FormName", "育兒津貼彙總表");

        tableD1.SetGridAttr(d1Table, trHeaderCounts: 2, trCounts: 1);
        lblYMTitle.Text = PageLangs.Get("eform215_lblYMTitle", "計薪年月");
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);

        lblTotalTitle.Text = PageLangs.Get("eform215_lblTotalTitle", "合計");
        hidTotal.XDataBind = hidTotal.GetBPMBindingString(masterTable);
        lblTotalInto.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidTotal.XDataBind);

        lblRemarkTitle.Text = PageLangs.Get("eform215_lblRemarkTitle", "備註");
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        //明細表 

        lblItemDocSeqTitle.Text = PageLangs.Get("eform215_lblItemDocSeqTitle", "序號");
        lblItemDocSeq.XDataBind = lblItemDocSeq.GetBPMBindingString(d1Table);
        hidItemDocSeq.XDataBind = hidItemDocSeq.GetBPMBindingString(d1Table);

        lblEmpNoTitle.Text = PageLangs.Get("eform215_lblEmpNoTitle", "員工編號");
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table);

        lblEmpNameTitle.Text = PageLangs.Get("eform215_lblEmpNameTitle", "員工姓名");
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table);

        lblDeptNoTitle.Text = PageLangs.Get("eform215_lblDeptNoTitle", "部門代碼");
        lblDeptNo.XDataBind = lblDeptNo.GetBPMBindingString(d1Table);

        lblDeptNameTitle.Text = PageLangs.Get("eform215_lblDeptNameTitle", "部門簡稱");
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(d1Table);


        lblSubTotalTitle.Text = PageLangs.Get("eform215_lblSubTotalTitle", "小計");
        hidSubTotal.XDataBind = hidSubTotal.GetBPMBindingString(d1Table);
        lblSubTotalInfo.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidSubTotal.XDataBind);

        lblHireDateTitle.Text = PageLangs.Get("eform215_lblHireDateTitle", "到職日");
        lblHireDate.XDataBind = lblHireDate.GetBPMBindingString(d1Table);

        lblQuitDateTitle.Text = PageLangs.Get("eform215_lblQuitDateTitle", "離職日");
        lblQuitDate.XDataBind = lblQuitDate.GetBPMBindingString(d1Table);

        lblChildNameTitle.Text = PageLangs.Get("eform215_lblChildNameTitle", "兒童姓名");
        lblChildName.XDataBind = lblChildName.GetBPMBindingString(d1Table);

        lblChildIDTitle.Text = PageLangs.Get("eform215_lblChildIDTitle", "身份證字號");
        lblChildID.XDataBind = lblChildID.GetBPMBindingString(d1Table);

        lblChildBirthdayTitle.Text = PageLangs.Get("eform215_lblChildBirthdayTitle", "出生年月日");
        lblChildBirthday.XDataBind = lblChildBirthday.GetBPMBindingString(d1Table);

        lblAllowanceDateTitle.Text = PageLangs.Get("eform215_lblAllowanceDateTitle", "津貼起算日");
        lblAllowanceDate.XDataBind = lblAllowanceDate.GetBPMBindingString(d1Table);

        lblFilingDateTitle.Text = PageLangs.Get("eform215_lblFilingDateTitle", "歸檔日");
        lblFilingDate.XDataBind = lblFilingDate.GetBPMBindingString(d1Table);

        lblEffectDaysTitle.Text = PageLangs.Get("eform215_lblEffectDaysTitle", "有效天數");
        lblEffectDays.XDataBind = lblEffectDays.GetBPMBindingString(d1Table);

        lblIsPreMonthTitle.Text = PageLangs.Get("eform215_lblIsPreMonthTitle", "是否為補上月");
        lblIsPreMonth.XDataBind = lblIsPreMonth.GetBPMBindingString(d1Table);
        txtIsPreMonthInfo.Text = "N";

        lblFormSourceTitle.Text = PageLangs.Get("eform215_lblFormSourceTitle", "表單來源");
        lblFormSource.XDataBind = lblFormSource.GetBPMBindingString(d1Table);


        /// 自動完成-取得員工SQL語法
        string CoCode = LoginUser.CoCode;
        var formData = GetFormData<Form027Data>();
        if (formData != null)
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode;
        }
        atcEmpNoInfo.DataSource = srv.GetEmpNoData(CoCode);
        atcEmpNoInfo.DataBind();
        foreach (AutoCompleteColumn column in atcEmpNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform215_atcEmpNoInfo_{0}", column.BaseFieldName), column.Title);
        }

        /// 自動完成-取得兒童資料SQL語法
        string applyEmpNo = LoginUser.UserID;
        atcChildNameInfo.DataSource = srv.GetChildNameData(CoCode, applyEmpNo);
        atcChildNameInfo.DataBind();
        foreach (AutoCompleteColumn column in atcChildNameInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform215_atcChildNameInfo_{0}", column.BaseFieldName), column.Title);
        }


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }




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
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/moment.min.js"></script>
    <script src="../../scripts/eForm/eform215.js?20240806007"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <div class="mt-4 mb-4">
                        <%--明細表--%>
                        <table class="table table-bordered " id="table1" runat="server" style="width: 100%; margin-top: -1px;">
                            <%--計薪年月--%>
                            <thead>
                                <%--計薪年月--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <span class="font-red ">*</span>
                                        <aspxform:XLabel ID="lblYMTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-15"></aspxform:XTextBox>
                                        <button id="btnYMQuery" name="btnAdd" type="button" class="btn btn-secondary m-0" onclick="setValueDetail()"><%=PageLangs.Get("eform215_btnYMQuery", "查詢")%></button>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td colspan="3" class="p-0">
                                        <table class="table table-bordered-0 " id="tableD1" runat="server" style="width: 100%; margin-top: -1px;">
                                            <thead>
                                                <%--明細表標題--%>
                                                <tr class="bg-gray">
                                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                                    <%--序號--%>
                                                    <td class="tdW2 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeqTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblSubTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="tdW3 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="tdW3 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--身份證字號--%>
                                                    <td class="tdW5 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildIDTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--出生年月日--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthdayTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="tdW3 p-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEffectDaysTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="tdW3 p-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblIsPreMonthTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--表單來源--%>
                                                    <td class="d-none text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFormSourceTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>

                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important"></td>
                                                </tr>
                                                <%--明細表填寫--%>
                                                <tr>
                                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                                    <%--序號--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeqInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <cc1:AutoComplete ID="atcEmpNoInfo" TextField="EMPNO" ValueField="EMPNO"
                                                            runat="server" SearchField="EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcEmpNoInfoValueChange">
                                                            <Columns>
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="100px" Title="員工工號" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="120px" Title="員工姓名" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" HorizontalAlign="Center" Width="100px" Title="部門代碼" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" HorizontalAlign="Center" Width="100px" Title="部門簡稱" />
                                                            </Columns>
                                                        </cc1:AutoComplete>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNoInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtSubTotalInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <cc1:AutoComplete ID="atcChildNameInfo" TextField="ChildName" ValueField="ChildName"
                                                            runat="server" SearchField="ChildName" OnClientSelectedValueChanged="atcChildNameValueChange">
                                                            <Columns>
                                                                <cc1:AutoCompleteColumn BaseFieldName="ChildName" HorizontalAlign="Center" Width="100px" Title="兒童姓名" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="ChildID" HorizontalAlign="Center" Width="120px" Title="兒童身分證字號" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="ChildBirthday" HorizontalAlign="Center" Width="100px" Title="出生年月日" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="AllowanceDate" HorizontalAlign="Center" Width="100px" Title="津貼起算日" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="FilingDate" HorizontalAlign="Center" Width="100px" Title="歸檔日" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="Allowance" HorizontalAlign="Center" Width="100px" Title="建議補助金額" />
                                                            </Columns>
                                                        </cc1:AutoComplete>
                                                        <aspxform:XTextBox ID="hidAllowance" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--兒童身份證字號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildIDInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童出生年月日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthdayInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtEffectDaysInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtIsPreMonthInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--表單來源--%>
                                                    <td class="d-none text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important"></td>

                                                    <td class="align-middle" id="divAdd" name="divAdd" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnAdd" name="btnAdd" type="button" class="btn btn-secondary m-0 p-1" onclick="addD1Row()"><%=PageLangs.Get("eform215_D1AddItem", "新增")%></button>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr id="trD1" name="trD1">
                                                    <td class="TBborder bg-yellow  align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                                    </td>

                                                    <%--序號--%>
                                                    <td class="p-0 text-center align-middle" style="width: 1px !important; margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeq" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidItemDocSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblSubTotalInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidSubTotal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童身份證字號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildID" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童出生年月日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthday" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEffectDays" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblIsPreMonth" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--表單來源--%>
                                                    <td class="d-none text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFormSource" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <td class="align-middle" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnDel" name="btnDel" type="button" class="btn btn-danger m-0 p-1" onclick="delD1Row(this);"><%=PageLangs.Get("eform215_D1DelItem", "刪除")%></button>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <%--合計--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="0 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblTotalInto" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidTotal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                </tr>
                                <%--備註--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblRemarkTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="0 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtRemark" runat="server" Rows="3" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>



                    </div>


                    <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>--%>
                    <%--<uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>--%>
                    <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <%--<uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>--%>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidActuallyHireDate" runat="server">
            </div>
        </div>
        <style>
            .tdW2 {
                width: 5% !important;
            }

            .tdW3 {
                width: 6.3% !important;
            }

            .tdW4 {
                width: 7% !important;
            }

            .tdW5 {
                width: 8% !important;
            }
        </style>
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

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {
                    txtYMValue: '<%= PageLangs.Get("eform215_validate_txtYMValue", "計薪年月為必填！") %>',
                    txtAllowanceError2Value: '<%= PageLangs.Get("eform215_validate_txtAllowanceError2Value", "計薪年月只允許輸入數字！") %>',

                    lblEmpNoTitleValue: '<%= PageLangs.Get("eform215_validate_lblEmpNoTitleValue", "員工編號為必填！") %>',
                    lblSubTotalTitleValue: '<%= PageLangs.Get("eform215_validate_lblSubTotalTitleValue", "小計為必填！") %>',
                    lblSubTotalTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblSubTotalTitleError1Value", "小計只允許輸入數字！") %>',
                    lblSubTotalTitleError2Value: '<%= PageLangs.Get("eform215_validate_lblSubTotalTitleError2Value", "小計不可為0！") %>',
                    lblChildNameTitleValue: '<%= PageLangs.Get("eform215_validate_lblChildNameTitleValue", "兒童姓名為必填！") %>',
                    lblEffectDaysTitleValue: '<%= PageLangs.Get("eform215_validate_lblEffectDaysTitleValue", "有效天數為必填！") %>',
                    lblEffectDaysTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblEffectDaysTitleError1Value", "有效天數只允許輸入數字！") %>',
                    lblIsPreMonthTitleValue: '<%= PageLangs.Get("eform215_validate_lblIsPreMonthTitleValue", "是否為補上月為必填！") %>',

                    D1Error1Value: '<%= PageLangs.Get("eform215_validate_D1Error1Value", "請新增需申請的兒童資料！") %>',
                    FinishError1Value: '<%= PageLangs.Get("eform215_validate_FinishError1Value", "寫入HRM失敗！") %>',
                };

                if (TOPCO.RecedeStep == '' && TOPCO.getUrlParams().did == undefined) {
                    $('#txtYM input').val(moment().format('YYYYMM'));
                    agent.findGridFromTableName('', 'FRM215_D1').clearBlocks();//清除BPM預設一筆空白問題
                    setValueDetail()
                }

                //檢核小計欄位
                $('#txtSubTotalInfo input').on('blur', function () {
                    checkSubTotalData();
                });
                //檢核有效天數欄位
                $('#txtEffectDaysInfo input').on('blur', function () {
                    checkEffectDaysData();
                });

                $('#txtIsPreMonthInfo input').on('keyup', function (e) {
                    // 允許退格鍵和 Delete 鍵 89==Y 78==N Delete==46 Backspace==8
                    if (e.keyCode == 8 || e.keyCode == 46) {
                        return true;
                    }
                    //阻止默認行為，除非按下的是 Y 或 N（不區分大小寫）
                    if (!/^[YNyn]$/.test(e.key)) {
                        e.preventDefault();
                        $('#txtIsPreMonthInfo input').val('');
                    } else if ($('#txtIsPreMonthInfo input').val().length > 1) {
                        $('#txtIsPreMonthInfo input').val('');
                    }
                    $(this).val($(this).val().toUpperCase());
                });

                // 在輸入後轉換為大寫 
                $('#txtIsPreMonthInfo input').on('input', function () {
                    if (!/^[YNyn]$/.test($(this).val())) {//避免使用右鍵貼上
                        $('#txtIsPreMonthInfo input').val('');
                    }
                    $(this).val($(this).val().toUpperCase());
                });

            });
        </script>
    </form>
</body>
</html>
