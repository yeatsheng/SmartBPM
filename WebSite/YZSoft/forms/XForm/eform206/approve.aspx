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
        var masterTable = "FRM206";
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form206Data>();
        uceFormHeader.FormName = PageLangs.Get("eform206_FormName", "B2G資訊申報簽呈");
        lblNoticeImportantTitle.Text = PageLangs.Get("eform206_NoticeImportant", "作業類型");
        lblInternalLoginTitle.Text = PageLangs.Get("eform206_InternalLogin", "登入方式");
        lblNoticeDateTitle.Text = PageLangs.Get("eform206_NoticeDate", "申報日期");
        lblTopicTitle.Text = PageLangs.Get("eform005_Topic", "主旨");
        lblPlatNameTitle.Text = PageLangs.Get("eform206_PlatName", "申報平台名稱");
        lblPlatSiteTitle.Text=PageLangs.Get("eform206_PlatSite", "申報平台網址");
        lblNoticeListTitle.Text=PageLangs.Get("eform005_Context", "說明");
        lblNoticeDateNote1.Text=PageLangs.Get("eform206_Dueto", "應於");
        lblNoticeDateNote2.Text=PageLangs.Get("eform206_FormerDeclaration", "前申報");

        lblNoticeImportant.XDataBind = lblNoticeImportant.GetBPMBindingString(masterTable);
        lblNoticeImportantName.XDataBind = lblNoticeImportantName.GetBPMBindingString(masterTable);
        lblInternalLogin.XDataBind = lblInternalLogin.GetBPMBindingString(masterTable);

        lblInternalLoginName.XDataBind = lblInternalLoginName.GetBPMBindingString(masterTable);
        hidNoticeDate.XDataBind = hidNoticeDate.GetBPMBindingString(masterTable);
        lblNoticeDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidNoticeDate.XDataBind);

        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);
        lblPlatName.XDataBind = lblPlatName.GetBPMBindingString(masterTable);
        lblPlatSite.XDataBind = lblPlatSite.GetBPMBindingString(masterTable);
        uctNoticeList.XDataBind = uctNoticeList.GetBPMBindingString(masterTable);

        var groupChairman=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        if (GetBPstation().Equals("B"))//會簽+瞭解
        {
            uceFormApply.HasUnderstand = true;
        }
        if (Request["pid"] != null && LoginUser.UserID.Equals(groupChairman))
        {
            uceFormApply.HasUnderstand = true;
            uceFormApply.HasApprove = false;
        }
        if (GetBPstation().Equals("FINISH1") && formData.FRM206.NoticeImportant.Equals("1"))
        {
            uceFormFileUpload.ReadOnly = false;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        hidBpStation.Value = GetBPstation();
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
    <script src="../../scripts/eForm/eform206.js?20230911"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <br />
                    <div class="mt=4">
                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                   
                                    <aspxform:XLabel ID="lblNoticeImportantTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">    
                                    <aspxform:XLabel ID="lblNoticeImportant" runat="server" CssClass="d-none"></aspxform:XLabel> 
                                    <aspxform:XLabel ID="lblNoticeImportantName" runat="server"></aspxform:XLabel>                                                                         
                                </td>
                            </tr>
                            <tr class="bg-white text-center" id="InternalLogin">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <aspxform:XLabel ID="lblInternalLoginTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblInternalLogin" runat="server" CssClass="d-none"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblInternalLoginName" runat="server"></aspxform:XLabel>
                                   
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <aspxform:XLabel ID="lblNoticeDateTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblNoticeDateNote1" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblNoticeDate" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblNoticeDateNote2" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidNoticeDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                            </tr>
                            </table>
                    </div>
                    <br />
                     <div class="mt=4">
                         <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="lblTopic" runat="server" />  
                                    
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                   
                                    <aspxform:XLabel ID="lblPlatNameTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="lblPlatName" runat="server" />  
                                   
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                              
                                    <aspxform:XLabel ID="lblPlatSiteTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="lblPlatSite" runat="server" /> 
                                  
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                  
                                    <aspxform:XLabel ID="lblNoticeListTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="uctNoticeList" runat="server" />                                   
                                </td>
                            </tr>
                        </table>
                    </div>
                    <input type="hidden" id="hidBpStation" runat="server">
                   
                    <br />
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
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
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}

        TOPCO.FnAttachmentsReady = function () {
            var bpStation = $("#hidBpStation").val();

            if (bpStation === 'FINISH1') {
                var NoticeImportantValue = agent.FormTablesByName.FRM206.Rows[0].NoticeImportant;
                if (NoticeImportantValue == 1) {
                    TOPCO.showAllAttachDel(false);
                }
            }
        }

		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
        });
            validateMsg = {
                 NanFile: '<%= PageLangs.Get("eform206_validate_NanFile","當申請對外申報時，申請人應附加呈現於申報平台之畫面。") %>',
             };
        </script>
    </form>
</body>
</html>
