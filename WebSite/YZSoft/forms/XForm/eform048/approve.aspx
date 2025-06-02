<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM048";
        var d1Table = "FRM048_D1";
        var d2Table = "FRM048_D2";
        var srv = new FRM048Service(_dbSrv);

        var formData = GetFormData<Form048Data>();
        uceFormHeader.FormName = PageLangs.Get("eform048_FormName", "考核自評表");
        PageInit(srv, formData);
        lblWt_faceTitleA.InnerText = PageLangs.Get("eform038_target_achieve", "目標達成") + " 70%";
        lblWt_faceTitleB.InnerText = PageLangs.Get("eform038_behavior_perf", "行為表現") + " 30%";
        lblWt_faceTitleC.InnerText = PageLangs.Get("eform048_Rewards_Punishments", "獎懲表現");
        lblWt_faceTitleD.InnerText = PageLangs.Get("eform048_Attendance", "出勤表現");
        lblWt_faceTitleE.InnerText = PageLangs.Get("eform048_Performance_appraisal", "考績總分");
        lblWt_faceA.Text = PageLangs.Get("eform038_target_achieve", "目標達成") + " 70%";
        lblWt_faceB.Text = PageLangs.Get("eform038_behavior_perf", "行為表現") + " 30%";
        lblWt_faceC.Text = PageLangs.Get("eform048_Rewards_Punishments", "獎懲表現");
        lblWt_faceD.Text = PageLangs.Get("eform048_Attendance", "出勤表現");
        lblWt_faceE.Text = PageLangs.Get("eform048_Performance_appraisal", "考績總分");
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
        lblFaceDTitle1_3.Text = PageLangs.Get("eform048_ActivityRecord", "活動記錄");
        lblFaceDTitle1_4.Text = PageLangs.Get("eform048_conference", "會議/活動");
        lblFaceDTitle2_4.Text = PageLangs.Get("eform048_official_business", "公務");
        lblFaceDTitle3_4.Text = PageLangs.Get("eform048_Special", "特休");
        lblFaceDTitle4_4.Text = PageLangs.Get("eform048_administrative_leave", "行政假");
        lblFaceDTitle5_4.Text = PageLangs.Get("eform048_personal_sick_leave", "事病假");
        lblFaceDTitle6_4.Text = PageLangs.Get("eform048_other", "其他");
        lblFaceDTitle7_4.Text = PageLangs.Get("eform048_AD_Score", "加扣考績總分");
        lblFaceDTitle8_4.Text = PageLangs.Get("eform048_Context", "說明");
        lblFaceDTitle1_5.Text = PageLangs.Get("eform048_No_events", "無重大會議或活動紀錄！");
        lblFaceETitle1.Text = PageLangs.Get("eform048_AssessmentLevel", "考核層級");
        lblFaceETitle2.Text = PageLangs.Get("eform048_name", "姓名");
        lblFaceETitle3.Text = PageLangs.Get("eform048_Performance_appraisal", "考績總分");
        lblFaceETitle4.Text = PageLangs.Get("eform048_Rating", "考績評等");
        lblFaceETitle5.Text = PageLangs.Get("eform048_Supervisor_comments", "主管評語");
        txtFaceETitle1_1.Text = PageLangs.Get("eform048_Appraiser", "考核人員");
        txtFaceETitle1_2.Text = PageLangs.Get("eform048_Immediate_supervisor", "直屬主管初評");
        txtFaceETitle1_3.Text = PageLangs.Get("eform048_indirect_supervisor", "間接主管初評");
        lblWt_faceCHelp.Text = PageLangs.Get("eform048_Rewards_Punishments_directions", "獎懲補充說明");
        lblWt_faceDHelp.Text = PageLangs.Get("eform048_Attendance_directions", "出勤補充說明");
        lblWt_faceEHelp.Text = PageLangs.Get("eform048_Performance_appraisal_directions", "考績補充說明");
        
        hidObj_no.XDataBind = hidObj_no.GetBPMBindingString(masterTable);
        hidObj_year.XDataBind = hidObj_year.GetBPMBindingString(masterTable);
        hidObj_ver.XDataBind = hidObj_ver.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtDoc_seq.XDataBind = txtDoc_seq.GetBPMBindingString(d1Table);
        txtFace.XDataBind = txtFace.GetBPMBindingString(d1Table);
        txtself_score.XDataBind = txtself_score.GetBPMBindingString(d1Table);
        txtmanager_score.XDataBind = txtmanager_score.GetBPMBindingString(d1Table);
        txtself_memo.XDataBind = txtself_memo.GetBPMBindingString(d1Table);
        txtmanager_memo.XDataBind = txtmanager_memo.GetBPMBindingString(d1Table);


        tableD2.SetGridAttr(d2Table);
        hidDoc_seq.XDataBind = hidDoc_seq.GetBPMBindingString(d2Table);
        hidSupervisor.XDataBind = hidSupervisor.GetBPMBindingString(d2Table);
        lblSuper_name.XDataBind = lblSuper_name.GetBPMBindingString(d2Table);
        hidObj_score.XDataBind = hidObj_score.GetBPMBindingString(d2Table);
        hidObj_class.XDataBind = hidObj_class.GetBPMBindingString(d2Table);
        txtObj_Comment.XDataBind = txtObj_Comment.GetBPMBindingString(d2Table);
        txtObj_score.XDataBind = txtObj_score.GetBPMBindingString(d2Table);
        uctObj_Comment.XDataBind = uctObj_Comment.GetBPMBindingString(d2Table);
        hidObj_score.Express = string.Format("javascript('txtObjscore',{0})", txtObj_score.XDataBind);

    }
    protected void PageInit(FRM048Service srv, Form048Data formData)
    {
        System.Data.DataTable dtMBOFaceA = srv.GetSentMBOItems(formData.FRM048.TaskID.ToString(), "A");
        rptMBOItemA.DataSource = dtMBOFaceA;
        rptMBOItemA.DataBind();

        System.Data.DataTable dtMBOFaceB = srv.GetSentMBOItems(formData.FRM048.TaskID.ToString(), "B");
        rptMBOItemB.DataSource = dtMBOFaceB;
        rptMBOItemB.DataBind();

        System.Data.DataTable dtMBOFaceC = srv.GetSentOtherItems(formData.FRM048.CoCode.ToString(), "C", formData.FRM048.Obj_no);
        lblFaceCTitle2_1.Text = dtMBOFaceC.Rows[0]["great_merit"].ToString();
        lblFaceCTitle3_1.Text = dtMBOFaceC.Rows[0]["merit"].ToString();
        lblFaceCTitle4_1.Text = dtMBOFaceC.Rows[0]["commendation"].ToString();
        lblFaceCTitle5_1.Text = dtMBOFaceC.Rows[0]["great_demerit"].ToString();
        lblFaceCTitle6_1.Text = dtMBOFaceC.Rows[0]["demerit"].ToString();
        lblFaceCTitle7_1.Text = dtMBOFaceC.Rows[0]["warning"].ToString();
        lblFaceCTitle8_1.Text = dtMBOFaceC.Rows[0]["total_reward"].ToString();
        lblFaceCTitle2_2.Text = dtMBOFaceC.Rows[0]["great_merit_s"].ToString();
        lblFaceCTitle3_2.Text = dtMBOFaceC.Rows[0]["merit_s"].ToString();
        lblFaceCTitle4_2.Text = dtMBOFaceC.Rows[0]["commendation_s"].ToString();
        lblFaceCTitle5_2.Text = dtMBOFaceC.Rows[0]["great_demerit_s"].ToString();
        lblFaceCTitle6_2.Text = dtMBOFaceC.Rows[0]["demerit_s"].ToString();
        lblFaceCTitle7_2.Text = dtMBOFaceC.Rows[0]["warning_s"].ToString();
        System.Data.DataTable dtMBOFaceD = srv.GetSentOtherItems(formData.FRM048.CoCode.ToString(), "D", formData.FRM048.Obj_no);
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
        if (Request["tid"] != null && Request["pid"] != null)
        {
            hidStation.Text = srv.GetaStation(formData, LoginUser.UserID);
        }
        else
        {
            hidStation.Text = "0";
        }

        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
            uceFormApply.HasSave = false;
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform048.js?20250602002"></script>
    <script src="../../scripts/numeral.min.js"></script>
    <style type="text/css">
        .b-btn1 {
            border: 1px solid #ccc;
            padding: 5px 9px;
            margin-right: 5px;
            border-radius: 3px;
        }

        .collapse.in {
            display: revert;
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
                    <div class="mt-4"></div>
                    <h2 class="row IconTitle">
                        <div class="col-10 LeftTitle">
                            <a href="javascript:FaceShow('A');">
                                <b class="TitleRcolorLBlue">A
                                     <label id="lblWt_faceTitleA" runat="server"></label>
                                </b>

                            </a>
                            <a href="javascript:FaceShow('B');">
                                <b class="TitleRcolorOrange">B
                                     <label id="lblWt_faceTitleB" runat="server"></label>
                                </b>

                            </a>
                            <a href="javascript:FaceShow('C');">
                                <b class="TitleRcolorLGreen">C
                                   <label id="lblWt_faceTitleC" runat="server"></label>
                                </b>

                            </a>
                            <a href="javascript:FaceShow('D');">
                                <b class="TitleRcolorLPurple">D
                                     <label id="lblWt_faceTitleD" runat="server"></label>
                                </b>

                            </a>
                            <a href="javascript:FaceShow('E');">
                                <b class="TitleRcolorDBlue">E
                                    <label id="lblWt_faceTitleE" runat="server"></label>
                                </b>

                            </a>
                        </div>
                        <div class="col RightTitle">
                            <a href="javascript:FaceShow('');" class="TitleRcolorWhite FS15"><%=PageLangs.Get("eform048_display_all", "顯示全部")%></a>

                        </div>
                    </h2>
                    <!-----------目標達成------------->
                    <div id="ShowA">
                        <h2 class="NoneTitle" id="titleFaceA">
                            <b class="TitleRcolorLBlue">A</b>
                            <aspxform:XLabel ID="lblWt_faceA" runat="server"></aspxform:XLabel>
                        </h2>
                        <div class="table-responsive-sm MB15">

                            <div class="TBContent">
                                <table id="MBOItemA" class="table table-bordered">
                                    <thead>
                                        <tr class="bg-min-Lblue">
                                            <td class="tg-0pky" style="width: 5%;"><%=PageLangs.Get("eform038_item", "項目")%></td>
                                            <td class="tg-0pky" style="width: 30%;"><%=PageLangs.Get("eform038_titleObjDes_A", "成果責任")%></td>
                                            <td class="tg-0pky"><%=PageLangs.Get("eform038_titleKPIDes_A", "KPI目標")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_Computer_scoring", "電腦評分")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_Self_assessment", "自評")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_manager_score", "主管初評")%></td>
                                            <td class="tg-0pky" style="width: 7%;"><%=PageLangs.Get("eform038_sweight", "權重")%></td>
                                            <td class="tg-0pky" style="width: 5%;"><%=PageLangs.Get("eform038_status", "狀態")%></td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptMBOItemA" runat="server">
                                            <ItemTemplate>
                                                <tr class="bg-white">
                                                    <td id='<%# "id_collapseA" + Container.ItemIndex %>' class="tg-0pky bg-Lblue Tb-middle" rowspan="2" style="width: 5%;"><%#Eval("Doc_seq") %></td>
                                                    <td class="tg-0pky Tb-middle"><%#Eval("Obj_des") %></td>
                                                    <td class="tg-0pky Tb-middle"><%#Eval("KPI_des") %></td>
                                                    <td class="tg-0pky bg-light-gray Tb-middle"><%# Eval("auto_score") != DBNull.Value ? Convert.ToDouble(Eval("auto_score")).ToString() : "-" %></td>
                                                    <td class="tg-0pky bg-yellow align-middle"><%#Convert.ToDouble(Eval("self_score")).ToString() %>
                                                    </td>
                                                    <td class="tg-0pky bg-red align-middle">
                                                        <label name="lblscore" runat="server"><%#string.IsNullOrEmpty(Eval("manager_score").ToString())? "":Convert.ToDouble(Eval("manager_score")).ToString() %></label>

                                                        <aspxform:XTextBox ID="txtmanager_score" Name="score" runat="server" CssClass="form-control BPMelementA w-100 ContentB" Text='<%#Eval("manager_score") %>' onchange="CalManager_Score()"></aspxform:XTextBox>

                                                    </td>
                                                    <td class="tg-0pky Tb-middle">
                                                        <aspxform:XLabel name="weight" runat="server" CssClass="font-LBlue FS20" Text='<%#Eval("s_weight") %>'></aspxform:XLabel>
                                                        %
                                                    </td>
                                                    <td class="tg-0pky Tb-middle">
                                                        <a href="javascript:FaceAShow('<%# "collapseA" + Container.ItemIndex %>','<%# Container.ItemIndex%>');" name="linkA" class="btn btn-default btn-xs btn-more b-btn1"><i class="fa fa-chevron-up"></i></a>


                                                    </td>
                                                </tr>
                                                <tr id='<%# "collapseA" + Container.ItemIndex %>'>
                                                    <td class="tg-0pky" colspan="7">
                                                        <table class="table table-bordered">
                                                            <tbody>
                                                                <tr class="bg-Lblue">
                                                                    <td class="tg-0pky" colspan="2" style="width: 49%;"><%=PageLangs.Get("eform048_actionplan", "行動計劃")%></td>
                                                                    <td class="tg-0pky" colspan="2"><%=PageLangs.Get("eform038_titleKPI", "評量標準")%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky TableText Tb-top" colspan="2" rowspan="3">
                                                                        <%#Eval("plan_memo").ToString().Replace("\r\n", "<br />") %>

                                                                    </td>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle" style="width: 12%;"><%=PageLangs.Get("eform038_titleStanda_A", "挑戰")%>(100)</td>
                                                                    <td class="tg-0pky TableText" style="width: 29%;"><%#Eval("standa_a") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_B", "達成")%>(80)</td>
                                                                    <td class="tg-0pky TableText"><%#Eval("standa_b") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_C", "切腹")%>(60)</td>
                                                                    <td class="tg-0pky TableText"><%#Eval("standa_c") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-yellow Tb-middle" style="width: 15%;"><%=PageLangs.Get("eform048_Self_assessment_instructions", "自評說明")%>
                                                                    </td>
                                                                    <td class="tg-0pky TableText" colspan="3">
                                                                        <label id="lblmemo" runat="server" style="word-break: break-all; word-wrap: break-word"><%#Eval("self_memo") %></label>

                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-red Tb-middle" style="width: 15%;"><%=PageLangs.Get("eform048_Supervisor_comments", "主管評語")%>

                                                                    </td>
                                                                    <td class="tg-0pky TableText" colspan="3">
                                                                        <label name="lblmemo" runat="server" style="word-break: break-all; word-wrap: break-word"><%#Eval("manager_memo") %></label>
                                                                        <aspxform:XTextBox ID="txtDescName" Name="memo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Text='<%#Eval("manager_memo") %>' onchange="CalManager_Score()" MaxLength="400" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>

                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky Tb-middle" colspan="4">
                                                                        <div class="row" style="margin: 0px -8px;">
                                                                            <div class="col-3 linebottomGray TL"><%=PageLangs.Get("eform038_target", "目標")%> <span class="font-LBlue TL FS20"><%# Eval("goal").ToString()!="" ? Eval("goal"):" - " %></span></div>
                                                                            <div class="col-6 linebottomLBlue TL"><%=PageLangs.Get("eform048_Achievements", "實績")%> <span class="font-LBlue TL FS20"><%#Eval("actuality").ToString()!="" ? Eval("actuality"):" - " %></span></div>
                                                                            <div class="col-3 linebottomBlue TL"><%=PageLangs.Get("eform048_Achievement_rate", "達成率")%> <span class="font-LBlue TL FS20"><%#Eval("achieve_rate").ToString()!="" ? Eval("achieve_rate").ToString():" - " %></span></div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>

                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>

                        </div>
                    </div>
                    <div id="ShowB" style="display: none">

                        <!-----------行為表現------------->
                        <h2 class="NoneTitle" id="titleFaceB">
                            <b class="TitleRcolorOrange">B</b>
                            <aspxform:XLabel ID="lblWt_faceB" runat="server"></aspxform:XLabel>
                        </h2>
                        <div class="table-responsive-sm MB15">
                            <div class="TBContent">
                                <table id="MBOItemB" class="table table-bordered">
                                    <thead>
                                        <tr class="bg-min-Orange">
                                            <td class="tg-0pky" style="width: 5%;"><%=PageLangs.Get("eform038_item", "項目")%></td>
                                            <td class="tg-0pky" style="width: 30%;"><%=PageLangs.Get("eform038_titleObjDes_B", "改善目標")%></td>
                                            <td class="tg-0pky"><%=PageLangs.Get("eform038_titleKPIDes_B", "行為表現目標")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_Computer_scoring", "電腦評分")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_Self_assessment", "自評")%></td>
                                            <td class="tg-0pky" style="width: 8%;"><%=PageLangs.Get("eform048_manager_score", "主管初評")%></td>
                                            <td class="tg-0pky" style="width: 7%;"><%=PageLangs.Get("eform038_sweight", "權重")%></td>
                                            <td class="tg-0pky" style="width: 5%;"><%=PageLangs.Get("eform038_status", "狀態")%></td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptMBOItemB" runat="server">
                                            <ItemTemplate>
                                                <tr class="bg-white">
                                                    <td id='<%# "id_collapseB" + Container.ItemIndex %>' class="tg-0pky bg-Orange Tb-middle" rowspan="2"><%#Eval("Doc_seq") %></td>
                                                    <td class="tg-0pky Tb-middle"><%#Eval("Obj_des") %></textarea></td>
                                                    <td class="tg-0pky Tb-middle"><%#Eval("KPI_des") %></td>
                                                    <td class="tg-0pky bg-light-gray Tb-middle"><%# Eval("auto_score") != DBNull.Value ? Convert.ToDouble(Eval("auto_score")).ToString() : "-" %></td>
                                                    <td class="tg-0pky bg-yellow align-middle">
                                                        <%#Convert.ToDouble(Eval("self_score")).ToString() %>                                              
                                                    </td>
                                                    <td class="tg-0pky bg-red align-middle">
                                                        <label name="lblscore" runat="server"><%#string.IsNullOrEmpty(Eval("manager_score").ToString())? "":Convert.ToDouble(Eval("manager_score")).ToString() %></label>

                                                        <aspxform:XTextBox ID="txtmanager_score" Name="score" runat="server" CssClass="form-control BPMelementA w-100 ContentB" Text='<%#Eval("manager_score") %>' onchange="CalManager_Score()"></aspxform:XTextBox>

                                                    </td>
                                                    <td class="tg-0pky Tb-middle">
                                                        <aspxform:XLabel name="weight" runat="server" CssClass="font-LBlue FS20" Text='<%#Eval("s_weight") %>'></aspxform:XLabel>%
                                                    </td>
                                                    <td class="tg-0pky Tb-middle">

                                                        <a href="javascript:FaceBShow('<%# "collapseB" + Container.ItemIndex %>','<%# Container.ItemIndex%>');" name="linkB" class="btn btn-default btn-xs btn-more b-btn1"><i class="fa fa-chevron-up"></i></a>
                                                    </td>
                                                </tr>
                                                <tr id='<%# "collapseB" + Container.ItemIndex %>'>
                                                    <td class="tg-0pky" colspan="7">
                                                        <table class="table table-bordered">
                                                            <tbody>
                                                                <tr class="bg-Orange">
                                                                    <td class="tg-0pky" colspan="2" style="width: 49%;"><%=PageLangs.Get("eform048_actionplan", "行動計劃")%></td>
                                                                    <td class="tg-0pky" colspan="2"><%=PageLangs.Get("eform038_titleKPI", "評量標準")%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky TableText Tb-top" colspan="2" rowspan="3">
                                                                        <%#Eval("plan_memo").ToString().Replace("\r\n", "<br />") %>

                                                                    </td>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle" style="width: 12%;"><%=PageLangs.Get("eform038_titleStanda_A", "挑戰")%>(100)</td>
                                                                    <td class="tg-0pky TableText" style="width: 29%;"><%#Eval("standa_a") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_B", "達成")%>(80)</td>
                                                                    <td class="tg-0pky TableText"><%#Eval("standa_b") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-min-gray Tb-middle"><%=PageLangs.Get("eform038_titleStanda_C", "切腹")%>(60)</td>
                                                                    <td class="tg-0pky TableText"><%#Eval("standa_c") %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-yellow Tb-middle" style="width: 15%;">
                                                                        <%=PageLangs.Get("eform048_Self_assessment_instructions", "自評說明")%>
                                                                    </td>
                                                                    <td class="tg-0pky TableText" colspan="3">
                                                                        <label id="lblmemo" runat="server" style="word-break: break-all; word-wrap: break-word"><%#Eval("self_memo") %></label>

                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky bg-red Tb-middle" style="width: 15%;">
                                                                        <%=PageLangs.Get("eform048_Supervisor_comments", "主管評語")%>
                                                                    </td>
                                                                    <td class="tg-0pky TableText" colspan="3">
                                                                        <label name="lblmemo" runat="server" style="word-break: break-all; word-wrap: break-word"><%#Eval("manager_memo") %></label>
                                                                        <aspxform:XTextBox ID="txtDescName" Name="memo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Text='<%#Eval("manager_memo") %>' onchange="CalManager_Score()" MaxLength="400" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tg-0pky Tb-middle" colspan="4">
                                                                        <div class="row" style="margin: 0px -8px;">
                                                                            <div class="col-3 linebottomGray TL"><%=PageLangs.Get("eform038_target", "目標")%> <span class="font-orange TL FS20"><%# Eval("goal").ToString()!="" ? Eval("goal"):" - " %></span></div>
                                                                            <div class="col-6 linebottomLOrange TL"><%=PageLangs.Get("eform048_Achievements", "實績")%> <span class="font-orange TL FS20"><%#Eval("actuality").ToString()!="" ? Eval("actuality"):" - " %></span></div>
                                                                            <div class="col-3 linebottomOrange TL"><%=PageLangs.Get("eform048_Achievement_rate", "達成率")%> <span class="font-orange TL FS20"><%#Eval("achieve_rate").ToString()!="" ? Eval("achieve_rate").ToString():" - " %></span></div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>

                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>

                        </div>

                    </div>
                    <div id="ShowC" style="display: none">
                        <!-----獎懲表現------>

                        <h2 class="row NoneTitle" id="titleFaceC">
                            <div class="col LeftTitle">
                                <b class="TitleRcolorLGreen">C</b><aspxform:XLabel ID="lblWt_faceC" runat="server" CssClass="faceWeight"></aspxform:XLabel>
                            </div>
                            <div class="col RightTitle">
                                <a href="#" class="tab_aims FS15" data-bs-toggle="modal" data-bs-target="#GreenBox"><b class="TitleRcolorLGreen ">?</b>
                                    <aspxform:XLabel ID="lblWt_faceCHelp" runat="server" CssClass="faceWeight"></aspxform:XLabel></a>
                            </div>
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
                                <table class="table table-bordered">
                                    <thead>
                                        <tr class="bg-min-Green">
                                            <th class="tg-0pky" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceCTitle1" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle2" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle3" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle4" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle5" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle6" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle7" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle8" runat="server"></aspxform:XLabel></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-Green" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceCTitle1_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle2_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle3_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle4_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle5_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle6_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle7_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky Tb-middle font-green FS20" rowspan="2" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceCTitle8_1" runat="server"></aspxform:XLabel></td>
                                        </tr>
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-Green">
                                                <aspxform:XLabel ID="lblFaceCTitle1_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle2_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle3_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle4_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle5_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle6_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceCTitle7_2" runat="server"></aspxform:XLabel></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div id="ShowD" style="display: none">
                        <!-----出勤表現------>
                        <h2 class="row NoneTitle" id="titleFaceD">
                            <div class="col LeftTitle">
                                <b class="TitleRcolorLPurple">D</b>
                                <aspxform:XLabel ID="lblWt_faceD" runat="server" CssClass="faceWeight"></aspxform:XLabel>
                            </div>
                            <div class="col RightTitle">
                                <a href="#" class="tab_aims FS15" data-bs-toggle="modal" data-bs-target="#PurpleBox"><b class="TitleRcolorLPurple">?</b><aspxform:XLabel ID="lblWt_faceDHelp" runat="server" CssClass="faceWeight"></aspxform:XLabel></a>
                            </div>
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
                                <table class="table table-bordered">
                                    <thead>
                                        <tr class="bg-min-Purple">
                                            <th class="tg-0pky" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceDTitle1" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle2" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle3" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle4" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle5" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle6" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle7" runat="server"></aspxform:XLabel></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <!--項目1-->
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-Purple" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceDTitle1_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle2_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle3_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle4_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle5_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle6_1" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky Tb-middle font-purple FS20" rowspan="3" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceDTitle7_1" runat="server"></aspxform:XLabel></td>
                                        </tr>
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-Purple">
                                                <aspxform:XLabel ID="lblFaceDTitle1_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle2_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle3_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle4_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle5_2" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceDTitle6_2" runat="server"></aspxform:XLabel></td>
                                        </tr>
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-Purple">
                                                <aspxform:XLabel ID="lblFaceDTitle1_3" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky" colspan="5">
                                                <div class="col-12 MB5">
                                                    <div class="table-responsive">
                                                        <table class="table table-bordered">
                                                            <thead class="table-secondary">
                                                                <tr>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle1_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle2_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle3_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle4_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle5_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle6_4" runat="server"></aspxform:XLabel></th>
                                                                    <th class="tg-0pky" style="width: 20%;">
                                                                        <aspxform:XLabel ID="lblFaceDTitle7_4" runat="server"></aspxform:XLabel></th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr class="bg-white">
                                                                    <td class="tg-0pky table-light" colspan="7">
                                                                        <aspxform:XLabel ID="lblFaceDTitle1_5" runat="server"></aspxform:XLabel></td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                                <div class="col-12 MB5">
                                                    <div class="table-responsive">
                                                        <table class="table table-bordered">
                                                            <thead class="table-secondary">
                                                                <tr>
                                                                    <th class="tg-0pky">
                                                                        <aspxform:XLabel ID="lblFaceDTitle8_4" runat="server"></aspxform:XLabel></th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr class="bg-white">
                                                                    <td class="tg-0pky table-light">- </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                    </div>
                    <div id="ShowE" style="display: none">
                        <!-----考績總分------>

                        <h2 class="row NoneTitle" id="titleFaceE">
                            <div class="col LeftTitle">
                                <b class="TitleRcolorDBlue">E</b>
                                <aspxform:XLabel ID="lblWt_faceE" runat="server" CssClass="faceWeight"></aspxform:XLabel>
                            </div>
                            <div class="col RightTitle">
                                <a href="#" class="tab_aims FS15" data-bs-toggle="modal" data-bs-target="#DBlueBox"><b class="TitleRcolorDBlue">?</b>
                                    <aspxform:XLabel ID="lblWt_faceEHelp" runat="server" CssClass="faceWeight"></aspxform:XLabel></a>
                            </div>
                        </h2>
                        <!-- 考績總分 彈跳內容 -->
                        <div class="modal fade" id="DBlueBox" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-dialog-centered">
                                <div class="modal-content lineModalB">
                                    <div class="modal-header">
                                        <h6 class="modal-title font-DBlue" id="exampleModalLabel"><%=PageLangs.Get("eform048_Performance_appraisal_directions", "考績補充說明")%></h6>
                                        <a class="btn-close" data-bs-dismiss="modal" aria-label="Close"></a>
                                    </div>
                                    <div class="modal-body TF">
                                        <span>
                                            <%=PageLangs.Get("eform048_Performance_directions1", "績效考核電腦評分及等級劃分：")%>
                                
                                        </span>
                                        <ul style="padding: 0; margin-top: 10px;">
                                            <li class="lineTop row">
                                                <div class="col-2"><%=PageLangs.Get("eform_evaluation_A_double_plus", "優")%> :</div>
                                                <div class="col"><%=PageLangs.Get("eform_evaluation_A_double_plus_Standard", "考核成績有很多方面超過要求標準，成績在95(含)以上者。")%></div>
                                            </li>
                                            <li class="lineTop row">
                                                <div class="col-2"><%=PageLangs.Get("eform_evaluation_A", "甲")%> :</div>
                                                <div class="col"><%=PageLangs.Get("eform_evaluation_A_standard", "考核成績各方面均達到要求標準，成績在80(含)~94.99者，並細分為甲上、甲、甲下。")%></div>
                                            </li>
                                            <li class="lineTop row">
                                                <div class="col-2"><%=PageLangs.Get("eform_evaluation_B", "乙")%> :</div>
                                                <div class="col"><%=PageLangs.Get("eform_evaluation_B_standard", "考核成績大部分達到要求標準，少部份努力改善即可達到，成績在68(含)~79.99者，並細分為乙上、 乙、乙下。")%></div>
                                            </li>
                                            <li class="lineTop row">
                                                <div class="col-2"><%=PageLangs.Get("eform_evaluation_C", "丙")%> :</div>
                                                <div class="col"><%=PageLangs.Get("eform_evaluation_C_standard", "考核成績僅少部份達到要求標準，大部分未達到要求標準，經警告而未改善，成績在60(含)~67.99者。")%></div>
                                            </li>
                                            <li class="lineTop row">
                                                <div class="col-2"><%=PageLangs.Get("eform_evaluation_D", "丁")%> :</div>
                                                <div class="col"><%=PageLangs.Get("eform_evaluation_D_standard", "考核成績完全未達要求標準，經警告而未改善，成績在59.99以下者，並直接解聘。")%></div>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>


                        <div class="table-responsive-sm MB15">
                            <div class="TBContent">
                                <table id="tableD2" runat="server" class="table table-bordered">
                                    <thead>
                                        <tr class="bg-min-DBlue">
                                            <th class="tg-0pky" style="width: 5%;">
                                                <aspxform:XLabel ID="lblFaceETitle1" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceETitle2" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceETitle3" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceETitle4" runat="server"></aspxform:XLabel></th>
                                            <th class="tg-0pky">
                                                <aspxform:XLabel ID="lblFaceETitle5" runat="server"></aspxform:XLabel></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <!--項目1-->
                                        <tr class="bg-white">
                                            <td class="tg-0pky Tb-middle bg-DBlue" style="width: 15%;">
                                                <aspxform:XLabel ID="lblFaceTitle" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky" style="width: 10%;">
                                                <aspxform:XTextBox ID="hidDoc_seq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidSupervisor" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblSuper_name" runat="server"></aspxform:XLabel></td>
                                            <td class="tg-0pky">
                                                <aspxform:XLabel ID="lblObj_score" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidObj_score" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txtObj_score" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" onchange="CalManager_Grade()"></aspxform:XTextBox>
                                            </td>
                                            <td class="tg-0pky" style="width: 10%;">
                                                <aspxform:XLabel ID="lblObj_class" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidObj_class" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                            </td>
                                            <td class="tg-0pky bg-LYellow" style="width: 50%;">
                                                <uc3:ucHtmlText ID="uctObj_Comment" runat="server" />

                                                <aspxform:XTextBox ID="txtObj_Comment" runat="server" CssClass="w-100 bg-white" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            </td>
                                        </tr>

                                    </tbody>
                                </table>
                            </div>
                        </div>




                        <div style="display: none;">
                            <!---->
                            <table id="tableD1" runat="server" class="w-100">
                                <tbody>
                                    <tr>
                                        <th style="background: #f6f6f6;">#</th>
                                        <th style="background: #f6f6f6;">項次</th>
                                        <th style="background: #f6f6f6;">構面</th>
                                        <th style="background: #f6f6f6;">自評分數</th>
                                        <th style="background: #f6f6f6;">主管初評</th>
                                        <th style="background: #f6f6f6;">自評說明</th>
                                        <th style="background: #f6f6f6;">主管評語</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtDoc_seq" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtFace" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtself_score" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtmanager_score" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtself_memo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>
                                        <td>
                                            <aspxform:XTextBox ID="txtmanager_memo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </td>

                                    </tr>
                                </tbody>
                                <tfoot>
                                </tfoot>
                            </table>
                        </div>

                        <aspxform:XTextBox ID="txtFaceETitle1_1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtFaceETitle1_2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtFaceETitle1_3" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidStation" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidObj_no" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidObj_year" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidObj_ver" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <!-- 各表單內容 -->
                        <div class="mt-4">
                            <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                            <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                            <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                            <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                            <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True" IsGoToInBoxAfterSave="false"></uc3:uceFormApply>
                        </div>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return tempDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return approveDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                ApproveShowETitle();
                CalManager_Score();
            });
            validateMsg = {
                NoscoreValue: '<%= PageLangs.Get("eform048_validate_Nomanager_scoreValue","主管初評為必填！") %>',
                NoObj_scoreValue: '<%= PageLangs.Get("eform048_validate_NoObj_scoreValue","考績總分為必填！") %>',
                NoObj_CommentValue: '<%= PageLangs.Get("eform048_validate_NoObj_CommentValue","評等為甲以上需要填寫主管評語！") %>',
                FormHeaderValue: '<%=PageLangs.Get("eform048_FormName", "考核自評表") %>',
                YearValue: '<%=PageLangs.Get("eform048_Year", "年度") %>',
                MidYearValue: '<%=PageLangs.Get("eform048_Mid_Year", "年中") %>',
                EndOfYearValue: '<%=PageLangs.Get("eform048_End_of_year", "年終") %>',
                A_double_plusValue: '<%=PageLangs.Get("eform_evaluation_A_double_plus", "優") %>',
                A_plusValue: '<%=PageLangs.Get("eform_evaluation_A_plus", "甲上") %>',
                AValue: '<%=PageLangs.Get("eform_evaluation_A", "甲") %>',
                A_minusValue: '<%=PageLangs.Get("eform_evaluation_A_minus", "甲下") %>',
                B_plusValue: '<%=PageLangs.Get("eform_evaluation_B_plus", "乙上") %>',
                BValue: '<%=PageLangs.Get("eform_evaluation_B", "乙") %>',
                B_minusValue: '<%=PageLangs.Get("eform_evaluation_B_minus", "乙下") %>',
                CValue: '<%=PageLangs.Get("eform_evaluation_C", "丙") %>',
                DValue: '<%=PageLangs.Get("eform_evaluation_D", "丁") %>',
            };
        </script>
    </form>
</body>
</html>
