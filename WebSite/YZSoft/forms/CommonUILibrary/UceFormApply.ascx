<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" ClientIDMode="Static" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row pb-3" id="divRemind" runat="server" visible="false">
    <div class="col-12">
        <input type="checkbox" id="chkReminds" onclick="setReminds(this);" />
        <label for="chkReminds"><%= PageLangs.Get("EForm_FormApply_Msg_1", "表單歸檔後，請通知我。") %></label>
        <aspxform:XTextBox ID="hidFinishRemiderJson" runat="server" HiddenInput="true" XDataBind="BPMFORMDBConnString:APP_EFORM_COMMON.FinishRemiderJson"></aspxform:XTextBox>
    </div>
</div>
<div class="Btns pb-1">
    <button type="button" id="btnAppendSigns" name="btnAppendSigns" class="btnAll btn d-none" onclick="btnAppendSignsClick(this);"><%= PageLangs.Get("uceformapply_btnAppendSigns", "加簽") %></button>    
    <button type="button" id="btnDelete" name="btnDelete" runat="server" class="btnAll d-none" onclick="doDeleteForm();"><%= PageLangs.Get("Delete", "刪除") %></button>
</div>
<div class="action-buttons">
    <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server" CssClass="d-none"></aspxform:XDropDownList>
    <asp:ImageButton ID="Custom_Resend_XButton" runat="server" ImageUrl="../images/eform/form_icon_resend.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Approve_XButton" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Agree_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree.gif" OnClientClick="return Approve(this,true);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_Understand_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree3.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_ReportTo_XButton" runat="server" ImageUrl="../images/eform/form_icon_mboupto.gif" OnClientClick="return Approve(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_RecedeBack_XButton" runat="server" ImageUrl="../images/eform/form_icon_reject.gif" OnClientClick="return RecedeBack(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="Custom_PostSaveDraft_XButton" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" OnClientClick="return PostSave(this);" CssClass="d-none pr-4" />
    <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="backTo();" />
</div>
<div class="w-100 text-center d-none" id="divRecedeBack">
    <span id="lblDesignatedReturnee"><%= PageLangs.Get("DesignatedReturnee","指定退件人：") %></span>
    <aspxform:XDropDownList ID="Custom_RecedeBack_XDropDownList" runat="server" CssClass="w-25"></aspxform:XDropDownList>
</div>
<div class="FBtn">
    <button type="button" id="btnPrint" name="btnPrint" runat="server" class="btnPrint d-none" onclick="TOPCO.print();">
        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-printer-fill" viewBox="0 0 16 16">
            <path d="M5 1a2 2 0 0 0-2 2v1h10V3a2 2 0 0 0-2-2H5zm6 8H5a1 1 0 0 0-1 1v3a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1v-3a1 1 0 0 0-1-1z"/>
            <path d="M0 7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v3a2 2 0 0 1-2 2h-1v-2a2 2 0 0 0-2-2H5a2 2 0 0 0-2 2v2H2a2 2 0 0 1-2-2V7zm2.5 1a.5.5 0 1 0 0-1 .5.5 0 0 0 0 1z"/>
          </svg>
    </button>
</div>
<script>
    agent.on({
        ready: function () {
            YZSoft.TOPCO.PREFIX = "uceFormApply";

            var $hidFinishRemiderJson = $('div[id*="hidFinishRemiderJson"] input');
            if ($hidFinishRemiderJson.length > 0 && $hidFinishRemiderJson.val() != '') {
                try {
                    var data = data = TOPCO.jsonStringToObj($hidFinishRemiderJson.val());
                    var matchData = data.filter(function (x) { return agent.StepName == x.stepName && YZSoft.LoginUser.Account == x.userId });
                    if (matchData.length > 0) $('#chkReminds').attr('checked', true);
                } catch (e) {

                }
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

        if (TOPCO.getUrlParams().pid !== undefined) {
            //已經進流程的表單，就用BPM的儲存功能處理資料
            Ext.each(window.frameElement.containerPanel.ownerCt.ownerCt.toolbar.items.items, function (targetBtn, index, countriesItSelf) {
                if (targetBtn.config.iconCls == 'yz-glyph yz-glyph-save') {
                    btn = targetBtn;
                }
            });
        }

        if (btn) {
            TOPCO.isFromPostSave = true;
            TOPCO.showLoading();
            btn.click();
        }

        return false;
    }

    RecedeBack = function (btn_ele) {

        if (YZSoft.TOPCO.HiddenPostResultMessage === false && !confirm('<%= PageLangs.Get("EForm_FormApprove_Msg_1", "注意:您確定要退件嗎?") %>')) return false;

        var $txtComment = $('#uceFormComment_txtComment');
        YZSoft.TOPCO.RecedeComment = $txtComment.val();
        if (YZSoft.TOPCO.RecedeComment == '') YZSoft.TOPCO.RecedeComment = ' ';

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

    function backTo() {
        var matchCookies = decodeURIComponent(document.cookie).split(';').filter(function (c) { return c.indexOf('INBOX_QUERY=') >= 0 });

        if (matchCookies.length == 0) {
            TOPCO.gotoInBox();
            return;
        }

        var matchItems = matchCookies[0].split('&').filter(function (p) { return p.indexOf('Type=') == 0 });
        if (matchItems.length == 0) {
            TOPCO.gotoInBox();
            return;
        }

        var inboxType = matchItems[0].replaceAll('Type=', '');
        TOPCO.gotoInBox(inboxType);
    }

    function setReminds(obj) {
        var $chk = $(obj);
        var isCheck = $chk.is(':checked');
        var $hidFinishRemiderJson = $('div[id*="hidFinishRemiderJson"] input');
        var reminderJson = $hidFinishRemiderJson.val();
        var handlerData = {
            stepName: agent.StepName,
            userId: YZSoft.LoginUser.Account,
            isRemind: false
        };
        if (reminderJson === '') {

            if (!isCheck) return;

            var data = [];
            data.push(handlerData);
            agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson = JSON.stringify(data);
            $hidFinishRemiderJson.val(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson);
            return;
        }

        try {
            var data = data = TOPCO.jsonStringToObj(reminderJson);
            data = data.filter(function (x) { return !(handlerData.stepName == x.stepName && handlerData.userId == x.userId) });

            if (!isCheck) {
                agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson = data.length != 0 ? JSON.stringify(data) : '';
                $hidFinishRemiderJson.val(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson);
                return;
            }

            data.push(handlerData);
            agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson = JSON.stringify(data);
            $hidFinishRemiderJson.val(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FinishRemiderJson);
            return;

        } catch (e) {

        }
    }
</script>
