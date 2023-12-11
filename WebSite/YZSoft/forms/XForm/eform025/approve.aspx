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
        var d1Table = "FRM025_D1";
        //var srv = new FRM025Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform025_FormName", "資產異動簽呈");
        hidFormName.Value = PageLangs.Get("eform025_FormName", "資產異動簽呈");

        lblNoticeImportantTitle.Text = PageLangs.Get("eform025_lblNoticeImportantTitle", "公開資訊種類");

        //ddlNoticeImportant.Items.Add(new ListItem("", ""));
        //ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform025_ddlNoticeImportant_{0}", "1"), "重大訊息"), "1"));
        //ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform025_ddlNoticeImportant_{0}", "0"), "一般訊息"), "0"));
        //ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform025_ddlNoticeImportant_{0}", "3"), "新聞稿"), "2"));
        //ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform025_ddlNoticeImportant_{0}", "2"), "外部媒體報導"), "3"));
        //ddlNoticeImportant.XDataBind = ddlNoticeImportant.GetBPMBindingString(masterTable);

        lblNoticeImportantName.XDataBind = lblNoticeImportantName.GetBPMBindingString(masterTable);

        //lblNoticeImportantName.HiddenExpress = string.Format("javascript('NoticeImportantChange',{0})", ddlNoticeImportant.XDataBind);


        lblNoticeDateTitle.Text = PageLangs.Get("eform025_lblNoticeDateTitle", "公告日期");
        hidNoticeDate.XDataBind = hidNoticeDate.GetBPMBindingString(masterTable);
        lblNoticeDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidNoticeDate.XDataBind);

        lblNoticeDateMSG1.Text = PageLangs.Get("eform025_lblNoticeDateTitle", "應於");
        lblNoticeDateMSG2.Text = PageLangs.Get("eform025_lblNoticeDateTitle", "前公告");

        lblTopicTitle.Text = PageLangs.Get("eform025_lblTopicTitle", "主旨");
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);

        lblNoticeListTitle.Text = PageLangs.Get("eform025_lblNoticeListTitle", "說明");
        lblNoticeList.XDataBind = lblNoticeList.GetBPMBindingString(masterTable);

        chkHasImportantConfirm.XDataBind = chkHasImportantConfirm.GetBPMBindingString(masterTable);
        chkHasImportantConfirm.HiddenExpress = string.Format("javascript('HasImportantConfirm',{0})", chkHasImportantConfirm.XDataBind);


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        //if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        //{

        //}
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
    <script src="../../scripts/eForm/eform025.js?20231207001"></script>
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
                                <aspxform:XDropDownList ID="ddlNoticeImportant" runat="server" CssClass="w-50 d-none">
                                </aspxform:XDropDownList>
                                <aspxform:XLabel ID="lblNoticeImportantName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--公告日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblNoticeDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblNoticeDateMSG1" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblNoticeDateInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidNoticeDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblNoticeDateMSG2" runat="server"></aspxform:XLabel>
                            </div>
                        </div>

                    </div>

                    <div class="mt-4 mb-4">
                        <%--主旨--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblTopic" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--說明--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblNoticeListTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="lblNoticeList" runat="server" />
                            </div>
                        </div>
                    </div>

                    <table id="tbImportant" class="border border-primary mt-4 mb-4">
                        <tr>
                            <%--<td class="d-flex align-items-start text-break fw-bold text-decoration-underline">--%>
                            <td class="td-flex fw-bold text-decoration-underline" style="color: blue">
                                <%-- <div class="d-flex flex-nowrap" style="color: blue">--%>

                                <span class="d-flex align-items-start"><%= PageLangs.Get("eform025_label_SubTitle","重大訊息評估確認。請權責單位勾選：") %>
                                </span>
                                <aspxform:XCheckBox ID="chkHasImportantConfirm" runat="server" CssClass="d-flex align-items-start d-flex align-items-center checkbox-label " />
                                <span class="d-flex align-items-start"><%= PageLangs.Get("eform025_label_SubTitle","已確認本次重訊申請完成下列評估。") %></span>

                                <%--   </div>--%>
                            </td>
                        </tr>
                        <tr>
                            <td class="text-left text-break text-primary">
                                <span class="text-left"><%= PageLangs.Get("eform025_label_SubTitle","「本項公司決議之重大決策或發生重要事件符合臺灣證券交易所對有價證券上市公司重大訊息之查證暨公開處理程序規定，或經進一步評估重大性後，決策或事件對本公司財務、業務、股東權益或證券價格具重大影響，為此申請於法令規定時限內依規定儘速發布重大訊息」") %></span>
                            </td>
                        </tr>
                    </table>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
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
            .td-flex {
                display: flex;
                flex-wrap: wrap;
            }
            /*.checkbox-with-underline {
            border-bottom: 2px solid blue;*/ /* 底线的样式，可以根据需要调整颜色、宽度等 */
            /*padding-bottom: -2px;*/ /* 负值让下划线往上移动
        } */
            /* 自定义样式 */
            .checkbox-label {
                display: inline-block;
                border-bottom: 2px solid blue; /* 底线颜色和样式 */
                margin-bottom: 2.8px; /* 调整底线和 checkbox 之间的间距 */
                width: 101%;
            }

            /*.checkbox-label {
                position: relative;
                display: inline-block;
                margin-bottom: 5px;*/ /* 调整底线和 checkbox 之间的间距 */
            /*}*/

            /*.checkbox-label input::after {
                    content: '';
                    position: absolute;
                    left: 0;
                    right: 0;
                    top: 100%;
                    width: 100%;
                    height: 1.5px;
                    background-color: blue;*/ /* 底线颜色 */
            /*}*/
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

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm();
                validateMsg = {
                    ddlNoticeImportantValue: '<%= PageLangs.Get("eform025_validate_ddlNoticeImportant", "公開資訊種類為必填！") %>',
                    dtpNoticeDateValue: '<%= PageLangs.Get("eform025_validate_dtpNoticeDate", "公告日期為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform025_validate_txtTopic", "主旨為必填！") %>',
                    txtNoticeListValue: '<%= PageLangs.Get("eform025_validate_txtNoticeListValue", "說明為必填！") %>',

                    atcAsNoTitleValue: '<%= PageLangs.Get("eform025_validate_atcAsNoTitleValue", "申請人上傳成功後，應附加呈現於公開資訊觀測站資訊畫面方可歸檔。") %>',
                    ddlAsType_1_Value: '<%= PageLangs.Get("eform025_validate_ddlAsType_1_Value", "重訊申請發布前，請確認已完成符合法規要求或具重大性之檢視。若完成，請勾選確認。") %>',
                    ddlAsType_2_Value: '<%= PageLangs.Get("eform025_validate_ddlAsType_2_Value", "當申請重大訊息、一般訊息或新聞稿時，申請人應附加呈現於公開資訊觀測站資訊畫面。") %>',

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
