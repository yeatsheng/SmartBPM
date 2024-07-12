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
        lblTotal.XDataBind = lblTotal.GetBPMBindingString(masterTable);

        lblTotalTitle.Text = PageLangs.Get("eform215_lblTotalTitle", "合計");
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);

        lblRemarkTitle.Text = PageLangs.Get("eform215_lblRemarkTitle", "備註");
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        //明細表 

        lblItemDocSeqTitle.Text = PageLangs.Get("eform215_lblItemDocSeqTitle", "序號");
        lblItemDocSeq.XDataBind = lblItemDocSeq.GetBPMBindingString(d1Table);

        lblEmpNoTitle.Text = PageLangs.Get("eform215_lblEmpNoTitle", "員工編號");
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table);

        lblEmpNameTitle.Text = PageLangs.Get("eform215_lblEmpNameTitle", "員工姓名");
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table);
        //lblChildBirthday.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidChildBirthday.XDataBind);

        lblDeptNoTitle.Text = PageLangs.Get("eform215_lblDeptNoTitle", "部門代碼");
        lblDeptNo.XDataBind = lblDeptNo.GetBPMBindingString(d1Table);
        //lblAllowanceDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAllowanceDate.XDataBind);

        lblDeptNameTitle.Text = PageLangs.Get("eform215_lblDeptNameTitle", "部門簡稱");
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(d1Table);


        lblSubTotalTitle.Text = PageLangs.Get("eform215_lblSubTotalTitle", "小計");
        lblSubTotal.XDataBind = lblSubTotal.GetBPMBindingString(d1Table);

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

        //lblFormSourceTitle.Text = PageLangs.Get("eform215_lblFormSourceTitle", "表單來源");
        //lblAllowance.XDataBind = lblAllowance.GetBPMBindingString(d1Table);


        /// 自動完成-取得員工SQL語法
        string CoCode = LoginUser.CoCode;
        //atcEmpNoInfo.XDataBindText = atcEmpNoInfo.GetBPMBindingString(tableName: masterTable, colName: "CustomerName");
        //atcEmpNoInfo.XDataBindValue = atcEmpNoInfo.GetBPMBindingString(tableName: masterTable, colName: "CustomerCode");

        atcEmpNoInfo.DataSource = srv.GetEmpNoData(CoCode);
        atcEmpNoInfo.DataBind();
        foreach (AutoCompleteColumn column in atcEmpNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform215_atcEmpNoInfo_{0}", column.BaseFieldName), column.Title);
        }

        /// 自動完成-取得兒童資料SQL語法
        string applyEmpNo = LoginUser.UserID;
        //atcChildNameInfo.XDataBindText = atcChildNameInfo.GetBPMBindingString(tableName: masterTable, colName: "CustomerName");
        //atcChildNameInfo.XDataBindValue = atcChildNameInfo.GetBPMBindingString(tableName: masterTable, colName: "CustomerCode");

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
    <script src="../../scripts/eForm/eform215.js?20240702005"></script>
    <script src="../../scripts/moment.min.js"></script>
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
                            <thead>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <span class="font-red ">*</span>
                                        <aspxform:XLabel ID="lblYMTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25"></aspxform:XTextBox>
                                        <button id="btnYMQuery" name="btnAdd" type="button" class="btn btn-secondary m-0" onclick="setValueDetail()"><%=PageLangs.Get("eform215_btnYMQuery", "查詢")%></button>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td colspan="2" class="p-0">
                                        <table class="table table-bordered " id="tableD1" runat="server" style="width: 100%; margin-top: -1px;">
                                            <thead>
                                                <%--計薪年月--%>
                                                <%--<tr class="">
                                                        <td class="d-none" style="width: 100px;" runat="server"></td>
                                                        <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <span class="font-red ">*</span>
                                                            <aspxform:XLabel ID="lblYMTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        </td>
                                                        <td colspan="15" class="col-2 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25"></aspxform:XTextBox>
                                                            <button id="btnYMQuery" name="btnAdd" type="button" class="btn btn-secondary m-0" onclick="setValueDetail()"><%=PageLangs.Get("eform215_btnYMQuery", "查詢")%></button>
                                                        </td>
                                                    </tr>--%>
                                                <%--明細表標題--%>
                                                <tr class="bg-gray">
                                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                                    <%--序號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeqTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblSubTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童身份證字號--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildIDTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童出生年月日--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthdayTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEffectDaysTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblIsPreMonthTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>

                                                    <td class="col-1 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important"></td>
                                                </tr>
                                                <%--明細表填寫--%>
                                                <tr>
                                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                                    <%--序號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeqInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <%--<aspxform:XLabel ID="lblEmpNoInfo" runat="server" CssClass="text-break"></aspxform:XLabel>--%>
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
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNoInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtSubTotalInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <%--<aspxform:XLabel ID="lblChildNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>--%>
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
                                                    </td>
                                                    <%--兒童身份證字號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildIDInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童出生年月日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthdayInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtEffectDaysInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtIsPreMonthInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>

                                                    <td class=" col-1 align-middle" id="divAdd" name="divAdd" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnAdd" name="btnAdd" type="button" class="btn btn-secondary m-0 p-1" onclick="addD1Row()"><%=PageLangs.Get("eform215_D1AddItem", "新增")%></button>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr id="trD1" name="trD1">
                                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                                    </td>

                                                    <%--序號--%>
                                                    <td class="col-auto text-center align-middle" style="width: 1px !important; margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeq" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門代碼--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--部門簡稱--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDeptName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--小計--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblSubTotal" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--離職日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblQuitDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童姓名--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童身份證字號--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildID" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--兒童出生年月日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblChildBirthday" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--津貼起算日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAllowanceDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--歸檔日--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFilingDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--有效天數--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEffectDays" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--是否為補上月--%>
                                                    <td class="col-auto text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblIsPreMonth" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <td class=" col-1 align-middle" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnDel" name="btnDel" type="button" class="btn btn-danger m-0 p-1" onclick="delD1Row(this);"><%=PageLangs.Get("eform215_D1DelItem", "刪除")%></button>
                                                    </td>
                                                </tr>
                                            </tbody>
                                            <%-- <tfoot>
                                                    <tr class="">
                                                        <td class="d-none" style="width: 100px;" runat="server"></td>
                                                        <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <span class="font-red ">*</span>
                                                            <aspxform:XLabel ID="lblTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        </td>
                                                        <td colspan="15" class="col-2 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <aspxform:XLabel ID="lblTotal" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        </td>
                                                    </tr>
                                                    <tr class="">
                                                        <td class="d-none" style="width: 100px;" runat="server"></td>
                                                        <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <span class="font-red ">*</span>
                                                            <aspxform:XLabel ID="lblRemarkTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        </td>
                                                        <td colspan="15" class="col-2 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="3" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                        </td>

                                                    </tr>
                                                </tfoot>--%>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <span class="font-red ">*</span>
                                        <aspxform:XLabel ID="lblTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblTotal" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                </tr>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <span class="font-red ">*</span>
                                        <aspxform:XLabel ID="lblRemarkTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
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
                    txtChildNameValue: '<%= PageLangs.Get("eform215_validate_txtChildNameValue", "兒童姓名為必填！") %>',

                    txtChildIDValue: '<%= PageLangs.Get("eform215_validate_txtChildIDValue", "身分證字號為必填！") %>',
                    txtChildIDErrorValue: '<%= PageLangs.Get("eform215_validate_txtChildIDErrorValue", "無效的身份證字號！") %>',

                    dtpChildBirthdayValue: '<%= PageLangs.Get("eform215_validate_dtpChildBirthdayValue", "出生年月日為必填！") %>',

                    ChildAgeErrorValue: '<%= PageLangs.Get("eform215_validate_ChildAgeErrorValue", "兒童歲數未符合未滿6歲資格！") %>',
                    D1NullValue: '<%= PageLangs.Get("eform215_validate_D1NullValue", "請新增需申請的兒童資料！") %>',
                    D1ApprovedValue: '<%= PageLangs.Get("eform215_validate_D1ApprovedValue", "已申請！") %>',

                    uceFormFileUploadValue: '<%= PageLangs.Get("eform215_validate_uceFormFileUploadValue", "請附件提供戶口名簿影本！") %>',

                    dtpAllowanceDateValue: '<%= PageLangs.Get("eform215_validate_dtpAllowanceDateValue", "津貼起算日為必填！") %>',
                    dtpAllowanceDateError1Value: '<%= PageLangs.Get("eform215_validate_dtpAllowanceDateError1Value", "津貼起算日不得小於2022/05/01！") %>',
                    dtpAllowanceDateError2Value: '<%= PageLangs.Get("eform215_validate_dtpAllowanceDateError2Value", "新生兒已逾60天申請，津貼起算日應於當月1日後起算！") %>',

                    txtAllowanceError1Value: '<%= PageLangs.Get("eform215_validate_txtAllowanceError1Value", "建議補助金額為必填！") %>',
                    txtAllowanceError2Value: '<%= PageLangs.Get("eform215_validate_txtAllowanceError2Value", "建議補助金額只允許輸入數字！") %>',

                    PermissionsError1Value: '<%= PageLangs.Get("eform215_validate_PermissionsError1Value", "棒球隊請洽人事處理！") %>',
                    PermissionsError2Value: '<%= PageLangs.Get("eform215_validate_PermissionsError2Value", "您申請資格未符合年資滿一年且4職等以上！") %>',
                };
              $('#txtYM input').val('202407');

                //if (TOPCO.RecedeStep == '' && TOPCO.getUrlParams().did == undefined) {
                //    agent.findGridFromTableName('', 'FRM214_D1').clearBlocks();
                //}
                //checkPermission();
                //init();
            });
        </script>
    </form>
</body>
</html>
