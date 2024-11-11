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
        var srv = new FRM120Service(_dbSrv);
        var masterTable = "FRM120";
        var d1Table = "FRM120_D1";

        uceFormHeader.FormName = PageLangs.Get("eform120_FormName", "生活輔導津貼表");
        hidFormName.Value = PageLangs.Get("eform120_FormName", "生活輔導津貼表");

        tableD1.SetGridAttr(d1Table, trHeaderCounts: 2, trCounts: 1);
        lblYMTitle.Text = PageLangs.Get("eform120_lblYMTitle", "結算年月");
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);

        lblTotalTitle.Text = PageLangs.Get("eform120_lblTotalTitle", "合計");
        hidTotal.XDataBind = hidTotal.GetBPMBindingString(masterTable);
        lblTotalInto.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidTotal.XDataBind);

        lblRemarkTitle.Text = PageLangs.Get("eform120_lblRemarkTitle", "備註");
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        //明細表 
        lblItemDocSeqTitle.Text = PageLangs.Get("eform120_lblItemDocSeqTitle", "序號");
        lblItemDocSeq.XDataBind = lblItemDocSeq.GetBPMBindingString(d1Table);
        hidItemDocSeq.XDataBind = hidItemDocSeq.GetBPMBindingString(d1Table);

        lblEmpNoTitle.Text = PageLangs.Get("eform120_lblEmpNoTitle", "員工編號");
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table);

        lblEmpNameTitle.Text = PageLangs.Get("eform120_lblEmpNameTitle", "員工姓名");
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table);

        lblHireDateTitle.Text = PageLangs.Get("eform120_lblHireDateTitle", "到職日期");
        lblHireDate.XDataBind = lblHireDate.GetBPMBindingString(d1Table);

        lblMonthsTitle.Text = PageLangs.Get("eform120_lblMonthsTitle", "輔導月數");
        lblMonths.XDataBind = lblMonths.GetBPMBindingString(d1Table);

        lblAssiEmpNoTitle.Text = PageLangs.Get("eform120_lblAssiEmpNoTitle", "輔導員編號");
        lblAssiEmpNo.XDataBind = lblAssiEmpNo.GetBPMBindingString(d1Table);

        lblAssiEmpNameTitle.Text = PageLangs.Get("eform120_lblAssiEmpNameTitle", "輔導員姓名");
        lblAssiEmpName.XDataBind = lblAssiEmpName.GetBPMBindingString(d1Table);

        lblAmountTitle.Text = PageLangs.Get("eform120_lblAmountTitle", "輔導獎金");
        hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);
        lblAmountInfo.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidAmount.XDataBind);

        //提供計算輔導人數、輔導人到職日(不回存DB)
        hidAssiHireDate.XDataBind = hidAssiHireDate.GetBPMBindingString(d1Table);
        hidAssiQty.XDataBind = hidAssiQty.GetBPMBindingString(d1Table);

        lblDocNoTitle.Text = PageLangs.Get("eform120_llblDocNoTitle", "輔導表單");
        lblDocNo.XDataBind = lblDocNo.GetBPMBindingString(d1Table);

        lblDocDateTitle.Text = PageLangs.Get("eform120_lblDocDateTitle", "繳表日期");
        lblDocDate.XDataBind = lblDocDate.GetBPMBindingString(d1Table);

        hidAssiDeptNo.XDataBind = hidAssiDeptNo.GetBPMBindingString(d1Table);
        lblFormSource.XDataBind = lblFormSource.GetBPMBindingString(d1Table);
        
        /// 自動完成-取得員工SQL語法
        string CoCode = LoginUser.CoCode;
        var formData = GetFormData<Form120Data>();
        if (formData != null)
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode;
        }
        atcEmpNoInfo.DataSource = srv.GetEmpNoData(CoCode);
        atcEmpNoInfo.DataBind();
        foreach (AutoCompleteColumn column in atcEmpNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform120_atcEmpNoInfo_{0}", column.BaseFieldName), column.Title);
        }

        // 自動完成-取得輔導員資料SQL語法
        string applyEmpNo = LoginUser.UserID;
        atcAssiEmpNoInfo.DataSource = srv.GetAssiEmpNoData(CoCode);
        atcAssiEmpNoInfo.DataBind();
        foreach (AutoCompleteColumn column in atcAssiEmpNoInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform120_atcAssiEmpNoInfo_{0}", column.BaseFieldName), column.Title);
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
    <script src="../../scripts/eForm/eform120.js?20241108001"></script>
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

                    <div class="mt-4 mb-4">
                        <%--明細表--%>
                        <table class="table table-bordered " id="table1" runat="server" style="width: 100%; margin-top: -1px;">
                            <%--結算年月--%>
                            <thead>
                                <%--結算年月--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <span class="font-red ">*</span>
                                        <aspxform:XLabel ID="lblYMTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-15"></aspxform:XTextBox>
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
                                                    <%--到職日期--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導月數--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblMonthsTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員編號--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員姓名--%>
                                                    <td class="tdW3 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導獎金--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAmountTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導表單--%>
                                                    <td class="tdW5 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--繳表日期--%>
                                                    <td class="tdW5 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>

                                                    <td class="tdW2 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important"></td>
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
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="100px" Title="工號" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="120px" Title="姓名" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="HIREDATE" HorizontalAlign="Center" Width="100px" Title="到職日期" />
                                                            </Columns>
                                                        </cc1:AutoComplete>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日期--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導月數--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtMonthsInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--輔導員編號--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <cc1:AutoComplete ID="atcAssiEmpNoInfo" TextField="EMPNO" ValueField="EMPNO"
                                                            runat="server" SearchField="EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcAssiEmpNoInfoValueChange">
                                                            <Columns>
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="100px" Title="工號" />
                                                                <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="120px" Title="姓名" />
                                                            </Columns>
                                                        </cc1:AutoComplete>
                                                        <aspxform:XTextBox ID="hidAssiDeptNoInfo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidAssiHireDateInfo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--輔導員姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導獎金--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtAmountInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--輔導表單--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XTextBox ID="txtDocNoInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </td>
                                                    <%--繳表日期--%>
                                                    <td class="text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XDateTimePicker ID="dtpDocDateInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                                                    </td>

                                                    <td class="align-middle" id="divAdd" name="divAdd" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnAdd" name="btnAdd" type="button" class="btn btn-secondary m-0 p-1" onclick="addD1Row()"><%=PageLangs.Get("eform120_D1AddItem", "新增")%></button>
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
                                                    <%--到職日期--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導月數--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblMonths" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員編號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導獎金--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAmountInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--輔導表單--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--繳表日期--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--表單來源--%>
                                                    <td class="p-0 text-center align-middle d-none" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFormSource" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>

                                                    <td class="align-middle" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <button id="btnDel" name="btnDel" type="button" class="btn btn-danger m-0 p-1" onclick="delD1Row(this);"><%=PageLangs.Get("eform120_D1DelItem", "刪除")%></button>
                                                        <aspxform:XTextBox ID="hidAssiHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidAssiDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XTextBox ID="hidAssiQty" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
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
                TOPCO.lockRejectForm();
                validateMsg = {

                    lblYMTitleError1Value: '<%= PageLangs.Get("eform120_validate_lblYMTitleError1Value", "結算年月為必填！") %>',
                    lblYMTitleError2Value: '<%= PageLangs.Get("eform120_validate_lblYMTitleError2Value", "結算年月輸入格式錯誤！") %>',
                    D1Error1Value: '<%= PageLangs.Get("eform120_validate_D1Error1Value", "沒生活輔導津貼記錄，請先添加！") %>',
                    HireDateError1Value: '<%= PageLangs.Get("eform120_validate_HireDateError1Value", "員工") %>',
                    HireDateError2Value: '<%= PageLangs.Get("eform120_validate_HireDateError2Value", "到職日不能比輔導員到職日早！") %>',

                    AssiEmpNameError1Value: '<%= PageLangs.Get("eform120_validate_AssiEmpNameError1Value", "輔導員") %>',
                    AssiEmpNameError2Value: '<%= PageLangs.Get("eform120_validate_AssiEmpNameError2Value", "的津貼不正確, 請修正！") %>',


                    lblEmpNoTitleValue: '<%= PageLangs.Get("eform120_validate_lblEmpNoTitleValue", "員工編號為必填！") %>',
                    lblMonthsTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblMonthsTitleError1Value", "輔導月數為必填！") %>',
                    lblMonthsTitleError2Value: '<%= PageLangs.Get("eform215_validate_lblMonthsTitleError2Value", "輔導月數需為數字！") %>',
                    lblAssiEmpNoTitleValue: '<%= PageLangs.Get("eform120_validate_lblAssiEmpNoTitleValue", "輔導員編號為必填！") %>',
                    lblAmountTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblAmountTitleError1Value", "輔導獎金為必填！") %>',
                    lblAmountTitleError2Value: '<%= PageLangs.Get("eform215_validate_lblAmountTitleError2Value", "輔導獎金需為數字！") %>',
                    lblDocNoTitleValue: '<%= PageLangs.Get("eform215_validate_lblDocNoTitleValue", "輔導表單為必填！") %>',
                    lblDocDateTitleValue: '<%= PageLangs.Get("eform215_validate_lblDocDateTitleValue", "繳表日期為必填！") %>',

                    FinishError1Value: '<%= PageLangs.Get("eform215_validate_FinishError1Value", "寫入HRM失敗！") %>',
                };

                if (TOPCO.RecedeStep == '' && TOPCO.getUrlParams().did == undefined) {
                    $('#txtYM input').val(moment().format('YYYYMM'));
                    agent.findGridFromTableName('', 'FRM120_D1').clearBlocks();//清除BPM預設一筆空白問題
                    setValueDetail('')
                } else if (TOPCO.getUrlParams().did != undefined) {
                    agent.findGridFromTableName('', 'FRM120_D1').clearBlocks();//清除BPM預設一筆空白問題
                    setValueDetail('Draft');
                }
            });

        </script>
    </form>
</body>
</html>
