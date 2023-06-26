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

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM020";
        var d1Table = "FRM020_D1";
        var srv = new FRM020Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform020_FormName", "差異分析表");
        hidFormName.Value = PageLangs.Get("eform005_FormName", "差異分析表");
        lblDeptTitle.Text = PageLangs.Get("EForm020_Dept", "業績部門");
        lblChargeEmpTitle.Text = PageLangs.Get("EForm020_ChargeEmp", "負責人員");
        lblTopicTitle.Text = PageLangs.Get("EForm020_Topic", "主旨");
        hidAchievementDate.XDataBind = lblAchievementDate.GetBPMBindingString(masterTable);
        lblAchievementDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAchievementDate.XDataBind);

        lblDeptNo.XDataBind = lblDeptNo.GetBPMBindingString(masterTable);
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        lblGroupDeptNo.XDataBind = lblGroupDeptNo.GetBPMBindingString(masterTable);
        lblGroupDeptName.XDataBind = lblGroupDeptName.GetBPMBindingString(masterTable);
        //lblLeader.XDataBind = lblLeader.GetBPMBindingString(masterTable);
        //lblLeaderName.XDataBind = lblLeaderName.GetBPMBindingString(masterTable);

        lblChargeEmp.XDataBind = lblChargeEmp.GetBPMBindingString(masterTable);
        lblChargeEmpName.XDataBind = lblChargeEmpName.GetBPMBindingString(masterTable);
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);

        ////明細表
        tableD1.SetGridAttr(d1Table);
        lblacct_attr_name.XDataBind = lblacct_attr_name.GetBPMBindingString(d1Table);

        hidActual_Amt.XDataBind = hidActual_Amt.GetBPMBindingString(d1Table);
        lblActual_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidActual_Amt.XDataBind);

        hidBG_Amt.XDataBind = hidBG_Amt.GetBPMBindingString(d1Table);
        lblBG_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidBG_Amt.XDataBind);

        hidDiff_Amt.XDataBind = hidDiff_Amt.GetBPMBindingString(d1Table);
        lblDiff_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidDiff_Amt.XDataBind);

        hidDiff_Rate.XDataBind = hidDiff_Rate.GetBPMBindingString(d1Table);
        lblDiff_Rate.HiddenExpress = string.Format("javascript('GetFormatPer',{0})", hidDiff_Rate.XDataBind);

        hidAch_Rate.XDataBind = hidAch_Rate.GetBPMBindingString(d1Table);
        lblAch_Rate.HiddenExpress = string.Format("javascript('GetFormatPer',{0})", hidAch_Rate.XDataBind);

        lblDifferenceDesc.XDataBind = lblDifferenceDesc.GetBPMBindingString(d1Table);
        ////明細表End

        //是否有重大差異表
        chkImportantDiff.XDataBind = chkImportantDiff.GetBPMBindingString(masterTable);
        //hidIsImportantDiff.XDataBind = hidIsImportantDiff.GetBPMBindingString(masterTable);
        hidIsImportantDiff.HiddenExpress = string.Format("javascript('IsImportantDiffValueChange',{0})", chkImportantDiff.XDataBind);


        uctTrackingLastItem.XDataBind = uctTrackingLastItem.GetBPMBindingString(masterTable);
        uctTrackingItem.XDataBind = uctTrackingItem.GetBPMBindingString(masterTable);
        uctImprovementContent.XDataBind = uctImprovementContent.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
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
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform020.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <div class="mt-4 mb-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm020_AchievementDate", "業績年月")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidAchievementDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblAchievementDate" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblDeptTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-5 ContentB">
                                <aspxform:XLabel ID="lblGroupDeptNo" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="lblGroupDeptName" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="lblDeptNo" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="lblDeptName" runat="server"> </aspxform:XLabel>

                                <%-- <aspxform:XLabel ID="lblLeader" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="lblLeaderName" runat="server"> </aspxform:XLabel>--%>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblChargeEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-5 ContentB">
                                <aspxform:XLabel ID="lblChargeEmp" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="lblChargeEmpName" runat="server"> </aspxform:XLabel>
                                <%-- <aspxform:XLabel ID="hidChargeEmp" runat="server"> </aspxform:XLabel>
                                <aspxform:XLabel ID="hidChargeEmpName" runat="server"> </aspxform:XLabel>--%>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4 mb-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblTopic" runat="server"> </aspxform:XLabel>
                            </div>
                        </div>

                        <table class="table" id="tableD1" runat="server" style="width: 100%">
                            <thead>
                                <tr class="TBborder">
                                    <td class="col-2  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Accountancy", "會計科目")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Actual_Amt", "實際金額(仟)")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_BG_Amt", "積極預算(仟)")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Diff_Amt", "差異數")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Diff_Rate", "差異率")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Ach_Rate", "達成率")%></td>
                                    <td class="col-4  bg-gray BorderedA"><%=PageLangs.Get("EForm020_DifferenceDesc", "差異說明")%></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="trData" class="BorderedA">
                                    <td class="BorderedA text-left pl-0">
                                        <aspxform:XTextBox ID="hidacct_attr_name" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblacct_attr_name" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XTextBox ID="hidActual_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblActual_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XTextBox ID="hidBG_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblBG_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XTextBox ID="hidDiff_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblDiff_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XTextBox ID="hidDiff_Rate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblDiff_Rate" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XTextBox ID="hidAch_Rate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblAch_Rate" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-left">
                                        <aspxform:XLabel ID="lblDifferenceDesc" runat="server"></aspxform:XLabel>
                                    </td>


                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                        <div></div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray ">
                                <%=PageLangs.Get("EForm020_ImportantDiff", "重大差異")%>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XCheckBox ID="chkImportantDiff" runat="server" ReadOnly="false" checkedValue="1" class="form-check-input" Enabled="false" />
                                <span class="text-center"><%=PageLangs.Get("EForm020_chkImportantDiff", "有重大差異追蹤表")%> </span>
                                <aspxform:XTextBox ID="hidIsImportantDiff" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divIsImportantDiff" class="d-none">
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm020_TrackingLastItem", "上期追蹤事項")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <uc3:ucHtmlText ID="uctTrackingLastItem" runat="server" />
                                </div>
                            </div>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm020_TrackingItem", "本期追蹤事項")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <uc3:ucHtmlText ID="uctTrackingItem" runat="server" />
                                </div>
                            </div>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray TitlePaddingLR">
                                    <%=PageLangs.Get("EForm020_ImprovementContent", "因應對策及預計改善進度")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <uc3:ucHtmlText ID="uctImprovementContent" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
            </div>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <style>
            .BorderedA {
                border: 1px solid #b6b6b6;
            }

            .TitlePaddingLR {
                padding-left: 0px !important;
                padding-right: 0px !important
            }
        </style>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
            });
        </script>
    </form>
</body>
</html>
