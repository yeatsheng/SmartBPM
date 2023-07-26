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
        atcContact.XDataBindText = atcContact.GetBPMBindingString(tableName: masterTable, colName: "EMPNO");
        atcContact.XDataBindValue = atcContact.GetBPMBindingString(tableName: masterTable, colName: "EMPNAMEC");
        hidContactCoCode.XDataBind = hidContactCoCode.GetBPMBindingString(masterTable);
        hidContactDeptNo.XDataBind = hidContactDeptNo.GetBPMBindingString(masterTable);
        hidContactDeptName.XDataBind = hidContactDeptName.GetBPMBindingString(masterTable);

        lblContactEmailTitle.Text = PageLangs.Get("eform118_ContactEmail", "窗口Email");
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(masterTable);

        lblPassCanChangeTitle.Text = PageLangs.Get("eform118_PassCanChange", "密碼能變更");
        rblPassCanChange.XDataBind = rblPassCanChange.GetBPMBindingString(masterTable);


        lblPassLengthTitle.Text = PageLangs.Get("eform118_PassLength", "密碼長度");
        lblPassLengthSubTitle.Text = PageLangs.Get("eform118_PassLengthSub", "個字元");
        txtPassLength.XDataBind = txtPassLength.GetBPMBindingString(masterTable);
        txtPassLength.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtPassLength.XDataBind);

        lblPassUpdateFreqTitle.Text = PageLangs.Get("eform118_PassUpdateFreq", "密碼更新頻率");
        ddlPassUpdateFreq.XDataBind = ddlPassUpdateFreq.GetBPMBindingString(masterTable);
        hidPassUpdateFreqName.XDataBind = hidPassUpdateFreqName.GetBPMBindingString(masterTable);
        hidPassUpdateFreqName.HiddenExpress = string.Format("javascript('PassUpdateFreqChange',{0})", ddlPassUpdateFreq.XDataBind);

        lblPassFormatTitle.Text = PageLangs.Get("eform118_PassFormat", "密碼格式");
        ddlPassFormat.XDataBind = ddlPassFormat.GetBPMBindingString(masterTable);
        hidPassFormatName.XDataBind = hidPassFormatName.GetBPMBindingString(masterTable);
        hidPassFormatName.HiddenExpress = string.Format("javascript('PassFormatChange',{0})", ddlPassFormat.XDataBind);

        lblNowPasswordTitle.Text = PageLangs.Get("eform118_NowPassword", "現有密碼");
        txtNowPassword.XDataBind = txtNowPassword.GetBPMBindingString(masterTable);

        lblPersonalUseTitle.Text = PageLangs.Get("eform118_PersonalUse", "帳號使用性質");
        rblPersonalUse.XDataBind = rblPersonalUse.GetBPMBindingString(masterTable);
        hidPersonalUseName.XDataBind = hidPersonalUseName.GetBPMBindingString(masterTable);
        hidPersonalUseName.HiddenExpress = string.Format("javascript('PersonalUseChange',{0})", rblPersonalUse.XDataBind);

        lblRemarksTitle.Text = PageLangs.Get("eform118_Remarks", "備註");
        txtRemarks.XDataBind = txtRemarks.GetBPMBindingString(masterTable);

        ///取得窗口申請執行之作業範圍
        lblWorkScopeItemIDTitle.Text = PageLangs.Get("eform118_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");
        //GetWorkScope
        cb1WorkScopeID.XDataBind = cb1WorkScopeID.GetBPMBindingString(d1Table);
        cb2WorkScopeID.XDataBind = cb2WorkScopeID.GetBPMBindingString(d1Table);
        hi1WorkScopeID.XDataBind = hi1WorkScopeID.GetBPMBindingString(d1Table);
        hi1WorkScopeName.XDataBind = hi1WorkScopeName.GetBPMBindingString(d1Table);
        hi2WorkScopeID.XDataBind = hi2WorkScopeID.GetBPMBindingString(d1Table);
        hi2WorkScopeName.XDataBind = hi2WorkScopeName.GetBPMBindingString(d1Table);

        //lblApplyTypeTip.HiddenExpress = string.Format("javascript('ApplyTypeValueChange',{0})", ddlApplyType.XDataBind);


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
        string workScopeID1 = "1";
        string workScopeID2 = "2";
        atcContact.DataSource = srv.GetContact(LoginUser.CoCode);
        atcContact.DataBind();

        cb1WorkScopeID.DataSource = srv.GetWorkScope(workScopeID1, eformID);
        cb1WorkScopeID.DataBind();

        cb2WorkScopeID.DataSource = srv.GetWorkScope(workScopeID2, eformID);
        cb2WorkScopeID.DataBind();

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
                                    <asp:ListItem Value="1" Text="能"></asp:ListItem>
                                    <asp:ListItem Value="0" Text="不能"></asp:ListItem>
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
                                    <asp:ListItem Value=""></asp:ListItem>
                                    <asp:ListItem Value="1">一個月</asp:ListItem>
                                    <asp:ListItem Value="2">三個月</asp:ListItem>
                                    <asp:ListItem Value="3">六個月</asp:ListItem>
                                    <asp:ListItem Value="4">十二個月</asp:ListItem>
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
                                    <asp:ListItem Value=""></asp:ListItem>
                                    <asp:ListItem Value="1">數字</asp:ListItem>
                                    <asp:ListItem Value="2">大小寫英數字(不限制每種都有)</asp:ListItem>
                                    <asp:ListItem Value="3">大小寫英數字(三種都有)</asp:ListItem>
                                    <asp:ListItem Value="4">數字、特殊符號、大寫英文字(三種都有)</asp:ListItem>
                                    <asp:ListItem Value="5">大小寫英數字、特殊符號(四種都有)</asp:ListItem>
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
                                    <asp:ListItem Value="A" Text="公司共用"></asp:ListItem>
                                    <asp:ListItem Value="B" Text="單位共用"></asp:ListItem>
                                    <asp:ListItem Value="C" Text="個人使用"></asp:ListItem>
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
                                <div>
                                    <aspxform:XLabel ID="hi1WorkScopeID" runat="server" Visible="false">1</aspxform:XLabel>
                                    <aspxform:XLabel ID="hi1WorkScopeName" runat="server" >一、接收、確認/回覆資訊</aspxform:XLabel>
                                    <aspxform:XCheckBoxList ID="cb1WorkScopeID" runat="server" DataTextField="WorkScopeItemName" DataValueField="WorkScopeItemID"></aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="tx1WorkScopeItemName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--二、查詢資訊”--%>
                            <div class="col-5 ContentB">
                                <div>
                                    <aspxform:XLabel ID="hi2WorkScopeID" runat="server" Visible="false">1</aspxform:XLabel>
                                    <aspxform:XLabel ID="hi2WorkScopeName" runat="server">二、查詢資訊</aspxform:XLabel>
                                    <aspxform:XCheckBoxList ID="cb2WorkScopeID" runat="server" DataTextField="WorkScopeItemName" DataValueField="WorkScopeItemID"></aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="tx2WorkScopeItemName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>


                    </div>




                    <div class="mt-4 mb-4 d-none">
                        <%--XTextBox--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel2" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtEIPAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--XTextBoxMultiLine--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel3" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--單選--%>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblIsReportToChairmanTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                    <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                        <%--下拉選單--%>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel1" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="row w-100">
                                    <div class="col-12">
                                        <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="ddlhei"></aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                    <div id="divExp" class="col-12 mt-2 text-start d-none">
                                        <aspxform:XLabel ID="lblApplyTypeTip" CssClass="font-red" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidTipTitleKey" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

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

                    txtB2BNameValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","公司/網域名稱為必填！") %>',
                    txtB2BUrlValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","B2B網址為必填！") %>',
                    txtAccountNameValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","帳號總號為必填！") %>',
                    txtSubAccountNameValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","個別帳號為必填！") %>',
                    atcContactValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","窗口人員為必填！") %>',
                    rblPassCanChangeValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","密碼能變更為必填！") %>',
                    ddlPassFormatValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","密碼格式為必填！") %>',
                    txtNowPasswordValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","現有密碼為必填！") %>',
                    rblPersonalUseValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","帳號使用性質為必填！") %>',
                    cb1WorkScopeIDValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","窗口申請執行之作業範圍(可複選)為必填！") %>',



                    txtB2BNameValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","類別為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform005_validate_txtTopic","主旨為必填！") %>',
                    txtContextValue: '<%= PageLangs.Get("eform005_validate_txtContext","說明為必填！") %>',
                    rblIsReportToChairmanValue: '<%= PageLangs.Get("eform005_validate_rblIsReportToChairman","上呈集團董事長為必填！") %>',
                    CosignUserIndexOfValue: '<%= PageLangs.Get("eform005_validate_CosignUserIndexOf","會簽人員請勿填寫階層主管,以免重複簽核!") %>',
                    ApplyType_3: '<%= PageLangs.Get("eform005_validate_applytype_3","類別為\"組織異動\"，請上傳相關附加檔案，謝謝!") %>',
                    ApplyType_4: '<%= PageLangs.Get("eform005_validate_applytype_4","類別為\"職務授權及代理人辦法\"，請上傳相關附加檔案，謝謝!") %>',
                };
            });
        </script>
    </form>
</body>
</html>
