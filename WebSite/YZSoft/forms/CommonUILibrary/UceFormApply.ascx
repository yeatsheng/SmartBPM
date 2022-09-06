<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" ClientIDMode="Static" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row" runat="server" id="dibRemind" visible="false">
    <div class="col-12">
        <asp:CheckBox ID="chkReminds" runat="server" AutoPostBack="false" CssClass="s9lh14ls1" Text="表單歸檔後，請通知我。" />
    </div>
</div>
<div class="Btns">
    <button type="button" id="btnAppendSigns" class="btnAppendSigns btn d-none" onclick="btnAppendSignsClick(this);"><%= PageLangs.Get("uceformapply_btnAppendSigns", "加簽") %></button>
    <button type="button" id="btnPrint" runat="server" class="d-none" onclick="TOPCO.print();"><%= PageLangs.Get("Print", "列印") %></button>
    <button type="button" id="btnDelete" runat="server" class="d-none" onclick="doDeleteForm();"><%= PageLangs.Get("Delete", "刪除") %></button>
</div>
<div class="action-buttons">
    <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server" CssClass="d-none"></aspxform:XDropDownList>
    <asp:ImageButton ID="Custom_Resend_XButton" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Approve_XButton" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Agree_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Understand_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree3.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_ReportTo_XButton" runat="server" ImageUrl="../images/eform/form_icon_mboupto.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_RecedeBack_XButton" runat="server" ImageUrl="../images/eform/form_icon_reject.gif" OnClientClick="return RecedeBack(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_PostSaveDraft_XButton" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" OnClientClick="return PostSave(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="TOPCO.gotoInBox('TEMP');" />
</div>
<script>
    agent.on({
        ready: function () {
            YZSoft.TOPCO.PREFIX = "uceFormApply";

            var $btnAppendSigns = $('#btnAppendSigns');
            var commentsPanel = TOPCO.getOwnerCt().commentsPanel;
            if (commentsPanel !== undefined && $(commentsPanel.btnConsign.ariaEl).attr('aria-disabled') === 'false') $btnAppendSigns.removeClass('d-none');

            var isReject = TOPCO.getUrlParams().tid !== undefined && agent.StepName === '開始';
            var isTemp = TOPCO.getUrlParams().did !== undefined;

            if (isReject) {
                $('#<%= Custom_Resend_XButton%>').removeClass('d-none');
                $('#<%= Custom_Approve_XButton%>').remove();
            }

            if (isReject || isTemp) {
                $('#<%= btnDelete.ClientID %>').removeClass('d-none');
            }
        },
        afterSave: function (actioName, result) {

            if (TOPCO.isSimulationMode() === true) return true;

            var inboxType = actioName == 'SaveDraft' ? 'TEMP' : undefined;

            if (result.success === true) {
                TOPCO.showLoading();
                TOPCO.gotoInBox(inboxType);
            }
        }
    });

    PostSave = function (btn_ele) {


        if (!YZSoft.TOPCO.Custom_initComplete) return;

        var btn = YZSoft.TOPCO.getPostSaveDraftButton();

        if (TOPCO.getUrlParams().tid !== undefined) {
            //已經進流程的表單，就用BPM的儲存功能處理資料
            Ext.each(window.frameElement.containerPanel.ownerCt.ownerCt.toolbar.items.items, function (targetBtn, index, countriesItSelf) {
                if (targetBtn.config.iconCls == 'yz-glyph yz-glyph-save') {
                    btn = targetBtn;
                }
            });
        }

        if (btn) {
            TOPCO.showLoading();
            btn.click();
        }

        return false;
    }

    RecedeBack = function (btn_ele) {

        if (!confirm('<%= PageLangs.Get("EForm_FormApprove_Msg_1", "注意:您確定要退件嗎?") %>')) return false;

        if (!window.frameElement.containerPanel.ownerCt.ownerCt.menuRecedeBack.disabled) {
            YZSoft.TOPCO.Custom_RecedeBack_Function(this);
            return false;
        }

        YZSoft.TOPCO.Custom_RecedeRestart_Function(this);
        return false;
    }

    Approve = function (btn_ele, ext) {

        if (!YZSoft.TOPCO.Custom_initComplete) return false;

        var postBtnIndex = btn_ele.alt;
        if (postBtnIndex == '') {
            if (ext === true) postBtnIndex = agent.tryGetChechedEle(YZSoft.TOPCO.Custom_PostButtonList_XDropDownList).getValue();
            else return false;
        }

        TOPCO.showLoading();
        if (postBtnIndex == 'DirectSend') {
            window.frameElement.containerPanel.ownerCt.ownerCt.btnDirectSend.click();
            return false;
        }

        window.frameElement.containerPanel.ownerCt.ownerCt.optButtons[postBtnIndex].click();
        return false;
    }

    function btnAppendSignsClick(obj) {
        var ct = TOPCO.getOwnerCt();
        var commentsPanel = ct.commentsPanel;
        var $comment = $(commentsPanel.edtComments.bodyEl.dom).parent();

        $comment.addClass('d-none');
        $comment.prev().addClass('d-none');

        ct.btnComments.click();
        commentsPanel.btnConsign.click();
    }

    function doDeleteForm() {
        TOPCO.confirm('<%= PageLangs.Get("Confirm DeleteForm","確認刪除表單?") %>', function (isConfirm) {

            if (!isConfirm) return;

            var postData = {
                taskid: TOPCO.getUrlParams().tid,
                dfaftid: TOPCO.getUrlParams().did
            };
            var data = TOPCO.ajax('../../Handlers/Shared.ashx?method=DeleteForm', postData);

            if (data == null || data.success == false) return;

            var inboxType = postData.dfaftid !== undefined ? 'TEMP' : undefined;
            TOPCO.alert('<%= PageLangs.Get("DeleteOK","刪除成功") %>', function () {
                TOPCO.showLoading();
                TOPCO.gotoInBox(inboxType);
            });
        });
    }
</script>
