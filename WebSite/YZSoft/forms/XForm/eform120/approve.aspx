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
        var srv = new FRM120Service(_dbSrv);
        var masterTable = "FRM120";
        var d1Table = "FRM120_D1";

        uceFormHeader.FormName = PageLangs.Get("eform120_FormName", "生活輔導津貼表");
        hidFormName.Value = PageLangs.Get("eform120_FormName", "生活輔導津貼表");

        tableD1.SetGridAttr(d1Table, trHeaderCounts: 1, trCounts: 1);
        lblYMTitle.Text = PageLangs.Get("eform120_lblYMTitle", "結算年月");
        lblYM.XDataBind = lblYM.GetBPMBindingString(masterTable);

        lblTotalTitle.Text = PageLangs.Get("eform120_lblTotalTitle", "合計");
        hidTotal.XDataBind = hidTotal.GetBPMBindingString(masterTable);
        lblTotalInto.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidTotal.XDataBind);

        lblRemarkTitle.Text = PageLangs.Get("eform120_lblRemarkTitle", "備註");
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);

        //明細表 
        lblItemDocSeqTitle.Text = PageLangs.Get("eform120_lblItemDocSeqTitle", "序號");
        lblItemDocSeq.XDataBind = lblItemDocSeq.GetBPMBindingString(d1Table);
        hidItemDocSeq.XDataBind = hidItemDocSeq.GetBPMBindingString(d1Table);

        lblEmpNoTitle.Text = PageLangs.Get("eform120_lblEmpNoTitle", "員工編號");
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(d1Table);

        lblEmpNameTitle.Text = PageLangs.Get("eform120_lblEmpNameTitle", "員工姓名");
        lblEmpName.XDataBind = lblEmpName.GetBPMBindingString(d1Table);

        lblHireDateTitle.Text = PageLangs.Get("eform120_lblHireDateTitle", "到職日期");
        lblHireDate.XDataBind = lblHireDate.GetBPMBindingString(d1Table);

        lblMonthsTitle.Text = PageLangs.Get("eform120_lblMonthsTitle", "輔導月數");
        lblMonths.XDataBind = lblMonths.GetBPMBindingString(d1Table);

        lblAssiEmpNoTitle.Text = PageLangs.Get("eform120_lblAssiEmpNoTitle", "輔導員編號");
        lblAssiEmpNo.XDataBind = lblAssiEmpNo.GetBPMBindingString(d1Table);

        lblAssiEmpNameTitle.Text = PageLangs.Get("eform120_lblAssiEmpNameTitle", "輔導員姓名");
        lblAssiEmpName.XDataBind = lblAssiEmpName.GetBPMBindingString(d1Table);

        lblAmountTitle.Text = PageLangs.Get("eform120_lblAmountTitle", "輔導獎金");
        hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);
        lblAmountInfo.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidAmount.XDataBind);

        lblDocNoTitle.Text = PageLangs.Get("eform120_llblDocNoTitle", "輔導表單");
        lblDocNo.XDataBind = lblDocNo.GetBPMBindingString(d1Table);

        lblDocDateTitle.Text = PageLangs.Get("eform120_lblDocDateTitle", "繳表日期");
        lblDocDate.XDataBind = lblDocDate.GetBPMBindingString(d1Table);




        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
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
    <script src="../../scripts/moment.min.js"></script>
    <script src="../../scripts/eForm/eform120.js?20240806005"></script>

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
                        <%--明細表--%>
                        <table class="table table-bordered " id="table1" runat="server" style="width: 100%; margin-top: -1px;">
                            <%--結算年月--%>
                            <thead>
                                <%--結算年月--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblYMTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-10 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblYM" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td colspan="3" class="p-0">
                                        <table class="table table-bordered-0 " id="tableD1" runat="server" style="width: 100%; margin-top: -1px;">
                                            <thead>
                                                <%--明細表標題--%>
                                                <tr class="bg-gray">
                                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                                    <%--序號--%>
                                                    <td class="tdW2 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeqTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日期--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導月數--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblMonthsTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員編號--%>
                                                    <td class="tdW4 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員姓名--%>
                                                    <td class="tdW3 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導獎金--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAmountTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導表單--%>
                                                    <td class="tdW5 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--繳表日期--%>
                                                    <td class="tdW4 p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr id="trD1" name="trD1">
                                                    <td class="TBborder bg-yellow  align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                                    </td>

                                                    <%--序號--%>
                                                    <td class="p-0 text-center align-middle" style="width: 1px !important; margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblItemDocSeq" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidItemDocSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--員工編號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--員工姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--到職日期--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblHireDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導月數--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblMonths" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員編號--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導員姓名--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAssiEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--輔導獎金--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblAmountInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <%--輔導表單--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocNo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--繳表日期--%>
                                                    <td class="p-0 text-center align-middle" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblDocDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                    <%--表單來源 2024 test--%>
                                                    <td class="p-0 text-center align-middle d-none" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                                        <aspxform:XLabel ID="lblFormSource" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <%--合計--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblTotalTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="0 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblTotalInto" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidTotal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                </tr>
                                <%--備註--%>
                                <tr class="">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2 bg-gray" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblRemarkTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="0 text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <uc3:ucHtmlText ID="uctRemark" runat="server" />
                                    </td>
                                </tr>
                            </tfoot>
                        </table>



                    </div>



                    <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>--%>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>--%>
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
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidActuallyHireDate" runat="server">
            </div>
        </div>
        <style>
            .tdW2 {
                width: 5% !important;
            }

            .tdW3 {
                width: 6.3% !important;
            }

            .tdW4 {
                width: 7% !important;
            }

            .tdW5 {
                width: 8% !important;
            }
        </style>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {

                    lblYMTitleError1Value: '<%= PageLangs.Get("eform120_validate_lblYMTitleError1Value", "結算年月為必填！") %>',
                    lblYMTitleError2Value: '<%= PageLangs.Get("eform120_validate_lblYMTitleError2Value", "結算年月輸入格式錯誤！") %>',
                    D1Error1Value: '<%= PageLangs.Get("eform120_validate_D1Error1Value", "沒生活輔導津貼記錄，請先添加！") %>',
                    HireDateError1Value: '<%= PageLangs.Get("eform120_validate_HireDateError1Value", "員工") %>',
                    HireDateError2Value: '<%= PageLangs.Get("eform120_validate_HireDateError2Value", "到職日不能比輔導員到職日早！") %>',

                    AssiEmpNameError1Value: '<%= PageLangs.Get("eform120_validate_AssiEmpNameError1Value", "輔導員") %>',
                    AssiEmpNameError2Value: '<%= PageLangs.Get("eform120_validate_AssiEmpNameError2Value", "的津貼不正確, 請修正！") %>',


                    lblEmpNoTitleValue: '<%= PageLangs.Get("eform120_validate_lblEmpNoTitleValue", "員工編號為必填！") %>',
                    lblMonthsTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblMonthsTitleError1Value", "輔導月數為必填！") %>',
                    lblMonthsTitleError2Value: '<%= PageLangs.Get("eform215_validate_lblMonthsTitleError2Value", "輔導月數需為數字！") %>',
                    lblAssiEmpNoTitleValue: '<%= PageLangs.Get("eform120_validate_lblAssiEmpNoTitleValue", "輔導員編號為必填！") %>',
                    lblAmountTitleError1Value: '<%= PageLangs.Get("eform215_validate_lblAmountTitleError1Value", "輔導獎金為必填！") %>',
                    lblAmountTitleError2Value: '<%= PageLangs.Get("eform215_validate_lblAmountTitleError2Value", "輔導獎金需為數字！") %>',
                    lblDocNoTitleValue: '<%= PageLangs.Get("eform215_validate_lblDocNoTitleValue", "輔導表單為必填！") %>',
                    lblDocDateTitleValue: '<%= PageLangs.Get("eform215_validate_lblDocDateTitleValue", "繳表日期為必填！") %>',

                    FinishError1Value: '<%= PageLangs.Get("eform215_validate_FinishError1Value", "寫入HRM失敗！") %>',
                };

            });
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件    
                if (data.success === false) return;
                if (agent.StepName.split('-')[0] === 'FINISH') {
                    var dResult = FinishHandle(data, TOPCO.tempData);
                    return dResult;
                }
            };

            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
                var dResult = RecedeApplyHandle();
                return dResult;
            };

            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
