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
        var masterTable = "FRM033";
        var srv = new FRM033Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform033_FormName", "永續創新提案表");
        var formData = GetFormData<Form033Data>();
        string ApplyUserName = "";
        if (formData != null)
        {
            ApplyUserName = formData.APP_EFORM_COMMON.ApplyEmpName;
        }

        lblProposalNoTitle.Text = PageLangs.Get("eform033_lblProposalNoTitle", "提案編號");
        lblProposalNo.XDataBind = lblProposalNo.GetBPMBindingString(masterTable);

        lblProposalTitle.Text = PageLangs.Get("eform033_lblProposalTitle", "提案內容");
        lblProposalNo.XDataBind = lblProposalNo.GetBPMBindingString(masterTable);

        lblSubjectDescTitle.Text = PageLangs.Get("eform033_lblSubjectDescTitle", "主題描述");
        lblSubjectDesc.XDataBind = lblSubjectDesc.GetBPMBindingString(masterTable);

        lblPracticeDescTitle.Text = PageLangs.Get("eform033_lblPracticeDescTitle", "現行做法");
        lblPracticeDesc.XDataBind = lblPracticeDesc.GetBPMBindingString(masterTable);

        lblImproveDescTitle.Text = PageLangs.Get("eform033_lblImproveDescTitle", "改善內容");
        lblImproveDesc.XDataBind = lblImproveDesc.GetBPMBindingString(masterTable);

        lblBenefitDescTitle1.Text = PageLangs.Get("eform033_lblBenefitDescTitle1", "預估成本");
        lblBenefitDescTitle2.Text = PageLangs.Get("eform033_lblBenefitDescTitle2", "效益分析");
        lblBenefitDesc.XDataBind = lblBenefitDesc.GetBPMBindingString(masterTable);

        lblProposalDateTitle.Text = PageLangs.Get("eform033_lblProposalDateTitle", "提案日期");
        hidProposalDate.XDataBind = hidProposalDate.GetBPMBindingString(masterTable);
        lblProposalDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidProposalDate.XDataBind);

        lblApplyUserNameTitle.Text = PageLangs.Get("eform033_lblApplyUserNameTitle", "提案人簽名");
        lblApplyUserName.Text = ApplyUserName;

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
    <script src="../../scripts/eForm/eform033.js?20240319022"></script>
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
                        <div class="text-right align-baseline">
                            <%--提案編號--%>
                            <aspxform:XLabel ID="lblProposalNoTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblProposalNo" runat="server" CssClass="fw-bold align-bottom" Font-Underline="true">1111</aspxform:XLabel>
                        </div>
                        <div class="row TBborder " runat="server">
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblProposalTitle" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--主題描述--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblSubjectDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblSubjectDesc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--現行做法--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPracticeDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblPracticeDesc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--改善內容--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblImproveDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblImproveDesc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--預估成本效益分析--%>
                            <div class="col-2 Title bg-gray text-center">
                                <div class="row-auto">
                                    <aspxform:XLabel ID="lblBenefitDescTitle1" runat="server"></aspxform:XLabel>
                                    <div class="row">
                                        <aspxform:XLabel ID="lblBenefitDescTitle2" runat="server"></aspxform:XLabel>
                                    </div>
                                </div>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblBenefitDesc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--提案日期--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProposalDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="hidProposalDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblProposalDate" runat="server"></aspxform:XLabel>
                            </div>
                            <%--提案人簽名--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblApplyUserNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblApplyUserName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>

                    </div>




                    <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>--%>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>

                    <h2 class="SubTitle"><%= PageLangs.Get("eform033_label_SubTitle", "注意事項：") %>  <font class="ListText font-red"><%= PageLangs.Get("eform033_label_ListText1", "請自行拷貝存底。") %></font></h2>

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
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
                    txtSubjectDescValue: '<%= PageLangs.Get("eform033_validate_txtSubjectDescValue", "主題描述為必填！") %>',
                    txtPracticeDescValue: '<%= PageLangs.Get("eform033_validate_txtPracticeDescValue", "現行做法為必填！") %>',
                    txtImproveDescValue: '<%= PageLangs.Get("eform033_validate_txtImproveDescValue", "改善內容為必填！") %>',
                    txtBenefitDescValue: '<%= PageLangs.Get("eform033_validate_txtBenefitDescValue", "預估成本效益分析為必填！") %>',
                };


            });
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
