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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform119/UcAtcChangeContact.ascx" TagPrefix="uc3" TagName="UcAtcChangeContact" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform119/UcAtcB2BNameInfo.ascx" TagPrefix="uc3" TagName="UcAtcB2BNameInfo" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM119";
        var d1Table = "FRM119_D1";
        var d2Table = "FRM119_D2";
        var d3Table = "FRM119_D3";
        var srv = new FRM119Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform119_FormName", "B2B帳號使用申請單");
        hidFormName.Value = PageLangs.Get("eform119_FormName", "B2B帳號使用申請單");

        ////使用者帳號區塊////
        //申請項目
        lblApplyTypeTitle.Text = PageLangs.Get("eform119_ApplyTypeTitle", "申請項目");
        ddlApplyType.XDataBind = ddlApplyType.GetBPMBindingString(masterTable);
        hidApplyTypeName.XDataBind = hidApplyTypeName.GetBPMBindingString(masterTable);
        ddlApplyType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlApplyType_{0}", 1), "使用者帳號"), "1"));
        ddlApplyType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlApplyType_{0}", 2), "異動資料"), "2"));
        hidApplyTypeName.HiddenExpress = string.Format("javascript('ApplyTypeChange',{0})", ddlApplyType.XDataBind);

        //B2B帳號(可複選)
        lblB2BTitle1.Text = PageLangs.Get("eform119_B2BTitle1", "B2B帳號");
        lblB2BTitle2.Text = PageLangs.Get("eform119_B2BTitle2", "(可複選)");
        //申請人Email
        lblApplyEmailTitle.Text = PageLangs.Get("eform119_lblApplyEmailTitle", "申請人Email");
        lblApplyEmail.XDataBind = lblApplyEmail.GetBPMBindingString(masterTable);

        //備註
        lblRemarksTitle.Text = PageLangs.Get("eform119_lblRemarksTitle", "備註");
        txtRemarks.XDataBind = txtRemarks.GetBPMBindingString(masterTable);

        ///取得窗口申請執行之作業範圍
        lblApplyType1WorkScopeItemIDTitle.Text = PageLangs.Get("eform119_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");
        hidApplyType1WorkScopeID1.Text = "1";
        lblApplyType1WorkScopeName1.Text = PageLangs.Get("eform119_WorkScopeItemID1", "一、接收、確認/回覆資訊");
        hidApplyType1WorkScopeID2.Text = "2";
        lblApplyType1WorkScopeName2.Text = PageLangs.Get("eform119_WorkScopeItemID2", "二、查詢資訊");
        ///取得窗口申請執行之作業範圍-異動帳號
        lblApplyType2WorkScopeItemIDTitle.Text = PageLangs.Get("eform119_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");
        hidApplyType2WorkScopeID1.Text = "1";
        lblApplyType2WorkScopeName1.Text = PageLangs.Get("eform119_WorkScopeItemID1", "一、接收、確認/回覆資訊");
        hidApplyType2WorkScopeID2.Text = "2";
        lblApplyType2WorkScopeName2.Text = PageLangs.Get("eform119_WorkScopeItemID2", "二、查詢資訊");
        //綁定明細表
        ///B2B帳號(可複選)
        tableD1.SetGridAttr(d1Table);
        hidB2BName.XDataBind = hidB2BName.GetBPMBindingString(d1Table);
        hidB2BUrl.XDataBind = hidB2BUrl.GetBPMBindingString(d1Table);
        hidAccountName.XDataBind = hidAccountName.GetBPMBindingString(d1Table);
        hidSubAccountName.XDataBind = hidSubAccountName.GetBPMBindingString(d1Table);

        ///取得窗口申請執行之作業範圍
        tableD2.SetGridAttr(d2Table);
        hidWorkScopeID.XDataBind = hidWorkScopeID.GetBPMBindingString(d2Table);
        hidWorkScopeName.XDataBind = hidWorkScopeName.GetBPMBindingString(d2Table);
        hidWorkScopeItemID.XDataBind = hidWorkScopeItemID.GetBPMBindingString(d2Table);
        hidWorkScopeItemName.XDataBind = hidWorkScopeItemName.GetBPMBindingString(d2Table);
        hidWorkScopeItemKey.XDataBind = hidWorkScopeItemKey.GetBPMBindingString(d2Table);
        hidChangeDocSeq.XDataBind = hidChangeDocSeq.GetBPMBindingString(d2Table);
        ////使用者帳號區塊 End ////


        ////異動資料區塊
        ////異動資料-窗口人員
        lblChangeTypeTitle.Text = PageLangs.Get("eform119_lblChangeTypeTitle", "異動作業");
        ddlChangeType.XDataBind = ddlChangeType.GetBPMBindingString(d3Table);
        hidChangeTypeName.XDataBind = hidChangeTypeName.GetBPMBindingString(d3Table);

        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 1), "異動窗口人員"), "1"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 2), "刪除帳號"), "2"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 3), "異動B2B網址"), "3"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 4), "異動帳號"), "4"));
        hidChangeTypeName.HiddenExpress = string.Format("javascript('ChangeTypeChange',{0})", ddlChangeType.XDataBind);



        tableD3.SetGridAttr(d3Table, trCounts: 1);

        //公司/網域名稱
        lblB2BNameTitle.Text = PageLangs.Get("eform119_lblB2BNameTitle", "公司/網域名稱");
        UcAtcB2BNameInfo.CoCode = LoginUser.CoCode;
        UcAtcB2BNameInfo.DataBind();
        atcB2BName.XDataBind = atcB2BName.GetBPMBindingString(d3Table);
        atcB2BName.Express = string.Format("javascript('B2BNameInfoValueChange',{0})", ddlChangeType.XDataBind);
        ///共用區塊
        lblB2BUrl.XDataBind = lblB2BUrl.GetBPMBindingString(d3Table);
        lblAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);
        lblSubAccountName.XDataBind = lblSubAccountName.GetBPMBindingString(d3Table);

        hidContactCoCode.XDataBind = hidContactCoCode.GetBPMBindingString(d3Table);
        hidContactDeptNo.XDataBind = hidContactDeptNo.GetBPMBindingString(d3Table);
        hidContactDeptName.XDataBind = hidContactDeptName.GetBPMBindingString(d3Table);
        hidContactEmpNo.XDataBind = hidContactEmpNo.GetBPMBindingString(d3Table);
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(d3Table);
        //SeqNo
        hidSeqNo.XDataBind = hidSeqNo.GetBPMBindingString(d3Table);
        hidItemDocSeq.XDataBind = hidItemDocSeq.GetBPMBindingString(d3Table);

        ////異動前窗口人員 
        hidContactEmpName.XDataBind = hidContactEmpName.GetBPMBindingString(d3Table);


        ////異動後窗口人員 
        UcAtcChangeContact.CoCode = LoginUser.CoCode;
        UcAtcChangeContact.DataBind();
        hidChangeContactEmpNo.Express = string.Format("javascript('ChangeContactEmpNoValueChange',{0})", ddlChangeType.XDataBind);

        hidChangeContactEmpNo.XDataBind = hidChangeContactEmpNo.GetBPMBindingString(d3Table);
        hidChangeContactEmpName.XDataBind = hidChangeContactEmpName.GetBPMBindingString(d3Table);
        hidChangeContactDeptNo.XDataBind = hidChangeContactDeptNo.GetBPMBindingString(d3Table);
        hidChangeContactDeptName.XDataBind = hidChangeContactDeptName.GetBPMBindingString(d3Table);
        lblChangeContactEmail.XDataBind = lblChangeContactEmail.GetBPMBindingString(d3Table);
        ////異動後B2B網址 
        txtChangeB2BUrl.XDataBind = txtChangeB2BUrl.GetBPMBindingString(d3Table);


        ////異動後帳號總帳 
        txtChangeAccountName.XDataBind = txtChangeAccountName.GetBPMBindingString(d3Table);
        ////異動後個別帳號 
        txtChangeSubAccountName.XDataBind = txtChangeSubAccountName.GetBPMBindingString(d3Table);


        //異動原因
        lblChangeReasonTitle.Text = PageLangs.Get("eform119_lblChangeReasonTitle", "異動原因");
        txtChangeReason.XDataBind = txtChangeReason.GetBPMBindingString(d3Table);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        {

        }
        Bind(srv);//資料綁定autoComplete
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    /// 
    private void Bind(FRM119Service srv)
    {
        string eformID = "119";

        //B2B帳號(可複選)
        rptB2BAccount.DataSource = srv.GetB2BAcountInfo(LoginUser.CoCode);
        rptB2BAccount.DataBind();

        ////使用者帳號區塊////
        ///取得窗口申請執行之作業範圍-
        string ApplyType1workScopeID1 = hidApplyType1WorkScopeID1.Text;
        System.Data.DataTable ApplyTypeDtWorkScope1 = srv.GetWorkScope(ApplyType1workScopeID1, eformID);
        foreach (System.Data.DataRow row in ApplyTypeDtWorkScope1.Rows)
        {
            row["WorkScopeItemName"] = PageLangs.Get(row["WorkScopeItemKey"].ToString(), row["WorkScopeItemName"].ToString()).ToString();
        }
        rptApplyType1WorkScope1.DataSource = ApplyTypeDtWorkScope1;
        rptApplyType1WorkScope1.DataBind();

        string ApplyType1workScopeID2 = hidApplyType1WorkScopeID2.Text;
        System.Data.DataTable ApplyType1DtWorkScope2 = srv.GetWorkScope(ApplyType1workScopeID2, eformID);
        foreach (System.Data.DataRow row in ApplyType1DtWorkScope2.Rows)
        {
            row["WorkScopeItemName"] = PageLangs.Get(row["WorkScopeItemKey"].ToString(), row["WorkScopeItemName"].ToString()).ToString();
        }
        rptApplyType1WorkScope2.DataSource = ApplyType1DtWorkScope2;
        rptApplyType1WorkScope2.DataBind();

        ////異動資料區塊////
        string ApplyType2workScopeID1 = hidApplyType1WorkScopeID1.Text;
        System.Data.DataTable ApplyType2DtWorkScope1 = srv.GetWorkScope(ApplyType2workScopeID1, eformID);
        foreach (System.Data.DataRow row in ApplyType2DtWorkScope1.Rows)
        {
            row["WorkScopeItemName"] = PageLangs.Get(row["WorkScopeItemKey"].ToString(), row["WorkScopeItemName"].ToString()).ToString();
        }
        rptWorkScopeApplyType2_1.DataSource = ApplyType2DtWorkScope1;
        rptWorkScopeApplyType2_1.DataBind();

        string ApplyType2workScopeID2 = hidApplyType1WorkScopeID2.Text;
        System.Data.DataTable ApplyType2DtWorkScope2 = srv.GetWorkScope(ApplyType2workScopeID2, eformID);
        foreach (System.Data.DataRow row in ApplyType2DtWorkScope2.Rows)
        {
            row["WorkScopeItemName"] = PageLangs.Get(row["WorkScopeItemKey"].ToString(), row["WorkScopeItemName"].ToString()).ToString();
        }
        rptWorkScopeApplyType2_2.DataSource = ApplyType2DtWorkScope2;
        rptWorkScopeApplyType2_2.DataBind();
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
    <script src="../../scripts/eForm/eform119.js?20240112001"></script>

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

                    <div class="mt-4">
                        <table class="table table-bordered" id="table1" runat="server" style="width: 100%">
                            <tr class="p-0 border-0">
                                <td class="TBborder col-auto d-none" id="divTDGon1">
                                    <aspxform:XLabel ID="lblGon1" runat="server" CssClass="invisible">01</aspxform:XLabel>
                                </td>
                                <td class="col-11 p-0" id="divTDGon2">
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray" id="divApplyTypeTitle">
                                            <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-25 dllH ">
                                            </aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                                <td class="col-1" id="divTDGon3" style="border-top: 1px solid #b6b6b6; border-right: 1px solid #b6b6b6;">
                                    <button type="button" class="btn invisible pb-0"><%=PageLangs.Get("eform119_D3DelItem", "刪除")%></button>
                                </td>
                            </tr>
                        </table>

                    </div>
                    <div class="mb-4" id="dviApplyType1">
                        <table class="table table-bordered " id="table2" runat="server" style="width: 100%; margin-top: -1px">
                            <tbody>
                                <tr>
                                    <td class="p-0">
                                        <%--B2B帳號(可複選)--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray p-0">
                                                <div class="container">
                                                    <div class="row-fluid justify-content-center inline">
                                                        <span class="font-red ">*</span>
                                                        <aspxform:XLabel ID="lblB2BTitle1" runat="server"></aspxform:XLabel>
                                                    </div>
                                                    <div class="row-fluid justify-content-center">
                                                        <aspxform:XLabel ID="lblB2BTitle2" runat="server"></aspxform:XLabel>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-10 ContentB table-responsive ">
                                                <asp:Repeater ID="rptB2BAccount" runat="server">
                                                    <HeaderTemplate>
                                                        <table class="table table-bordered B2BNameTable m-1" style="width: 100%">
                                                            <tr class="fw-bold" style="background-color: rgb(80,124,209)">
                                                                <td class="col-1 text-center text-break text-white"><%=PageLangs.Get("eform119_D1Table1", "選取")%></td>
                                                                <td class="col-2 text-center text-break text-white"><%=PageLangs.Get("eform119_D1Table2", "公司/網域名稱")%></td>
                                                                <td class="col-5 text-center text-break text-white"><%=PageLangs.Get("eform119_D1Table3", "B2B網址")%></td>
                                                                <td class="col-2 text-center text-break text-white"><%=PageLangs.Get("eform119_D1Table4", "帳號總號")%></td>
                                                                <td class="col-2 text-center text-break text-white"><%=PageLangs.Get("eform119_D1Table5", "個別帳號")%></td>
                                                                <td class="col-2 text-center text-break text-white d-none"><%=PageLangs.Get("eform119_D1Table6", "窗口人員")%></td>
                                                                <td class="col-2 text-center text-break text-white d-none"><%=PageLangs.Get("eform119_D1Table7", "窗口人員姓名")%></td>
                                                            </tr>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="">
                                                            <td class="align-middle text-center">
                                                                <div class="form-check d-flex justify-content-center d-flex align-items-center">
                                                                    <input class="form-check-input" type="checkbox" id='<%# "cbxB2BAccount_" + Container.ItemIndex %>'
                                                                        name='<%# "cbxB2BAccount_" + Container.ItemIndex %>' value='<%# Eval("B2BUrl") %>' />
                                                                </div>
                                                            </td>
                                                            <td class="align-middle text-left">
                                                                <label class="mr-2 text-break" for='<%# "lblB2BName_" + Container.ItemIndex %>'><%# Eval("B2BName") %></label>
                                                            </td>
                                                            <td class="align-middle text-left">
                                                                <label class="mr-2 text-break" for='<%# "lblB2BUrl_" + Container.ItemIndex %>'><%# Eval("B2BUrl") %></label>
                                                            </td>
                                                            <td class="align-middle">
                                                                <label class="mr-2 text-break" for='<%# "lblAccountName_" + Container.ItemIndex %>'><%# Eval("AccountName") %></label>
                                                            </td>
                                                            <td class="align-middle">
                                                                <label class="mr-2 text-break" for='<%# "lblSubAccountName_" + Container.ItemIndex %>'><%# Eval("SubAccountName") %></label>
                                                            </td>
                                                            <td class="align-middle d-none">
                                                                <label class="mr-2 text-break" for='<%# "lblContactEmpNo_" + Container.ItemIndex %>'><%# Eval("ContactEmpNo") %></label>
                                                            </td>
                                                            <td class="align-middle d-none">
                                                                <label class="mr-2 text-break" for='<%# "lblContactEmpName_" + Container.ItemIndex %>'><%# Eval("ContactEmpName") %></label>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                            </div>
                                        </div>
                                        <%--申請人Email--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblApplyEmailTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XLabel ID="lblApplyEmail" runat="server" CssClass="text-break"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--備註--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblRemarksTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB m-0">
                                                <aspxform:XTextBox ID="txtRemarks" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--窗口申請執行之作業範圍(可複選)--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblApplyType1WorkScopeItemIDTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--一、接收、確認/回覆資訊--%>
                                            <div class="col-5 ContentB">
                                                <div class="col-12 text-left pl-0">
                                                    <aspxform:XTextBox ID="hidApplyType1WorkScopeID1" runat="server" HiddenInput="true">1</aspxform:XTextBox>
                                                    <aspxform:XLabel ID="lblApplyType1WorkScopeName1" runat="server">一、接收、確認/回覆資訊</aspxform:XLabel>
                                                    <asp:Repeater ID="rptApplyType1WorkScope1" runat="server">
                                                        <HeaderTemplate>
                                                            <table>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">
                                                                    <div class="form-check form-check-inline d-flex align-items-center ">
                                                                        <input class="form-check-input" type="checkbox" <%--id='<%# "cbxWorkScopeApplyType1_1_" + Container.ItemIndex %>'--%>
                                                                            name='<%# "cbxWorkScopeApplyType1_1_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                                        <label class="mr-2" for='<%# "cbxWorkScopeApplyType1_1_" + Container.ItemIndex %>' data-workscopeitemkey="<%# Eval("WorkScopeItemKey") %>"><%# Eval("WorkScopeItemName") %></label>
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
                                            <%--二、查詢資訊”--%>
                                            <div class="col-5 ContentB">
                                                <div class="col-12 text-left pl-0">
                                                    <aspxform:XTextBox ID="hidApplyType1WorkScopeID2" runat="server" HiddenInput="true">2</aspxform:XTextBox>
                                                    <aspxform:XLabel ID="lblApplyType1WorkScopeName2" runat="server">二、查詢資訊</aspxform:XLabel>
                                                    <asp:Repeater ID="rptApplyType1WorkScope2" runat="server">
                                                        <HeaderTemplate>
                                                            <table>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">
                                                                    <div class="form-check form-check-inline  d-flex align-items-center">
                                                                        <input class="form-check-input" type="checkbox" <%--id='<%# "cbxWorkScopeApplyType1_2_" + Container.ItemIndex %>' --%>
                                                                            name='<%# "cbxWorkScopeApplyType1_2_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                                        <label class="mr-2" for='<%# "cbxWorkScopeApplyType1_2_" + Container.ItemIndex %>' data-workscopeitemkey="<%# Eval("WorkScopeItemKey") %>"><%# Eval("WorkScopeItemName") %></label>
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
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>



                    <%--B2B帳號(可複選)明細表--%>
                    <table class="table d-none" id="tableD1" runat="server" style="width: 100%">
                        <thead>
                            <tr class="TBborder">
                                <%--<td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>--%>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidB2BName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidB2BUrl" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidAccountName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidSubAccountName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <%--窗口申請執行之作業範圍(可複選)明細表--%>
                    <table class="table  " id="tableD2" runat="server" style="width: 100%">
                        <thead>
                            <tr class="TBborder">
                                <%--<td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>--%>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidWorkScopeID" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidWorkScopeName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidWorkScopeItemID" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidWorkScopeItemName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidWorkScopeItemKey" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidChangeDocSeq" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <%--異動資料--%>
                    <div class="mb-4" id="dviApplyType2">
                        <table class="table table-bordered " id="tableD3" runat="server" style="width: 100%; margin-top: -1px">
                            <thead>
                                <tr class="TBborder col-2 d-none">
                                    <td class="d-none" style="width: 100px;" id="thGnoA" runat="server"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr name="trD3">
                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0" style="width: 50px; margin-top: -1px" id="divGno">
                                        <aspxform:XGridLineNo ID="gnoD3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>

                                    </td>
                                    <td class="col-11 p-0">
                                        <aspxform:XTextBox ID="hidItemDocSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <%--異動作業--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray " id="divChangeTypeTitle">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB d-flex align-items-center">
                                                <aspxform:XDropDownList ID="ddlChangeType" runat="server" CssClass="w-25 dllH">
                                                </aspxform:XDropDownList>
                                                <aspxform:XTextBox ID="hidChangeTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--公司/網域名稱--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblB2BNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <div id="divAtcB2BNameData" class="w-100 d-flex align-items-center">
                                                    <uc3:UcAtcB2BNameInfo runat="server" ID="UcAtcB2BNameInfo" />
                                                </div>
                                                <aspxform:XTextBox ID="atcB2BName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidSeqNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--B2B網址--%>
                                        <div class="row TBborder" runat="server" id="divB2BUrl">
                                            <div class="col-2 Title bg-gray ">
                                                <span id="lblB2BUrlTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblB2BUrlTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblB2BUrlTitle1", "異動前")%></font><%=PageLangs.Get("eform119_lblB2BUrlTitle2", "B2B網址")%>
                                                </span>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XLabel ID="lblB2BUrl" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後B2B網址--%>
                                        <div class="row TBborder" runat="server" id="divChangeB2BUrl">
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <span id="lblChangeB2BUrlTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblChangeB2BUrlTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblChangeB2BUrlTitle1", "異動後")%></font><%=PageLangs.Get("eform119_lblChangeB2BUrlTitle2", "B2B網址")%>
                                                </span>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XTextBox ID="txtChangeB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--帳號總號-個別帳號--%>
                                        <div class="row TBborder" runat="server" id="divAccountName">
                                            <%--帳號總號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span id="lblAccountNameTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblAccountNameTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblAccountNameTitle1", "異動前")%></font><%=PageLangs.Get("eform119_lblAccountNameTitle2", "帳號總號")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--個別帳號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span id="lblSubAccountNameTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblSubAccountNameTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblSubAccountNameTitle1", "異動前")%></font><%=PageLangs.Get("eform119_lblSubAccountNameTitle2", "個別帳號")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblSubAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後-帳號總號、異動後-個別帳號--%>
                                        <div class="row TBborder" runat="server" id="divChangeAccountName">
                                            <%--異動後-帳號總號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <span id="lblChangeAccountNameTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblChangeAccountNameTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblChangeAccountNameTitle1", "異動後")%></font><%=PageLangs.Get("eform119_lblChangeAccountNameTitle2", "帳號總號")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtChangeAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後-個別帳號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <span id="lblChangeSubAccountNameTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblChangeSubAccountNameTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblChangeSubAccountNameTitle1", "異動後")%></font><%=PageLangs.Get("eform119_lblChangeSubAccountNameTitle2", "個別帳號")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtChangeSubAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--異動前窗口人員、異動前窗口Email--%>
                                        <div class="row TBborder" runat="server" id="dviContactEmpName">
                                            <%--異動前-異動前窗口人員--%>
                                            <div class="col-2 Title bg-gray  d-flex align-items-center">
                                                <span id="lblContactEmpNameTitle2" class="fw-bold">
                                                    <font id="lblContactEmpNameTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblContactEmpNameTitle1", "異動前")%></font><%=PageLangs.Get("eform119_lblContactEmpNameTitle2", "窗口人員")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblContactEmpName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--異動前-異動前窗口Email--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span id="lblContactEmailTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblContactEmailTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblContactEmailTitle1", "異動前")%></font><%=PageLangs.Get("eform119_lblContactEmailTitle2", "窗口Email")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後窗口人員、異動後窗口Email--%>
                                        <div class="row TBborder" runat="server" id="divChangeContactEmp">
                                            <%--異動後窗口人員--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <span id="lblChangeContactEmpTitle2" class="fw-bold">
                                                    <font id="lblChangeContactEmpTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblChangeContactEmpTitle1", "異動後")%></font><%=PageLangs.Get("eform119_lblChangeContactEmpTitle2", "窗口人員")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <div id="divAtcChangeContact" class="w-100 d-flex align-items-center">
                                                    <uc3:UcAtcChangeContact runat="server" ID="UcAtcChangeContact" />
                                                </div>
                                                <aspxform:XTextBox ID="hidChangeContactEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後窗口Email--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span id="lblChangeContactEmailTitle2" class="fw-bold pt-1 pb-1">
                                                    <font id="lblChangeContactEmailTitle1" class="fw-bold text-danger"><%=PageLangs.Get("eform119_lblChangeContactEmailTitle1", "異動後")%></font><%=PageLangs.Get("eform119_lblChangeContactEmailTitle2", "窗口Email")%>
                                                </span>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblChangeContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動原因--%>
                                        <div class="row TBborder " runat="server" id="divChangeReason">
                                            <%--異動原因--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeReasonTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XTextBox ID="txtChangeReason" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--窗口申請執行之作業範圍(可複選)--%>
                                        <div id="divWorkScope" class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblApplyType2WorkScopeItemIDTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--一、接收、確認/回覆資訊--%>
                                            <div class="col-5 ContentB">
                                                <div class="col-12 text-left pl-0">
                                                    <aspxform:XTextBox ID="hidApplyType2WorkScopeID1" runat="server" HiddenInput="true">1</aspxform:XTextBox>
                                                    <aspxform:XLabel ID="lblApplyType2WorkScopeName1" runat="server">一、接收、確認/回覆資訊</aspxform:XLabel>
                                                    <asp:Repeater ID="rptWorkScopeApplyType2_1" runat="server">
                                                        <HeaderTemplate>
                                                            <table>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">
                                                                    <div class="form-check form-check-inline d-flex align-items-center ">
                                                                        <input class="form-check-input" type="checkbox" <%-- id='<%# "cbxWorkScope1_" + Container.ItemIndex %>'--%>
                                                                            name='<%# "cbxWorkScopeApplyType2_1_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                                        <%--  onclick=" GetCheckBoxListInputApplyType2(this);" />--%>
                                                                        <label class="mr-2" for='<%# "cbxWorkScopeApplyType2_1_" + Container.ItemIndex %>' data-workscopeitemkey="<%# Eval("WorkScopeItemKey") %>"><%# Eval("WorkScopeItemName") %></label>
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
                                            <%--二、查詢資訊”--%>
                                            <div class="col-5 ContentB">
                                                <div class="col-12 text-left pl-0">
                                                    <aspxform:XTextBox ID="hidApplyType2WorkScopeID2" runat="server" HiddenInput="true">2</aspxform:XTextBox>
                                                    <aspxform:XLabel ID="lblApplyType2WorkScopeName2" runat="server">二、查詢資訊</aspxform:XLabel>
                                                    <asp:Repeater ID="rptWorkScopeApplyType2_2" runat="server">
                                                        <HeaderTemplate>
                                                            <table>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="align-middle text-left border-0 p-0" style="padding-left: 5px">
                                                                    <div class="form-check form-check-inline  d-flex align-items-center">
                                                                        <input class="form-check-input" type="checkbox" <%--id='<%# "cbxWorkScopeApplyType2_2_" + Container.ItemIndex %>'--%>
                                                                            name='<%# "cbxWorkScopeApplyType2_2_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                                        <%--    onclick=" GetCheckBoxListInputApplyType2(this);" />--%>
                                                                        <label class="mr-2" for='<%# "cbxWorkScopeApplyType2_2_" + Container.ItemIndex %>' data-workscopeitemkey="<%# Eval("WorkScopeItemKey") %>"><%# Eval("WorkScopeItemName") %></label>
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
                                        </div>

                                    </td>
                                    <td class=" col-1 align-middle" id="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <button id="btnDel" type="button" class="btn btn-danger" onclick="delD3Row(this);"><%=PageLangs.Get("eform119_D3DelItem", "刪除")%></button>
                                    </td>
                                </tr>

                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="12" style="border: 1px solid #b6b6b6 !important">
                                        <button type="button" class="btn btn-secondary" onclick="addD3Row()"><%=PageLangs.Get("eform119_D3AddItem", "新增申請")%></button>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <%--<uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>

                    <h2 class="SubTitle"><%= PageLangs.Get("eform119_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform119_label_ListText1","1.本表單發起後，將送簽帳號窗口人員。若申請的帳號不適合跨單位共用，帳號窗口人員得向申請人說明原因後，予以退件。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform119_label_ListText2","2.本表單經申請人發起歸檔後，申請人方可於B2B帳號查詢平台取得密碼。") %></p>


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
        <style>
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -0.8px !important;
            }

            .table {
                border-bottom: 0px solid #b6b6b6 !important;
            }

            .table-responsive {
                max-height: 400px;
            }

            .B2BNameTable tr:nth-child(even) {
                background-color: rgb(239,243,251);
            }

            .B2BNameTable tr:nth-child(odd) {
                background-color: white;
            }

            .dllH {
                height: 36px !important;
            }
        </style>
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
                    //FRM119,FRM119_D1,FRM119_D2
                    lblB2BTitleValue: '<%= PageLangs.Get("eform119_validate_lblB2BTitle","B2B帳號(可複選)為必填！") %>',
                    cb1WorkScopeIDValue: '<%= PageLangs.Get("eform119_validate_cblWorkScopeID","窗口申請執行之作業範圍(可複選)為必填！") %>',
                    cb1WorkScopeNameValue: '<%= PageLangs.Get("eform119_validate_cb1WorkScopeNameValue","請填寫其他選項欄位") %>',
                    //FRM119_D3
                    ddlB2BNameInfoValue: '<%= PageLangs.Get("eform119_validate_ddlB2BNameInfo","公司/網域名稱為必填！") %>',
                    atcChangeContactValue: '<%= PageLangs.Get("eform119_validate_atcChangeContact","異動後窗口人員為必填！") %>',
                    txtChangeReasonValue: '<%= PageLangs.Get("eform119_validate_txtChangeReason","異動原因為必填！") %>',
                    txtChangeB2BUrlValue: '<%= PageLangs.Get("eform119_validate_txtChangeB2BUrl","異動後B2B網址為必填！") %>',
                    txtChangeAccountNameValue: '<%= PageLangs.Get("eform119_validate_txtChangeAccountName","異動後帳號總號為必填！") %>',
                    txtChangeSubAccountNameValue: '<%= PageLangs.Get("eform119_validate_txtChangeSubAccountName","異動後個別帳號為必填！") %>',
                    txtChangeB2BUrlRegexValue: '<%= PageLangs.Get("eform119_validate_txtChangeB2BUrlRegexValue","異動後B2B網址格式不正確") %>',
                    UpdataWorkScopeItemValue: '<%= PageLangs.Get("eform119_validate_UpdataWorkScopeItemValue","已更新申請執行之作業範圍!") %>',
                    checkRepeatApplyValue1: '<%= PageLangs.Get("eform119_validate_checkRepeatApplyValue1","第") %>',
                    checkRepeatApplyValue2: '<%= PageLangs.Get("eform119_validate_checkRepeatApplyValue2","第2筆異動作業已重複申請！") %>'
                };
                //初始化
                $('#lblApplyEmail span').text(YZSoft.LoginUser.Mail);

                //載入帳號使用-明細暫存資料D1
                agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
                if (agent['FormTablesByName']['FRM119_D1'].Rows.length > 0) {
                    initB2BAccountData(agent['FormTablesByName']['FRM119_D1'].Rows, false);
                }

                //初始化WorkScopeItemName
                agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
                init_txtWorkScopeItemName('1');
                init_txtWorkScopeItemName('2');
                //載入帳號使用-明細暫存資料D2
                if (agent['FormTablesByName']['FRM119_D2'].Rows.length > 0) {
                    if (agent['FormTablesByName']['FRM119'].Rows[0].ApplyType == '1') {
                        init_WorkScopeItemData(agent['FormTablesByName']['FRM119_D2'].Rows, false);
                    } else if (agent['FormTablesByName']['FRM119'].Rows[0].ApplyType == '2') {
                        init_WorkScopeItemDataApplyType2(agent['FormTablesByName']['FRM119_D2'].Rows, false);
                    }
                }

                //綁定blur事件
                $("input:checkbox[name^='cbxB2BAccount']").on('click', function () {
                    GetB2BAccountList();
                })
                $("input:checkbox[name^='cbxWorkScopeApplyType1_']").on('click', function () {
                    GetCheckBoxListInput();
                })
                $("input:text[id^='txtWorkScopeItemNameApplyType1_']").on('blur', function () {
                    GetCheckBoxListInput();
                })
                //異動資料區塊20240112

                //初始化 checkbox click
                //$("input:checkbox[name^='cbxWorkScopeApplyType2_']").on('click', function () {
                //    GetCheckBoxListInputApplyType2();
                //})
                //初始化 textBox blur
                $("input:text[id^='txtWorkScopeItemNameApplyType2_']").on('blur', function () {
                    //eventCheckBoxToTextBox();
                })
                //異動資料區塊20240112

                if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0) {
                    initD3AutoComplete(agent['FormTablesByName']['FRM119_D3'].Rows);
                } else {
                    agent.findGridFromTableName('', 'FRM119_D3').clearBlocks();
                }

            });
        </script>

    </form>
</body>
</html>
