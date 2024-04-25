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
        var masterTable = "FRM093";
        var srv = new FRM093Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form093Data>();
        uceFormHeader.FormName = PageLangs.Get("eform093_FormName", "教育訓練請假申請單");
        lblTitle1.Text = PageLangs.Get("eform093_Title", "請假時間");
        lblClassTitle.InnerText = PageLangs.Get("eform093_ClassName", "課程名稱");
        lblAbsTitle.InnerText = PageLangs.Get("eform093_Abs", "請假假別");
        lblSleaveDateTitle.InnerText = PageLangs.Get("eform093_SleaveDate", "起始日期時間");
        lblEleaveDateTitle.InnerText = PageLangs.Get("eform093_EleaveDate", "截止日期時間");
        lblReasonTitle.InnerText = PageLangs.Get("eform093_Reason", "申請事由");
        lblDeferNote1.InnerText = PageLangs.Get("eform093_Desc", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform093_DeferNote1", "1.除公假之外，請附加請假當日的「請假卡」電子表單。");
        lblDeferNote3.InnerText = PageLangs.Get("eform093_DeferNote2", "2.此表單僅供「教育訓練課程」請假專用，上班出勤如需請假，請依公司規定填寫EIP「請假卡」。");
        hidAbsCode.XDataBind = hidAbsCode.GetBPMBindingString(masterTable);
        hidClassNo.XDataBind = hidClassNo.GetBPMBindingString(masterTable);
        
        hidIsReportToChairman.XDataBind = hidIsReportToChairman.GetBPMBindingString(masterTable);
        hidIsReportToChairman.HiddenExpress = string.Format("javascript('IsReportToChairmanTransfer',{0})", hidIsReportToChairman.XDataBind);
        uctClassName.XDataBind = uctClassName.GetBPMBindingString(masterTable);
        uctAbsName.XDataBind = uctAbsName.GetBPMBindingString(masterTable);
        hidSleaveDate.XDataBind = hidSleaveDate.GetBPMBindingString(masterTable);
        hidEleaveDate.XDataBind = hidEleaveDate.GetBPMBindingString(masterTable);
        uctReason.XDataBind = uctReason.GetBPMBindingString(masterTable);
        //hidIsReportToChairman.XDataBind = hidIsReportToChairman.GetBPMBindingString(masterTable);
        if(formData.FRM093.IsReportToChairman.Equals("true"))
        {
            lblClassNo.InnerText = PageLangs.Get("eform093_Validate_ImportantClass", "【重大活動，需簽核至董事長】");
        }
        var bpStation = GetBPstation();
        //uceFormApply.HasReportTo = true;
        if (bpStation.Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && formData.FRM093.IsReportToChairman.Equals("true"))
        {
            uceFormApply.HasReportTo = true;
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
    <script src="../../scripts/eForm/eform093.js?20231430044445"></script>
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
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <aspxform:XLabel ID="lblTitle1" runat="server"></aspxform:XLabel>
                        </div>

                        <div class="col-2 Title bg-gray">
                            <label id="lblClassTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText">
                             <div class="w100-btn">
                            <uc3:ucHtmlText ID="uctClassName" runat="server" />                          
                                 </div>
                            <p class="ListText font-red" id="lblClassNo" runat="server" />                           
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAbsTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctAbsName" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblSleaveDateTitle" runat="server" />
                        </div>
                        <div class="col-10  ContentB">
                            <aspxform:XTextBox ID="hidSleaveDate" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblSleaveDate" runat="server"></aspxform:XLabel>                         
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblEleaveDateTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB align-middle">

                            <aspxform:XTextBox ID="hidEleaveDate" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblEleaveDate" runat="server"></aspxform:XLabel>                           
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblReasonTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctReason" runat="server" />
                        </div>
                    </div>
                     <aspxform:XTextBox ID="hidAbsCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidClassNo" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidIsReportToChairman" runat="server" ></aspxform:XTextBox>

                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <h2 class="SubTitle" id="lblDeferNote1" runat="server" />
                        <p class="ListText font-red" id="lblDeferNote2" runat="server" />
                        <p class="ListText font-red" id="lblDeferNote3" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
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
                return applyDoTransaction(data, 0);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data, 0);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                ApproveShowUI();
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
