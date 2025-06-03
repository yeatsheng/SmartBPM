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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">
    private string year;
    private string helf;
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM055";
        var d1Table = "FRM055_D1";
        var srv = new FRM055Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform055_FormName", "績效考核調整表");

        txtYear.XDataBind = txtYear.GetBPMBindingString(masterTable);
        txtHelf.XDataBind = txtHelf.GetBPMBindingString(masterTable);
        txtCocode.XDataBind = txtCocode.GetBPMBindingString(masterTable);
        txtDeptNo.XDataBind = txtDeptNo.GetBPMBindingString(masterTable);
        txtDeptName.XDataBind = txtDeptName.GetBPMBindingString(masterTable);
        txtDeptName.XDataBind = txtDeptName.GetBPMBindingString(masterTable);
        txtLeaderNo.XDataBind = txtLeaderNo.GetBPMBindingString(masterTable);
        txtLeaderName.XDataBind = txtLeaderName.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtDeptNo_D.XDataBind = txtDeptNo_D.GetBPMBindingString(d1Table);
        txtDeptName_D.XDataBind = txtDeptName_D.GetBPMBindingString(d1Table);
        txtEmpNo.XDataBind = txtEmpNo.GetBPMBindingString(d1Table);
        txtEmpName.XDataBind = txtEmpName.GetBPMBindingString(d1Table);
        txtScore.XDataBind = txtScore.GetBPMBindingString(d1Table);
        txtGrade.XDataBind = txtGrade.GetBPMBindingString(d1Table);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(d1Table);
        txtLeaderRank.XDataBind = txtLeaderRank.GetBPMBindingString(d1Table);

        PageInit(srv);
    }
    protected void PageInit(FRM055Service srv)
    {
        var formData = GetFormData<Form055Data>();

        year = formData.FRM055.Year;
        helf = formData.FRM055.Helf;
        cocode = formData.FRM055.CoCode;

        System.Data.DataTable dt = srv.GetGroupUnderSupervisor(cocode, year, helf, formData.FRM055.LeaderNo);
        var groups = new List<string>();
        foreach (System.Data.DataRow dr in dt.Rows)
        {
            if (!groups.Contains(dr["groupid"].ToString()))
            {
                groups.Add(dr["groupid"].ToString());
            }
        }
        var count = srv.GetEmployeesCountUnderSupervisor(cocode, year, helf, formData.FRM055.LeaderNo, groups);

        rptTab.DataSource = dt;
        rptTab.DataBind();
        rptGroups.DataSource = dt;
        rptGroups.DataBind();
        rptDistri.DataSource = dt;
        rptDistri.DataBind();

        listCount.Value = count;
    }
    /// <summary>
    /// 根據groupid載入多個部門
    /// </summary>
    /// <param name="sender"></param>
    /// <param name="e"></param>
    protected void rptGroups_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form055Data>();
        var srv = new FRM055Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptDept = e.Item.FindControl("rptDept") as Repeater;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var group = rowv["groupid"];
            System.Data.DataTable dt = srv.GetDeptUnderSupervisoByGroup(cocode, year, helf, formData.FRM055.LeaderNo, group.ToString());
            if (dt.Rows.Count > 0)
            {
                rptDept.DataSource = dt;
                rptDept.DataBind();
            }
        }
    }
    /// <summary>
    /// 根據部門載入人員清單
    /// </summary>
    /// <param name="sender"></param>
    /// <param name="e"></param>
    protected void rptDept_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form055Data>();
        var srv = new FRM055Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptEmp = e.Item.FindControl("rptEmp") as Repeater;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var cocode = rowv["cocode"];
            var deptno = rowv["deptno"];
            var group = rowv["group_id"];
            System.Data.DataTable dt = srv.GetEmployeesUnderSupervisorByDeptno(year, helf, cocode.ToString(), deptno.ToString(), formData.FRM055.LeaderNo, group.ToString());
            dt.Columns.Add("BPMTaskId");

            if (dt.Rows.Count > 0)
            {
                foreach (System.Data.DataRow dr in dt.Rows)
                {
                    dr["BPMTaskId"] = srv.GetTaskIdByForminstId(dr["v_serino"].ToString());
                }
                rptEmp.DataSource = dt;
                rptEmp.DataBind();
            }

            Repeater rptLeaderJobTitle = e.Item.FindControl("rptLeaderJobTitle") as Repeater;
            dt = srv.GetApproveSettingByEmpNo(cocode.ToString(), year, helf, formData.FRM055.LeaderNo, group.ToString());
            if (dt.Rows.Count > 0)
            {
                rptLeaderJobTitle.DataSource = dt;
                rptLeaderJobTitle.DataBind();
            }
        }
    }
    protected void rptEmp_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var i = e.Item.ItemIndex + 1;
        var formData = GetFormData<Form055Data>();
        var srv = new FRM055Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptLeaderScore = e.Item.FindControl("rptLeaderScore") as Repeater;
            Repeater rptLeaderRemark = e.Item.FindControl("rptLeaderRemark") as Repeater;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var empno = rowv["empno"];
            var groupid = rowv["group_id"].ToString();
            var suvisor = rowv["suvisor"].ToString();
            var surank = rowv["surank"].ToString();
            var target = srv.GetApproveCountByGroupId(cocode, year, helf, formData.FRM055.LeaderNo, groupid);
            var hasRemark = false;
            System.Data.DataTable dt = srv.GetScoreByEmpNo(cocode, year, helf, empno.ToString(), target, surank);
            if (dt.Rows.Count > 0)
            {
                rptLeaderScore.DataSource = dt;
                rptLeaderScore.DataBind();
            }
            dt = srv.GetRemarkByEmpNo(cocode, year, helf, empno.ToString(), target, groupid, surank, suvisor);
            if (dt.Rows.Count > 0)
            {
                rptLeaderRemark.DataSource = dt;
                rptLeaderRemark.DataBind();
                foreach (System.Data.DataRow dr in dt.Rows)
                {
                    if (dr["remark"].ToString().Trim().Length > 0)
                    {
                        hasRemark = true;
                        break;
                    }
                }
            }

            HtmlImage remarkIcon = e.Item.FindControl("remarkIcon") as HtmlImage;
            if (hasRemark)
            {
                remarkIcon.Src = "../../images/eform/iconExpand_with_commet.png";
            }
            else
            {
                remarkIcon.Src = "../../images/eform/iconExpand_without_commet.png";
            }
            remarkIcon.Attributes["title"] = "icon_" + empno;
            remarkIcon.Attributes["name"] = "remarkIcon";
        }
    }
    public string GetGradeByScore(string score)
    {
        var score_value = score != null && score.Length > 0 ? Convert.ToDecimal(score.Split('-')[1]) : 0;
        var grade = "";
        if (score_value >= 95)
        {
            grade = PageLangs.Get("eform_evaluation_A_double_plus", "優");
        }
        else if (score_value >= 90 && score_value < 95)
        {
            grade = PageLangs.Get("eform_evaluation_A_plus", "甲上");
        }
        else if (score_value >= 85 && score_value < 90)
        {
            grade = PageLangs.Get("eform_evaluation_A", "甲");
        }
        else if (score_value >= 80 && score_value < 85)
        {
            grade = PageLangs.Get("eform_evaluation_A_minus", "甲下");
        }
        else if (score_value >= 76 && score_value < 80)
        {
            grade = PageLangs.Get("eform_evaluation_B_plus", "乙上");
        }
        else if (score_value >= 72 && score_value < 76)
        {
            grade = PageLangs.Get("eform_evaluation_B", "乙");
        }
        else if (score_value >= 68 && score_value < 72)
        {
            grade = PageLangs.Get("eform_evaluation_B_minus", "乙下");
        }
        else if (score_value >= 60 && score_value < 68)
        {
            grade = PageLangs.Get("eform_evaluation_C", "丙");
        }
        else if (score_value < 60)
        {
            grade = PageLangs.Get("eform_evaluation_D", "丁");
        }
        return grade;
    }

    protected void rptLeaderScore_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form055Data>();
        var srv = new FRM055Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlGenericControl hdSurank = e.Item.FindControl("hdSurank") as HtmlGenericControl;
            HtmlGenericControl showScore = e.Item.FindControl("showScore") as HtmlGenericControl;
            HtmlInputControl inputScore = e.Item.FindControl("inputScore") as HtmlInputControl;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var rank = rowv["rank"].ToString();
            var score = rowv["score"].ToString().Contains("-") ? rowv["score"].ToString().Split('-')[1] : rowv["score"].ToString();
            var last_high = rowv["last_high"].ToString().Contains("-") ? rowv["last_high"].ToString().Split('-')[1] : rowv["last_high"].ToString();
            var surank = rowv["surank"].ToString();
            if (rank == surank)
            {
                showScore.Visible = false;
                inputScore.Attributes["title"] = "inputScore";
                inputScore.Attributes["onkeyup"] = "checkDecimal(this)";
                if (score.Length > 0)
                {
                    inputScore.Attributes["value"] = score;
                }
                else
                {
                    inputScore.Attributes["value"] = last_high;
                }
                hdSurank.Attributes["title"] = "hdSurank";
            }
            else
            {
                inputScore.Visible = false;
                if (score.Length > 0)
                {
                    showScore.InnerHtml = score;
                }
            }
        }
    }

    protected void rptLeaderRemark_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlGenericControl divRemark = e.Item.FindControl("div_remark") as HtmlGenericControl;
            HtmlGenericControl showRemark = e.Item.FindControl("showRemark") as HtmlGenericControl;
            HtmlInputControl inputRemark = e.Item.FindControl("inputRemark") as HtmlInputControl;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var remark = rowv["remark"].ToString();
            var rank = rowv["rank"].ToString();
            var surank = rowv["surank"].ToString();
            if (remark.Length > 0 || rank == surank)
            {
                if (rank == surank)
                {
                    showRemark.Visible = false;
                    inputRemark.Attributes["title"] = "inputRemark";
                    inputRemark.Attributes["value"] = remark.IndexOf("-") > -1 ? remark.Split('-')[1] : remark;
                }
                else
                {
                    inputRemark.Visible = false;
                    showRemark.Attributes["title"] = "showRemark";
                    showRemark.InnerHtml = remark.IndexOf("-") > -1 ? remark.Split('-')[1] : remark;
                }
            }
            else
            {
                divRemark.Visible = false;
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
    <script src="../../scripts/eForm/eform055.js?20240123001"></script>
    <script src="../../scripts/numeral.min.js"></script>
    <style type="text/css">
        .hidden {
            display: none;
        }

        .active {
            border-top: 1px solid #b6b6b6 !important;
            border-left: 1px solid #b6b6b6 !important;
            border-right: 1px solid #b6b6b6 !important;
            border-bottom: 1px solid #f6f6f6 !important;
            background-color: #f6f6f6 !important;
        }

        .bg-light-blue {
            background: #CAF3F6 !important;
        }

        .bg-heavy-gray {
            background: #DDDDDD !important;
        }

        .nav-tabs .nav-link {
            border-top: 1px solid #b6b6b6 !important;
            border-left: 1px solid #b6b6b6 !important;
            border-right: 1px solid #b6b6b6 !important;
            background: #DDDDDD;
        }
        /*浮動按鈕*/
        #btnSave {
            position: fixed;
            top: 255px;
            right: 20px;
            cursor: pointer;
            border: 1px solid #9BBA12;
            border-radius: 0 0 5px 5px;
            width: 30px;
            line-height: 20px;
            padding: 22px 0;
            white-space: normal;
            background: #c3d825;
            background: -moz-linear-gradient(top, #c3d825 0%, #afce14 100%);
            background: -webkit-linear-gradient(top, #c3d825 0%,#afce14 100%);
            background: linear-gradient(to bottom, #c3d825 0%,#afce14 100%);
            filter: progid:DXImageTransform.Microsoft.gradient( startColorstr='#c3d825', endColorstr='#afce14',GradientType=0 );
            color: #FFF;
            box-shadow: 0 3px 4px 0 rgba(0,0,0,0.05);
            text-shadow: 0.1em 0.1em 0.05em #ACBF35;
        }

        #btnExpand {
            position: fixed;
            top: 100px;
            right: 20px;
            border: 1px solid #B5B5B5;
            cursor: pointer;
            width: 30px;
            white-space: normal;
            background: #ededed;
            background: -moz-linear-gradient(top, #ededed 0%, #f2f2f2 8%, #dbdbdb 50%, #d1d1d1 99%);
            background: -webkit-linear-gradient(top, #ededed 0%,#f2f2f2 8%,#dbdbdb 50%,#d1d1d1 99%);
            background: linear-gradient(to bottom, #ededed 0%,#f2f2f2 8%,#dbdbdb 50%,#d1d1d1 99%);
            filter: progid:DXImageTransform.Microsoft.gradient( startColorstr='#ededed', endColorstr='#d1d1d1',GradientType=0 );
            border-radius: 5px 5px 0 0;
            color: #333;
            line-height: 19px;
            padding: 15px 0;
        }

        #btnCollapse {
            position: fixed;
            top: 180px;
            right: 20px;
            border: 1px solid #B5B5B5;
            cursor: pointer;
            white-space: normal;
            width: 30px;
            background: #ededed;
            background: -moz-linear-gradient(top, #ededed 0%, #f2f2f2 8%, #dbdbdb 50%, #d1d1d1 99%);
            background: -webkit-linear-gradient(top, #ededed 0%,#f2f2f2 8%,#dbdbdb 50%,#d1d1d1 99%);
            background: linear-gradient(to bottom, #ededed 0%,#f2f2f2 8%,#dbdbdb 50%,#d1d1d1 99%);
            filter: progid:DXImageTransform.Microsoft.gradient( startColorstr='#ededed', endColorstr='#d1d1d1',GradientType=0 );
            line-height: 19px;
            padding: 10px 0;
            color: #333;
        }

        #btnSave:hover {
            background: #A5BC0B;
            color: #FFF
        }

        #btnExpand:hover {
            background: #999 !important;
            color: #FFF
        }

        #btnCollapse:hover {
            background: #999 !important;
            color: #FFF
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div align="left" id="priority"></div>
                    <%--提示訊息--%>
                    <div style="text-align: left; color: blue; margin: 1rem 0;">
                        <span><%=PageLangs.Get("eform055_tips_line_0", "親愛的主管：您好!")%></span>
                        <br>
                        <span><%=PageLangs.Get("eform055_tips_line_1", "一、正值系統繁忙時間，請隨時存檔，以免資料遺失。請您儘速完成本表單，以免影響整體考核進度，感謝您的配合。")%></span>
                        <br>
                        <span><%=PageLangs.Get("eform055_tips_line_2", "二、調整表評分為甲(含)以上需填寫調整說明。")%></span>
                        <br>
                        <span><%=PageLangs.Get("eform055_tips_line_3_p1", "三、如果您想看前幾位簽核人的調整說明，請點選該同仁右方的調整說明按鈕")%></span>
                        <img src="../../images/eform/iconExpand_with_commet.png" style="width: 28px;" alt="">
                        <span><%=PageLangs.Get("eform055_tips_line_3_p2", "即可觀看。")%></span>
                        <br>
                        <span><%=PageLangs.Get("eform055_tips_line_4_p1", "四、")%></span>
                        <img src="../../images/eform/imgExpand.jpg">
                        <span><%=PageLangs.Get("eform055_tips_line_4_p2", "一覽全部的調整說明、")%></span>
                        <img src="../../images/eform/imgCollapse.jpg">
                        <span><%=PageLangs.Get("eform055_tips_line_4_p3", "一覽全部的評分數進行比例分配。")%></span>
                    </div>
                    <%--分配人數--%>
                    <div style="margin: 1rem 0;">
                        <asp:Repeater ID="rptDistri" runat="server">
                            <ItemTemplate>
                                <div name="distri_table" id="distri_table_<%#Eval("groupid") %>">
                                    <div class="col-12 ContentA AlignL">
                                        <span>■<%#Eval("groupname") %><%=PageLangs.Get("eform055_distribute_title", "考核評等分配表")%>：</span>
                                    </div>
                                    <div class="row TBNOborder">
                                        <div class="col-2 Title bg-heavy-gray TBborder"><%=PageLangs.Get("eform055_distribute_count", "分配人數")%></div>
                                        <div class="col-10">
                                            <div class="row">
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_evaluation_grade", "考核評等")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_member_count", "單位人數")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_rank_a_double_plus", "優等")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_rank_a", "甲等")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_rank_b", "乙等")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_rank_c", "丙等")%></div>
                                                <div class="col Title bg-light-blue TBborder"><%=PageLangs.Get("eform055_rank_d", "丁等")%></div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row TBNOborder">
                                        <div class="col-2 Title bg-heavy-gray TBborder"><%#Eval("groupname") %></div>
                                        <div class="col-10">
                                            <div class="row">
                                                <div class="col ContentA AlignC TBborder"><%=PageLangs.Get("eform055_distribute_ratio", "分配比例")%></div>
                                                <div class="col ContentA AlignC TBborder">100%</div>
                                                <div class="col ContentA AlignC TBborder" id="distri_ratio_s_<%#Eval("groupid") %>"><%#Eval("ratio_s") %>%</div>
                                                <div class="col ContentA AlignC TBborder" id="distri_ratio_a_<%#Eval("groupid") %>"><%#Eval("ratio_a") %>%</div>
                                                <div class="col ContentA AlignC TBborder" id="distri_ratio_b_<%#Eval("groupid") %>"><%#Eval("ratio_b") %>%</div>
                                                <div class="col ContentA AlignC TBborder" id="distri_ratio_c_<%#Eval("groupid") %>"><%#Eval("ratio_c") %>%</div>
                                                <div class="col ContentA AlignC TBborder" id="distri_ratio_d_<%#Eval("groupid") %>"><%#Eval("ratio_d") %>%</div>
                                            </div>
                                            <div class="row">
                                                <div class="col ContentA AlignC bg-light-gray TBborder"><%=PageLangs.Get("eform055_distribute_count", "分配人數")%></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_total_<%#Eval("groupid") %>"><%#Eval("count_total") %></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_s_<%#Eval("groupid") %>"><%#Eval("count_s") %></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_a_<%#Eval("groupid") %>"><%#Eval("count_a") %></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_b_<%#Eval("groupid") %>"><%#Eval("count_b") %></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_c_<%#Eval("groupid") %>"><%#Eval("count_c") %></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="distri_count_d_<%#Eval("groupid") %>"><%#Eval("count_d") %></div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row TBNOborder">
                                        <div class="col-2 Title bg-heavy-gray TBborder"><%#Eval("empname") %> <%#Eval("jobtitle") %></div>
                                        <div class="col-10">
                                            <div class="row">
                                                <div class="col ContentA AlignC TBborder"><%=PageLangs.Get("eform055_actually_count", "實際人數")%></div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_total_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_s_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_a_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_b_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_c_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC TBborder" id="marked_count_d_<%#Eval("groupid") %>">0</div>
                                            </div>
                                            <div class="row">
                                                <div class="col ContentA AlignC bg-light-gray TBborder"><%=PageLangs.Get("eform055_diff_count", "差異人數")%></div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_total_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_s_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_a_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_b_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_c_<%#Eval("groupid") %>">0</div>
                                                <div class="col ContentA AlignC bg-light-gray TBborder" id="diff_count_d_<%#Eval("groupid") %>">0</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <%--調整清單--%>
                    <div>
                        <div class="col-12 ContentA AlignL">
                            <span>■<%=PageLangs.Get("eform055_FormName", "績效考核調整表")%>：</span>
                        </div>
                        <div style="margin-top: 5px;">
                            <ul class="nav nav-tabs">
                                <asp:Repeater ID="rptTab" runat="server">
                                    <ItemTemplate>
                                        <li class="nav-item">
                                            <a class="nav-link" id="tab_<%#Eval("groupid") %>" data-toggle="tab" style="cursor: pointer;" role="tab" aria-selected="true" onclick="switchTab('<%#Eval("groupid") %>');"><%#Eval("groupname") %></a>
                                        </li>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </ul>
                        </div>
                        <asp:Repeater ID="rptGroups" runat="server" OnItemDataBound="rptGroups_ItemDataBound">
                            <ItemTemplate>
                                <div name="deptlist" id="deptlist_<%#Eval("groupid") %>">
                                    <asp:Repeater ID="rptDept" runat="server" OnItemDataBound="rptDept_ItemDataBound">
                                        <ItemTemplate>
                                            <div class="TBborder" id="emplist_<%#Eval("deptno") %>" name="emplist">
                                                <div class="row TBborder bg-light-gray">
                                                    <div class="col-2 Title"><%=PageLangs.Get("eform055_unit", "單位")%></div>
                                                    <div class="col-2 Title TBborder"><%=PageLangs.Get("eform055_name", "姓名")%></div>
                                                    <div class="col-1 Title TBborder"><%=PageLangs.Get("eform055_manager_score", "主管初評")%></div>
                                                    <div class="col-5">
                                                        <div class="row TBNOborder">
                                                            <asp:Repeater ID="rptLeaderJobTitle" runat="server">
                                                                <ItemTemplate>
                                                                    <div class="col Title TBborder"><%#Eval("jobtitle") %></div>
                                                                </ItemTemplate>
                                                            </asp:Repeater>
                                                        </div>
                                                    </div>
                                                    <div class="col-1 Title TBborder"><%=PageLangs.Get("eform055_evaluation_grade", "考核評等")%></div>
                                                    <div class="col-1 Title TBborder"><%=PageLangs.Get("eform055_adjust_comment", "調整說明")%></div>
                                                </div>
                                                <%--單一同仁--%>
                                                <asp:Repeater ID="rptEmp" runat="server" OnItemDataBound="rptEmp_ItemDataBound">
                                                    <ItemTemplate>
                                                        <div name="empscore" id="score_<%#Eval("empno") %>">
                                                            <div class="row TBNOborder">
                                                                <div class="col-2 Title TBborder" name="deptinfo" title="<%#Eval("deptno") %>"><%#Eval("deptabbv") %></div>
                                                                <%--<div class="col-2 ContentA AlignC TBborder" name="empinfo" title="<%#Eval("empno") %>"><a target="_blank" href="../../../../../eForm/HR/eForm/eform048_approve.aspx?FormStatus=FILED&FormInstSN=<%#Eval("v_serino") %>&doc_type=&cocode=<%#Eval("cocode") %>&empnoFor055=true"><%#Eval("empnamec") %></a></div>--%>
                                                                <div class="col-2 ContentA AlignC TBborder" name="empinfo" title="<%#Eval("empno") %>"><a target="_blank" href="../../../../../BPM/yzsoft/forms/Read.aspx?tid=<%#Eval("BPMTaskId") %>"><%#Eval("empnamec") %></a></div>
                                                                <div class="col-1 ContentA AlignC TBborder"><%#Eval("last_sign") != null && Eval("last_sign").ToString().IndexOf("-") > -1 ? Eval("last_sign").ToString().Split('-')[1] : "-" %></div>
                                                                <div class="col-5">
                                                                    <div class="row">
                                                                        <asp:Repeater ID="rptLeaderScore" runat="server" OnItemDataBound="rptLeaderScore_ItemDataBound">
                                                                            <ItemTemplate>
                                                                                <div class="col ContentA AlignC TBborder">
                                                                                    <span id="hdSurank" class="hidden" runat="server"><%#Eval("surank") %></span>
                                                                                    <span id="showScore" runat="server"></span>
                                                                                    <input class="form-control AlignC" id="inputScore" runat="server" onchange="fillD1Table();countingRemarkedInDeptInfo();" />
                                                                                </div>
                                                                            </ItemTemplate>
                                                                        </asp:Repeater>
                                                                    </div>
                                                                </div>
                                                                <div class="col-1 ContentA AlignC TBborder" id="grade_<%#Eval("empno") %>"><%#GetGradeByScore(Eval("last_high").ToString()) %></div>
                                                                <div class="col-1 ContentA AlignC TBborder">
                                                                    <img runat="server" src="../../images/eform/iconExpand.png" style="width: 28px;" id="remarkIcon" title="remarkIcon" />
                                                                </div>
                                                            </div>
                                                            <%--主管調整說明(預設隱藏)--%>
                                                            <div class="hidden" id="leader_remark_<%#Eval("empno") %>">
                                                                <asp:Repeater ID="rptLeaderRemark" runat="server" OnItemDataBound="rptLeaderRemark_ItemDataBound">
                                                                    <ItemTemplate>
                                                                        <div class="row TBNOborder" runat="server" id="div_remark">
                                                                            <div class="col-2 ContentA AlignC bg-light-gray TBborder"><%#Eval("jobtitle").ToString() %></div>
                                                                            <div class="col-10 ContentA AlignL TBborder">
                                                                                <span runat="server" id="showRemark"></span>
                                                                                <input runat="server" id="inputRemark" class="form-control w-100" />
                                                                            </div>
                                                                        </div>
                                                                    </ItemTemplate>
                                                                </asp:Repeater>

                                                            </div>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                                <%--部門總計--%>
                                                <div name="deptTotal" class="row TBNOborder" style="margin-top: 0px; margin-bottom: 1rem; border: solid 3px;">
                                                    <div class="col-5 TBborder Title bg-light-blue"><%#Eval("deptabbv") %> <%=PageLangs.Get("eform055_dept_grade_count", "部門評等人數")%></div>
                                                    <div class="col-5">
                                                        <div class="row">
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_rank_a_double_plus", "優等")%></div>
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_rank_a", "甲等")%></div>
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_rank_b", "乙等")%></div>
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_rank_c", "丙等")%></div>
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_rank_d", "丁等")%></div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_s_<%#Eval("deptno") %>">0</div>
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_a_<%#Eval("deptno") %>">0</div>
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_b_<%#Eval("deptno") %>">0</div>
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_c_<%#Eval("deptno") %>">0</div>
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_d_<%#Eval("deptno") %>">0</div>
                                                        </div>
                                                    </div>
                                                    <div class="col-2">
                                                        <div class="row">
                                                            <div class="col TBborder Title bg-light-blue"><%=PageLangs.Get("eform055_total_count", "總人數")%></div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col TBborder ContentA AlignC bg-light-gray" id="deptcount_total_<%#Eval("deptno") %>"><%#Eval("deptcount") %></div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <div>
                            <table width="100%">
                                <tr>
                                    <td>
                                        <button id="btnSave" type="button" onclick="$('#Custom_PostSaveDraft_XButton').click();"><%=PageLangs.Get("eform055_save", "儲存")%></button>
                                        <button id="btnExpand" type="button"><%=PageLangs.Get("eform055_expand", "全展開")%></button>
                                        <button id="btnCollapse" type="button"><%=PageLangs.Get("eform055_collapse", "全收合")%></button>
                                    </td>
                                </tr>
                            </table>
                        </div>
                        <div style="display: none;">
                            <input id="listCount" runat="server" />
                            <aspxform:XTextBox ID="txtYear" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtHelf" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtCocode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtDeptNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtDeptName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtLeaderNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtLeaderName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <table id="tableD1" runat="server" class="w-100">
                                <tbody>
                                    <tr>
                                        <th style="background: #f6f6f6;">#</th>
                                        <th style="background: #f6f6f6;">部門</th>
                                        <th style="background: #f6f6f6;">部門名稱</th>
                                        <th style="background: #f6f6f6;">員工</th>
                                        <th style="background: #f6f6f6;">員工姓名</th>
                                        <th style="background: #f6f6f6;">評分</th>
                                        <th style="background: #f6f6f6;">評等</th>
                                        <th style="background: #f6f6f6;">調整說明</th>
                                        <th style="background: #f6f6f6;">主管層級</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtDeptNo_D" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtDeptName_D" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtEmpNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtEmpName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtScore" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtGrade" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtLeaderRank" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hfDataPid" runat="server">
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
                var grid = agent.findGridFromTableName('', 'FRM055_D1');
                var $count = $('#listCount').val();
                var domCount = grid.getBlockCountDom();

                if ($count != domCount) {
                    for (var i = 0; i < parseInt($count) - 1; i++) {
                        grid.appendBlock(0);
                    }
                }
                fillD1Table();
                //計算部門評等人數
                var depts = $('div[name="emplist"]');
                for (var i = 0; i < depts.length; i++) {
                    countingRemarkedInDeptInfo(depts[i].id.replace('emplist_', ''));
                }
                //計算分配表上差異人數
                var groups = $('div[name="deptlist"]');
                for (var i = 0; i < groups.length; i++) {
                    diffDistribu(groups[i].id.replace('deptlist_', ''));
                }
            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform055_FormName","績效考核調整表") %>'
            };
            resultMsg = {
                DMB005Success:'<%= PageLangs.Get("eform055_update_dmb005_success","儲存成功!") %>',
                DMB005Failed:'<%= PageLangs.Get("eform055_update_dmb005_failed","儲存失敗!") %>',
                RemarkRequired:'<%= PageLangs.Get("eform055_validate_remark_required","分數為甲等以上需填寫調整說明! ") %>',
                ScoreEmpty:'<%= PageLangs.Get("eform055_validate_score_empty","分數未填寫!") %>',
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
