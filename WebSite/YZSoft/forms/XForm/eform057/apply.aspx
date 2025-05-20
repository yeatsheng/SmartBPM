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
    private string year;
    private string helf;
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM057";
        var d1Table = "FRM057_D1";
        var d2Table = "FRM057_D2";
        var srv = new FRM057Service(_dbSrv);
        var formData = GetFormData<Form057Data>();
        var signusers = formData.FRM057.DestinationUserA.Split(';');

        uceFormHeader.FormName = PageLangs.Get("eform057_FormName", "績效主管評分表");
        lblFaceCTitle1.Text = PageLangs.Get("eform048_RewardItem", "獎懲項目");
        lblFaceCTitle2.Text = PageLangs.Get("eform048_GREAT_MERIT", "大功");
        lblFaceCTitle3.Text = PageLangs.Get("eform048_MERIT", "小功");
        lblFaceCTitle4.Text = PageLangs.Get("eform048_COMMENDATION", "嘉獎");
        lblFaceCTitle5.Text = PageLangs.Get("eform048_GREAT_DEMERIT", "大過");
        lblFaceCTitle6.Text = PageLangs.Get("eform048_DEMERIT", "小過");
        lblFaceCTitle7.Text = PageLangs.Get("eform048_WARNING", "申誡");
        lblFaceCTitle8.Text = PageLangs.Get("eform048_sumtotal", "合計");
        lblFaceCTitle1_1.Text = PageLangs.Get("eform048_Rewards_Punishments_record", "獎懲記錄");
        lblFaceCTitle1_2.Text = PageLangs.Get("eform048_AD_Score", "加扣考績總分");
        lblFaceDTitle1.Text = PageLangs.Get("eform048_AttendanceItems", "出勤項目");
        lblFaceDTitle2.Text = PageLangs.Get("eform048_sick", "病假(小時)");
        lblFaceDTitle3.Text = PageLangs.Get("eform048_Personal", "事假(小時)");
        lblFaceDTitle4.Text = PageLangs.Get("eform048_Late", "遲到早退(次)");
        lblFaceDTitle5.Text = PageLangs.Get("eform048_Absenteeism", "曠職(小時)");
        lblFaceDTitle6.Text = PageLangs.Get("eform048_PerfectAttendance", "全勤");
        lblFaceDTitle7.Text = PageLangs.Get("eform048_sumtotal", "合計");
        lblFaceDTitle1_1.Text = PageLangs.Get("eform048_AttendanceRecord", "出勤記錄");
        lblFaceDTitle1_2.Text = PageLangs.Get("eform048_AD_Score", "加扣考績總分");

        lblCoCode.XDataBind = lblCoCode.GetBPMBindingString(masterTable);
        lblObj_year.XDataBind = lblObj_year.GetBPMBindingString(masterTable);
        lblObj_ver.XDataBind = lblObj_ver.GetBPMBindingString(masterTable);
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(masterTable);
        lblDestinationUserA.XDataBind = lblDestinationUserA.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblDocSeq.XDataBind = lblDocSeq.GetBPMBindingString(d1Table, colName: "Doc_seq");
        lblSupervisor.XDataBind = lblSupervisor.GetBPMBindingString(d1Table, colName: "Signuser");
        lblSupervisorName.XDataBind = lblSupervisorName.GetBPMBindingString(d1Table, colName: "SignuserName");
        lblSupervisorDutyScript.XDataBind = lblSupervisorDutyScript.GetBPMBindingString(d1Table, colName: "DutyScript");

        txtScore.XDataBind = txtScore.GetBPMBindingString(d1Table);
        txtComment.XDataBind = txtComment.GetBPMBindingString(d1Table);

        tableD2.SetGridAttr(d2Table);
        lblDocSeq_D2.XDataBind = lblDocSeq_D2.GetBPMBindingString(d2Table, colName: "Doc_seq");
        lblItem_signuser.XDataBind = lblItem_signuser.GetBPMBindingString(d2Table);
        lblItem_no.XDataBind = lblItem_no.GetBPMBindingString(d2Table);

        txtItem_score.XDataBind = txtItem_score.GetBPMBindingString(d2Table);

        hfLoginUser.Value = _tamSrv.LoginUser.UserID;

        if (formData.FRM057.Form_role != null)
        {
            PageInit(srv);
        }
            GetDHRDetail(srv);
    }
    protected void PageInit(FRM057Service srv)
    {
        var formData = GetFormData<Form057Data>();
        tableD1.Attributes["style"] = "display: none;";

        System.Data.DataTable dtD1 = new System.Data.DataTable();
        dtD1.Columns.Add("Doc_seq");
        dtD1.Columns.Add("Signuser");
        dtD1.Columns.Add("SignuserName");
        dtD1.Columns.Add("DutyScript");
        dtD1.Columns.Add("Score");
        dtD1.Columns.Add("Comment");

        foreach (var item in formData.FRM057_D1)
        {
            System.Data.DataRow dr = dtD1.NewRow();
            dr["Doc_seq"] = item.Doc_seq;
            dr["Signuser"] = item.Signuser;
            dr["SignuserName"] = item.SignuserName;
            dr["DutyScript"] = item.DutyScript;
            dr["Score"] = item.Score;
            dr["Comment"] = item.Comment;
            dtD1.Rows.Add(dr);
        }

        System.Data.DataTable dtD2 = srv.GetScoringItems(formData.FRM057.Obj_year, formData.FRM057.Obj_ver, formData.FRM057.Form_role);

        if (!string.IsNullOrEmpty(formData.FRM057.Form_role))
        {
            rptScoringItems.DataSource = dtD2;
            rptScoringItems.DataBind();
            rptSupervisorsOnlyComment.DataSource = dtD1;
            rptSupervisorsOnlyComment.DataBind();
        }
    }
    protected void GetDHRDetail(FRM057Service srv)
    {
        var formData = GetFormData<Form057Data>();        

        System.Data.DataTable dtMBOFaceC = srv.GetDHR623Rewards(formData.FRM057.Obj_year, formData.FRM057.Obj_ver, formData.FRM057.CoCode, formData.FRM057.EmpNo);
        if (dtMBOFaceC.Rows.Count > 0)
        {
            var rewardsTotalScore = 0;
            
            lblFaceCTitle2_1.Text = dtMBOFaceC.Rows[0]["great_merit"].ToString();
            lblFaceCTitle3_1.Text = dtMBOFaceC.Rows[0]["merit"].ToString();
            lblFaceCTitle4_1.Text = dtMBOFaceC.Rows[0]["commendation"].ToString();
            lblFaceCTitle5_1.Text = dtMBOFaceC.Rows[0]["great_demerit"].ToString();
            lblFaceCTitle6_1.Text = dtMBOFaceC.Rows[0]["demerit"].ToString();
            lblFaceCTitle7_1.Text = dtMBOFaceC.Rows[0]["warning"].ToString();
            lblFaceCTitle2_2.Text = dtMBOFaceC.Rows[0]["great_merit_s"].ToString();
            lblFaceCTitle3_2.Text = dtMBOFaceC.Rows[0]["merit_s"].ToString();
            lblFaceCTitle4_2.Text = dtMBOFaceC.Rows[0]["commendation_s"].ToString();
            lblFaceCTitle5_2.Text = dtMBOFaceC.Rows[0]["great_demerit_s"].ToString();
            lblFaceCTitle6_2.Text = dtMBOFaceC.Rows[0]["demerit_s"].ToString();
            lblFaceCTitle7_2.Text = dtMBOFaceC.Rows[0]["warning_s"].ToString();

            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["great_merit_s"].ToString());
            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["merit_s"].ToString());
            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["commendation_s"].ToString());
            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["great_demerit_s"].ToString());
            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["demerit_s"].ToString());
            rewardsTotalScore += Convert.ToInt16(dtMBOFaceC.Rows[0]["warning_s"].ToString());

            lblFaceCTitle8_1.Text = rewardsTotalScore.ToString();
        }
        System.Data.DataTable dtMBOFaceD = srv.GetDHR624AttendRecords(formData.FRM057.Obj_year, formData.FRM057.Obj_ver, formData.FRM057.CoCode, formData.FRM057.EmpNo);
        if (dtMBOFaceD.Rows.Count > 0)
        {
            lblFaceDTitle2_1.Text = dtMBOFaceD.Rows[0]["abs03"].ToString();
            lblFaceDTitle3_1.Text = dtMBOFaceD.Rows[0]["abs01"].ToString();
            lblFaceDTitle4_1.Text = dtMBOFaceD.Rows[0]["abs06"].ToString();
            lblFaceDTitle5_1.Text = dtMBOFaceD.Rows[0]["abs07"].ToString();
            lblFaceDTitle6_1.Text = dtMBOFaceD.Rows[0]["non_leave"].ToString();
            lblFaceDTitle7_1.Text = dtMBOFaceD.Rows[0]["leave_score"].ToString();
            lblFaceDTitle2_2.Text = dtMBOFaceD.Rows[0]["abs03_score"].ToString();
            lblFaceDTitle3_2.Text = dtMBOFaceD.Rows[0]["abs01_score"].ToString();
            lblFaceDTitle4_2.Text = dtMBOFaceD.Rows[0]["abs06_score"].ToString();
            lblFaceDTitle5_2.Text = dtMBOFaceD.Rows[0]["abs07_score"].ToString();
            lblFaceDTitle6_2.Text = dtMBOFaceD.Rows[0]["non_leave_score"].ToString();
        }
    }

    protected void rptScoringItems_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form057Data>();
        var srv = new FRM057Service(_dbSrv);
        var dt = GetSupervisors(formData);
        if (e.Item.ItemType == ListItemType.Header)
        {
            Repeater rptLeaderJobTitle = e.Item.FindControl("rptLeaderJobTitle") as Repeater;
            if (dt.Rows.Count > 0)
            {
                rptLeaderJobTitle.DataSource = dt;
                rptLeaderJobTitle.DataBind();
            }
        }
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var itemNo = rowv["Item_no"].ToString();

            var dtItemScores = new System.Data.DataTable();
            dtItemScores.Columns.Add("Doc_seq");
            dtItemScores.Columns.Add("Item_signuser");
            dtItemScores.Columns.Add("Item_score");
            foreach (var item in formData.FRM057_D2.Where(w => w.Item_no == itemNo).OrderBy(o => o.Doc_seq))
            {
                System.Data.DataRow dr = dtItemScores.NewRow();
                dr["Doc_seq"] = item.Doc_seq;
                dr["Item_signuser"] = item.Item_signuser;
                dr["Item_score"] = item.Item_score;
                dtItemScores.Rows.Add(dr);
            }

            Repeater rptLeaderScore = e.Item.FindControl("rptLeaderScore") as Repeater;
            if (dt.Rows.Count > 0)
            {
                rptLeaderScore.DataSource = dtItemScores;
                rptLeaderScore.DataBind();
            }
        }
        if (e.Item.ItemType == ListItemType.Footer)
        {
            Repeater rptLeaderScoreTotal = e.Item.FindControl("rptLeaderScoreTotal") as Repeater;
            if (dt.Rows.Count > 0)
            {
                rptLeaderScoreTotal.DataSource = dt;
                rptLeaderScoreTotal.DataBind();
            }
        }
    }
    public System.Data.DataTable GetSupervisors(Form057Data formData)
    {
        System.Data.DataTable dtD1 = new System.Data.DataTable();
        dtD1.Columns.Add("Doc_seq");
        dtD1.Columns.Add("Signuser");
        dtD1.Columns.Add("SignuserName");
        dtD1.Columns.Add("DutyScript");
        dtD1.Columns.Add("Score");
        dtD1.Columns.Add("Comment");

        foreach (var item in formData.FRM057_D1)
        {
            System.Data.DataRow dr = dtD1.NewRow();
            dr["Doc_seq"] = item.Doc_seq;
            dr["Signuser"] = item.Signuser;
            dr["SignuserName"] = item.SignuserName;
            dr["DutyScript"] = item.DutyScript;
            dr["Score"] = item.Score;
            dtD1.Rows.Add(dr);
        }

        return dtD1;
    }

    protected void rptLeaderScore_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlGenericControl showItemScore = e.Item.FindControl("showItemScore") as HtmlGenericControl;
            HtmlInputControl inputItemScore = e.Item.FindControl("inputItemScore") as HtmlInputControl;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var supervisor = rowv["Item_signuser"].ToString();
            var score = rowv["Item_score"].ToString();
            if (supervisor == _tamSrv.LoginUser.UserID)
            {
                showItemScore.Visible = false;
                inputItemScore.Attributes["title"] = "inputItemScore";
                inputItemScore.Attributes["onkeyup"] = "checkItemScore(this);changeItemScore(this);";
                inputItemScore.Attributes["value"] = score;
            }
            else
            {
                inputItemScore.Visible = false;
            }
        }
    }

    protected void rptSupervisorsOnlyComment_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlGenericControl showRemark = e.Item.FindControl("showRemark") as HtmlGenericControl;
            HtmlTextArea txtRemark = e.Item.FindControl("txtRemark") as HtmlTextArea;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var supervisor = rowv["Signuser"].ToString();
            var comment = rowv["Comment"].ToString();
            if (supervisor == _tamSrv.LoginUser.UserID)
            {
                showRemark.Visible = false;
                txtRemark.Attributes["title"] = "txtRemark";
                txtRemark.Attributes["value"] = comment;
            }
            else
            {
                txtRemark.Visible = false;
            }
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
    <script src="../../scripts/eForm/eform057.js?20240517010"></script>
    <script src="../../scripts/numeral.min.js"></script>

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
                    <div align="left" id="priority"></div>
                    <h2 class="SubTitle">
                        <%=PageLangs.Get("eform057_FormName", "績效主管評分表")%>：
                    </h2>

                    <%--績效主管評分表(高階)區塊--%>
                    <asp:Repeater ID="rptScoringItems" runat="server" OnItemDataBound="rptScoringItems_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col-1 Title bg-gray LineR">
                                    <%=PageLangs.Get("eform057_Item_Title", "項目")%>
                                </div>
                                <div class="col-4 Title bg-gray LineR">
                                    <%=PageLangs.Get("eform057_Item_Desc", "成果責任")%>
                                </div>
                                <div class="col-1 Title bg-gray LineR">
                                    <%=PageLangs.Get("eform057_Item_Weight", "權重")%>
                                </div>
                                <div class="col-4 bg-gray LineR row TBborder">
                                    <asp:Repeater ID="rptLeaderJobTitle" runat="server">
                                        <ItemTemplate>
                                            <div class="col Title LineR">
                                                <%#Eval("SignuserName") %><br />
                                                <%#Eval("DutyScript") %>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <div class="col-2 Title bg-gray LineR">
                                    <%=PageLangs.Get("eform057_Item_Score", "實績")%>
                                </div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div name="itemScoring_<%#Eval("Item_no") %>" class="row TBborder">
                                <div class="col-1 ContentA LineR AlignC"><%#Eval("Item_no") %></div>
                                <div class="col-4 ContentA LineR">
                                    <table class="table table-bordered">
                                        <tbody>
                                            <tr class="bg-light-gray">
                                                <td>
                                                    <span class="Title"><%#Eval("Item_title") %></span>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="text-align: left;">
                                                    <span class="ContentA"><%#Eval("Item_desc") %></span>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="col-1 ContentA LineR AlignC"><%#Eval("Item_weight") %>%</div>
                                <div class="col-4 row TBNOborder">
                                    <asp:Repeater ID="rptLeaderScore" runat="server" OnItemDataBound="rptLeaderScore_ItemDataBound">
                                        <ItemTemplate>
                                            <div class="col ContentA LineR AlignC" name="<%#Eval("Item_signuser") %>">
                                                <span id="showItemScore" runat="server"><%#Eval("Item_score") %></span>
                                                <input class="form-control AlignC" id="inputItemScore" runat="server" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <div class="col-2 ContentA LineR AlignC"><span name="itemScoreFinal">-</span></div>
                            </div>
                        </ItemTemplate>
                        <FooterTemplate>
                            <div name="itemScoring_Total>" class="row TBborder">
                                <div class="col-5 Title LineR AlignC">
                                    <%=PageLangs.Get("eform057_Total", "總計")%>
                                </div>
                                <div class="col-1 ContentA LineR AlignC">100%</div>
                                <div class="col-4 row TBNOborder">
                                    <asp:Repeater ID="rptLeaderScoreTotal" runat="server">
                                        <ItemTemplate>
                                            <div class="col ContentA LineR AlignC"><span><%#Eval("Score") %></span></div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <div class="col-2 ContentA LineR AlignC">
                                    <span id="itemScoreTotal">-</span> <span id="itemScoreGrade">-</span>
                                </div>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>
                    <asp:Repeater ID="rptSupervisorsOnlyComment" runat="server" OnItemDataBound="rptSupervisorsOnlyComment_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray LineR">
                                    <%=PageLangs.Get("eform057_SuName_Title", "主管姓名")%>
                                </div>
                                <div class="col-10 Title bg-gray">
                                    <%=PageLangs.Get("eform057_Comment_Title", "評分說明及調整意見")%><br />
                                    ※<%=PageLangs.Get("eform057_CommentRequire_Title", "評等為甲等以上需填說明")%>
                                </div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="row TBborder">
                                <div class="col-2 ContentA AlignC LineR">
                                    <%#Eval("SignuserName") %><br />
                                    <%#Eval("DutyScript") %>
                                </div>
                                <div class="col-10 ContentA AlignC" name="<%#Eval("Signuser") %>">
                                    <span runat="server" id="showRemark"><%#Eval("Comment") %></span>
                                    <textarea runat="server" id="txtRemark" class="form-control w-100" onkeyup="changeComment(this);"><%#Eval("Comment") %></textarea>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <%--績效主管評分表(一般)區塊--%>
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="pt-0 pl-0 pb-0 pr-0">
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray LineR">
                                            <%=PageLangs.Get("eform057_SuName_Title", "主管姓名")%>
                                        </div>
                                        <div class="col-2 Title bg-gray LineR">
                                            <%=PageLangs.Get("eform057_Score_Title", "考核評分")%>
                                        </div>
                                        <div class="col-8 Title bg-gray LineR">
                                            <%=PageLangs.Get("eform057_Comment_Title", "評分說明及調整意見")%><br />
                                            ※<%=PageLangs.Get("eform057_CommentRequire_Title", "評等為甲等以上需填說明")%>
                                        </div>
                                    </div>
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-white">
                                <td class="pt-0 pl-0 pb-0 pr-0">
                                    <div class="row TBborder">
                                        <div class="col-2 ContentA AlignC LineR">
                                            <div style="display: none;">
                                                <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                                <aspxform:XLabel ID="lblSupervisor" runat="server"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblDocSeq" runat="server"></aspxform:XLabel>
                                            </div>
                                            <aspxform:XLabel ID="lblSupervisorName" runat="server"></aspxform:XLabel><br />
                                            <aspxform:XLabel ID="lblSupervisorDutyScript" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-2 ContentA AlignC LineR">
                                            <div class="row">
                                                <div class="col-6 ContentA AlignC">
                                                    <aspxform:XTextBox ID="txtScore" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-20" onkeyup="checkScore(this);ChangeGradeByScore(this);"></aspxform:XTextBox>
                                                </div>
                                                <div class="col-6 ContentA AlignC">
                                                    <span id="lblGrade"></span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-8 ContentA AlignC LineR">
                                            <aspxform:XTextBox ID="txtComment" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <div style="display: none;">
                        <table id="tableD2" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">主管</th>
                                    <th style="background: #f6f6f6;">評分項代號</th>
                                    <th style="background: #f6f6f6;">評分項得分</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="gnoD2" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                        <aspxform:XLabel ID="lblDocSeq_D2" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblItem_signuser" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblItem_no" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtItem_score" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h2 class="SubTitle">
                        <%=PageLangs.Get("eform048_Rewards_Punishments", "獎懲表現")%>：
                    </h2>
                    <!-- 獎懲表現 彈跳內容 -->
                    <div class="modal fade" id="GreenBox" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content lineModalG">
                                <div class="modal-header">
                                    <h6 class="modal-title font-green" id="exampleModalLabel"><%=PageLangs.Get("eform048_Rewards_Punishments_directions", "獎懲補充說明")%></h6>
                                    <a class="btn-close" data-bs-dismiss="modal" aria-label="Close"></a>
                                </div>
                                <div class="modal-body TF">
                                    <span>
                                        <%=PageLangs.Get("eform048_Rewards_directions1", "員工於當年度受獎懲者，依下列功過標準增減其考績電腦評分：")%>

                                        <br>
                                        <%=PageLangs.Get("eform048_Rewards_directions2", "（績效管理辦法第5條規定）")%>
                                
                                    </span>
                                    <ul style="padding: 0; margin-top: 10px;">
                                        <li class="lineTop">1. <%=PageLangs.Get("eform048_Rewards_directions3", "大功一次：加考績總分9分")%></li>
                                        <li class="lineTop">2. <%=PageLangs.Get("eform048_Rewards_directions4", "小功一次：加考績總分3分")%></li>
                                        <li class="lineTop">3. <%=PageLangs.Get("eform048_Rewards_directions5", "嘉獎一次：加考績總分1分")%></li>
                                        <li class="lineTop">4. <%=PageLangs.Get("eform048_Rewards_directions6", "大過一次：扣考績總分9分")%></li>
                                        <li class="lineTop">5. <%=PageLangs.Get("eform048_Rewards_directions7", "小過一次：扣考績總分3分")%></li>
                                        <li class="lineTop">6. <%=PageLangs.Get("eform048_Rewards_directions8", "申誡一次：扣考績總分1分")%></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="table-responsive-sm MB15">
                        <div class="TBContent">
                            <table class="table">
                                <thead>
                                    <tr class="bg-gray TBborder">
                                        <th class="tg-0pky LineR" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceCTitle1" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle2" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle3" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle4" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle5" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle6" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle7" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle8" runat="server"></aspxform:XLabel></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr class="bg-white TBborder">
                                        <td class="tg-0pky Tb-middle LineR" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceCTitle1_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle2_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle3_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle4_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle5_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle6_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle7_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky Tb-middle FS20 LineR" rowspan="2" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceCTitle8_1" runat="server"></aspxform:XLabel></td>
                                    </tr>
                                    <tr class="bg-white TBborder">
                                        <td class="tg-0pky Tb-middle LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle1_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle2_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle3_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle4_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle5_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle6_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceCTitle7_2" runat="server"></aspxform:XLabel></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <h2 class="SubTitle">
                        <%=PageLangs.Get("eform048_Attendance", "出勤表現")%>：
                    </h2>
                    <!-- 出勤表現 彈跳內容 -->
                    <div class="modal fade" id="PurpleBox" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content lineModalP">
                                <div class="modal-header">
                                    <h6 class="modal-title font-purple" id="exampleModalLabel"><%=PageLangs.Get("eform048_Attendance_directions", "出勤補充說明")%></h6>
                                    <a class="btn-close" data-bs-dismiss="modal" aria-label="Close"></a>
                                </div>
                                <div class="modal-body TF">
                                    <span>
                                        <%=PageLangs.Get("eform048_Attendance_directions1", "依績效管理辦法第5條規定：")%>
                                    
                                    </span>
                                    <ul style="padding: 0; margin-top: 10px;">
                                        <li class="lineTop row">
                                            <div class="col-3">1.<%=PageLangs.Get("eform048_sick_leave", "病假")%> :</div>
                                            <div class="col"><%=PageLangs.Get("eform048_Attendance_directions2_2", "每日扣考績總分0.2分(請假時數未達半日者，以半日計算)。")%></div>
                                        </li>
                                        <li class="lineTop row">
                                            <div class="col-3">2.<%=PageLangs.Get("eform048_personal_leave", "事假")%> :</div>
                                            <div class="col"><%=PageLangs.Get("eform048_Attendance_directions3_2", "每日扣考績總分0.3分(請假時數未達半日者，以半日計算)。")%></div>
                                        </li>
                                        <li class="lineTop row">
                                            <div class="col-3">3.<%=PageLangs.Get("eform048_Attendance_directions4_1", "遲到早退")%> :</div>
                                            <div class="col"><%=PageLangs.Get("eform048_Attendance_directions4_2", "第1~20次每次扣考績總分0.1分，第21次起每次扣考績總分0.2分。")%></div>
                                        </li>
                                        <li class="lineTop row">
                                            <div class="col-3">4.<%=PageLangs.Get("eform048_absence", "曠職")%> :</div>
                                            <div class="col"><%=PageLangs.Get("eform048_Attendance_directions5_2", "一日扣考績總分3分(未滿一日者扣1.5分)。")%></div>
                                        </li>
                                        <li class="lineTop row">
                                            <div class="col-3">5.<%=PageLangs.Get("eform048_PerfectAttendance", "全勤")%> :</div>
                                            <div class="col">
                                                5.1 <%=PageLangs.Get("eform048_Attendance_directions6_2", "全年無曠職、事假、病假、遲到早退、忘刷卡出勤補登記錄者，記為全勤，考績總分由各部門主管斟酌加0~3分。")%><br>
                                                5.2 <%=PageLangs.Get("eform048_Attendance_directions6_3", "符合六職等(含)以上、代理部門主管、到職未滿一年或派駐海外者，不記全勤。")%>
                                            </div>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive-sm MB15">
                        <div class="TBContent">
                            <table class="table">
                                <thead>
                                    <tr class="bg-gray TBborder">
                                        <th class="tg-0pky LineR" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceDTitle1" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle2" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle3" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle4" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle5" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle6" runat="server"></aspxform:XLabel></th>
                                        <th class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle7" runat="server"></aspxform:XLabel></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <!--項目1-->
                                    <tr class="bg-white TBborder">
                                        <td class="tg-0pky Tb-middle LineR" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceDTitle1_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle2_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle3_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle4_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle5_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle6_1" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky Tb-middle FS20 LineR" rowspan="3" style="width: 15%;">
                                            <aspxform:XLabel ID="lblFaceDTitle7_1" runat="server"></aspxform:XLabel></td>
                                    </tr>
                                    <tr class="bg-white TBborder">
                                        <td class="tg-0pky Tb-middle LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle1_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle2_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle3_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle4_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle5_2" runat="server"></aspxform:XLabel></td>
                                        <td class="tg-0pky LineR">
                                            <aspxform:XLabel ID="lblFaceDTitle6_2" runat="server"></aspxform:XLabel></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <h2 class="SubTitle">
                        <%=PageLangs.Get("eform057_Interval_Table_Title", "績效考核分數及等級劃分如下表")%>：
                    </h2>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform057_Grade", "等級")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_A_double_plus", "優")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_A_plus", "甲上")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_A", "甲")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_A_minus", "甲下")%></div>
                        <div class="col-2 Title bg-gray">--</div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform057_Score_Interval_Title", "分數範圍")%></div>
                        <div class="col-2 ContentA AlignC LineR"><%=PageLangs.Get("eform057_Score_Over", "95(含)以上")%></div>
                        <div class="col-2 ContentA AlignC LineR">90 ~ 94.9</div>
                        <div class="col-2 ContentA AlignC LineR">85 ~ 89.9</div>
                        <div class="col-2 ContentA AlignC LineR">80 ~ 84.9</div>
                        <div class="col-2 ContentA AlignC">--</div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform057_Grade", "等級")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_B_plus", "乙上")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_B", "乙")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_B_minus", "乙下")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_C", "丙")%></div>
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform_evaluation_D", "丁")%></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR"><%=PageLangs.Get("eform057_Score_Interval_Title", "分數範圍")%></div>
                        <div class="col-2 ContentA AlignC LineR">76 ~ 79.9</div>
                        <div class="col-2 ContentA AlignC LineR">72 ~ 75.9</div>
                        <div class="col-2 ContentA AlignC LineR">68 ~ 71.9</div>
                        <div class="col-2 ContentA AlignC LineR">60 ~ 67.9</div>
                        <div class="col-2 ContentA AlignC LineR"><%=PageLangs.Get("eform057_Score_Below", "59.9以下")%></div>
                    </div>
                    <br />
                    <div class="modal-body TF font-red">
                        <ul style="padding: 0; margin-top: 10px;">
                            <li class="linetop linePD row">
                                <div class="col"><%=PageLangs.Get("eform_evaluation_A_double_plus", "優")%>: <%=PageLangs.Get("eform_evaluation_A_double_plus_Standard", "考核成績有很多方面超過要求標準，成績在95(含)以上者。")%></div>
                            </li>
                            <li class="linetop linePD row">
                                <div class="col"><%=PageLangs.Get("eform_evaluation_A", "甲")%>: <%=PageLangs.Get("eform_evaluation_A_standard", "考核成績各方面均達到要求標準，成績在80(含)~94.99者，並細分為甲上、甲、甲下。")%></div>
                            </li>
                            <li class="linetop linePD row">
                                <div class="col"><%=PageLangs.Get("eform_evaluation_B", "乙")%>: <%=PageLangs.Get("eform_evaluation_B_standard", "考核成績大部分達要求標準，少部份努力改善即可達到，成績在68(含)~79.99者，並細分乙上、乙、乙下。")%></div>
                            </li>
                            <li class="linetop linePD row">
                                <div class="col"><%=PageLangs.Get("eform_evaluation_C", "丙")%>: <%=PageLangs.Get("eform_evaluation_C_standard", "考核成績僅少部份達到要求標準，大部分未達到要求標準，經警告而未改善，成績在60(含)~67.99者。")%></div>
                            </li>
                            <li class="linetop linebottom linePD row">
                                <div class="col"><%=PageLangs.Get("eform_evaluation_D", "丁")%>: <%=PageLangs.Get("eform_evaluation_D_standard", "考核成績完全未達要求標準，經警告而未改善，成績在59.99以下者，並直接解聘。")%></div>
                            </li>
                        </ul>
                    </div>
                    <br />
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div style="display: none;">
                <input type="hidden" id="hfLoginUser" runat="server">
                <aspxform:XTextBox ID="lblCoCode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                <aspxform:XTextBox ID="lblObj_year" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                <aspxform:XTextBox ID="lblObj_ver" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                <aspxform:XTextBox ID="lblEmpNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                <aspxform:XLabel ID="lblDestinationUserA" runat="server"></aspxform:XLabel>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return doTemporarySave(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return doTransaction(data);
            }
            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                var grid = agent.findGridFromTableName('', 'FRM057_D1');
                var domCount = grid.getBlockCountDom();
                var loginUser = $('#hfLoginUser').val();

                for (var i = 0; i < domCount; i++) {
                    var row = agent.findGridFromTableName('', 'FRM057_D1').Blocks[i]
                    var rowSignuser = row.Eles[1].getValue();
                    ChangeGradeByScore(row.Eles[5].dom);
                    if (rowSignuser != loginUser) {
                        row.Eles[5].dom.querySelector('input').setAttribute("readonly", "");
                        row.Eles[6].dom.querySelector('textarea').setAttribute("readonly", "");
                        row.Eles[5].dom.querySelector('input').setAttribute("disabled", "");
                        row.Eles[6].dom.querySelector('textarea').setAttribute("disabled", "");
                    }
                }
            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform057_FormName", "績效主管評分表") %>'
            };
            validateMsg = {
                txtScoreValue: '<%= PageLangs.Get("eform057_validate_score","考核評分未填寫！") %>',
                CommentRequired: '<%= PageLangs.Get("eform057_validate_comment","考核評等為甲以上需要填寫說明！") %>',
            };
            resultMsg = {
                DMB005Success:'<%= PageLangs.Get("eform057_update_dmb005_success","儲存成功!") %>',
                DMB005Failed:'<%= PageLangs.Get("eform057_update_dmb005_failed","儲存失敗!") %>',
            };
            grade_langs = {
                grade_A_double_plus: '<%= PageLangs.Get("eform_evaluation_A_double_plus","優") %>',
                grade_A_plus: '<%= PageLangs.Get("eform_evaluation_A_plus","甲上") %>',
                grade_A: '<%= PageLangs.Get("eform_evaluation_A","甲") %>',
                grade_A_minus: '<%= PageLangs.Get("eform_evaluation_A_minus","甲下") %>',
                grade_B_plus: '<%= PageLangs.Get("eform_evaluation_B_plus","乙上") %>',
                grade_B: '<%= PageLangs.Get("eform_evaluation_B","乙") %>',
                grade_B_minus: '<%= PageLangs.Get("eform_evaluation_B_minus","乙下") %>',
                grade_C: '<%= PageLangs.Get("eform_evaluation_C","丙") %>',
                grade_D: '<%= PageLangs.Get("eform_evaluation_D","丁") %>'
            };
        </script>
    </form>
</body>
</html>
