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
        var masterTable = "FRM079";

        var formData = GetFormData<Form079Data>();
        var cocode = formData.APP_EFORM_COMMON.Cocode;

        uceFormHeader.FormName = PageLangs.Get("eform079_FormName" + cocode, PageLangs.Get("eform079_FormName", "返國探親申請表"));
        lblDateTitle.Text = PageLangs.Get("eform079_ScheduledDate", "預定日期") + "<br />" + PageLangs.Get("eform079_SatSunDate", "(含六日)");
        lblTimeTitle.InnerText = PageLangs.Get("eform079_ScheduledTime", "預定時間");
        lblTo.Text = lblTo2.Text = PageLangs.Get("eform079_To", "至");
        lblHolidayTitle.InnerText = PageLangs.Get("eform079_Holiday", "國定假日天數");
        lblLeaveDayTitle.InnerText = PageLangs.Get("eform079_LeaveDay", "請假天數");
        lblReasonTitle.InnerText = PageLangs.Get("eform079_Reason", "事由");
        lblLeaveDayNote.InnerText = PageLangs.Get("eform079_DeferNote1", "注意：請另行發起請假卡。");

        lblSexpectDate.XDataBind = lblSexpectDate.GetBPMBindingString(masterTable);
        lblEexpectDate.XDataBind = lblEexpectDate.GetBPMBindingString(masterTable);
        lblSexpectTime.XDataBind = lblSexpectTime.GetBPMBindingString(masterTable);
        lblEexpectTime.XDataBind = lblEexpectTime.GetBPMBindingString(masterTable);

        lblHoliday.XDataBind = lblHoliday.GetBPMBindingString(masterTable);
        lblLeaveDay.XDataBind = lblLeaveDay.GetBPMBindingString(masterTable);
        uctReason.XDataBind = uctReason.GetBPMBindingString(masterTable);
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
    <script src="../../scripts/eForm/eform079.js?20240123"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                   
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                             <aspxform:XLabel ID="lblDateTitle" runat="server"></aspxform:XLabel> 

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSexpectDate" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                           <aspxform:XLabel ID="lblEexpectDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTimeTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSexpectTime" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                             <aspxform:XLabel ID="lblEexpectTime" runat="server"></aspxform:XLabel>

                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           
                            <label id="lblHolidayTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblHoliday" runat="server">：</aspxform:XLabel>
                           
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">

                            <label id="lblLeaveDayTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB text-left">
                            <div class="w-100">
                                <aspxform:XLabel ID="lblLeaveDay" runat="server">：</aspxform:XLabel>
                                
                                <div class="w-100">
                                    <label id="lblLeaveDayNote" class="TableText font-red" runat="server" />

                                </div>
                            </div>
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

                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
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
