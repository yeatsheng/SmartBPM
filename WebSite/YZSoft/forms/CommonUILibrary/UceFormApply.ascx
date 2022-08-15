<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" ClientIDMode="Static" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row" runat="server" id="dibRemind" visible="false">
    <div class="col-12">
        <asp:CheckBox ID="chkReminds" runat="server" AutoPostBack="false" CssClass="s9lh14ls1" Text="表單歸檔後，請通知我。" />
    </div>
</div>

<div id="divPrint" runat="server" class="d-none">
    <button type="button" onclick="TOPCO.print();">print test</button>
</div>

<div class="action-buttons">
    <div class="btnAppendSigns pr-4" id="divbtnAppendSigns">
        <button type="button" id="btnAppendSigns" class="btn d-none" onclick="btnAppendSignsClick(this);">
            <%= PageLangs.Get("uceformapply_btnAppendSigns", "加簽") %>
        </button>
    </div>
    <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server" CssClass="d-none"></aspxform:XDropDownList>
    <asp:ImageButton ID="Custom_Approve_XButton" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Agree_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Understand_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree3.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_ReportTo_XButton" runat="server" ImageUrl="../images/eform/form_icon_mboupto.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_RecedeBack_XButton" runat="server" ImageUrl="../images/eform/form_icon_reject.gif" OnClientClick="return RecedeBack(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_PostSaveDraft_XButton" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" OnClientClick="return PostSaveDraft(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="TOPCO.gotoInBox();" />
</div>
<script>
    agent.on({
        ready: function () {
            YZSoft.TOPCO.PREFIX = "uceFormApply";

            var $btnAppendSigns = $('#btnAppendSigns');
            var commentsPanel = TOPCO.getOwnerCt().commentsPanel;
            if (commentsPanel !== undefined && $(commentsPanel.btnConsign.ariaEl).attr('aria-disabled') === 'false') $btnAppendSigns.removeClass('d-none');
        },
        afterSaveDraft: function (params, success, fail) {
            if (TOPCO.isSimulationMode() === true) {
                //開遮罩
                TOPCO.gotoInBox();
            }
        }
    });

    PostSaveDraft = function (btn_ele) {

        if (!YZSoft.TOPCO.Custom_initComplete) return;

        var btn = YZSoft.TOPCO.getPostSaveDraftButton();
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
</script>
