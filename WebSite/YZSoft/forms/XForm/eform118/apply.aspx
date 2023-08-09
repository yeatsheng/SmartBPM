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
        var masterTable = "FRM118";
        var d1Table = "FRM118_D1";
        var srv = new FRM118Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform118_FormName", "B2B新增帳號申請單");
        hidFormName.Value = PageLangs.Get("eform118_FormName", "B2B新增帳號申請單");
        lblB2BNameTitle.Text = PageLangs.Get("eform118_B2BName", "公司/網域名稱");
        txtB2BName.XDataBind = txtB2BName.GetBPMBindingString(masterTable);

        lblB2BUrlTitle.Text = PageLangs.Get("eform118_B2BUrl", "B2B網址");
        txtB2BUrl.XDataBind = txtB2BUrl.GetBPMBindingString(masterTable);

        lblAccountNameTitle.Text = PageLangs.Get("eform118_AccountName", "帳號總號");
        txtAccountName.XDataBind = txtAccountName.GetBPMBindingString(masterTable);
        lblSubAccountNameTitle.Text = PageLangs.Get("eform118_SubAccountName", "個別帳號");
        txtSubAccountName.XDataBind = txtSubAccountName.GetBPMBindingString(masterTable);

        //窗口人員
        lblContactEmpTitle.Text = PageLangs.Get("eform118_ContactEmp", "窗口員工");
        atcContact.XDataBindText = atcContact.GetBPMBindingString(tableName: masterTable, colName: "ContactEmpName");
        atcContact.XDataBindValue = atcContact.GetBPMBindingString(tableName: masterTable, colName: "ContactEmpNo");
        hidContactCoCode.XDataBind = hidContactCoCode.GetBPMBindingString(masterTable);
        hidContactDeptNo.XDataBind = hidContactDeptNo.GetBPMBindingString(masterTable);
        hidContactDeptName.XDataBind = hidContactDeptName.GetBPMBindingString(masterTable);

        lblContactEmailTitle.Text = PageLangs.Get("eform118_ContactEmail", "窗口Email");
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(masterTable);

        lblPassCanChangeTitle.Text = PageLangs.Get("eform118_PassCanChange", "密碼能變更");
        rblPassCanChange.XDataBind = rblPassCanChange.GetBPMBindingString(masterTable);
        rblPassCanChange.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassCanChange_{0}", 1), "能"), "1"));
        rblPassCanChange.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassCanChange_{0}", 0), "不能"), "0"));
        //PageLangs.Get(string.Format("eform005_ReportToChairman_{0}", listItem.Value), listItem.Text);

        lblPassLengthTitle.Text = PageLangs.Get("eform118_PassLength", "密碼長度");
        lblPassLengthSubTitle.Text = PageLangs.Get("eform118_PassLengthSub", "個字元");
        txtPassLength.XDataBind = txtPassLength.GetBPMBindingString(masterTable);
        txtPassLength.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtPassLength.XDataBind);

        lblPassUpdateFreqTitle.Text = PageLangs.Get("eform118_PassUpdateFreq", "密碼更新頻率");
        ddlPassUpdateFreq.XDataBind = ddlPassUpdateFreq.GetBPMBindingString(masterTable);
        hidPassUpdateFreqName.XDataBind = hidPassUpdateFreqName.GetBPMBindingString(masterTable);
        //<asp:ListItem Value=""></asp:ListItem>
        //<asp:ListItem Value="1">一個月</asp:ListItem>
        //<asp:ListItem Value="2">三個月</asp:ListItem>
        //<asp:ListItem Value="3">六個月</asp:ListItem>
        //<asp:ListItem Value="4">十二個月</asp:ListItem>
        ddlPassUpdateFreq.Items.Add(new ListItem("", ""));
        ddlPassUpdateFreq.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassUpdateFreq_{0}", 1), "一個月"), "1"));
        ddlPassUpdateFreq.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassUpdateFreq_{0}", 2), "三個月"), "2"));
        ddlPassUpdateFreq.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassUpdateFreq_{0}", 3), "六個月"), "3"));
        ddlPassUpdateFreq.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassUpdateFreq_{0}", 4), "十二個月"), "4"));
        hidPassUpdateFreqName.HiddenExpress = string.Format("javascript('PassUpdateFreqChange',{0})", ddlPassUpdateFreq.XDataBind);

        lblPassFormatTitle.Text = PageLangs.Get("eform118_PassFormat", "密碼格式");
        ddlPassFormat.XDataBind = ddlPassFormat.GetBPMBindingString(masterTable);
        hidPassFormatName.XDataBind = hidPassFormatName.GetBPMBindingString(masterTable);
        //<asp:ListItem Value=""></asp:ListItem>
        // <asp:ListItem Value="1">數字</asp:ListItem>
        //<asp:ListItem Value="2">大小寫英數字(不限制每種都有)</asp:ListItem>
        //<asp:ListItem Value="3">大小寫英數字(三種都有)</asp:ListItem>
        //<asp:ListItem Value="4">數字、特殊符號、大寫英文字(三種都有)</asp:ListItem>
        //<asp:ListItem Value="5">大小寫英數字、特殊符號(四種都有)</asp:ListItem>
        ddlPassFormat.Items.Add(new ListItem("", ""));
        ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 1), "數字"), "1"));
        ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 2), "大小寫英數字(不限制每種都有)"), "2"));
        ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 3), "大小寫英數字(三種都有)"), "3"));
        ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 4), "數字、特殊符號、大寫英文字(三種都有)"), "4"));
        ddlPassFormat.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormatName_{0}", 5), "大小寫英數字、特殊符號(四種都有)"), "5"));
        hidPassFormatName.HiddenExpress = string.Format("javascript('PassFormatChange',{0})", ddlPassFormat.XDataBind);

        lblNowPasswordTitle.Text = PageLangs.Get("eform118_NowPassword", "現有密碼");
        txtNowPassword.XDataBind = txtNowPassword.GetBPMBindingString(masterTable);


        lblPersonalUseTitle.Text = PageLangs.Get("eform118_PersonalUse", "帳號使用性質");
        rblPersonalUse.XDataBind = rblPersonalUse.GetBPMBindingString(masterTable);
        hidPersonalUseName.XDataBind = hidPersonalUseName.GetBPMBindingString(masterTable); //不取消載入後資料會被清空
        //<asp:ListItem Value="A" Text="公司共用"></asp:ListItem>
        //<asp:ListItem Value="B" Text="單位共用"></asp:ListItem>
        //<asp:ListItem Value="C" Text="個人使用"></asp:ListItem>
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "A"), "公司共用"), "A"));
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "B"), "單位共用"), "B"));
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "C"), "個人使用"), "C"));
        hidPersonalUseName.HiddenExpress = string.Format("javascript('PersonalUseChange',{0})", rblPersonalUse.XDataBind);


        lblRemarksTitle.Text = PageLangs.Get("eform118_Remarks", "備註");
        txtRemarks.XDataBind = txtRemarks.GetBPMBindingString(masterTable);

        ///取得窗口申請執行之作業範圍
        lblWorkScopeItemIDTitle.Text = PageLangs.Get("eform118_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");
        //GetWorkScope
        cbxWorkScope1.XDataBind = cbxWorkScope1.GetBPMBindingString(d1Table);
        cbxWorkScope2.XDataBind = cbxWorkScope2.GetBPMBindingString(d1Table);
        cbxWorkScope1.HiddenExpress = string.Format("javascript('GetCheckBoxList',{0})", cbxWorkScope1.XDataBind);
        cbxWorkScope2.HiddenExpress = string.Format("javascript('GetCheckBoxList',{0})", cbxWorkScope2.XDataBind);

        //txtWorkScopeItemName1.XDataBind = txtWorkScopeItemName1.GetBPMBindingString(d1Table);
        //txtWorkScopeItemName2.XDataBind = txtWorkScopeItemName2.GetBPMBindingString(d1Table);
        //txtWorkScopeItemName1.HiddenExpress = string.Format("javascript('blurWorkScopeItemName',{0})", txtWorkScopeItemName1.XDataBind);//取消
        //txtWorkScopeItemName2.HiddenExpress = string.Format("javascript('blurWorkScopeItemName',{0})", txtWorkScopeItemName2.XDataBind);//取消

        hidWorkScopeID1.Text = "1";
        lblWorkScopeName1.Value = PageLangs.Get("eform118_WorkScopeItemID", "一、接收、確認/回覆資訊");
        hidWorkScopeID2.Text = "2";
        lblWorkScopeName1.Value = PageLangs.Get("eform118_WorkScopeItemID", "二、查詢資訊");

        //綁定明細表
        tableD1.SetGridAttr(d1Table);
        hidWorkScopeID.XDataBind = hidWorkScopeID.GetBPMBindingString(d1Table);
        hidWorkScopeName.XDataBind = hidWorkScopeName.GetBPMBindingString(d1Table);
        hidWorkScopeItemID.XDataBind = hidWorkScopeItemID.GetBPMBindingString(d1Table);
        hidWorkScopeItemName.XDataBind = hidWorkScopeItemName.GetBPMBindingString(d1Table);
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
    private void Bind(FRM118Service srv)
    {
        string eformID = "118";
        atcContact.DataSource = srv.GetContact(LoginUser.CoCode);
        atcContact.DataBind();

        ///取得窗口申請執行之作業範圍
        string workScopeID1 = hidWorkScopeID1.Text;
        cbxWorkScope1.DataSource = srv.GetWorkScope(workScopeID1, eformID);
        cbxWorkScope1.DataBind();

        string workScopeID2 = hidWorkScopeID2.Text;
        cbxWorkScope2.DataSource = srv.GetWorkScope(workScopeID2, eformID);
        cbxWorkScope2.DataBind();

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
    <script src="../../scripts/eForm/eform118.js?20230607001"></script>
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
                    <%--    <div class="mt-4 mb-4">
                        <label>測試區塊</label>
                        <div></div>
                        <input type="button" id="getContact" value="取得窗口人員" name="取得窗口人員" onclick="GetContact()" />
                        <div></div>
                        <div></div>
                        <input type="button" id="getR6" value="取得窗口申請執行之作業範圍" name="取得窗口申請執行之作業範圍" onclick="GetWorkScope();" />
                        <div></div>
                        <div></div>
                        <input type="button" id="getA" value="getCheckBoxList" name="getCheckBoxList" onclick="GetCheckBoxList();" />
                        <div></div>
                        <div></div>
                        <input type="button" id="getBCCC" value="checkURL" name="" onclick="checkURL();" />
                        <div></div>
                        <label>測試區塊End</label>
                    </div>--%>

                    <div class="mt-4 mb-4">
                        <%--XLabel--%>
                        <%--公司/網域名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtB2BName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--B2B網址--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BUrlTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--帳號總號--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                            <%--個別帳號--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblSubAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtSubAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--窗口員工--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblContactEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <cc1:AutoComplete ID="atcContact" TextField="empnamec" ValueField="empno"
                                    runat="server" SearchField="deptno,deptabbv,empno,empnamec" OnClientSelectedValueChanged="atcContactValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="100px" Title="部門編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="120px" Title="部門名稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px" Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="hidContactCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidContactDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidContactDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--窗口Email--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblContactEmailTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblContactEmail" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--密碼能變更--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPassCanChangeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblPassCanChange" runat="server" RepeatDirection="Horizontal">
                                    <%--   <asp:ListItem Value="1" Text="能"></asp:ListItem>
                                    <asp:ListItem Value="0" Text="不能"></asp:ListItem>--%>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                        <%--密碼長度--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblPassLengthTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtPassLength" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblPassLengthSubTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--密碼更新頻率--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblPassUpdateFreqTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XDropDownList ID="ddlPassUpdateFreq" runat="server">
                                    <%--   <asp:ListItem Value=""></asp:ListItem>
                                    <asp:ListItem Value="1">一個月</asp:ListItem>
                                    <asp:ListItem Value="2">三個月</asp:ListItem>
                                    <asp:ListItem Value="3">六個月</asp:ListItem>
                                    <asp:ListItem Value="4">十二個月</asp:ListItem>--%>
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidPassUpdateFreqName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--密碼格式--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPassFormatTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XDropDownList ID="ddlPassFormat" runat="server">
                                    <%--    <asp:ListItem Value=""></asp:ListItem>
                                    <asp:ListItem Value="1">數字</asp:ListItem>
                                    <asp:ListItem Value="2">大小寫英數字(不限制每種都有)</asp:ListItem>
                                    <asp:ListItem Value="3">大小寫英數字(三種都有)</asp:ListItem>
                                    <asp:ListItem Value="4">數字、特殊符號、大寫英文字(三種都有)</asp:ListItem>
                                    <asp:ListItem Value="5">大小寫英數字、特殊符號(四種都有)</asp:ListItem>--%>
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidPassFormatName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--現有密碼--%>
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblNowPasswordTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtNowPassword" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <%--帳號使用性質--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPersonalUseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblPersonalUse" runat="server" RepeatDirection="Horizontal">
                                    <%--       <asp:ListItem Value="A" Text="公司共用"></asp:ListItem>
                                    <asp:ListItem Value="B" Text="單位共用"></asp:ListItem>
                                    <asp:ListItem Value="C" Text="個人使用"></asp:ListItem>--%>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidPersonalUseName" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                                <div class="text-left ">
                                    <aspxform:XTextBox ID="hidWorkScopeID1" runat="server" HiddenInput="true">1</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName1" runat="server">一、接收、確認/回覆資訊</aspxform:XLabel>
                                    <aspxform:XCheckBoxList ID="cbxWorkScope1" runat="server" DataTextField="WorkScopeItemName" DataValueField="WorkScopeItemID"></aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtWorkScopeItemName1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--二、查詢資訊”--%>
                            <div class="col-5 ContentB">
                                <div class="text-left">
                                    <aspxform:XTextBox ID="hidWorkScopeID2" runat="server" HiddenInput="true">2</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName2" runat="server">二、查詢資訊</aspxform:XLabel>
                                    <aspxform:XCheckBoxList ID="cbxWorkScope2" runat="server" DataTextField="WorkScopeItemName" DataValueField="WorkScopeItemID"></aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtWorkScopeItemName2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%--    <table class="table d-none" id="table1" runat="server" style="width: 100%">--%>
                    <table class="table" id="tableD1" runat="server" style="width: 100%">
                        <thead>
                            <tr class="TBborder">
                                <%--<td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>--%>
                            </tr>
                        </thead>
                        <tbody>
                            <tr id="trData" class="BorderedA">
                                <td class="BorderedA text-right">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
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
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <%--<uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>--%>
                    <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>

                    <h2 class="SubTitle"><%= PageLangs.Get("eform118_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText1","1.本表單僅適用於公司首次建立新的客戶供應商B2B帳號。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText2","2.可至客戶供應商B2B帳號查詢平台，查詢已建立之帳號。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText3","3.請確認客戶供應商B2B網站對密碼更新之要求。若無規定，密碼更新頻率請設定六個月。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText4","4.本表單經申請人發起歸檔後，窗口員工方可於B2B帳號查詢平台取得密碼。") %></p>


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

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm();
                validateMsg = {

                    txtB2BNameValue: '<%= PageLangs.Get("eform118_validate_txtB2BName","公司/網域名稱為必填！") %>',
                    txtB2BUrlValue: '<%= PageLangs.Get("eform118_validate_txtB2BUrl","B2B網址為必填！") %>',
                    txtAccountNameValue: '<%= PageLangs.Get("eform118_validate_txtAccountName","帳號總號為必填！") %>',
<%--                    txtSubAccountNameValue: '<%= PageLangs.Get("eform118_validate_txtSubAccountName","個別帳號為必填！") %>',--%>
                    atcContactValue: '<%= PageLangs.Get("eform118_validate_atcContact","窗口人員為必填！") %>',
                    rblPassCanChangeValue: '<%= PageLangs.Get("eform118_validate_ rblPassCanChange","密碼能變更為必填！") %>',

                    txtPassLengthValue: '<%= PageLangs.Get("eform118_validate_txtPassLength","密碼長度為必填！") %>',
                    txtPassLengthErrorValue: '<%= PageLangs.Get("eform118_validate_txtPassLengthError","密碼長度必須為不小於8的正整數") %>',
                    ddlPassUpdateFreqValue: '<%= PageLangs.Get("eform118_validate_ddlPassUpdateFreq","密碼更新頻率為必填！") %>',


                    ddlPassFormatValue: '<%= PageLangs.Get("eform118_validate_ddlPassFormat","密碼格式為必填！") %>',
                    txtNowPasswordValue: '<%= PageLangs.Get("eform118_validate_txtNowPassword","現有密碼為必填！") %>',
                    rblPersonalUseValue: '<%= PageLangs.Get("eform118_validate_rblPersonalUse","帳號使用性質為必填！") %>',

                    cb1WorkScopeIDValue: '<%= PageLangs.Get("eform118_validate_ddlApplyType","窗口申請執行之作業範圍(可複選)為必填！") %>',
                    cb1WorkScopeNameValue: '<%= PageLangs.Get("eform118_validate_cb1WorkScopeNameValue","請填寫其他選項欄位") %>',


                    accountError: '<%= PageLangs.Get("eform118_validate_accountError","該用戶已經存在，不用再發起申請！") %>',
                    IsNaNValue: '<%= PageLangs.Get("eform118_validate_IsNaNValue","密碼長度需為數字！") %>',
                    txtB2BUrlRegexValue: '<%= PageLangs.Get("eform118_validate_txtB2BUrlRegexValue","B2B網址格式不正確") %>',

                };
                //UI 控制
                $('#txtWorkScopeItemName1 input').attr('disabled', true);
                //$('#txtWorkScopeItemName1').attr('disabled', true);
                $('#txtWorkScopeItemName2 input').attr('disabled', true);
                if (agent['FormTablesByName']['FRM118_D1'].Rows.length > 0) {
                    initWorkScopeCheckBoxData(agent['FormTablesByName']['FRM118_D1'].Rows);
                }

                function initWorkScopeCheckBoxData(data) {
                    for (var i = 0; i < data.length; i++) {
                        if (data[i].WorkScopeID == '1') {
                            $("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true)
                            if (data[i].WorkScopeItemID == '10') {
                                $('#txtWorkScopeItemName1 input').removeAttr('disabled');
                                $('#txtWorkScopeItemName1 input').val(data[i].WorkScopeItemName);
                                //$('#txtWorkScopeItemName1').removeAttr('disabled');
                                //$('#txtWorkScopeItemName1').val(data[i].WorkScopeItemName);

                                /*$('#cbxWorkScope1').append('<input ID="txtabc" Type="text"> </input>').attr('BorderColor', '"#DCDCDC"').attr('BorderWidth', '"1"').attr('CssClass', '"w-100"');*/
                                //var $td = $('<td></td>');
                                //var $input = $('<input ID="txtWorkScopeItemName1" Type="text"/>').val(data[i].WorkScopeItemName);
                                //$input.attr('BorderColor', '"#DCDCDC"').attr('BorderWidth', '"1"').attr('CssClass', '"w-100"').addClass('form-control').addClass('BPMelementA');
                                //$td.append($input);
                                ////$td.append('<input ID="txtabc" Type="text"> </input>').val(data[i].WorkScopeItemName).attr('BorderColor', '"#DCDCDC"').attr('BorderWidth', '"1"').attr('CssClass', '"w-100"');
                                //$("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").parent().parent().append($td);
                            }

                        }
                        if (data[i].WorkScopeID == '2') {
                            $("input:checkbox[name^='cbxWorkScope2'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true)
                            if (data[i].WorkScopeItemID == '10') {
                                $('#txtWorkScopeItemName2 input').removeAttr('disabled');
                                $('#txtWorkScopeItemName2 input').val(data[i].WorkScopeItemName);

                            }
                        }

                    }
                    GetCheckBoxList();//依照勾選資料產生FRM118_D1
                }
                var i = 0;
                //綁定blur事件
                $('#txtWorkScopeItemName1 input').on('blur', function () {
                    GetCheckBoxList();
                })
                $('#txtWorkScopeItemName2 input').on('blur', function () {
                    GetCheckBoxList();
                })

                //    $('#txtWorkScopeItemName1').on('blur', function () {
                //        console.log(i);
                //        GetCheckBoxList();
                //        i++;
                //    })
                //    $('#txtWorkScopeItemName2').on('blur', function () {
                //        GetCheckBoxList();
                //    })



            });
        </script>
    </form>
</body>
</html>
