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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM036";
        var d1Table = "FRM036_D1";
        var d2Table = "FRM036_D2";
        var srv = new FRM036Service(_dbSrv);

        // 多國語處理
        InitializeLang();

        ddlSystemId.DataSource = srv.GetSystem(LoginUser.CoCode);
        ddlSystemId.DataBind();
        ddlSystemId.Items.Insert(0, "");

        atcDocType.DataSource = new System.Data.DataTable();
        atcDocType.DataBind();

        atcChangeData1.DataSource = srv.GetCostCentre(LoginUser.CoCode);
        atcChangeData1.DataBind();

        //登入者為建越公司人員，動態加入建越工程日誌選項
        if (LoginUser.CoCode.Equals("H"))
        {
            rblReportClass.Items.Add(new ListItem("建越工程日誌","3"));
        }

        ddlSystemId.XDataBind = ddlSystemId.GetBPMBindingString(masterTable);
        hidSystemName.XDataBind = hidSystemName.GetBPMBindingString(masterTable);
        rblReportClass.XDataBind = rblReportClass.GetBPMBindingString(masterTable);
        hidReportClassName.XDataBind = hidReportClassName.GetBPMBindingString(masterTable);

        ddlSystemId.HiddenExpress = string.Format("javascript('GetDocType',{0})", ddlSystemId.XDataBind);
        hidSystemName.Express = string.Format("javascript('SystemValueChange',{0})", ddlSystemId.XDataBind);
        hidSystemName.HiddenExpress = string.Format("javascript('SystemValueChange',{0})", ddlSystemId.XDataBind);
        hidReportClassName.Express = string.Format("javascript('ReportClassValueChange',{0})", rblReportClass.XDataBind);
        hidReportClassName.HiddenExpress = string.Format("javascript('ReportClassValueChange',{0})", rblReportClass.XDataBind);

        ucSelectCoSign.DialogSource = srv.GetCoSign(LoginUser.CoCode);

        tableD1.SetGridAttr(d1Table);
        lblChangeInfo.XDataBind = lblChangeInfo.GetBPMBindingString(d1Table);
        tableD2.SetGridAttr(d2Table);
        ddlChangeColumnType.XDataBind = ddlChangeColumnType.GetBPMBindingString(d2Table);
        hidChangeColumnName.XDataBind = hidChangeColumnName.GetBPMBindingString(d2Table);
        txtSourceData1.XDataBind = txtSourceData1.GetBPMBindingString(d2Table);
        txtChangeData1.XDataBind = txtChangeData1.GetBPMBindingString(d2Table);

        tableD2ERP.SetGridAttr(d2Table);
        ddlChangeColumnTypeERP.XDataBind = ddlChangeColumnTypeERP.GetBPMBindingString(d2Table);
        hidChangeColumnNameERP.XDataBind = hidChangeColumnNameERP.GetBPMBindingString(d2Table);
        txtSourceData1ERP.XDataBind = txtSourceData1ERP.GetBPMBindingString(d2Table);
        txtChangeData1ERP.XDataBind = txtChangeData1ERP.GetBPMBindingString(d2Table);

        txtChangeColumnName.HiddenExpress = string.Format("javascript('ControlTypeValueChange',{0})", ddlChangeColumnType.XDataBind);
        txtSourceData1.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"TextBox\")", ddlChangeColumnType.XDataBind);
        lblSourceData1.HiddenExpress = string.Format("javascript('SourceControlTypeValueChange',{0},\"Label\")", ddlChangeColumnType.XDataBind);
        txtChangeData1.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"TextBox\")", ddlChangeColumnType.XDataBind);
        dtpChangeData1.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"CalendarPicker\")", ddlChangeColumnType.XDataBind);
        ddlChangeData1.HiddenExpress = string.Format("javascript('ChangeControlTypeValueChange',{0},\"DropDownList\")", ddlChangeColumnType.XDataBind);
        hidChangeColumnName.HiddenExpress = string.Format("javascript('ChangeColumnTypeValueChange',{0})", ddlChangeColumnType.XDataBind);
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform036_FormName", "資料異動申請單");
        lblSystemIdTitle.Text = PageLangs.Get("EForm036_SystemId", "系統類別");
        lblGistTitle.Text = PageLangs.Get("EForm036_Gist", "主旨");
        lblRemarkTitle.Text = PageLangs.Get("EForm036_Remark", "原因說明");
        lblDateTitle.Text= PageLangs.Get("EForm036_ReportDate", "欲調整日期");
        lblWeekTitle.Text= PageLangs.Get("EForm036_ReportWeek", "欲調整週數");
        ucSelectCoSign.DialogBtnText = PageLangs.Get("EForm005_staff unit", "會簽幕僚單位");
        btnAddD2.Text = PageLangs.Get("EForm036_AddApply", "加入異動資料");
        foreach (ListItem listItem in ddlSystemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform036_System_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblReportClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform036_ReportClass_{0}", listItem.Value), listItem.Text);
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
    <script src="../../scripts/eForm/eform036.js"></script>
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
                            <%=PageLangs.Get("EForm036_Step1", "Step 1. 依需求選取系統類別")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblSystemIdTitle" runat="server"></aspxform:XLabel>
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
                            <aspxform:XDateTimePicker ID="dtpFinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>                   
                    <div class="row TBborder mt-4">
                        <div class="col-12 ContentB bg-gray fw-bolder">
                            <%=PageLangs.Get("EForm036_Step2", "Step 2. 填寫異動主旨與說明")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblGistTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRemarkTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div id="divStep3" class="row TBborder mt-4 d-none">
                        <div class="col-12 ContentB bg-gray fw-bolder">
                            <%=PageLangs.Get("EForm036_Step3", "Step 3. 填寫異動內容")%>
                        </div>
                    </div>
                    <div id="divEForm" class="d-none">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_EFormClass", "表單類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <cc1:AutoComplete ID="atcDocType" runat="server" ValueField="doc_type" TextField="doc_type_desc" SearchField="doc_type,doc_type_desc">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="doc_type_desc" Title="表單類別" Width="500px" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_Step2", "表單編號")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XTextBox ID="txtFormInstID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_Step2", "表單發起日")%>
                            </div>
                            <div class="col-6 ContentB">
                                <aspxform:XDateTimePicker ID="dtpStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <aspxform:XDateTimePicker ID="dtpEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <button class="btn btn-secondary" type="button" onclick="GetFormData();"><%=PageLangs.Get("EForm036_Select", "查詢")%></button>
                            </div>
                        </div>
                        <div class="row TBborder TitleTleft">
                            <div id="divEFormD1" class="col-12 d-none">
                                <table class="table table-bordered" >
                                    <tr class="table-secondary">
                                            <td>
                                                <span class="fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "原資料(請依查詢結果選擇異動表單)")%></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <aspxform:XDropDownList ID="ddlEFormInstID" runat="server" CssClass="w-75"></aspxform:XDropDownList>
                                                <button class="btn btn-secondary" type="button" onclick="addD1Row();"><%=PageLangs.Get("EForm036_AddApply", "選擇")%></button>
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
                                                        <span class="fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動資料")%></span>
                                                        <span id="weberpexp" class="d-none"><%=PageLangs.Get("EForm036_WebERPExp", "(成本中心異動, 將提報原始及異動後之單位主管簽核)")%></span>
                                                    </div>
                                                </div>                         
                                            </td>
                                        </tr>                                        
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="d-none"><aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                            <td>
                                                <div class="row bg-yellow">
                                                    <div class="col-1">
                                                        <button class="btn btn-danger" style="height:38px;" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("EForm036_DelApply", "移除")%></button>
                                                    </div>
                                                    <div class="col-11">
                                                        <aspxform:XLabel ID="lblChangeInfo" runat="server"></aspxform:XLabel>
                                                    </div>
                                                </div>
                                                <table class="table table-bordered mt-3" id="tableD2" runat="server">
                                                    <thead class="table-secondary">
                                                        <tr>
                                                            <td class="table-warning"></td>
                                                            <td class="table-warning fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動欄位")%></td>
                                                            <td class="table-secondary fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "原始資料")%></td>
                                                            <td class="table-danger fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動資料")%></td>
                                                            <td></td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <tr>
                                                            <td class="bg-yellow align-middle">
                                                                <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                            <td class="bg-yellow w-15">
                                                                <aspxform:XDropDownList ID="ddlChangeColumnType" runat="server" CssClass="pt-3"></aspxform:XDropDownList>
                                                                <aspxform:XTextBox ID="txtChangeColumnName" runat="server" CssClass="w-100 pt-3" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                                <aspxform:XTextBox ID="hidChangeColumnName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                            </td>
                                                            <td class="table-light">
                                                                <aspxform:XTextBox ID="txtSourceData1" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                                <aspxform:XLabel ID="lblSourceData1" runat="server" Text="123"></aspxform:XLabel>
                                                                <div id="divAtcSourceData">
                                                                    <uc3:UcAtcCostCentre runat="server" ID="UcAtcDocType" />
                                                                </div>
                                                            </td>
                                                            <td class="bg-red">
                                                                <aspxform:XTextBox ID="txtChangeData1" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                                <cc1:AutoComplete ID="atcChangeData1" runat="server" CssClass="d-none" ValueField="DEPTNO" TextField="DEPTNO_DEPTABBV" SearchField="DEPTNO,DEPTABBV">
                                                                    <Columns>
                                                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門代碼" Width="70px" />
                                                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門簡稱" Width="70px" />
                                                                    </Columns>
                                                                </cc1:AutoComplete>
                                                                <aspxform:XDateTimePicker ID="dtpChangeData1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                                <aspxform:XDropDownList ID="ddlChangeData1" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                                                            </td>
                                                            <td class="align-middle">
                                                                <a onclick="TOPCO.deleteblock('FRM036_D2',this)" style="cursor: pointer;">
                                                                    <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                                </a>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                    <tfoot>
                                                        <tr class="text-center">
                                                            <td colspan="5">
                                                                <aspxform:XAddBlockButton id="btnAddD2" CssClass="btn btn-secondary" runat="server" TableName="FRM036_D2" DataSource="Topco_BPM"></aspxform:XAddBlockButton>
                                                                <%--<button class="btn btn-secondary" type="button" onclick="addD2Row();"><%=PageLangs.Get("EForm036_AddApply", "加入異動資料")%></button>--%>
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
                    <div id="divReport" class="d-none">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform036_Report", "日/週報")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblReportClass" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="日報" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="週報"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidReportClassName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">                               
                                <aspxform:XLabel ID="lblDateTitle" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblWeekTitle" runat="server"></aspxform:XLabel>                               
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpReportDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XDropDownList ID="ddlWeek" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                                <button class="btn btn-secondary" type="button" onclick="SelectD1Row();"><%=PageLangs.Get("EForm036_Select", "查詢")%></button>
                            </div>
                        </div>
                    </div>
                    <div id="divERPTT" class="d-none">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_SystemName", "系統名稱")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="XDropDownList2" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-12 TitleTleft">
                                <table class="table table-bordered mt-3" id="tableD2ERP" runat="server">
                                    <thead class="table-secondary">
                                        <tr>
                                            <td class="table-warning"></td>
                                            <td class="table-warning fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動欄位")%></td>
                                            <td class="table-secondary fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "原始資料")%></td>
                                            <td class="table-danger fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動資料")%></td>
                                            <td></td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="bg-yellow align-middle">
                                                <aspxform:XGridLineNo ID="gnoD2ERP" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                            <td class="bg-yellow w-15">
                                                <aspxform:XDropDownList ID="ddlChangeColumnTypeERP" runat="server" CssClass="pt-3"></aspxform:XDropDownList>
                                                <aspxform:XTextBox ID="txtChangeColumnNameERP" runat="server" CssClass="w-100 pt-3" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeColumnNameERP" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </td>
                                            <td class="table-light">
                                                <aspxform:XTextBox ID="txtSourceData1ERP" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblSourceData1ERP" runat="server" Text="123"></aspxform:XLabel>
                                                <div id="divAtcSourceDataERP">
                                                    <uc3:UcAtcCostCentre runat="server" ID="UcAtcCostCentreERP" />
                                                </div>
                                            </td>
                                            <td class="bg-red">
                                                <aspxform:XTextBox ID="txtChangeData1ERP" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                <cc1:AutoComplete ID="atcChangeData1ERP" runat="server" CssClass="d-none" ValueField="DEPTNO" TextField="DEPTNO_DEPTABBV" SearchField="DEPTNO,DEPTABBV">
                                                    <Columns>
                                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門代碼" Width="70px" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門簡稱" Width="70px" />
                                                    </Columns>
                                                </cc1:AutoComplete>
                                                <aspxform:XDateTimePicker ID="dtpChangeData1ERP" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                <aspxform:XDropDownList ID="ddlChangeData1ERP" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                                            </td>
                                            <td class="align-middle">
                                                <a onclick="TOPCO.deleteblock('FRM036_D2',this)" style="cursor: pointer;">
                                                    <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                </a>
                                            </td>
                                        </tr>
                                    </tbody>
                                    <tfoot>
                                        <tr class="text-center">
                                            <td colspan="5">
                                                <aspxform:XAddBlockButton ID="XAddBlockButton1" CssClass="btn btn-secondary" runat="server" TableName="FRM036_D2" DataSource="Topco_BPM"></aspxform:XAddBlockButton>
                                                <%--<button class="btn btn-secondary" type="button" onclick="addD2Row();"><%=PageLangs.Get("EForm036_AddApply", "加入異動資料")%></button>--%>
                                            </td>
                                        </tr>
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
                            <h2 class="SubTitle"><%=PageLangs.Get("eform036_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp1", "1.原因說明欄請詳填修改理由。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp2", "2.選取表單異動時，")%><span class="fw-bolder"><%=PageLangs.Get("eform036_Exp2_1", "僅能異動自己發起且已歸檔的表單")%></span><%=PageLangs.Get("eform036_Exp2_2", "，可透過查詢功能查詢欲異動的表單，並選擇為異動資料。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp3", "3.選取表單異動時，此資料異動申請除原應簽核人員外，另將送至原表單的簽核人員進行簽核。")%>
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
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
        TOPCO.FnsReady.push(function () {
            GetCostCentre();
        });
            validateMsg = {
                FormSameValue: '<%= PageLangs.Get("eform036_validate_FormSame","該表單已經選擇過！") %>',
            };
        </script>
    </form>
</body>
</html>
