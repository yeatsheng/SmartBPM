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
        var srv = new FRM057Service(_dbSrv);
        var formData = GetFormData<Form057Data>();
        var signusers = formData.FRM057.DestinationUserA.Split(';');

        uceFormHeader.FormName = PageLangs.Get("eform057_FormName", "績效主管評分表");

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

        hfLoginUser.Value = _tamSrv.LoginUser.UserID;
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
    <script src="../../scripts/eForm/eform057.js?20231026001"></script>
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
                                        <div class="col-8 Title bg-gray">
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
                                            <aspxform:XLabel ID="lblSupervisorName" runat="server"></aspxform:XLabel>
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
                                        <div class="col-8 ContentA AlignC">
                                            <aspxform:XTextBox ID="txtComment" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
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
                    <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="False"></uc3:uceFormApply>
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
