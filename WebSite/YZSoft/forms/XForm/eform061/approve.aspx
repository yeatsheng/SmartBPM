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
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM061";
        var d1Table = "FRM061_D1";
        var bpStation = GetBPstation();

        var srv = new FRM061Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form061Data>();
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        uceFormHeader.FormName = PageLangs.Get("eform061_FormName", "新人試用考核表");

        lblNewEmpName.XDataBind = lblNewEmpName.GetBPMBindingString(masterTable);
        lblNewHireDate.XDataBind = lblNewHireDate.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblNewDutyScript.XDataBind = lblNewDutyScript.GetBPMBindingString(masterTable);
        lblNewEmpNo.XDataBind = lblNewEmpNo.GetBPMBindingString(masterTable);
        lblNewDegreeName.XDataBind = lblNewDegreeName.GetBPMBindingString(masterTable);
        lblAtt_Start.XDataBind = lblAtt_Start.GetBPMBindingString(masterTable);
        lblAtt_End.XDataBind = lblAtt_End.GetBPMBindingString(masterTable);
        lblAScore.XDataBind = lblAScore.GetBPMBindingString(masterTable);
        lblResult.XDataBind = lblResult.GetBPMBindingString(masterTable);
        txtComment.XDataBind = txtComment.GetBPMBindingString(masterTable);
        lblExtendDate.XDataBind = lblExtendDate.GetBPMBindingString(masterTable);
        lblModifySalary.XDataBind = lblModifySalary.GetBPMBindingString(masterTable);
        lblHR_Result.XDataBind = lblHR_Result.GetBPMBindingString(masterTable);
        lblHR_ExtendDate.XDataBind = lblHR_ExtendDate.GetBPMBindingString(masterTable);
        txtHR_ExtendComment.XDataBind = txtHR_ExtendComment.GetBPMBindingString(masterTable);
        lblBScore.XDataBind = lblBScore.GetBPMBindingString(masterTable);
        lblTotal.XDataBind = lblTotal.GetBPMBindingString(masterTable);
        lblNewCocode.XDataBind = lblNewCocode.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtItem.XDataBind = txtItem.GetBPMBindingString(d1Table);
        txtItemName.XDataBind = txtItemName.GetBPMBindingString(d1Table);
        txtScore.XDataBind = txtScore.GetBPMBindingString(d1Table);
        txtXUser.XDataBind = txtXUser.GetBPMBindingString(d1Table);

        hidBpStation.Value = bpStation;
        hfJsonFormData.Value = GetJsonFormData<Form061Data>();

        if (bpStation != "B")
        {
            txtComment.ReadOnly = true;
        }

        hidGroupChairman.Value = groupChairman;
        var destinationUserDs = formData.FRM061.DestinationUserD != null ? formData.FRM061.DestinationUserD.Split(';') : new string[] { "" };
        //在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (formData.FRM061.DestinationUserD != null)
        {
            if ((bpStation.Equals("B") && formData.FRM061.DestinationUserD.Split(';').FirstOrDefault() == groupChairman)
                || (bpStation.Equals("D") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData))))
            {
                uceFormApply.HasReportTo = true;
                hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
            }
        }

        PageInit(srv);

        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
    }

    protected void PageInit(FRM061Service srv)
    {
        var formData = GetFormData<Form061Data>();
        System.Data.DataTable dtItems = srv.GetScoreItemsByCocode(formData.FRM061.NewCocode);
        rptScoreItems.DataSource = dtItems;
        rptScoreItems.DataBind();

        listCount.Value = dtItems.Rows.Count.ToString();

        var resultText = "";
        if (formData.FRM061.Result == "1")
        {
            resultText = "正式任用(是否調薪:" + (formData.FRM061.ModifySalary == "Y" ? "是" : "否") + ")";
        }
        if (formData.FRM061.Result == "2")
        {
            resultText = "不予任用";
        }
        if (formData.FRM061.Result == "3")
        {
            resultText = "延長試用期至" + formData.FRM061.ExtendDate;
        }
        lblLeaderComment.Text = resultText;
        var hrResultText = "";
        if (formData.FRM061.HR_Result == "1")
        {
            hrResultText = "正式任用";
        }
        if (formData.FRM061.HR_Result == "2")
        {
            hrResultText = "不予任用";
        }
        if (formData.FRM061.HR_Result == "3")
        {
            hrResultText = "延長試用期至" + formData.FRM061.HR_ExtendDate;
        }
        if (formData.FRM061.HR_Result == "4")
        {
            hrResultText = "員工不同意延長試用, 原因: " + formData.FRM061.HR_ExtendComment;
        }
        lblHRAdminResult.Text = hrResultText;
    }

    protected void rptScoreItems_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var bpStation = GetBPstation();
        var formData = GetFormData<Form061Data>();
        var srv = new FRM061Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptItemTypes = e.Item.FindControl("rptItemTypes") as Repeater;
            TextBox tbScored = e.Item.FindControl("tbScored") as TextBox;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var item = rowv["item"].ToString();
            System.Data.DataTable dt = srv.GetTypesByItem(LoginUser.CoCode, item);
            if (dt.Rows.Count > 0)
            {
                rptItemTypes.DataSource = dt;
                rptItemTypes.DataBind();
            }
            tbScored.Attributes["title"] = "tbScored_" + item;
            tbScored.Attributes["onkeyup"] = "checkDecimal(this);computeScores();";

            var currentRow = formData.FRM061_D1.Where(w => w.Item == item).FirstOrDefault();
            if (currentRow != null)
            {
                tbScored.Text = currentRow.Score;
            }
            if (bpStation != "B")
            {
                tbScored.ReadOnly = true;
                tbScored.Enabled = false;
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform061_FormName", "新人試用考核表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform061.js?20231026002"></script>
    <script src="../../scripts/numeral.min.js"></script>
    <style>
        .rowSpanItem input, .rowSpanItem span {
            margin-top: 5rem !important;
        }

        .scoredInput {
            text-align: center;
            height: 30px;
            width: 55px;
        }

        .form-check-inline {
            margin-left: 5px;
            margin-top: 10px;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_Newemp", "新進人員")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewEmpName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_Hiredate", "到職日期")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewHireDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_Dept", "部門")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_Dutyscript", "職稱")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_NewEmpno", "員工編號")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewEmpNo" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_Degree", "學歷")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDegreeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <br />
                    <asp:Repeater ID="rptScoreItems" runat="server" OnItemDataBound="rptScoreItems_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col-1 Title bg-light-gray">
                                    <span><%=PageLangs.Get("eform061_Item", "項目")%></span>
                                </div>
                                <div class="col-10 bg-light-gray Border-left">
                                    <div class="row">
                                        <div class="col-10 Title"><%=PageLangs.Get("eform061_ItemDesc", "考核項目說明")%></div>
                                        <div class="col-2 Title Border-left"><%=PageLangs.Get("eform061_ScoreDesc", "評分參考")%></div>
                                    </div>
                                </div>
                                <div class="col-1 Title bg-light-gray Border-left"><%=PageLangs.Get("eform061_Score", "評分")%></div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="row TBborder <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" name="scoreItem">
                                <div class="col-1 ContentB rowSpanItem <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" style="z-index: 100;">
                                    <span><%#Eval("ItemName") %> <%#Eval("Proportion") %>%</span>
                                </div>
                                <div class="col-10 Border-left">
                                    <asp:Repeater ID="rptItemTypes" runat="server">
                                        <ItemTemplate>
                                            <div class="row Border-bottom">
                                                <div class="col-2 Title"><%#Eval("Type") %></div>
                                                <div class="col-8 ContentB Border-left"><span style="margin-top: 5px;"><%#Eval("TypeDescription") %></span></div>
                                                <div class="col-2 Title Border-left"><%#Eval("Lower") %> ~ <%#Eval("Upper") %></div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <div class="col-1 rowSpanItem Border-left <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" style="z-index: 100;">
                                    <asp:TextBox ID="tbScored" runat="server" CssClass="scoredInput" MaxLength="5" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <div class="row TBborder">
                        <div class="col-1 Title bg-light-gray" style="z-index: 100;"><%=PageLangs.Get("", "出勤狀況")%></div>
                        <div class="col-10 bg-light-gray Border-left">
                            <div class="row">
                                <div class="col-10">
                                    <div class="row Border-bottom">
                                        <div class="col-12 Title"><%=PageLangs.Get("eform061_statistic_date", "統計日期")%> （<aspxform:XLabel ID="lblAtt_Start" runat="server"></aspxform:XLabel>～<aspxform:XLabel ID="lblAtt_End" runat="server"></aspxform:XLabel>）</div>
                                    </div>
                                    <div class="row Border-bottom">
                                        <div class="col Title"><%=PageLangs.Get("eform061_late", "遲到")%></div>
                                        <div class="col Title Border-left"><%=PageLangs.Get("eform061_sick_leave", "病假")%></div>
                                        <div class="col Title Border-left"><%=PageLangs.Get("eform061_personal_leave", "事假")%></div>
                                        <div class="col Title Border-left"><%=PageLangs.Get("eform061_absence", "曠職")%></div>
                                        <div class="col Title Border-left"><%=PageLangs.Get("eform061_tota_a", "總扣分")%>(A)</div>
                                    </div>
                                    <div class="row">
                                        <div class="col Title BrText">
                                            <label id="lblLate_Times"></label>
                                            <br />
                                            <label id="lblLate_Score"></label>
                                        </div>
                                        <div class="col Title Border-left BrText">
                                            <label id="lblSick_Times"></label>
                                            <br />
                                            <label id="lblSick_Score"></label>
                                        </div>
                                        <div class="col Title Border-left BrText">
                                            <label id="lblPersonal_Times"></label>
                                            <br />
                                            <label id="lblPersonal_Score"></label>
                                        </div>
                                        <div class="col Title Border-left BrText">
                                            <label id="lblAbsence_Times"></label>
                                            <br />
                                            <label id="lblAbsence_Score"></label>
                                        </div>
                                        <div class="col Title Border-left" id="divApartTotal">
                                            <aspxform:XLabel ID="lblAScore" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-2 Title Border-left"><%=PageLangs.Get("eform061_total", "合計")%> (B)</div>
                            </div>
                        </div>
                        <div class="col-1 Title bg-gray" id="divBpartTotal">
                            <aspxform:XLabel ID="lblBScore" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-1 Title bg-light-gray"></div>
                        <div class="col-10 bg-light-gray">
                            <div class="row">
                                <div class="col-10"></div>
                                <div class="col-2 Title bg-light-gray Border-left"><%=PageLangs.Get("eform061_total_score", "總分")%> (B-A)</div>
                            </div>
                        </div>
                        <div class="col-1 Title bg-gray" id="divTotal">
                            <aspxform:XLabel ID="lblTotal" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <br />
                    <div class="row TBborder">
                        <div class="col-4 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_leader_comment", "單位主管評語")%></span>
                        </div>
                        <div class="col-8 ContentB">
                            <aspxform:XTextBox ID="txtComment" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="pl-2" TextMode="MultiLine"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-4 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_leader_result", "單位主管考核結果")%></span>
                        </div>
                        <div class="col-8 ContentA AlignL">
                            <div id="divDeptLeaderInput">
                                <div class="row">
                                    <div class="col-12 tr-box">
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="leaderResult" id="rbYes" value="1" onchange="leaderResultChange(this);">
                                            <label class="form-check-label" for="rbYes"><%=PageLangs.Get("eform061_appoint", "正式任用")%>，<span><%=PageLangs.Get("eform061_modify_salary", "是否調薪")%>：</span></label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="modifySalary" id="rbSYes" value="Y" disabled>
                                            <label class="form-check-label" for="rbSYes"><%=PageLangs.Get("Yes", "是")%>(<span id="updateSalaryRemark"></span>)</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="modifySalary" id="rbSNo" value="N" disabled>
                                            <label class="form-check-label" for="rbSNo"><%=PageLangs.Get("No", "否")%></label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12 tr-box">
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="leaderResult" id="rbNo" value="2" onchange="leaderResultChange(this);">
                                            <label class="form-check-label" for="rbNo"><%=PageLangs.Get("eform061_no_appoint", "不予任用")%></label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row" id="divExtend">
                                    <div class="col-12 tr-box">
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="leaderResult" id="rbExtend" value="3" onchange="leaderResultChange(this);">
                                            <label class="form-check-label" for="rbExtend"><%=PageLangs.Get("eform061_extend_trial", "延長試用期")%>，<%=PageLangs.Get("eform061_to", "至")%></label>
                                        </div>
                                        <div class="DateElement">
                                            <span class="datepicker-toggle">
                                                <span class="datepicker-toggle-button"></span>
                                                <input class="datepicker-input" type="date" id="cpExtend" />
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="divDeptLeaderResult" class="ContentA BrText AlignL">
                                <asp:Label ID="lblLeaderComment" runat="server" />
                            </div>
                        </div>
                    </div>
                    <div id="divHRAdmin">
                        <div class="row TBborder">
                            <div class="col-4 Title bg-gray">
                                <span><%=PageLangs.Get("eform061_hradmin_confirm", "最終考核結果：《人事主管確認》")%></span>
                            </div>
                            <div class="col-8 ContentA AlignL">
                                <div id="divHRAdminInput" style="margin-bottom: 5px;">
                                    <div class="row">
                                        <div class="col-12 tr-box">
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" name="HRResult" id="rbHRYes" value="1">
                                                <label class="form-check-label" for="rbHRYes"><%=PageLangs.Get("eform061_appoint", "正式任用")%></label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-12 tr-box">
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" name="HRResult" id="rbHRNo" value="2">
                                                <label class="form-check-label" for="rbHRNo"><%=PageLangs.Get("eform061_no_appoint", "不予任用")%></label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row" id="divHRExtendDate">
                                        <div class="col-12 tr-box">
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" name="HRResult" id="rbHRExtend" value="3">
                                                <label class="form-check-label" for="rbHRExtend"><%=PageLangs.Get("eform061_extend_trial", "延長試用期")%>，<%=PageLangs.Get("eform061_to", "至")%></label>
                                            </div>
                                            <div class="DateElement">
                                                <span class="datepicker-toggle">
                                                    <span class="datepicker-toggle-button"></span>
                                                    <input class="datepicker-input" type="date" id="cpHRExtend" />
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row" id="divHRDontAgreeExtend">
                                        <div class="col-12 tr-box">
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" type="radio" name="HRResult" id="rbHRNoExtend" value="4">
                                                <label class="form-check-label" for="rbHRNoExtend"><%=PageLangs.Get("eform061_dont_agree_extend", "員工不同意延長")%>，<%=PageLangs.Get("eform061_reason", "原因")%>：</label>
                                            </div>
                                            <aspxform:XTextBox ID="txtHR_ExtendComment" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="pl-2" TextMode="MultiLine"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                                <div id="divHRAdminResult" class="ContentA BrText AlignL">
                                    <asp:Label ID="lblHRAdminResult" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <div style="display: none;">
                        <aspxform:XLabel ID="lblResult" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblExtendDate" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblModifySalary" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblNewCocode" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblHR_Result" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblHR_ExtendDate" runat="server"></aspxform:XLabel>
                        <input id="listCount" runat="server" />
                        <input type="hidden" id="hfJsonFormData" runat="server">
                        <input type="hidden" id="hidGroupChairman" runat="server">
                        <input type="hidden" id="hidIsReportToChairman" runat="server">
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">Item</th>
                                    <th style="background: #f6f6f6;">ItemName</th>
                                    <th style="background: #f6f6f6;">Score</th>
                                    <th style="background: #f6f6f6;">XUser</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtItem" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtItemName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtScore" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return approveDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data, action) {
            return approveDoTransaction(data, action);
        }

        TOPCO.FnsReady.push(function () {
            var bpStation = $("#hidBpStation").val();

            var tempData = $("#hfJsonFormData").val();
            var loadedData = Ext.decode(tempData);
            //表單載入後事件
            if (bpStation != '') {
                var grid = agent.findGridFromTableName('', 'FRM061_D1');
                var $count = $('#listCount').val();
                var domCount = grid.getBlockCountDom();

                if ($count != domCount) {
                    for (var i = 0; i < parseInt($count) - 1; i++) {
                        grid.appendBlock(0);
                    }
                }
            }

            //上海&蘇州當地法規無試用期
            if (loadedData.FRM061.NewCocode == 'T' || loadedData.FRM061.NewCocode == 'Z') {
                $('#divExtend').hide();
                $('#divHRExtendDate').hide();
                $('#divHRDontAgreeExtend').hide();
                $('#updateSalaryRemark').html(valueText["ModifySalaryChina"]);
            }
            else {
                $('#updateSalaryRemark').html(valueText["ModifySalaryTaiwan"]);
            }

            var now = new Date();

            var formatedDate = formatInputDate(now);
            $('#cpExtend').val(formatedDate);
            $('#cpHRExtend').val(formatedDate);

            //A部分分數
            $("#lblLate_Times").text(loadedData.FRM061.Late_Times + '<%= PageLangs.Get("eform061_validate_times","次") %>');
            $("#lblLate_Score").text('<%= PageLangs.Get("eform061_validate_deduct","扣") %>' + loadedData.FRM061.Late_Score);
            $("#lblSick_Times").text(loadedData.FRM061.Sick_Times + '<%= PageLangs.Get("eform061_validate_hours","時") %>');
            $("#lblSick_Score").text('<%= PageLangs.Get("eform061_validate_deduct","扣") %>' + loadedData.FRM061.Sick_Score);
            $("#lblPersonal_Times").text(loadedData.FRM061.Personal_Times + '<%= PageLangs.Get("eform061_validate_hours","時") %>');
            $("#lblPersonal_Score").text('<%= PageLangs.Get("eform061_validate_deduct","扣") %>' + loadedData.FRM061.Personal_Score);
            $("#lblAbsence_Times").text(loadedData.FRM061.Absence_Times + '<%= PageLangs.Get("eform061_validate_hours","時") %>');
            $("#lblAbsence_Score").text('<%= PageLangs.Get("eform061_validate_deduct","扣") %>' + loadedData.FRM061.Absence_Score);

            computeScores();

            $('#divDeptLeaderInput').hide();
            $('#divDeptLeaderResult').hide();

            //單位主管區塊
            if (bpStation == "B") {
                $('#divDeptLeaderInput').show();
                $('#divDeptLeader :input').prop('disabled', false);
                $('input[name=modifySalary]').prop('disabled', true);
            }
            else {
                $('#divDeptLeaderResult').show();
            }

            $('#divHRAdmin').hide();
            $('#divHRAdminInput').hide();
            $('#divHRAdminResult').hide();

            //人事主管區塊
            $('#divHRAdmin :input').prop('disabled', true);
            if (bpStation == "E") {
                $('#divHRAdmin').show();
                $('#divHRAdminInput').show();

                $('#divHRAdmin :input').prop('disabled', false);
                if (loadedData.FRM061.ExtendDate != undefined) {
                    let extendDate = loadedData.FRM061.ExtendDate
                    $('#cpHRExtend').val(extendDate);
                }
            }
            if (bpStation == "F" || bpStation == "G" || bpStation == "FINISH" || bpStation == "") {
                $('#divHRAdmin').show();
                $('#divHRAdminResult').show();
            }


        });
        Common = {
            FormTitle: '<%= PageLangs.Get("eform061_FormName", "新人試用考核表") %>'
        };
        validateMsg = {
            txtScore:'<%= PageLangs.Get("eform061_validate_txtScore","未輸入分數") %>',
            txtLeaderComment:'<%= PageLangs.Get("eform061_validate_txtLeaderComment","請輸入單位主管評語") %>',
            txtLeaderResult:'<%= PageLangs.Get("eform061_validate_txtLeaderResult","請選擇單位主管評語考核結果") %>',
            txtModifySalary:'<%= PageLangs.Get("eform061_validate_txtModifySalary","請選擇是否調薪") %>',
            txtExtendTrial:'<%= PageLangs.Get("eform061_validate_txtExtendTrial","請輸入延長試用期") %>',
            txtHRAdminResult:'<%= PageLangs.Get("eform061_validate_txtHRAdminResult","請確認最終考核結果") %>',
            txtExtendDate:'<%= PageLangs.Get("eform061_validate_txtExtendDate","請輸入延長試用期") %>',
            txtExtendReason: '<%= PageLangs.Get("eform061_validate_txtExtendReason","請輸入員工不同意延長之原因") %>',
            txtScoreMax: '<%= PageLangs.Get("eform061_validate_txtScoreMax","總分不可大於100") %>',
        };
        valueText = {
            ModifySalaryTaiwan: '<%= PageLangs.Get("eform061_ModifySalary_TW", "請會計部提供『薪資核定表』")%>',
            ModifySalaryChina: '<%= PageLangs.Get("eform061_ModifySalary_CN", "需調整職務加給者，請至行政部索取『薪資核定表』")%>',
        };
    </script>
</body>
</html>
