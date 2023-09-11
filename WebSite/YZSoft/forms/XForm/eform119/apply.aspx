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
        lblWorkScopeItemIDTitle.Text = PageLangs.Get("eform119_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");
        hidWorkScopeID1.Text = "1";
        lblWorkScopeName1.Text = PageLangs.Get("eform119_WorkScopeItemID1", "一、接收、確認/回覆資訊");
        hidWorkScopeID2.Text = "2";
        lblWorkScopeName2.Text = PageLangs.Get("eform119_WorkScopeItemID2", "二、查詢資訊");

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
        atcB2BName.XDataBind = atcB2BName.GetBPMBindingString(d3Table);
        UcAtcB2BNameInfo.CoCode = LoginUser.CoCode;
        UcAtcB2BNameInfo.DataBind();
        hidB2B.HiddenExpress = string.Format("javascript('B2BNameInfoValueChange',{0})", ddlChangeType.XDataBind);
        ///共用區塊
        lblB2BUrl.XDataBind = lblB2BUrl.GetBPMBindingString(d3Table);
        lblAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);
        lblSubAccountName.XDataBind = lblSubAccountName.GetBPMBindingString(d3Table);

        hidContactCoCode.XDataBind = hidContactCoCode.GetBPMBindingString(d3Table);
        hidContactDeptNo.XDataBind = hidContactDeptNo.GetBPMBindingString(d3Table);
        hidContactDeptName.XDataBind = hidContactDeptName.GetBPMBindingString(d3Table);
        hidContactEmpNo.XDataBind = hidContactEmpNo.GetBPMBindingString(d3Table);
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(d3Table);

        //B2B網址
        lblB2BUrlTitle1.InnerText = PageLangs.Get("eform119_lblB2BUrlTitle1", "異動前");// PageLangs.Get("eform119_lblB2BUrlTitle", "異動前B2B網址");
        lblB2BUrlTitle2.InnerText = PageLangs.Get("eform119_lblB2BUrlTitle", "B2B網址");// PageLangs.Get("eform119_lblB2BUrlTitle", "異動前B2B網址");
        //帳號總號
        lblAccountNameTitle1.InnerText = PageLangs.Get("eform119_lblAccountNameTitle1", "異動前");
        lblAccountNameTitle2.InnerText = PageLangs.Get("eform119_lblAccountNameTitle2", "帳號總號");
        //個別帳號
        lblSubAccountNameTitle1.InnerText = PageLangs.Get("eform119_lblSubAccountNameTitle1", "異動前");
        lblSubAccountNameTitle2.InnerText = PageLangs.Get("eform119_lblSubAccountNameTitle2", "個別帳號");
        /////////////異動窗口人員/////////////
        //異動前窗口人員
        lblContactEmpNameTitle1.InnerText = PageLangs.Get("eform119_lblContactEmpNameTitle1", "異動前");
        lblContactEmpNameTitle2.InnerText = PageLangs.Get("eform119_lblContactEmpNameTitle2", "窗口人員");
        lblContactEmpName.XDataBind = lblContactEmpName.GetBPMBindingString(d3Table);
        //異動前窗口Email
        lblContactEmailTitle1.InnerText = PageLangs.Get("eform119_lblContactEmailTitle1", "異動前");
        lblContactEmailTitle2.InnerText = PageLangs.Get("eform119_lblContactEmailTitle2", "窗口Email");


        //異動後窗口人員
        lblChangeContactEmpTitle1.InnerText = PageLangs.Get("eform119_lblContactEmailTitle2", "異動後");
        lblChangeContactEmpTitle2.InnerText = PageLangs.Get("eform119_lblContactEmailTitle2", "窗口人員");
        UAtcChangeContact.CoCode = LoginUser.CoCode;
        UAtcChangeContact.DataBind();
        hidChangeContactEmpNo.HiddenExpress = string.Format("javascript('ChangeContactEmpNoValueChange',{0})", ddlChangeType.XDataBind);

        hidChangeContactEmpNo.XDataBind = hidChangeContactEmpNo.GetBPMBindingString(d3Table);
        hidChangeContactEmpName.XDataBind = hidChangeContactEmpName.GetBPMBindingString(d3Table);
        hidChangeContactDeptNo.XDataBind = hidChangeContactDeptNo.GetBPMBindingString(d3Table);
        hidChangeContactDeptName.XDataBind = hidChangeContactDeptName.GetBPMBindingString(d3Table);
        lblChangeContactEmail.XDataBind = lblChangeContactEmail.GetBPMBindingString(d3Table);
        //異動後窗口Email
        lblChangeContactEmailTitle1.InnerText = PageLangs.Get("eform119_lblContactEmailTitle1", "異動後");
        lblChangeContactEmailTitle2.InnerText = PageLangs.Get("eform119_lblContactEmailTitle2", "窗口Email");
        //異動後B2B網址
        lblChangeB2BUrlTitle1.InnerText = PageLangs.Get("eform119_lblChangeB2BUrlTitle1", "異動後");
        lblChangeB2BUrlTitle2.InnerText = PageLangs.Get("eform119_lblChangeB2BUrlTitle2", "B2B網址");
        txtChangeB2BUrl.XDataBind = txtChangeB2BUrl.GetBPMBindingString(d3Table);


        //異動後帳號總帳
        lblChangeAccountNameTitle1.InnerText = PageLangs.Get("eform119_lblChangeAccountNameTitle1", "異動後");
        lblChangeAccountNameTitle2.InnerText = PageLangs.Get("eform119_lblChangeAccountNameTitle2", "帳號總帳");
        txtChangeAccountName.XDataBind = txtChangeAccountName.GetBPMBindingString(d3Table);
        //異動後個別帳號
        lblChangeSubAccountNameTitle1.InnerText = PageLangs.Get("eform119_lblChangeSubAccountNameTitle1", "異動後");
        lblChangeSubAccountNameTitle2.InnerText = PageLangs.Get("eform119_lblChangeSubAccountNameTitle2", "個別帳號");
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

        ///取得窗口申請執行之作業範圍
        string workScopeID1 = hidWorkScopeID1.Text;
        rptWorkScope1.DataSource = srv.GetWorkScope(workScopeID1, eformID);
        rptWorkScope1.DataBind();

        string workScopeID2 = hidWorkScopeID2.Text;
        rptWorkScope2.DataSource = srv.GetWorkScope(workScopeID2, eformID);
        rptWorkScope2.DataBind();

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
    <script src="../../scripts/eForm/eform119.js?20230816001"></script>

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
                            <tr class="p-0">
                                <td class="TBborder col-auto d-none" id="divTDGon1">
                                    <aspxform:XLabel ID="XLabel1" runat="server" CssClass="invisible">1</aspxform:XLabel>
                                </td>
                                <td class="col-11 p-0" id="divTDGon2">
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray" id="divApplyTypeTitle">
                                            <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-25">
                                            </aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                                <td class="TBborderCustomB col-1" id="divTDGon3">
                                    <button type="button" class="btn invisible pb-0"><%=PageLangs.Get("eform039_D1DelItem", "刪除")%></button>

                                </td>
                            </tr>
                        </table>


                        <%--申請項目--%>
                        <%-- <div class="row TBborder" runat="server">
                            <div class="col-1 ContentB" id="divApplyTypeUI"></div>
                            <div class="col-2 Title bg-gray" id="divApplyTypeTitle">
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-9 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>--%>
                    </div>
                    <div class="mb-4" id="dviApplyType1">
                        <%--B2B帳號(可複選)--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BTitle1" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblB2BTitle2" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB table-responsive ">
                                <asp:Repeater ID="rptB2BAccount" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-bordered B2BNameTable" style="width: 100%">
                                            <tr class="fw-bold" style="background-color: rgb(80,124,209)">
                                                <td class="text-white">選取</td>
                                                <td class="text-white">公司/網域名稱</td>
                                                <td class="text-white">B2B網址</td>
                                                <td class="text-white">帳號總號</td>
                                                <td class="text-white">個別帳號</td>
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
                                            <td>
                                                <label class="mr-2 text-break" for='<%# "lblB2BName_" + Container.ItemIndex %>'><%# Eval("B2BName") %></label>
                                            </td>
                                            <td>
                                                <label class="mr-2 text-break" for='<%# "lblB2BUrl_" + Container.ItemIndex %>'><%# Eval("B2BUrl") %></label>
                                            </td>
                                            <td>
                                                <label class="mr-2 text-break" for='<%# "lblAccountName_" + Container.ItemIndex %>'><%# Eval("AccountName") %></label>
                                            </td>
                                            <td>
                                                <label class="mr-2 text-break" for='<%# "lblSubAccountName_" + Container.ItemIndex %>'><%# Eval("SubAccountName") %></label>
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
                                <aspxform:XLabel ID="lblWorkScopeItemIDTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--一、接收、確認/回覆資訊--%>
                            <div class="col-5 ContentB">
                                <div class="col-12 text-left pl-0">
                                    <aspxform:XTextBox ID="hidWorkScopeID1" runat="server" HiddenInput="true">1</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName1" runat="server">一、接收、確認/回覆資訊</aspxform:XLabel>
                                    <asp:Repeater ID="rptWorkScope1" runat="server">
                                        <HeaderTemplate>
                                            <table>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr>
                                                <td class="align-middle text-left" style="padding-left: 5px">
                                                    <div class="form-check form-check-inline d-flex align-items-center ">
                                                        <input class="form-check-input" type="checkbox" id='<%# "cbxWorkScope1_" + Container.ItemIndex %>'
                                                            name='<%# "cbxWorkScope1_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                        <label class="mr-2" for='<%# "cbxWorkScope1_" + Container.ItemIndex %>'><%# Eval("WorkScopeItemName") %></label>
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
                                    <aspxform:XTextBox ID="hidWorkScopeID2" runat="server" HiddenInput="true">2</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName2" runat="server">二、查詢資訊</aspxform:XLabel>
                                    <asp:Repeater ID="rptWorkScope2" runat="server">
                                        <HeaderTemplate>
                                            <table>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr>
                                                <td class="align-middle text-left" style="padding-left: 5px">
                                                    <div class="form-check form-check-inline  d-flex align-items-center">
                                                        <input class="form-check-input" type="checkbox" id='<%# "cbxWorkScope2_" + Container.ItemIndex %>' name='<%# "cbxWorkScope2_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                        <label class="mr-2" for='<%# "cbxWorkScope2_" + Container.ItemIndex %>'><%# Eval("WorkScopeItemName") %></label>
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
                    <table class="table d-none" id="tableD2" runat="server" style="width: 100%">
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
                            </tr>
                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <%--異動資料--%>
                    <div class="mb-4" id="dviApplyType2">
                        <table class="table table-bordered " id="tableD3" runat="server" style="width: 100%; margin-top: -1px">
                            <thead>
                                <tr class="TBborder TBborder1 col-2 d-none">
                                    <td class="d-none" style="width: 100px;" id="thGnoA" runat="server"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr class="TBborderCustomB ">
                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0" style="width: 50px; margin-top: -1px" id="divGno">
                                        <aspxform:XGridLineNo ID="gnoD3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </td>
                                    <td class="col-11 p-0">
                                        <%--異動作業--%>
                                        <div class="row TBborder TBborderCustomA" runat="server">
                                            <div class="col-2 Title bg-gray ColTitleCustomA" id="divChangeTypeTitle">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XDropDownList ID="ddlChangeType" runat="server" CssClass="w-25" DataTextField="B2BName" DataValueField="B2BName">
                                                </aspxform:XDropDownList>
                                                <aspxform:XTextBox ID="hidChangeTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--公司/網域名稱--%>
                                        <div class="row TBborder TBborderCustomA" runat="server">
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblB2BNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <%--  <aspxform:XDropDownList ID="ddlB2BName" runat="server" CssClass="w-25 " DataTextField="B2BName" DataValueField="B2BName">
                                                </aspxform:XDropDownList>--%>
                                                <div id="divAtcB2BNameData" class="w-100">
                                                    <uc3:UcAtcB2BNameInfo runat="server" ID="UcAtcB2BNameInfo" />
                                                </div>
                                                <aspxform:XTextBox ID="atcB2BName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidB2B" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--B2B網址--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divB2BUrl">
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <%--   <aspxform:XLabel ID="lblB2BUrlTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblB2BUrlTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblB2BUrlTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblB2BUrlTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XLabel ID="lblB2BUrl" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後B2B網址--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divChangeB2BUrl">
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <%--  <aspxform:XLabel ID="lblChangeB2BUrlTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblChangeB2BUrlTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblChangeB2BUrlTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblChangeB2BUrlTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XTextBox ID="txtChangeB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--帳號總號-個別帳號--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divAccountName">
                                            <%--帳號總號--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <%--                      <aspxform:XLabel ID="lblAccountNameTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblAccountNameTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblAccountNameTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblAccountNameTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--個別帳號--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <%--   <aspxform:XLabel ID="lblSubAccountNameTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblSubAccountNameTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblSubAccountNameTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblSubAccountNameTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblSubAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後-帳號總號、異動後-個別帳號--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divChangeAccountName">
                                            <%--異動後-帳號總號--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <%--                                        <aspxform:XLabel ID="lblChangeAccountNameTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblChangeAccountNameTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblChangeAccountNameTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblChangeAccountNameTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XTextBox ID="txtChangeAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後-個別帳號--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <%--   <aspxform:XLabel ID="lblChangeSubAccountNameTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblChangeSubAccountNameTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblChangeSubAccountNameTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblChangeSubAccountNameTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XTextBox ID="txtChangeSubAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--異動前窗口人員、異動前窗口Email--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="dviContactEmpName">
                                            <%--異動前-異動前窗口人員--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA d-flex align-items-center">
                                                <%--<aspxform:XLabel ID="lblContactEmpNameTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger">
                                                </aspxform:XLabel>--%>
                                                <span id="lblContactEmpNameTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblContactEmpNameTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                                <%--<aspxform:XLabel ID="lblContactEmpNameTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblContactEmpName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--異動前-異動前窗口Email--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <%--    <aspxform:XLabel ID="lblContactEmailTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblContactEmailTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblContactEmailTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblContactEmailTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB p-0">
                                                <aspxform:XLabel ID="lblContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後窗口人員、異動後窗口Email--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divChangeContactEmp">
                                            <%--異動後窗口人員--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <%--               <aspxform:XLabel ID="lblChangeContactEmpTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblChangeContactEmpTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblChangeContactEmpTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblChangeContactEmpTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <div id="divAtcSourceData" class="w-100">
                                                    <uc3:UcAtcChangeContact runat="server" ID="UAtcChangeContact" />
                                                </div>
                                                <aspxform:XTextBox ID="hidChangeContactEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後窗口Email--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <%--    <aspxform:XLabel ID="lblChangeContactEmailTitle1" runat="server" CssClass="p-0 m-0 fw-bold text-danger"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblChangeContactEmailTitle2" runat="server" CssClass="p-0 m-0 fw-bold"></aspxform:XLabel>--%>
                                                <span id="lblChangeContactEmailTitle1" runat="server" class="p-0 m-0 fw-bold text-danger"></span>
                                                <span id="lblChangeContactEmailTitle2" runat="server" class="p-0 m-0 fw-bold"></span>
                                            </div>
                                            <div class="col-3 ContentB p-0">
                                                <aspxform:XLabel ID="lblChangeContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動原因--%>
                                        <div class="row TBborder TBborderCustomA" runat="server" id="divChangeReason">
                                            <%--異動原因--%>
                                            <div class="col-2 Title bg-gray ColTitleCustomA">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeReasonTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XTextBox ID="txtChangeReason" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>

                                    </td>
                                    <td class="TBborderCustomB col-1 align-middle" id="divDel" style="margin-top: -1px">
                                        <button id="btnDel" type="button" class="btn btn-danger" onclick="delD3Row(this);"><%=PageLangs.Get("eform039_D1DelItem", "刪除")%></button>
                                    </td>
                                </tr>

                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="12">
                                        <button type="button" class="btn btn-secondary" onclick="addD3Row()"><%=PageLangs.Get("eform039_D1AddItem", "新增申請")%></button>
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
            .TBborderCustomA {
                border-bottom: 0px solid #b6b6b6 !important;
            }

            .TBborderCustomB {/*標題使用*/
                border: 0.4px solid #b6b6b6 !important;
            }
            
            .ColTitleCustomA {
                /*border: 0.4px solid #b6b6b6 !important;*/
                /*margin-top: -1px !important;*/
                /*border-right: 0.8px solid #b6b6b6 !important;*/ /*灰色*/
                /*border-bottom: 0.8px solid #b6b6b6 !important;*/
                /*border: 0.4px solid #b6b6b6 !important;*/
                margin-top: -1.4px !important;
                border-top: 0.4px solid #b6b6b6 !important; /*灰色*/
                border-right: 0.4px solid #b6b6b6 !important; /*灰色*/
                /*border-bottom: 0.4px solid #b6b6b6 !important;*/
            }

            .table {
                border-bottom: 0px solid #b6b6b6 !important;
            }

            .table-responsive {
                max-height: 200px;
            }

            .B2BNameTable tr:nth-child(even) {
                background-color: rgb(239,243,251);
            }

            .B2BNameTable tr:nth-child(odd) {
                background-color: white;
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
                    //以上確認完成 

                };
                //初始化
                $('#lblApplyEmail span').text(YZSoft.LoginUser.Mail);
                agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();


                //載入帳號使用明細暫存資料
                if (agent['FormTablesByName']['FRM119_D1'].Rows.length > 0) {
                    initB2BAccountData(agent['FormTablesByName']['FRM119_D1'].Rows, false);
                }


                //初始化WorkScopeItemName
                agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
                init_txtWorkScopeItemName('1');
                init_txtWorkScopeItemName('2');
                //載入暫存資料-使用帳號
                if (agent['FormTablesByName']['FRM119_D2'].Rows.length > 0) {
                    init_WorkScopeItemData(agent['FormTablesByName']['FRM119_D2'].Rows, false);
                }

                //綁定blur事件
                $("input:checkbox[name^='cbxWorkScope']").on('click', function () {
                    GetCheckBoxListInput();
                })
                $("input:text[id^='txtWorkScopeItemName']").on('blur', function () {
                    GetCheckBoxListInput();
                })

                $("input:checkbox[name^='cbxB2BAccount']").on('click', function () {
                    GetB2BAccountList();
                })
                if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0) {
                    initD3AutoComplete(agent['FormTablesByName']['FRM119_D3'].Rows, false);
                }

            });
        </script>
    </form>
</body>
</html>
