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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var BindDB = "BPMFORMDBConnString";
        var BindTable = "FRM049";
        var srv = new FRM049Service(_dbSrv);
        Bind(srv);
        // 多國語處理
        InitializeLang();
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM049Service srv)
    {
        atcSelectCocode.DataSource = srv.GetCocodeDataTable();
        atcSelectCocode.DataBind();
        atcOutCocode.DataSource = srv.GetCocodeDataTable();
        atcOutCocode.DataBind();
        atcInCocode.DataSource = srv.GetCocodeDataTable();
        atcInCocode.DataBind();
        atcOutDeptno.DataSource = srv.GetDeptnoDataTable();
        atcOutDeptno.DataBind();
        atcNewLeader.DataSource = srv.GetLeaderDataTable();
        atcNewLeader.DataBind();
        ddlDuty.DataSource = srv.ddlDutyBind(LoginUser.CoCode);
        ddlDuty.DataBind();
        ddlDuty.Items.Insert(0, "");
        ddlDClass.DataSource = srv.DCLASSInitialize();
        ddlDClass.DataBind();
        ddlDClass.Items.Insert(0, "");
        atcSelectEmp.DataSource = srv.BindEmployee(LoginUser.CoCode);
        atcSelectEmp.DataBind();
        hfAcSelectCocodeCacheName.Value = atcSelectEmp.CacheName;
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform049_FormName", "職務異動簽呈");
        lblPayrollChanged_Exp.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp", "是否需調整薪資或職務類別?");
        lblPayrollChanged_Exp1.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp_1", "(若需調整，請會計部門提供薪資調整表)");
        lblLongOversea_Exp.Text = PageLangs.Get("eform049_lblLongOversea_Exp", "是否屬海外長期派駐?");
        lblLongOversea_Exp1.Text = PageLangs.Get("eform049_lblLongOversea_Exp_1", "(若是，由總公司購買前往派駐地機票)");
        foreach (ListItem listItem in ddlDuty.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_Duty_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlDClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_DClass_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlJobType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_JobType_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsPayrollChanged.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_PayrollChanged_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsLongOversea.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_LongOversea_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_ReportToChairman_{0}", listItem.Value), listItem.Text);
        }
        foreach (AutoCompleteColumn column in atcSelectCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_SelectCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcSelectEmp.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_SelectEmp_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcOutCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_OutCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcInCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_InCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcOutDeptno.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_OutDeptno_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcInDeptno.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_InDeptno_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcNewLeader.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_NewLeader_{0}", column.BaseFieldName), column.Title);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform049_FormName", "職務異動簽呈")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform049.js"></script>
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
                    <h2></h2>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Emp", "異動人員")%>
                        </div>
                        <div class="col-10">
                            <div class="col-2">
                                <%=PageLangs.Get("eform049_Company", "公司別")%>：
                            </div>
                            <div class="col-3">
                                <cc1:AutoComplete ID="atcSelectCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" OnClientSelectedValueChanged="atcSelectCocodeOnChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />
                            </div>
                            <div class="col-2">
                                <%=PageLangs.Get("eform049_EmpName", "姓名(工號)")%>：
                            </div>
                            <div class="col-3" id="divAtcSelectCocode">
                                <cc1:AutoComplete ID="atcSelectEmp" runat="server"></cc1:AutoComplete>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_ChangeReason", "異動說明(原因)")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtChangeReason" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_EffectDate", "異動生效日")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDateTimePicker ID="dtpEffectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <h2></h2>
                    <div class="row">
                        <div class="col-2B"></div>
                        <div class="col-5" style="background: #ddd">
                            <%=PageLangs.Get("eform049_Before", "異動前")%>
                        </div>
                        <div class="col-5" style="background: #ddd">
                            <%=PageLangs.Get("eform049_After", "異動後")%>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Unit", "單位")%>
                        </div>
                        <div class="col-10">
                            <div class="row row-cols-4" style="border:0;">
                                <div class="col">
                                    <%=PageLangs.Get("eform049_Company", "公司別")%>：
                                </div>
                                <div class="col-2">
                                    <cc1:AutoComplete ID="atcOutCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" ReadOnly="true">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                </div>
                                <div class="col">
                                    <%=PageLangs.Get("eform049_Company", "公司別")%>：
                                </div>
                                <div class="col-2">
                                    <cc1:AutoComplete ID="atcInCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" OnClientSelectedValueChanged="atcInCocodeOnChange">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                </div>
                                <div class="col">
                                    <%=PageLangs.Get("eform049_Dept", "部門別")%>：
                                </div>
                                <div class="col-2">
                                    <cc1:AutoComplete ID="atcOutDeptno" runat="server" ValueField="DEPTNO" TextField="DEPTABBV" SearchField="DEPTNO,LEADER,DEPTABBV" ReadOnly="true">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="150px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門編號" Width="150px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="LEADER" Title="部門主管" Width="150px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" Title="主管姓名" Width="150px" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                </div>
                                <div class="col">
                                    <%=PageLangs.Get("eform049_Dept", "部門別")%>：
                                </div>
                                <div class="col-2" id="divAtcInCocode">
                                    <cc1:AutoComplete ID="atcInDeptno" runat="server"></cc1:AutoComplete>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Leader", "上層主管")%>
                        </div>
                        <div class="col-10">
                            <div class="col-2">
                                <aspxform:XHiddenField ID="hidOriLeader" runat="server" />
                                <aspxform:XLabel ID="lblOriLeader" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2" id="divAtcInCocode1">
                                <cc1:AutoComplete ID="atcNewLeader" runat="server"></cc1:AutoComplete>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_DutyScript", "職稱")%>
                        </div>
                        <div class="col-10">
                            <div class="col-2">
                                <aspxform:XLabel ID="lblOriDuty" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlDuty" DataValueField="DutyScript" DataTextField="DutyScript" runat="server"></aspxform:XDropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_DutyClass", "職等")%>
                        </div>
                        <div class="col-10">
                            <div class="col-2">
                                <aspxform:XHiddenField ID="hidOriDClss" runat="server" />
                                <aspxform:XLabel ID="lblOriDClass" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlDClass" DataValueField="Value" DataTextField="Text" runat="server" Enabled="false"></aspxform:XDropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_JobType", "職務類別")%>
                        </div>
                        <div class="col-10">
                            <div class="col-2">
                                <aspxform:XHiddenField ID="hidOriJobType" runat="server" />
                                <aspxform:XLabel ID="lblOriJobType" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlJobType" runat="server">
                                    <asp:ListItem Value="0" Text=""></asp:ListItem>
                                    <asp:ListItem Value="1" Text="行政"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="業務"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="工程"></asp:ListItem>
                                </aspxform:XDropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Note", "注意事項")%>
                        </div>
                        <div class="col-10">
                            <div class="row row-cols-1" style="border: 0;">
                                <div class="col-6">
                                    <aspxform:XRadioButtonList ID="rblIsPayrollChanged" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="0" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                    <aspxform:XLabel ID="lblPayrollChanged_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-8">
                                    <aspxform:XLabel ID="lblPayrollChanged_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-6">
                                    <aspxform:XRadioButtonList ID="rblIsLongOversea" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="0" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                    <aspxform:XLabel ID="lblLongOversea_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-8">
                                    <aspxform:XLabel ID="lblLongOversea_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_IsReportToChairman", "是否需要經集團董事長簽核")%>
                        </div>
                        <div class="col-6">
                            <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal"> 
                                <asp:ListItem Value="1" Text="需要"></asp:ListItem>
                                <asp:ListItem Value="0" Text="不需要"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <h2></h2>
                    <div class="col-12 p4-text" style="text-align:left;">
                        <%=PageLangs.Get("eform049_Desc", "說明事項")%>：
                        <br />
                        <%=PageLangs.Get("eform049_Exp1", "1.「是否需要經集團董事長簽核」選擇需要，需經集團董事長核准。")%>
                        <br>
                        <%=PageLangs.Get("eform049_Exp2", "2.部門異動之簽核流程：發起人→會簽人員(若無則免)→移出部門主管(最高至事業群總經理)→移入部門主管→發起人階層主管(最高至執行長)→董事長→人資處主管→會計處主管→人事承辦人歸檔。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp3", "3.僅調整職務/職稱之簽核流程：部門主管發起→發起人階層主管(最高至執行長)→董事長→人資處主管→會計處主管→人事承辦人歸檔。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp4", "4.人資處依異動生效日進行公告，若實際異動生效日變更，請務必知會移入/出部門主管、人資處主管、會計處主管。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp5", "5.海外人員異動，其駐外津貼發放或取消日以實際異動生效日為準。")%>
                    </div>
                    <h2></h2>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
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
        validateMsg = {
            atcSelectCocodeValue: '<%= PageLangs.Get("eform049_validate_atcSelectCocode","請選擇異動人員公司別") %>',
            atcSelectEmpValue: '<%= PageLangs.Get("eform049_validate_atcSelectEmp","請選擇異動人員姓名(工號)") %>',
        };



        TOPCO.doApprove = function () {//送件前事件
            setValue();
            return TOPCO.baseApprove();//把要處理的事情處理完後，最後再呼叫這個
        }

        TOPCO.doSaveDraft = function () {//暫存前事件
            setValue();
            return TOPCO.baseSaveDraft();//把要處理的事情處理完後，最後再呼叫這個
        }

        function setValue() {
            TOPCO.setFormValue('FRM049', 'ChangeEmpCocode', $('#atcSelectCocode input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'ChangeEmpno', $('#atcSelectEmp input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'ChangeEmpName', $('#atcSelectEmp input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'ChangeReason', $('#txtChangeReason textarea').val());
            TOPCO.setFormValue('FRM049', 'EffectDate', $('#dtpEffectDate input').val());
            TOPCO.setFormValue('FRM049', 'OutCocode', $('#atcOutCocode input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'OutCocodeName', $('#atcOutCocode input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'OutDeptno', $('#atcOutDeptno input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'OutDeptName', $('#atcOutDeptno input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'OutLeaderEmpno', $('#hidOriLeader').val());
            TOPCO.setFormValue('FRM049', 'OutLeaderEmpName', $('#lblOriLeader').text());
            TOPCO.setFormValue('FRM049', 'OutDutyScript', $('#lblOriDuty').text());
            TOPCO.setFormValue('FRM049', 'OutDClass', $('#hidOriDClss').val());
            TOPCO.setFormValue('FRM049', 'OutJobType', $('#hidOriJobType').val());
            TOPCO.setFormValue('FRM049', 'OutJobTypeName', $('#lblOriJobType').text());
            TOPCO.setFormValue('FRM049', 'NewCocode', $('#atcInCocode input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'NewCocodeName', $('#atcInCocode input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'NewDeptno', $('#atcInDeptno input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'NewDeptName', $('#atcInDeptno input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'NewLeaderEmpno', $('#atcNewLeader input[type=hidden]').val());
            TOPCO.setFormValue('FRM049', 'NewLeaderEmpName', $('#atcNewLeader input[type=text]').val());
            TOPCO.setFormValue('FRM049', 'NewDutyScript', $('#ddlDuty select').val());
            TOPCO.setFormValue('FRM049', 'NewDClass', $('#ddlDClass select').val());
            TOPCO.setFormValue('FRM049', 'NewJobType', $('#ddlJobType select').val());
            TOPCO.setFormValue('FRM049', 'NewJobTypeName', $('#ddlJobType select :selected').text());
            TOPCO.setFormValue('FRM049', 'IsPayrollChanged', $("input:radio[name='rblIsPayrollChanged']:checked").val());
            TOPCO.setFormValue('FRM049', 'IsLongTermOversea', $("input:radio[name='rblIsLongOversea']:checked").val());
            TOPCO.setFormValue('FRM049', 'IsReportToChairman', $("input:radio[name='rblIsReportToChairman']:checked").val());
        }
    </script>
</body>
</html>
