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
        uceFormHeader.FormName = "Payment Jounals";
        var mTb = "ERPGLE";
        lblApplicant.XDataBind = lblApplicant.GetBPMBindingString(mTb);
        lblPostingDate.XDataBind = lblPostingDate.GetBPMBindingString(mTb);
        lblDocumentNo.XDataBind = lblDocumentNo.GetBPMBindingString(mTb);
        lblDebitAmountTotal.XDataBind = lblDebitAmountTotal.GetBPMBindingString(mTb);
        lblCreditAmountTotal.XDataBind = lblCreditAmountTotal.GetBPMBindingString(mTb);

        var d1Tb = "ERPGLE_D1";
        tableD1.SetGridAttr(tableName: d1Tb,trCounts:2);
        xgdNO.XDataBind = xgdNO.GetBPMBindingString(d1Tb);
        lblGLAccountNo.XDataBind = lblGLAccountNo.GetBPMBindingString(d1Tb);
        lblGLAccountName.XDataBind = lblGLAccountName.GetBPMBindingString(d1Tb);
        lblCustomer.XDataBind = lblCustomer.GetBPMBindingString(d1Tb);
        lblDCCurr.XDataBind = lblDCCurr.GetBPMBindingString(d1Tb);
        lblAmount.XDataBind = lblAmount.GetBPMBindingString(d1Tb);
        lblAmountLCY.XDataBind = lblAmountLCY.GetBPMBindingString(d1Tb);
        uctDescription.XDataBind = uctDescription.GetBPMBindingString(d1Tb);

        var bpStation = GetBPstation();
        var isEnableCtl = bpStation == "S";

        ucSelectCoSign.ReadOnly = !isEnableCtl;
        uceFormFileUpload.ReadOnly = !isEnableCtl;
        ucUsereFormHistory.ReadOnly = !isEnableCtl;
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
                    <div class="table-responsive pt-3 pb-3">
                        <div class="row TBborder">
                            <div class="col-12 bg-gray">
                                <span class="Title bg-gray">
                                    <%= PageLangs.Get("JEI","Journal Entry Information") %>
                                </span>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%= PageLangs.Get("Applicant","Applicant") %>
                            </div>
                            <div class="col-10 ContentB BrText">
                                <aspxform:XLabel ID="lblApplicant" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%= PageLangs.Get("PostingDate","Posting Date") %>
                            </div>
                            <div class="col-4 ContentB BrText">
                                <aspxform:XLabel ID="lblPostingDate" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%= PageLangs.Get("DocumentNo","Document No.") %>
                            </div>
                            <div class="col-4 ContentB BrText">
                                <aspxform:XLabel ID="lblDocumentNo" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%= PageLangs.Get("DebitAmountTotal","Debit Amount Total") %>
                            </div>
                            <div class="col-4 ContentB BrText">
                                <aspxform:XLabel ID="lblDebitAmountTotal" runat="server" Format="type:currency;.0"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%= PageLangs.Get("CreditAmountTotal","Credit Amount Total") %>
                            </div>
                            <div class="col-4 ContentB BrText">
                                <aspxform:XLabel ID="lblCreditAmountTotal" runat="server" Format="type:currency;.0"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <table class="table table-bordered mb-3" id="tableD1" runat="server">
                        <thead>
                            <tr class="bg-gray">
                                <th scope="col"><%=PageLangs.Get("NO", "NO.")%></th>
                                <th scope="col"><%=PageLangs.Get("GLAccountNo", "G/L Account No.")%></th>
                                <th scope="col"><%=PageLangs.Get("GLAccountName", "G/L Account Name")%></th>
                                <th scope="col"><%=PageLangs.Get("Customer", "Customer/Vendor")%></th>
                                <th scope="col"><%=PageLangs.Get("DCCurr", "D/C & Curr")%></th>
                                <th scope="col"><%=PageLangs.Get("Amount", "Amount")%></th>
                                <th scope="col"><%=PageLangs.Get("AmountLCY", "Amount(LCY)")%></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="align-middle">
                                    <aspxform:XGridLineNo ID="xgdNO" runat="server"></aspxform:XGridLineNo>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblGLAccountNo" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblGLAccountName" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblCustomer" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle">
                                    <aspxform:XLabel ID="lblDCCurr" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle text-right">
                                    <aspxform:XLabel ID="lblAmount" runat="server" Format="type:currency;.2"></aspxform:XLabel>
                                </td>
                                <td class="align-middle text-right">
                                    <aspxform:XLabel ID="lblAmountLCY" runat="server" Format="type:currency;.0"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr>
                                <td class="align-middle bg-gray">
                                    <%= PageLangs.Get("Description","Description") %>
                                </td>
                                <td class="align-middle" colspan="6">
                                    <uc3:ucHtmlText ID="uctDescription" runat="server" />
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnAfterPost = function (data) {
                debugger;
                if (TOPCO.getBPStation().indexOf('FINISH') >= 0) return sendSataus('Y');
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
                return sendSataus('R');
            };
            function sendSataus(s) {
                var postData = { docNo: agent['FormTablesByName']['ERPGLE']['Rows'][0]['DocumentNo'], status: s };
                var data = TOPCO.ajax('../../Handlers/erpGLE.ashx?method=Terminal', postData);
                try {
                    return data.isSuccess;
                } catch (e) {
                    return false;
                }
            }
        </script>
    </form>
</body>
</html>
