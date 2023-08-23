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

        UAtcChangeContact.CoCode = LoginUser.CoCode;
        UAtcChangeContact.DataBind();
        UcAtcChangeContact1.CoCode = LoginUser.CoCode;
        UcAtcChangeContact1.DataBind();
        UcAtcChangeContact2.CoCode = LoginUser.CoCode;
        UcAtcChangeContact2.DataBind();
        UcAtcChangeContact3.CoCode = LoginUser.CoCode;
        UcAtcChangeContact3.DataBind();
        //申請項目
        lblApplyTypeTitle.Text = PageLangs.Get("eform119_ApplyTypeTitle", "申請項目");
        //ddlApplyType.Items.Add(new ListItem("", ""));
        ddlApplyType.XDataBind = ddlApplyType.GetBPMBindingString(masterTable);
        ddlApplyType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlApplyType_{0}", 1), "使用者帳號"), "1"));
        ddlApplyType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlApplyType_{0}", 2), "異動資料"), "2"));
        //ddlApplyType.HiddenExpress = string.Format("javascript('PassUpdateFreqChange',{0})", ddlApplyType.XDataBind);


        //B2B帳號(可複選)
        lblB2BTitle.Text = PageLangs.Get("eform119_B2BTitle", "B2B帳號(可複選)");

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

        ////異動資料-窗口人員
        lblB2BNameTitle.Text = PageLangs.Get("eform119_lblB2BNameTitle", "公司/網域名稱");

        //ddlPassFormat.Items.Add(new ListItem("", ""));
        ////ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 1), "數字"), "1"));
        //ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 2), "大小寫英數字(不限制每種都有)"), "2"));

        lblB2BUrlTitle.Text = PageLangs.Get("eform119_lblB2BUrlTitle", "B2B網址");// PageLangs.Get("eform119_lblB2BUrlTitle", "異動後B2B網址");
        lblB2BUrl.XDataBind = lblB2BUrl.GetBPMBindingString(d3Table);

        lblChangeB2BUrlTitle.Text = PageLangs.Get("eform119_lblChangeB2BUrlTitle", "異動後B2B網址");
        txtChangeB2BUrl.XDataBind = txtChangeB2BUrl.GetBPMBindingString(d3Table);


        lblAccountNameTitle.Text = PageLangs.Get("eform119_lblAccountNameTitle", "帳號總號");
        lblAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);

        lblSubAccountNameTitle.Text = PageLangs.Get("eform119_lblSubAccountNameTitle", "個別帳號");
        lblSubAccountName.XDataBind = lblSubAccountName.GetBPMBindingString(d3Table);

        lblContactEmpNameTitle.Text = PageLangs.Get("eform119_lblContactEmpNameTitle", "異動前窗口人員");
        lblContactEmpName.XDataBind = lblContactEmpName.GetBPMBindingString(d3Table);

        lblContactEmailTitle.Text = PageLangs.Get("eform119_lblContactEmailTitle", "異動前窗口Email");
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(d3Table);



        lblChangeContactEmpTitle.Text = PageLangs.Get("eform119_lblContactEmailTitle", "異動後窗口人員");//變數未確定
        lblChangeContactEmailTitle.Text = PageLangs.Get("eform119_lblContactEmailTitle", "異動後窗口Email");//變數未確定

        lblChangeReasonTitle.Text = PageLangs.Get("eform119_lblChangeReasonTitle", "異動原因");
        txtChangeReason.XDataBind = txtChangeReason.GetBPMBindingString(d3Table);

        ////異動資料-窗口人員End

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


        //異動作業區塊 
        tableD3.SetGridAttr(d3Table, trCounts: 1);
        //共用區塊
        lblChangeTypeTitle.Text = PageLangs.Get("eform119_lblChangeTypeTitle", "異動作業");
        ddlChangeType.XDataBind = ddlChangeType.GetBPMBindingString(d3Table);
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 1), "異動窗口人員"), "1"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 2), "刪除帳號"), "2"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 3), "異動B2B網址"), "3"));
        ddlChangeType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform119_ddlChangeType_{0}", 4), "異動帳號"), "4"));
        hidChangeTypeName.XDataBind = hidChangeTypeName.GetBPMBindingString(d3Table);//異動資料名稱

        ddlB2BNameInfo.XDataBind = ddlB2BNameInfo.GetBPMBindingString(d3Table);

        hidB2B.HiddenExpress = string.Format("javascript('B2BNameValueChange',{0})", ddlB2BNameInfo.XDataBind);
        //ddlApplyType.HiddenExpress = string.Format("javascript('PassUpdateFreqChange',{0})", ddlApplyType.XDataBind);

        lblB2BUrl.XDataBind = lblB2BUrl.GetBPMBindingString(d3Table);
        lblAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);
        lblSubAccountName.XDataBind = lblSubAccountName.GetBPMBindingString(d3Table);
        txtChangeReason.XDataBind = txtChangeReason.GetBPMBindingString(d3Table);
        //共用區塊End

        //異動帳號區塊
        lblChangeAccountNameTitle.Text = PageLangs.Get("eform119_lblChangeAccountNameTitle", "異動後帳號總帳");
        txtChangeAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);
        lblChangeSubAccountNameTitle.Text = PageLangs.Get("eform119_lblChangeSubAccountNameTitle", "異動後個別帳號");
        txtChangeSubAccountName.XDataBind = lblAccountName.GetBPMBindingString(d3Table);
        //異動帳號區塊End

        //異動窗口人員區塊

        hidContactCoCode.XDataBind = hidContactCoCode.GetBPMBindingString(d3Table);
        hidContactDeptNo.XDataBind = hidContactDeptNo.GetBPMBindingString(d3Table);
        hidContactDeptName.XDataBind = hidContactDeptName.GetBPMBindingString(d3Table);
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(d3Table);

        hidChangeContactDeptNo.XDataBind = hidChangeContactDeptNo.GetBPMBindingString(d3Table);
        hidChangeContactDeptName.XDataBind = hidChangeContactDeptName.GetBPMBindingString(d3Table);

        //atcChangeContact.XDataBindText = atcChangeContact.GetBPMBindingString(tableName: d3Table, colName: "ChangeContactEmpName");
        //atcChangeContact.XDataBindValue = atcChangeContact.GetBPMBindingString(tableName: d3Table, colName: "ChangeContactEmpNo");




        lblChangeContactEmail.XDataBind = lblChangeContactEmail.GetBPMBindingString(d3Table);
        //異動窗口人員區塊End


        //異動作業區塊



        //綁定明細表End

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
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
        System.Data.DataTable dt = new System.Data.DataTable();
        dt = srv.GetB2BNameInfo(LoginUser.CoCode);
        ListItem list = new ListItem();
        foreach (System.Data.DataRow row in dt.Rows)
        {
            ListItem listitem = new ListItem(row["B2BName"].ToString(), row["B2BName"].ToString());
            listitem.Attributes.Add("data-B2BUrl", row["B2BUrl"].ToString());
            listitem.Attributes.Add("data-AccountName", row["AccountName"].ToString());
            listitem.Attributes.Add("data-SubAccountName", row["SubAccountName"].ToString());
            listitem.Attributes.Add("data-ContactCoCode", row["ContactCoCode"].ToString());
            listitem.Attributes.Add("data-ContactDeptNo", row["ContactDeptNo"].ToString());
            listitem.Attributes.Add("data-ContactDeptName", row["ContactDeptName"].ToString());
            listitem.Attributes.Add("data-ContactEmpNo", row["ContactEmpNo"].ToString());
            listitem.Attributes.Add("data-ContactEmpName", row["ContactEmpName"].ToString());
            listitem.Attributes.Add("data-ContactEmail", row["ContactEmail"].ToString());
            ddlB2BNameInfo.Items.Add(listitem);
        }

        rptB2BAccount.DataSource = srv.GetB2BAcountInfo("A");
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
                    <%--測試區塊--%>
                    <input type="button" value="取得B2B帳號資訊SQL語法" onclick="GetB2BAcountInfo('A');" />
                    <input type="button" value="取得窗口申請執行之作業範圍" onclick="GetWorkScope();" />
                    <input type="button" value="判斷是否已有核准人員SQL語法" onclick="GetApplyInfo();" />
                    <%--測試區塊End--%>


                    <div class="mt-4">
                        <%--申請項目--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-1 ContentB"></div>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-9 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="mb-4 d-none">
                        <%--B2B帳號(可複選)--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <%--   <table id="B2BAcconutTable" class="table table-bordered d-none">
                                    <thead>
                                        <tr>
                                            <td>選取</td>
                                            <td>工號</td>
                                            <td>公司/網域名稱</td>
                                            <td>B2B網址</td>
                                            <td>帳號總號</td>
                                            <td>個別帳號</td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>--%>
                                <%--<aspxform:XTextBox ID="txtB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                <asp:Repeater ID="rptB2BAccount" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-bordered">
                                            <tr>
                                                <td>選取</td>
                                                <td>公司/網域名稱</td>
                                                <td>B2B網址</td>
                                                <td>帳號總號</td>
                                                <td>個別帳號</td>
                                            </tr>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr>
                                            <td class="align-middle text-center" style="padding-left: 20px">
                                                <div class="form-check form-check-inline d-flex justify-content-center d-flex align-items-center">
                                                    <input class="form-check-input" type="checkbox" id='<%# "cbxB2BAccount_" + Container.ItemIndex %>'
                                                        name='<%# "cbxB2BAccount_" + Container.ItemIndex %>' value='<%# Eval("B2BUrl") %>' />
                                                    <%--<label class="mr-2" for='<%# "cbxWorkScope1_" + Container.ItemIndex %>'><%# Eval("WorkScopeItemName") %></label>--%>
                                                </div>
                                            </td>
                                            <td>
                                                <label class="mr-2" for='<%# "lblB2BName_" + Container.ItemIndex %>'><%# Eval("B2BName") %></label>
                                                <%--<aspxform:XLabel ID="lblB2BName" runat="server" CssClass="text-break"><%# Eval("B2BName") %></aspxform:XLabel>--%>

                                            </td>
                                            <td>
                                                <label class="mr-2" for='<%# "lblB2BUrl_" + Container.ItemIndex %>'><%# Eval("B2BUrl") %></label>
                                                <%--<aspxform:XLabel ID="lblB2BUrl" runat="server" CssClass="text-break"><%# Eval("B2BUrl") %></aspxform:XLabel></td>--%>
                                            </td>
                                            <td>
                                                <label class="mr-2" for='<%# "lblAccountName_" + Container.ItemIndex %>'><%# Eval("AccountName") %></label>
                                                <%--<aspxform:XLabel ID="lblAccountName" runat="server" CssClass="text-break"><%# Eval("AccountName") %></aspxform:XLabel></td>--%>
                                            </td>
                                            <td>
                                                <label class="mr-2" for='<%# "lblSubAccountName_" + Container.ItemIndex %>'><%# Eval("SubAccountName") %></label>
                                                <%--<aspxform:XLabel ID="lblSubAccountName" runat="server" CssClass="text-break"><%# Eval("SubAccountName") %></aspxform:XLabel>--%></td>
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
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblApplyEmailTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplyEmail" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--備註--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblRemarksTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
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



                    <%--B2B帳號(可複選)--%>
                    <table class="table d-none" id="tableD1" runat="server" style="width: 100%">
                        <thead>
                            <tr class="TBborder">
                                <td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                            </tr>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidB2BName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidB2BUrl" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidAccountName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XLabel ID="hidSubAccountName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <%--窗口申請執行之作業範圍(可複選)--%>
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
                    <div class="mb-4">
                        <table class="table table-bordered" id="tableD3" runat="server" style="width: 100%">
                            <thead>
                                <tr class="TBborder col-2 d-none">
                                    <td class="" style="width: 100px;" id="thGnoA" runat="server"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="TBborder bg-yellow col-1 align-middle" style="width: 100px;">
                                        <aspxform:XGridLineNo ID="gnoD3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </td>
                                    <td class="col-10 p-0">
                                        <%--異動作業--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XDropDownList ID="ddlChangeType" runat="server" CssClass="w-50 d-flex justify-content-start" DataTextField="B2BName" DataValueField="B2BName">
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
                                            <div class="col-9 ContentB">
                                                <aspxform:XDropDownList ID="ddlB2BNameInfo" runat="server" CssClass="w-50 d-flex justify-content-start" DataTextField="B2BName" DataValueField="B2BName">
                                                </aspxform:XDropDownList>

                                                <aspxform:XTextBox ID="hidB2B" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--B2B網址--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblB2BUrlTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XLabel ID="lblB2BUrl" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後B2B網址--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblChangeB2BUrlTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XTextBox ID="txtChangeB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--帳號總號-個別帳號--%>
                                        <div class="row TBborder" runat="server">
                                            <%--帳號總號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblAccountNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--個別帳號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblSubAccountNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblSubAccountName" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後-帳號總號、異動後-個別帳號--%>
                                        <div class="row TBborder" runat="server">
                                            <%--異動後-帳號總號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblChangeAccountNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XTextBox ID="txtChangeAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後-個別帳號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblChangeSubAccountNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XTextBox ID="txtChangeSubAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--異動前窗口人員、異動前窗口Email--%>
                                        <div class="row TBborder" runat="server">
                                            <%--異動後-帳號總號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblContactEmpNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblContactEmpName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--異動後-個別帳號--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblContactEmailTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動後窗口人員、異動後窗口Email--%>
                                        <div class="row TBborder" runat="server">
                                            <%--異動後窗口人員--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeContactEmpTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <%-- <cc1:AutoComplete ID="atcChangeContact" TextField="empnamec" ValueField="empno"
                                                    runat="server" SearchField="deptno,deptabbv,empno,empnamec" OnClientSelectedValueChanged="atcChangeContactValueChange">
                                                    <Columns>
                                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="100px" Title="部門編號" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="120px" Title="部門名稱" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px" Title="工號" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                                    </Columns>
                                                </cc1:AutoComplete>--%>
                                                <table>
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <aspxform:XGridLineNo ID="XGridLineNo1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                            </td>
                                                            <td>
                                                <uc3:UcAtcChangeContact runat="server" ID="UAtcChangeContact" />

                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>

                                                <aspxform:XTextBox ID="hidChangeContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangeContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--異動後窗口Email--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeContactEmailTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XLabel ID="lblChangeContactEmail" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--異動原因--%>
                                        <div class="row TBborder" runat="server">
                                            <%--異動後窗口人員--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblChangeReasonTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 ContentB">
                                                <aspxform:XTextBox ID="txtChangeReason" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>










                                    </td>
                                    <td class="col-1 align-middle">
                                        <uc3:UcAtcChangeContact runat="server" ID="UcAtcChangeContact3" />

                                        <button id="btnDel" type="button" class="btn btn-danger" onclick="delD3Row(this);"><%=PageLangs.Get("eform039_D1DelItem", "刪除")%></button>
                                    </td>
                                </tr>

                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="12">
                                        <button type="button" class="btn btn-secondary" onclick="addD3Row()"><%=PageLangs.Get("eform039_D1AddItem", "新增申請")%></button>
                                        @@@<uc3:UcAtcChangeContact runat="server" ID="UcAtcChangeContact2" />
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>


                    <uc3:UcAtcChangeContact runat="server" ID="UcAtcChangeContact1" />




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
            .table-bordered td {
                border: 1px solid #b6b6b6;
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
                    //FRM119_D3
                    ddlB2BNameInfoValue: '<%= PageLangs.Get("eform119_validate_ddlB2BNameInfo","公司/網域名稱為必填！") %>',
                    atcChangeContactValue: '<%= PageLangs.Get("eform119_validate_atcChangeContact","異動後窗口人員為必填！") %>',
                    txtChangeReasonValue: '<%= PageLangs.Get("eform119_validate_txtChangeReason","異動原因為必填！") %>',
                    txtChangeB2BUrlValue: '<%= PageLangs.Get("eform119_validate_txtChangeB2BUrl","異動後B2B網址為必填！") %>',
                    txtChangeAccountNameValue: '<%= PageLangs.Get("eform119_validate_txtChangeAccountName","異動後帳號總號為必填！") %>',
                    txtChangeSubAccountNameValue: '<%= PageLangs.Get("eform119_validate_txtChangeSubAccountName","異動後個別帳號為必填！") %>',



                    cb1WorkScopeNameValue: '<%= PageLangs.Get("eform119_validate_cb1WorkScopeNameValue","請填寫其他選項欄位") %>',
                    accountError: '<%= PageLangs.Get("eform119_validate_accountError","該用戶已經存在，不用再發起申請！") %>',
                    IsNaNValue: '<%= PageLangs.Get("eform119_validate_IsNaNValue","密碼長度需為數字！") %>',
                    txtB2BUrlRegexValue: '<%= PageLangs.Get("eform119_validate_txtB2BUrlRegexValue","B2B網址格式不正確") %>',

                };
                //初始化
                $('#lblApplyEmail span').text(YZSoft.LoginUser.Mail);
                //initB2BNameInfo();

                //初始化WorkScopeItemName
                agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
                init_txtWorkScopeItemName('1');
                init_txtWorkScopeItemName('2');
                //載入暫存資料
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


                //FRM119測試區塊
                //initTable();
                //FRM119測試區塊

            });
        </script>
    </form>
</body>
</html>
