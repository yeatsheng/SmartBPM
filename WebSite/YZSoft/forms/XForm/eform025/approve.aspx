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
        var masterTable = "FRM025";

        uceFormHeader.FormName = PageLangs.Get("eform025_FormName", "公開資訊申報簽呈");
        hidFormName.Value = PageLangs.Get("eform025_FormName", "公開資訊申報簽呈");

        lblNoticeImportantTitle.Text = PageLangs.Get("eform025_lblNoticeImportantTitle", "公開資訊種類");
        hidNoticeImportant.XDataBind = hidNoticeImportant.GetBPMBindingString(masterTable);


        lblNoticeDateTitle.Text = PageLangs.Get("eform025_lblNoticeDateTitle", "公告日期");
        hidNoticeDate.XDataBind = hidNoticeDate.GetBPMBindingString(masterTable);
        lblNoticeDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidNoticeDate.XDataBind);

        lblNoticeDateSub1.Text = PageLangs.Get("eform025_lblNoticeDateTitle_Sub1", "應於");
        lblNoticeDateSub2.Text = PageLangs.Get("eform025_lblNoticeDateTitle_Sub2", "前公告");

        lblTopicTitle.Text = PageLangs.Get("eform025_lblTopicTitle", "主旨");
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);

        lblNoticeListTitle.Text = PageLangs.Get("eform025_lblNoticeListTitle", "說明");
        lblNoticeList.XDataBind = lblNoticeList.GetBPMBindingString(masterTable);

        var formData = GetFormData<Form025Data>();
        var groupChairman = _bpmSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        lblNoticeImportantName.Text = PageLangs.Get(string.Format("eform025_ddlNoticeImportant_{0}", formData.FRM025.NoticeImportant), formData.FRM025.NoticeImportantName);
        hidOriSupervisor.XDataBind = hidOriSupervisor.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        if (Array.IndexOf(new string[] { "B" }, GetBPstation()) != -1)
        {
            uceFormApply.HasUnderstand = true;//顯示同意和瞭解按鈕
        }
        else if (groupChairman.Any(x => x.UserAccount == LoginUser.UserID))
        {
            uceFormApply.HasApprove = false;
            uceFormApply.HasUnderstand = true;//顯示瞭解按鈕
        }


        uceFormFileUpload.IsShowUploader = true;
        uceFormFileUpload.IsShowUploadTime = true;
        if (Array.IndexOf(new string[] { "", "G" }, GetBPstation()) != -1 && Array.IndexOf(new string[] { "1", "0", "3" }, formData.FRM025.NoticeImportant) != -1)
        {
            uceFormFileUpload.ReadOnly = false;

        }
        else
        {
            uceFormFileUpload.ReadOnly = true;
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
    <script src="../../scripts/eForm/eform025.js?20231207008"></script>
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

                    <div class="mt-4">
                        <%--公開資訊種類--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblNoticeImportantTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="hidNoticeImportant" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblNoticeImportantName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--公告日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblNoticeDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblNoticeDateSub1" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblNoticeDateInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidNoticeDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblNoticeDateSub2" runat="server"></aspxform:XLabel>
                            </div>
                        </div>

                    </div>

                    <div class="mt-4 mb-4">
                        <%--主旨--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB align-items-center">
                                <aspxform:XLabel ID="lblTopic" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--說明--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblNoticeListTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB align-items-center">
                                <uc3:ucHtmlText ID="lblNoticeList" runat="server" />
                            </div>
                        </div>
                    </div>

                    <table id="tbImportant" class="border border-primary mt-4 mb-4 d-none">
                        <tr>
                            <%--         <td class="td-flex fw-bold text-decoration-underline d-flex align-items-start" style="color: blue">
                                <span><%= PageLangs.Get("eform025_chkHasImportantConfirm_SubTitle1","重大訊息評估確認。請權責單位勾選：") %>  </span>
                                <aspxform:XCheckBox ID="chkHasImportantConfirm" runat="server" CssClass="d-flex checkbox-with-underline" Enabled="false" />
                            </td>--%>
                            <td id="tdImportantConfirm" class="td-flex fw-bold d-flex align-items-start">
                                <span class="text-decoration-underline" for="chkHasImportantConfirm" style="color: #006fc3">
                                    <%= PageLangs.Get("eform025_chkHasImportantConfirm_SubTitle1","重大訊息評估確認。請權責單位勾選：") %>
                                </span>
                                <span class="d-flex">
                                    <input class="form-check-input ml-1 mr-2" type="checkbox" id="chkHasImportantConfirm" name="chkHasImportantConfirm" />
                                    <span class="ml-4 text-decoration-underline" for="chkHasImportantConfirm" style="color: #006fc3">
                                        <%= PageLangs.Get("eform025_chkHasImportantConfirm_SubTitle2","已確認本次重訊申請完成下列評估。") %>
                                    </span>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td class="text-left text-break"  style="color: #006fc3">
                                <span class="text-left"><%= PageLangs.Get("eform025_chkHasImportantConfirm_SubTitle3","「本項公司決議之重大決策或發生重要事件符合臺灣證券交易所對有價證券上市公司重大訊息之查證暨公開處理程序規定，或經進一步評估重大性後，決策或事件對本公司財務、業務、股東權益或證券價格具重大影響，為此申請於法令規定時限內依規定儘速發布重大訊息」") %></span>
                            </td>
                        </tr>
                    </table>
                    <aspxform:XTextBox ID="hidOriSupervisor" runat="server" HiddenInput="true"></aspxform:XTextBox>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <%--<uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>--%>
                    <h2 class="SubTitle"><%= PageLangs.Get("eform025_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform025_label_ListText1","1.當申請重大訊息、一般訊息或新聞稿時，申請人上傳成功後，應附加呈現於公開資訊觀測站資訊畫面方可歸檔。") %></p>
                    <div class="mb-4"></div>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <style>
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -1px !important;
            }

            .td-flex {
                display: flex;
                flex-wrap: wrap;
            }
        </style>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            };
            TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();

                if (bpStation == 'G') {
                    TOPCO.showAllAttachDel(false);
                }
            }
            TOPCO.FnsReady.push(function () {
                //表單載入後事件 
                validateMsg = {
                    ddlNoticeImportantValue: '<%= PageLangs.Get("eform025_validate_ddlNoticeImportant", "公開資訊種類為必填！") %>',
                    dtpNoticeDateValue: '<%= PageLangs.Get("eform025_validate_dtpNoticeDate", "公告日期為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform025_validate_txtTopic", "主旨為必填！") %>',
                    txtNoticeListValue: '<%= PageLangs.Get("eform025_validate_txtNoticeListValue", "說明為必填！") %>',

                    atcAsNoTitleValue: '<%= PageLangs.Get("eform025_validate_atcAsNoTitleValue", "申請人上傳成功後，應附加呈現於公開資訊觀測站資訊畫面方可歸檔。") %>',
                    ddlAsType_1_Value: '<%= PageLangs.Get("eform025_validate_ddlAsType_1_Value", "重訊申請發布前，請確認已完成符合法規要求或具重大性之檢視。若完成，請勾選確認。") %>',
                    ddlAsType_2_Value: '<%= PageLangs.Get("eform025_validate_ddlAsType_2_Value", "當申請重大訊息、一般訊息或新聞稿時，申請人應附加呈現於公開資訊觀測站資訊畫面。") %>',

                };
                $('input[name=chkHasImportantConfirm]').parent().parent().find('span').removeClass('yz-xform-field-disabled');
                $('input[name=chkHasImportantConfirm]').parent().parent().find('label').attr('style', 'pointer-events:none;');

                if (agent['FormTablesByName']['FRM025'].Rows.length > 0) {
                    var valNoticeImportant = agent.FormTablesByName['FRM025'].Rows[0].NoticeImportant
                    if (valNoticeImportant == '1') {
                        $('#tbImportant').removeClass('d-none');
                    } else {
                        $('#tbImportant').addClass('d-none');
                    }
                }

                if (agent['FormTablesByName']['FRM025'].Rows.length > 0) {
                    initHasImportantConfirmData(agent['FormTablesByName']['FRM025'].Rows, true);
                }
            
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
