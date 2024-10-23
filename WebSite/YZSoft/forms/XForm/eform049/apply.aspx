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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInLeader.ascx" TagPrefix="uc3" TagName="UcAtcInLeader" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInDeptno.ascx" TagPrefix="uc3" TagName="UcAtcInDeptno" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform049/UcAtcSelectEmp.ascx" TagPrefix="uc3" TagName="UcAtcSelectEmp" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM049";
        var srv = new FRM049Service(_dbSrv);

        //表單權限控管
        if (!srv.CheckUserIsOK(LoginUser.CoCode, LoginUser.UserID, DateTime.Now.ToString("yyyy/MM/dd"), Convert.ToInt32(LoginUser.Dclass)))
        {
            HasPermission = false;
            PermissionMsg = PageLangs.Get("eform049_CheckUser", "您沒有權限，經理級以上才可登入！");
            return;
        }

        // 多國語處理
        InitializeLang();

        var formData = GetFormData<Form049Data>();
        if (formData != null)
        {
            UcAtcSelectEmp.CoCode = formData.FRM049.ChangeEmpCocode;
            UcAtcInDeptno.CoCode = formData.FRM049.NewCocode;
            UcAtcInLeader.CoCode = formData.FRM049.NewCocode;
        }


        atcChangeEmpCocode.XDataBindText = atcChangeEmpCocode.GetBPMBindingString(tableName: masterTable, colName: "OutCocodeName");
        atcChangeEmpCocode.XDataBindValue = atcChangeEmpCocode.GetBPMBindingString(tableName: masterTable, colName: "ChangeEmpCocode");
        atcOutCocode.XDataBindText = atcOutCocode.GetBPMBindingString(tableName: masterTable, colName: "OutCocodeName");
        atcOutCocode.XDataBindValue = atcOutCocode.GetBPMBindingString(tableName: masterTable, colName: "OutCocode");
        atcOutDeptno.XDataBindText = atcOutDeptno.GetBPMBindingString(tableName: masterTable, colName: "OutDeptName");
        atcOutDeptno.XDataBindValue = atcOutDeptno.GetBPMBindingString(tableName: masterTable, colName: "OutDeptno");
        atcNewCocode.XDataBindText = atcNewCocode.GetBPMBindingString(tableName: masterTable, colName: "NewCocodeName");
        atcNewCocode.XDataBindValue = atcNewCocode.GetBPMBindingString(tableName: masterTable, colName: "NewCocode");
        txtChangeReason.XDataBind = txtChangeReason.GetBPMBindingString(masterTable);
        dtpEffectDate.XDataBind = dtpEffectDate.GetBPMBindingString(masterTable);
        hidOutLeaderEmpno.XDataBind = hidOutLeaderEmpno.GetBPMBindingString(masterTable);
        lblOutLeaderEmpName.XDataBind = lblOutLeaderEmpName.GetBPMBindingString(masterTable);
        lblOutDutyScript.XDataBind = lblOutDutyScript.GetBPMBindingString(masterTable);
        hidOutDClass.XDataBind = hidOutDClass.GetBPMBindingString(masterTable);
        hidOutJobType.XDataBind = hidOutJobType.GetBPMBindingString(masterTable);
        lblOutJobTypeName.XDataBind = lblOutJobTypeName.GetBPMBindingString(masterTable);
        ddlNewJobType.XDataBind = ddlNewJobType.GetBPMBindingString(masterTable);
        ddlNewDutyScript.XDataBind = ddlNewDutyScript.GetBPMBindingString(masterTable);
        hidNewDClass.XDataBind = ddlNewDClass.GetBPMBindingString(masterTable);
        rblIsPayrollChanged.XDataBind = rblIsPayrollChanged.GetBPMBindingString(masterTable);
        rblIsLongTermOversea.XDataBind = rblIsLongTermOversea.GetBPMBindingString(masterTable);
        rblIsReportToChairman.XDataBind = rblIsReportToChairman.GetBPMBindingString(masterTable);

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM049Service srv)
    {
        atcChangeEmpCocode.DataSource = srv.GetCocodeDataTable();
        atcChangeEmpCocode.DataBind();
        atcOutCocode.DataSource = srv.GetCocodeDataTable();
        atcOutCocode.DataBind();
        atcNewCocode.DataSource = srv.GetCocodeDataTable();
        atcNewCocode.DataBind();
        atcOutDeptno.DataSource = srv.GetDeptnoDataTable();
        atcOutDeptno.DataBind();
        ddlNewDutyScript.DataSource = srv.ddlDutyBind(LoginUser.CoCode);
        ddlNewDutyScript.DataBind();
        ddlNewDutyScript.Items.Insert(0, "");
        //ddlNewDClass.DataSource = srv.DCLASSInitialize();
        //ddlNewDClass.DataBind();
        //ddlNewDClass.Items.Insert(0, "");
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform049_FormName", "職務異動簽呈");
        lblChangeEmpCocode.Text = PageLangs.Get("eform049_Company", "公司別") + "：";
        lblChangeEmp.Text = PageLangs.Get("eform049_ChangeEmpName", "姓名(工號)") + "：";
        lblPayrollChanged_Exp.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp", "是否需調整薪資或職務類別?");
        lblPayrollChanged_Exp1.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp_1", "(若需調整，請會計部門提供薪資調整表)");
        lblLongTermOversea_Exp.Text = PageLangs.Get("eform049_lblLongOversea_Exp", "是否屬海外長期派駐?");
        lblLongTermOversea_Exp1.Text = PageLangs.Get("eform049_lblLongOversea_Exp_1", "(若是，由總公司購買前往派駐地機票)");
        foreach (ListItem listItem in ddlNewDutyScript.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_NewDutyScript_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlNewDClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_NewDClass_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlNewJobType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_NewJobType_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsPayrollChanged.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_PayrollChanged_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsLongTermOversea.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_LongOversea_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_ReportToChairman_{0}", listItem.Value), listItem.Text);
        }
        foreach (AutoCompleteColumn column in atcChangeEmpCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_ChangeEmpCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcOutCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_OutCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcNewCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_NewCocode_{0}", column.BaseFieldName), column.Title);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform049_FormName", "職務異動簽呈")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform049.js?20241001001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_ChangeEmpno", "異動人員")%>
                        </div>
                        <div class="col-10 pt-1">
                            <div class="row">
                                <div class="col-6">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblChangeEmpCocode" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-8">
                                            <cc1:AutoComplete ID="atcChangeEmpCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" OnClientSelectedValueChanged="atcSelectCocodeOnChange">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                            <input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 pr-3">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblChangeEmp" runat="server" Width="100px"></aspxform:XLabel>
                                        </div>
                                        <div class="col-8" id="divAtcSelectCocode">
                                            <uc3:UcAtcSelectEmp runat="server" ID="UcAtcSelectEmp" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_ChangeReason", "異動說明(原因)")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtChangeReason" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_ChangeEffectDate", "異動生效日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpEffectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder mt-4 bg-gray">
                        <div class="col-2"></div>
                        <div class="col-5 Border-right">
                            <%=PageLangs.Get("eform049_ChangeBefore", "異動前")%>
                        </div>
                        <div class="col-5">
                            <%=PageLangs.Get("eform049_ChangeAfter", "異動後")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_Unit", "單位")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-6 Border-right pt-2 pb-1">
                                    <div class="row">
                                        <div class="col-4 text-start pl-4"><span><%=PageLangs.Get("eform049_Company", "公司別")%>：</span></div>
                                        <div class="col-8">                                 
                                            <cc1:AutoComplete ID="atcOutCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" ReadOnly="true">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-4 text-start pl-4"><span><%=PageLangs.Get("eform049_Dept", "部門別")%>：</span></div>
                                        <div class="col-8">                                    
                                            <cc1:AutoComplete ID="atcOutDeptno" runat="server" ValueField="DEPTNO" TextField="DEPTABBV" SearchField="DEPTNO,LEADER,DEPTABBV" ReadOnly="true">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="150px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門編號" Width="150px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="LEADER" Title="部門主管" Width="150px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" Title="主管姓名" Width="150px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                        </div>
                                    </div>        
                                </div>
                                <div class="col-6 pt-2 pb-1 pr-4">
                                    <div class="row">
                                        <div class="col-4 text-start pl-4"><span><%=PageLangs.Get("eform049_Company", "公司別")%>：</span></div>
                                        <div class="col-8">
                                            <cc1:AutoComplete ID="atcNewCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" OnClientSelectedValueChanged="atcInCocodeOnChange">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-4 text-start pl-4"><span><%=PageLangs.Get("eform049_Dept", "部門別")%>：</span></div>
                                        <div class="col-8">                                     
                                            <div id="divAtcInCocode">
                                                <uc3:UcAtcInDeptno runat="server" ID="UcAtcInDeptno" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_Leader", "上層主管")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-6 Border-right pt-2">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblOutLeaderEmpName" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidOutLeaderEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-8"></div>
                                    </div>
                                </div>
                                <div class="col-6 pt-1 pr-3">
                                    <div class="row ContentB">
                                        <div class="col-12" id="divAtcInCocode1">
                                            <uc3:UcAtcInLeader runat="server" ID="UcAtcInLeader" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_DutyScript", "職稱")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-6 Border-right pt-2">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblOutDutyScript" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-8"></div>
                                    </div>
                                </div>
                                <div class="col-6 pt-1 pb-1 pr-3">
                                    <div class="row ContentB">
                                        <div class="col-12">
                                            <aspxform:XDropDownList ID="ddlNewDutyScript" DataValueField="DutyScript" DataTextField="DutyScript" runat="server"></aspxform:XDropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_DutyClass", "職等")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-6 Border-right pt-2">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblOutDClass" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidOutDClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-8"></div>
                                    </div>
                                </div>
                                <div class="col-6 pt-1 pb-1 pr-3">
                                    <div class="row ContentB">
                                        <div class="col-12">
                                            <aspxform:XDropDownList ID="ddlNewDClass" DataValueField="Value" DataTextField="Text" runat="server" Enabled="false"></aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidNewDClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>                       
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_JobType", "職務類別")%>
                        </div>
                        <div class="col-10">
                            <div class="row">
                                <div class="col-6 Border-right pt-2">
                                    <div class="row ContentB">
                                        <div class="col-4 text-start pl-4">
                                            <aspxform:XLabel ID="lblOutJobTypeName" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidOutJobType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-8"></div>
                                    </div>
                                </div>
                                <div class="col-6 pt-1 pb-1 pr-3">
                                    <div class="row ContentB">
                                        <div class="col-12">
                                            <aspxform:XDropDownList ID="ddlNewJobType" runat="server">
                                                <asp:ListItem Value="0" Text=""></asp:ListItem>
                                                <asp:ListItem Value="1" Text="行政"></asp:ListItem>
                                                <asp:ListItem Value="2" Text="業務"></asp:ListItem>
                                                <asp:ListItem Value="3" Text="工程"></asp:ListItem>
                                            </aspxform:XDropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>                      
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_Note", "注意事項")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row">
                                <div class="col-2">
                                    <aspxform:XRadioButtonList ID="rblIsPayrollChanged" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="true" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="false" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblPayrollChanged_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2"></div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblPayrollChanged_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2">
                                    <aspxform:XRadioButtonList ID="rblIsLongTermOversea" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="true" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="false" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblLongTermOversea_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2"></div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblLongTermOversea_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("eform049_IsReportToChairman_1", "是否需要經集團董事長簽核")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="true" Text="需要"></asp:ListItem>
                                <asp:ListItem Value="false" Text="不需要"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    
                    <div class="col-12">
                        <h2 class="SubTitle"><%=PageLangs.Get("eform049_Desc", "說明事項")%>：
                        </h2>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp1", "1.「是否需要經集團董事長簽核」選擇需要，需經集團董事長核准。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp2", "2.部門異動之簽核流程：發起人→會簽人員(若無則免)→移出部門主管(最高至事業本部總經理)→移入部門主管→發起人階層主管(最高至董事長)→集團董事長→人資處主管→會計處主管→人事承辦歸檔。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp3", "3.僅調整職務/職稱之簽核流程：部門主管發起→發起人階層主管(最高至董事長)→集團董事長→人資處主管→會計處主管→人事承辦歸檔。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp4", "4.人資處依異動生效日進行公告，若實際異動生效日變更，請務必知會移入/出部門主管、人資處主管、會計處主管。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp5", "5.海外人員異動，其駐外津貼發放或取消日以實際異動生效日為準。")%>
                        </p>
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
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform049_titleFolioText", "職務異動簽呈 - ")%>',
        };
        validateMsg = {
            atcSelectCocodeValue: '<%= PageLangs.Get("eform049_validate_atcSelectCocode","請選擇異動人員公司別") %>',
            atcSelectEmpValue: '<%= PageLangs.Get("eform049_validate_atcSelectEmp","請選擇異動人員姓名(工號)") %>',
            txtChangeReasonValue: '<%= PageLangs.Get("eform049_validate_txtChangeReason","請填寫異動說明(原因)") %>',
            dtpEffectDateValue: '<%= PageLangs.Get("eform049_validate_dtpEffectDate","請選擇異動生效日") %>',
            atcOutCocodeValue: '<%= PageLangs.Get("eform049_validate_atcOutCocode","請選擇異動前公司別") %>',
            atcOutDeptnoValue: '<%= PageLangs.Get("eform049_validate_atcOutDeptno","請選擇異動前部門別") %>',
            atcNewCocodeValue: '<%= PageLangs.Get("eform049_validate_atcNewCocode","請選擇異動後公司別") %>',
            atcNewDeptnoValue: '<%= PageLangs.Get("eform049_validate_atcNewDeptno","請選擇異動後部門別") %>',
            atcNewLeaderValue: '<%= PageLangs.Get("eform049_validate_atcNewLeader","請選擇異動後上層主管") %>',
            ddlNewJobTypeValue: '<%= PageLangs.Get("eform049_validate_ddlNewJobType","請選擇異動後職稱") %>',
            ddlJobTypeValue: '<%= PageLangs.Get("eform049_validate_ddlJobType","請選擇異動後職務類別") %>',
            rblIsReportToChairmanValue: '<%= PageLangs.Get("eform049_validate_rblIsReportToChairman","請選擇是否需要經集團董事長簽核") %>',
            rblIsPayrollChangedValue: '<%= PageLangs.Get("eform049_validate_rblIsPayrollChangedValue","請選擇是否需調整薪資或職務類別") %>',
            rblIsLongTermOverseaValue: '<%= PageLangs.Get("eform049_validate_rblIsLongTermOverseaValue","請選擇是否屬海外長期派駐") %>',
            
        };

        //TOPCO.FnsReady.push(function () {
        //    //debugger;
        //});        
    </script>
</body>
</html>
