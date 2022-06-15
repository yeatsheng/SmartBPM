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
        uceFormHeader.FormName = PageLangs.Get("eform049_FormName", "職務異動簽呈");
        lblPayrollChanged_Exp.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp", "是否需調整薪資或職務類別?");
        lblPayrollChanged_Exp1.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp_1", "(若需調整，請會計部門提供薪資調整表)");
        lblLongOversea_Exp.Text = PageLangs.Get("eform049_lblLongOversea_Exp", "是否屬海外長期派駐?");
        lblLongOversea_Exp1.Text = PageLangs.Get("eform049_lblLongOversea_Exp_1", "(若是，由總公司購買前往派駐地機票)");
        atcSelectCocode.DataSource = srv.GetCocodeDataTable();
        atcSelectCocode.DataBind();

        ddlDuty.DataSource = srv.ddlDutyBind(LoginUser.CoCode);
        ddlDuty.DataValueField = "DutyScript";
        ddlDuty.DataTextField = "DutyScript";
        ddlDuty.DataBind();
        ddlDuty.Items.Insert(0, "");
        ddlDClass.DataSource = srv.DCLASSInitialize();
        ddlDClass.DataValueField = "Value";
        ddlDClass.DataTextField = "Text";
        ddlDClass.DataBind();

        var UserInfo_dt = srv.BindEmployee("A","03273");
        lblOriDuty.Text = UserInfo_dt.Rows[0]["DutyScript"].ToString();
        lblOriDClass.Text= PageLangs.Get("eform049_DCLASS"+UserInfo_dt.Rows[0]["DCLASS"].ToString(), srv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString()))+"職等");
        lblOriLeader.Text = srv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString());
        lblOriJobType.Text=PageLangs.Get("eform049_JOBTYPE"+UserInfo_dt.Rows[0]["Job_Type"].ToString(), srv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())));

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
        foreach(ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_ReportToChairman_{0}",listItem.Value), listItem.Text);
        }
    }
    protected void acSelectCocode_SelectedChanged(object sender, EventArgs e)
    {
        var srv = new FRM049Service(_dbSrv);
        if (!atcSelectCocode.Value.Equals(""))
        {
            atcSelectEmp.DataSource = srv.BindEmployee(atcSelectCocode.Value, "");
            atcSelectEmp.DataBind();
            UpdatePanel1.Update();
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
</head>
<body>
    <form runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="bpm-form">
            <HEADER class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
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
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcSelectCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode" OnSelectedValueChanged="acSelectCocode_SelectedChanged" AutoPostBack="true">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                            <div class="col-2">
                                <%=PageLangs.Get("eform049_EmpName", "姓名(工號)")%>：
                            </div>
                            <div class="col-2">
                                <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="Conditional" runat="server">
                                    <ContentTemplate>
                                        <cc1:AutoComplete ID="atcSelectEmp" runat="server" ValueField="empno" TextField="empnamec">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" Width="50px" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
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
                        <div class="col-5" style="background:#ddd">
                            <%=PageLangs.Get("eform049_Before", "異動前")%>
                        </div>
                        <div class="col-5" style="background:#ddd">
                            <%=PageLangs.Get("eform049_After", "異動後")%>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Unit", "單位")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-2">
                                 <%=PageLangs.Get("eform049_Company", "公司別")%>：
                            </div>
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcOutCocode" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                            </div>
                            <div class="col-2">
                                 <%=PageLangs.Get("eform049_Company", "公司別")%>：
                            </div>
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcInCocode" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                            </div>
                            <div class="w-100"></div>
                            <div class="col-2">
                                <%=PageLangs.Get("eform049_Dept", "部門別")%>：
                            </div>
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcOutDeptno" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete> 
                            </div>
                            <div class="col-2">
                                <%=PageLangs.Get("eform049_Dept", "部門別")%>：
                            </div>
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcInDeptno" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Leader", "上層主管")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-2">
                                <aspxform:XLabel ID="lblOriLeader" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                            </div>
                            <div class="col-2">
                                <cc1:AutoComplete ID="atcNewLeader" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                            </div>
                            <div class="col-2">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_DutyScript", "職稱")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-2">
                                <aspxform:XLabel ID="lblOriDuty" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlDuty" runat="server"></aspxform:XDropDownList>
                            </div>
                            <div class="col-2">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_DutyClass", "職等")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-2">
                                <aspxform:XLabel ID="lblOriDClass" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlDClass" runat="server" Enabled="false"></aspxform:XDropDownList>
                            </div>
                            <div class="col-2">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_JobType", "職務類別")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-2">
                                <aspxform:XLabel ID="lblOriJobType" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2">
                            </div>
                            <div class="col-2">
                                <aspxform:XDropDownList ID="ddlJobType" runat="server">
                                    <asp:ListItem Value="0" Text=""></asp:ListItem>
                                    <asp:ListItem Value="1" Text="行政"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="業務"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="工程"></asp:ListItem>
                                </aspxform:XDropDownList>
                            </div>
                            <div class="col-2">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Note", "注意事項")%>
                        </div>
                        <div class="row col-10" style="border-bottom:0;border-right:0;">
                            <div class="col-3">
                                <aspxform:XRadioButtonList ID="rblIsPayrollChanged" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="YES" Text="是"></asp:ListItem>
                                    <asp:ListItem Value="NO" Text="否"></asp:ListItem>
                                </aspxform:XRadioButtonList>                                
                            </div>
                            <div class="col-7">
                                <aspxform:XLabel ID="lblPayrollChanged_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel><aspxform:XLabel ID="XLabel1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                            </div>
                            <div class="col-4">
                                <aspxform:XLabel ID="lblPayrollChanged_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                            </div>
                            <div class="w-100"></div>
                            <div class="col-3">
                                <aspxform:XRadioButtonList ID="rblIsLongOversea" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="YES" Text="是"></asp:ListItem>
                                    <asp:ListItem Value="NO" Text="否"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                            <div class="col-7">
                                <aspxform:XLabel ID="lblLongOversea_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel><aspxform:XLabel ID="XLabel3" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                            </div>
                            <div class="col-4">
                                <aspxform:XLabel ID="lblLongOversea_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_IsReportToChairman", "是否需要經集團董事長簽核")%>
                        </div>
                        <div class="row col-3" style="border:0;">
                            <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal"> 
                                <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <h2></h2>
                    <div class="col-12" style="text-align:left;">
                        <%=PageLangs.Get("eform049_Desc", "說明事項")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp1", "1.「是否需要經集團董事長簽核」選擇需要，需經集團董事長核准。")%>
                        <br >
                        <%=PageLangs.Get("eform049_Exp2", "2.部門異動之簽核流程：發起人→會簽人員(若無則免)→移出部門主管(最高至事業群總經理)→移入部門主管→發起人階層主管(最高至執行長)→董事長→人資處主管→會計處主管→人事承辦人歸檔。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp3", "3.僅調整職務/職稱之簽核流程：部門主管發起→發起人階層主管(最高至執行長)→董事長→人資處主管→會計處主管→人事承辦人歸檔。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp4", "4.人資處依異動生效日進行公告，若實際異動生效日變更，請務必知會移入/出部門主管、人資處主管、會計處主管。")%>
                        <br />
                        <%=PageLangs.Get("eform049_Exp5", "5.海外人員異動，其駐外津貼發放或取消日以實際異動生效日為準。")%>
                    </div>
                    <h2></h2>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false"/>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false"/>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
</body>
</html>
