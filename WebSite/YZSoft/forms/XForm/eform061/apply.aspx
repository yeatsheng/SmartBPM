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
    public string bpStation;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM061";
        var d1Table = "FRM061_D1";
        bpStation = GetBPstation();

        var srv = new FRM061Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform061_FormName", "新人試用考核表");

        lblNewEmpName.XDataBind = lblNewEmpName.GetBPMBindingString(masterTable);
        lblNewHireDate.XDataBind = lblNewHireDate.GetBPMBindingString(masterTable);
        lblNewDeptNo.XDataBind = lblNewDeptNo.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblNewDutyScript.XDataBind = lblNewDutyScript.GetBPMBindingString(masterTable);
        lblNewEmpNo.XDataBind = lblNewEmpNo.GetBPMBindingString(masterTable);
        lblNewDegreeName.XDataBind = lblNewDegreeName.GetBPMBindingString(masterTable);
        lblAtt_Start.XDataBind = lblAtt_Start.GetBPMBindingString(masterTable);
        lblAtt_End.XDataBind = lblAtt_End.GetBPMBindingString(masterTable);
        lblAScore.XDataBind = lblAScore.GetBPMBindingString(masterTable);
        lblNewCocode.XDataBind = lblNewCocode.GetBPMBindingString(masterTable);

        hfJsonFormData.Value = GetJsonFormData<Form061Data>();

        PageInit(srv);
    }

    protected void PageInit(FRM061Service srv)
    {
        var formData = GetFormData<Form061Data>();
        System.Data.DataTable dtItems = srv.GetScoreItemsByCocode(formData.FRM061.NewCocode);
        rptScoreItems.DataSource = dtItems;
        rptScoreItems.DataBind();
    }

    protected void rptScoreItems_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form061Data>();
        var srv = new FRM061Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptItemTypes = e.Item.FindControl("rptItemTypes") as Repeater;
            TextBox tbScored = e.Item.FindControl("tbScored") as TextBox;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var item = rowv["item"];
            System.Data.DataTable dt = srv.GetTypesByItem(LoginUser.CoCode, item.ToString());
            if (dt.Rows.Count > 0)
            {
                rptItemTypes.DataSource = dt;
                rptItemTypes.DataBind();
            }
            tbScored.Attributes["title"] = "tbScored_" + item;
            tbScored.Attributes["onkeyup"] = "";

            if (bpStation == "B" || bpStation == "D")
            {
                tbScored.Enabled = true;
            }
            else
            {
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
    <style>
        .rowSpanItem input, .rowSpanItem span {
            margin-top: 5rem;
        }

        .scoredInput {
            height: 30px;
            width: 50px;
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
                                    <asp:TextBox ID="tbScored" runat="server" CssClass="scoredInput" />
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
                        <div class="col-1 Title bg-gray" id="divBpartTotal"></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-1 Title bg-light-gray"></div>
                        <div class="col-10 bg-light-gray">
                            <div class="row">
                                <div class="col-10"></div>
                                <div class="col-2 Title bg-light-gray Border-left"><%=PageLangs.Get("eform061_total_score", "總分")%> (B-A)</div>
                            </div>
                        </div>
                        <div class="col-1 bg-gray"></div>
                    </div>
                    <br />
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <div style="display: none;">
                        <input type="hidden" id="hfJsonFormData" runat="server">
                        <aspxform:XLabel ID="lblNewCocode" runat="server"></aspxform:XLabel>
                        <aspxform:XLabel ID="lblNewDeptNo" runat="server"></aspxform:XLabel>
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
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            var tempData = $("#hfJsonFormData").val();
            var loadedData = Ext.decode(tempData);

            $('#Custom_Approve_XButton').removeClass('d-none');
            $('#Custom_Agree_XButton').hide();

            $("#lblLate_Times").text(loadedData.FRM061.Late_Times + '次');
            $("#lblLate_Score").text('扣' + loadedData.FRM061.Late_Score);
            $("#lblSick_Times").text(loadedData.FRM061.Sick_Times + '時');
            $("#lblSick_Score").text('扣' + loadedData.FRM061.Sick_Score);
            $("#lblPersonal_Times").text(loadedData.FRM061.Personal_Times + '時');
            $("#lblPersonal_Score").text('扣' + loadedData.FRM061.Personal_Score);
            $("#lblAbsence_Times").text(loadedData.FRM061.Absence_Times + '時');
            $("#lblAbsence_Score").text('扣' + loadedData.FRM061.Absence_Score);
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
