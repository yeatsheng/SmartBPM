<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM205";
        var d1Table = "FRM205_D1";

        var srv = new FRM205Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform205_FormName", "新人報到通知單");
        cocode = LoginUser.CoCode;

        //表單權限控管
        if (!srv.CheckUserHasPermission(LoginUser.CoCode, LoginUser.UserDeptNo, LoginUser.UserID))
        {
            PermissionMsg = PageLangs.Get("eform205_CheckUser", "您沒有權限，本表單僅限人事使用！");
            HasPermission = false;
        }
        else
        {
            if (!string.IsNullOrEmpty(tid))//退件
            {
                hidTaskId.Value = tid;
                hidBpStation.Value = GetBPstation();
            }
            dtpDate.XDataBind = dtpDate.GetBPMBindingString(masterTable);
            ddlNewCocode.XDataBind = ddlNewCocode.GetBPMBindingString(masterTable);
            hidNewCoName.XDataBind = hidNewCoName.GetBPMBindingString(masterTable);
            ddlDeptNo.XDataBind = ddlDeptNo.GetBPMBindingString(masterTable);
            hidDeptName.XDataBind = hidDeptName.GetBPMBindingString(masterTable);
            txtEmpNameC.XDataBind = txtEmpNameC.GetBPMBindingString(masterTable);
            txtEmpNameE.XDataBind = txtEmpNameE.GetBPMBindingString(masterTable);
            txtEmpNo.XDataBind = txtEmpNo.GetBPMBindingString(masterTable);
            txtDutyScript.XDataBind = txtDutyScript.GetBPMBindingString(masterTable);
            txtLocation.XDataBind = txtLocation.GetBPMBindingString(masterTable);
            ddlComputer.XDataBind = ddlComputer.GetBPMBindingString(masterTable);
            hidComputerText.XDataBind = hidComputerText.GetBPMBindingString(masterTable);
            txtMobilePhone.XDataBind = txtMobilePhone.GetBPMBindingString(masterTable);
            txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
            rblGender.XDataBind = rblGender.GetBPMBindingString(masterTable);
            hidGenderText.XDataBind = hidGenderText.GetBPMBindingString(masterTable);
            rblMailRequire.XDataBind = rblMailRequire.GetBPMBindingString(masterTable);
            hidMailRequireText.XDataBind = hidMailRequireText.GetBPMBindingString(masterTable);
            chkOtherDept.XDataBind = chkOtherDept.GetBPMBindingString(masterTable);
            chkOtherLeader.XDataBind = chkOtherLeader.GetBPMBindingString(masterTable);
            chkOtherAssist.XDataBind = chkOtherAssist.GetBPMBindingString(masterTable);
            txtDeptName.XDataBind = txtDeptName.GetBPMBindingString(masterTable);
            txtLeaderName.XDataBind = txtLeaderName.GetBPMBindingString(masterTable);
            txtAssistName.XDataBind = txtAssistName.GetBPMBindingString(masterTable);

            atcLeaderList.XDataBindValue = atcLeaderList.GetBPMBindingString(masterTable, colName: "Leader");
            atcLeaderList.XDataBindText = atcLeaderList.GetBPMBindingString(masterTable, colName: "LeaderName");

            atcAssistList.XDataBindValue = atcAssistList.GetBPMBindingString(masterTable, colName: "Assist");
            atcAssistList.XDataBindText = atcAssistList.GetBPMBindingString(masterTable, colName: "AssistName");

            atcLeaderList.XDataBindValue = atcLeaderList.GetBPMBindingString(masterTable, colName: "Leader");
            atcLeaderList.XDataBindText = atcLeaderList.GetBPMBindingString(masterTable, colName: "LeaderName");

            atcAssistList.XDataBindValue = atcAssistList.GetBPMBindingString(masterTable, colName: "Assist");
            atcAssistList.XDataBindText = atcAssistList.GetBPMBindingString(masterTable, colName: "AssistName");

            txtCardVersion.XDataBind = txtCardVersion.GetBPMBindingString(masterTable);
            txtCardEmpName.XDataBind = txtCardEmpName.GetBPMBindingString(masterTable);
            txtCardDeptName.XDataBind = txtCardDeptName.GetBPMBindingString(masterTable);
            txtCardDutyScript.XDataBind = txtCardDutyScript.GetBPMBindingString(masterTable);
            txtCardExtNumber.XDataBind = txtCardExtNumber.GetBPMBindingString(masterTable);
            txtCardMobile.XDataBind = txtCardMobile.GetBPMBindingString(masterTable);


            tableD1.SetGridAttr(d1Table);
            txtJob.XDataBind = txtJob.GetBPMBindingString(d1Table);
            txtUndertaker.XDataBind = txtUndertaker.GetBPMBindingString(d1Table);
            txtResult.XDataBind = txtResult.GetBPMBindingString(d1Table);
            txtSUser.XDataBind = txtSUser.GetBPMBindingString(d1Table);
            txtXUser.XDataBind = txtXUser.GetBPMBindingString(d1Table);

            txtDeptName.HiddenExpress = string.Format("javascript('OtherValueChange',{0},\"DropDownList\")", chkOtherDept.XDataBind);
            txtLeaderName.HiddenExpress = string.Format("javascript('OtherValueChange',{0},\"AutoComplete\")", chkOtherLeader.XDataBind);
            txtAssistName.HiddenExpress = string.Format("javascript('OtherValueChange',{0},\"AutoComplete\")", chkOtherAssist.XDataBind);
            hidHireDate.Express = string.Format("javascript('DateValueChange',{0})", dtpDate.XDataBind);
            hidHireDate.HiddenExpress = string.Format("javascript('DateValueChange',{0})", dtpDate.XDataBind);
            hidNewCoName.Express = string.Format("javascript('CocodeValueChange',{0})", ddlNewCocode.XDataBind);
            hidNewCoName.HiddenExpress = string.Format("javascript('CocodeValueChange',{0})", ddlNewCocode.XDataBind);
            hidDeptName.Express = string.Format("javascript('SelectValueChange',{0})", ddlDeptNo.XDataBind);
            hidDeptName.HiddenExpress = string.Format("javascript('SelectValueChange',{0})", ddlDeptNo.XDataBind);
            hidComputerText.Express = string.Format("javascript('SelectValueChange',{0})", ddlComputer.XDataBind);
            hidComputerText.HiddenExpress = string.Format("javascript('SelectValueChange',{0})", ddlComputer.XDataBind);
            hidGenderText.Express = string.Format("javascript('GenderValueChange',{0})", rblGender.XDataBind);
            hidGenderText.HiddenExpress = string.Format("javascript('GenderValueChange',{0})", rblGender.XDataBind);
            hidMailRequireText.Express = string.Format("javascript('MailRequireValueChange',{0})", rblMailRequire.XDataBind);
            hidMailRequireText.HiddenExpress = string.Format("javascript('MailRequireValueChange',{0})", rblMailRequire.XDataBind);

            hidHireDate.XDataBind = hidHireDate.GetBPMBindingString(masterTable);

            PageInit(srv);
        }

        chkOtherDept.Text = PageLangs.Get("eform205_Other", "其他");
        chkOtherLeader.Text = PageLangs.Get("eform205_Other", "其他");
        chkOtherAssist.Text = PageLangs.Get("eform205_Other", "其他");
        foreach (ListItem listItem in rblGender.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm205_Gender_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblMailRequire.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm205_MailRequire_{0}", listItem.Value), listItem.Text);
        }
    }

    protected void PageInit(FRM205Service srv)
    {
        var cocodes = srv.GetFRM205_R3(LoginUser.CoCode, LoginUser.UserDeptNo, LoginUser.UserID);
        ddlNewCocode.DataSource = srv.GetCorporation(cocodes);
        ddlNewCocode.DataBind();
        ListItem listItem = new ListItem { Value = "", Text = "" };
        ddlNewCocode.Items.Insert(0, listItem);

        System.Data.DataTable dtCom = srv.GetComputers(LoginUser.CoCode);
        ddlComputer.DataSource = dtCom;
        ddlComputer.DataBind();

        System.Data.DataTable dtPrework = srv.GetPreworksByCocode(cocode);

        listCount.Value = dtPrework.Rows.Count.ToString();

        rptPrework.DataSource = dtPrework;
        rptPrework.DataBind();
    }

    protected void rptPrework_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var srv = new FRM205Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            RadioButtonList rbtPreworkItem = e.Item.FindControl("rbtPreworkItem") as RadioButtonList;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var Job = rowv["Job"].ToString();
            System.Data.DataTable dt = srv.GetPreworkItemByJob(cocode, Job);
            if (dt.Rows.Count > 0)
            {
                rbtPreworkItem.DataSource = dt;
                rbtPreworkItem.DataBind();
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    if (dt.Rows[i]["DefaultChecked"].ToString() == "Y")
                    {
                        rbtPreworkItem.SelectedValue = dt.Rows[i]["Item"].ToString();
                    }
                }
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform205_FormName", "新人報到通知單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform205.js?20250716001"></script>
    <style>
        .Title1 {
            background-color: #f0ffff;
        }

        .Title2 {
            background-color: #DAF0F2;
            text-align: left !important;
        }

        .tr-box {
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder Title Title1">
                        <span><%=PageLangs.Get("eform205_FormMainTitle", "新進人員報到通知單")%></span>
                    </div>
                    <%--第一部分--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_FormSubTitle_1", "一、新進人員基本資料")%></span>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_HireDate", "報到日期")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XTextBox ID="hidHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_CoCode", "公司別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlNewCocode" DataValueField="cocode" DataTextField="coabbv" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidNewCoName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNameC", "中文姓名")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEmpNameC" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNameE", "英文姓名")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEmpNameE" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNo", "工號")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEmpNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Gender", "性別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="M" Text="男"></asp:ListItem>
                                <asp:ListItem Value="F" Text="女"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="hidGenderText" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_DutyScript", "職位")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtDutyScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Dept", "所屬部門")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XDropDownList ID="ddlDeptNo" DataValueField="deptno" DataTextField="deptname" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <aspxform:XCheckBox ID="chkOtherDept" runat="server" Value="Other" />
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtDeptName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Location", "報到地點")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtLocation" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Leader", "直屬主管")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <div class="w100-btn">
                                <cc1:AutoComplete ID="atcLeaderList" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,deptname" class="yz-xform-field-wrap">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptname" HorizontalAlign="Center" Width="100px"
                                            Title="部門" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                            Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <aspxform:XCheckBox ID="chkOtherLeader" runat="server" Value="Other" />
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtLeaderName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Assist", "生活輔導員")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <div class="w100-btn">
                                <cc1:AutoComplete ID="atcAssistList" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec,deptname" class="yz-xform-field-wrap">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptname" HorizontalAlign="Center" Width="100px"
                                            Title="部門" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                            Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <aspxform:XCheckBox ID="chkOtherAssist" runat="server" Value="Other" />
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtAssistName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_ComputerType", "電腦類型")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlComputer" DataValueField="value" DataTextField="text" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidComputerText" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Mobile", "手機")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtMobilePhone" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_MailRequire", "Mail需求")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblMailRequire" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="hidMailRequireText" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform205_Remark", "備註")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <%--報到前置作業--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_FormSubTitle_2", "二、報到前置作業")%></span>
                    </div>
                    <asp:Repeater ID="rptPrework" runat="server" OnItemDataBound="rptPrework_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_JobName", "作業明細")%></div>
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_Undertaker", "承辦同仁")%></div>
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_Checklist", "前置作業檢核")%></div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="row TBborder" name="jobtype">
                                <div class="col Title bg-gray" title="<%#Eval("Job") %>"><%#Eval("JobName") %></div>
                                <div class="col Title bg-gray" title="<%#Eval("Undertaker") %>"><%#Eval("UndertakerName") %></div>
                                <div class="col Title">
                                    <asp:RadioButtonList ID="rbtPreworkItem" runat="server" DataValueField="Item" DataTextField="ItemName" RepeatDirection="Horizontal" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <br />
                    <%--名片印製資料--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_CardInfo", "名片印製資料")%></span>
                    </div>
                    <div class="row TBborder">
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardVersion", "名片版本")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardEmpName", "中英文姓名")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardDeptName", "中英文部門名")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardDutyScript", "中英文職稱")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardExtNumber", "分機")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardMobile", "行動電話")%></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardVersion" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardEmpName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardDeptName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardDutyScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardExtNumber" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col Title">
                            <aspxform:XTextBox ID="txtCardMobile" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <div style="display: none;">
                        <input id="listCount" runat="server" />
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">Job</th>
                                    <th style="background: #f6f6f6;">Undertaker</th>
                                    <th style="background: #f6f6f6;">Result</th>
                                    <th style="background: #f6f6f6;">SUser</th>
                                    <th style="background: #f6f6f6;">XUser</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtJob" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtUndertaker" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtResult" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSDatetime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXDatetime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidTaskId" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            var grid = agent.findGridFromTableName('', 'FRM205_D1');
            var $count = $('#listCount').val();
            var domCount = grid.getBlockCountDom();

            if ($count != domCount) {
                for (var i = 0; i < parseInt($count) - 1; i++) {
                    grid.appendBlock(0);
                }
            }

            var frm205 = agent.FormTablesByName.FRM205.Rows[0];
            //暫存後再開啟會一直帶入會簽人員，這邊進行排除，避免太多會簽人員無法暫存或送件
            if (frm205['DestinationUserB'] == '' || frm205['DestinationUserB'] == undefined) {
                fillCosignUsers();    
            }
            var now = new Date();
            var formatedDate = formatInputDate(now);
            //暫存帶入主表的值及欄位狀態啟用不啟用的顯示設定
            $('#dtpDate input').val(formatedDate);
            $('#hidHireDate input').val(formatedDate);
            if (frm205['HireDate'] != '' && frm205['HireDate'] != undefined) {
                $('#dtpDate input').val(frm205['HireDate']);
                $('#hidHireDate input').val(frm205['HireDate']);
            }
            if (frm205['DeptNo'] == '') {
                $('input[name=chkOtherDept]').attr('checked', true);
                $('#txtDeptName input').attr('disabled', false);
                $('#txtDeptName').css('background-color', '#fff');
                $('#ddlDeptNo select').attr('disabled', true);
                $('#ddlDeptNo').css('background-color', '#e9ecef');
            }
            else {
                $('#txtDeptName input').val('');
            }
            if (frm205['Leader'] == '') {
                $('input[name=chkOtherLeader]').attr('checked', true);
                $('#txtLeaderName input').attr('disabled', false);
                $('#txtLeaderName').css('background-color', '#fff');
                $('#atcLeaderList input').attr('disabled', true);
                $('#atcLeaderList').css('background-color', '#e9ecef');
                $('#atcLeaderList input').val('');
            }
            else {
                $('#txtLeaderName input').val('');
            }
            if (frm205['Assist'] == '') {
                $('input[name=chkOtherAssist]').attr('checked', true);
                $('#txtAssistName input').attr('disabled', false);
                $('#txtAssistName').css('background-color', '#fff');
                $('#atcAssistList input').attr('disabled', true);
                $('#atcAssistList').css('background-color', '#e9ecef');
                $('#atcAssistList input').val('');
            }
            else {
                $('#txtAssistName input').val('');
            }

            //暫存帶入明細Repeater已存入的勾選值
            var d1length = agent.FormTablesByName.FRM205_D1.Rows.length;
            for (var i = 0; i < d1length; i++) {
                var row = agent.FormTablesByName.FRM205_D1.Rows[i];
                $('div[name=jobtype]').eq(i).find('table input[value=' + row['Result']+']').attr("checked", true);

            }
        });
        Common = {
            FormTitle: '<%= PageLangs.Get("eform205_FormName", "新人報到通知單") %>'
        };
        validateMsg = {
            txtTopicValue: '<%= PageLangs.Get("eform205_validate_txtTopic","請填寫主旨") %>',
            txtDescContentValue: '<%= PageLangs.Get("eform205_validate_txtDescContent","請填寫意見") %>',
            CosignUserValue: '<%= PageLangs.Get("eform205_validate_CosignUser","請填寫會簽人員") %>',
            txtCocodeValue: '<%= PageLangs.Get("eform205_validate_txtCocode","公司別為必填欄位!")%>',
            txtEmpNameCValue: '<%= PageLangs.Get("eform205_validate_txtEmpNameC","中文姓名為必填欄位!")%>',
            txtEmpNameEValue: '<%= PageLangs.Get("eform205_validate_txtEmpNameE","英文姓名為必填欄位!")%>',
            txtEmpNoValue: '<%= PageLangs.Get("eform205_validate_txtEmpNo","工號為必填欄位!")%>',
            txtGenderValue: '<%= PageLangs.Get("eform205_validate_txtGender","性別為必填欄位!")%>',
            txtDutyScriptValue: '<%= PageLangs.Get("eform205_validate_txtDutyScript","職位為必填欄位!")%>',
            txtDeptValue: '<%= PageLangs.Get("eform205_validate_txtDept","所屬部門為必填欄位!")%>',
            txtLocationValue: '<%= PageLangs.Get("eform205_validate_txtLocation","報到地點為必填欄位!")%>',
            txtLeaderValue: '<%= PageLangs.Get("eform205_validate_txtLeader","直屬主管為必填欄位!")%>',
            txtAssistValue: '<%= PageLangs.Get("eform205_validate_txtAssist","輔導員為必填欄位!")%>',
            txtMobileValue: '<%= PageLangs.Get("eform205_validate_txtMobile","手機為必填欄位!")%>',
            txtMailRequireValue: '<%= PageLangs.Get("eform205_validate_txtMailRequire","是否需要Mail為必填欄位!")%>',
            txtCardVersionValue: '<%= PageLangs.Get("eform205_validate_txtCardVersion","名片印製版本為必填欄位!")%>',
            txtCardEmpNameValue: '<%= PageLangs.Get("eform205_validate_txtCardEmpName","名片印製中英文姓名為必填欄位!")%>',
            txtCardDeptValue: '<%= PageLangs.Get("eform205_validate_txtCardDept","名片印製部門中英文名為必填欄位!")%>',
            txtCardDutyScriptValue: '<%= PageLangs.Get("eform205_validate_txtCardDutyScript","名片印製中英文職稱為必填欄位!")%>',
            txtCardExtNumberValue: '<%= PageLangs.Get("eform205_validate_txtCardExtNumber","名片印製分機為必填欄位!")%>',
            txtMobileValue: '<%= PageLangs.Get("eform205_validate_txtMobile","名片印製行動電話為必填欄位!")%>',
        };
        valueText = {
            MaleText: '<%= PageLangs.Get("eform205_Gender_Male", "男")%>',
            FemaleText: '<%= PageLangs.Get("eform205_Gender_Female", "女")%>',
            NeedText: '<%= PageLangs.Get("eform205_MoreAccounts_YES", "需要")%>',
            NotNeedText: '<%= PageLangs.Get("eform205_MoreAccounts_NO", "不需要")%>',
        };
    </script>
</body>
</html>
