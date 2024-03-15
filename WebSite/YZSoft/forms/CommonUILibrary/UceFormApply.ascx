<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" ClientIDMode="Static" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row pb-3" id="divRemind" runat="server" visible="false">
    <div class="col-12">
        <input type="checkbox" id="chkReminds" onclick="setReminds(this);" />
        <label for="chkReminds"><%= PageLangs.Get("EForm_FormApply_Msg_1", "表單歸檔後，請通知我。") %></label>
        <aspxform:XTextBox ID="hidFinishRemiderJson" runat="server" HiddenInput="true" XDataBind="BPMFORMDBConnString:APP_EFORM_COMMON.FinishRemiderJson"></aspxform:XTextBox>
    </div>
</div>
<div class="row">
    <div class="col-4">
        <div class="Btns">
            <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server" CssClass="d-none"></aspxform:XDropDownList>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_Approve_XButton" onclick="return Approve(this,true);" data-type="apply">
                <%= PageLangs.Get("ApplySend", "送件") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-send" viewBox="0 0 16 16">
                    <path d="M15.854.146a.5.5 0 0 1 .11.54l-5.819 14.547a.75.75 0 0 1-1.329.124l-3.178-4.995L.643 7.184a.75.75 0 0 1 .124-1.33L15.314.037a.5.5 0 0 1 .54.11ZM6.636 10.07l2.761 4.338L14.13 2.576 6.636 10.07Zm6.787-8.201L1.591 6.602l4.339 2.76 7.494-7.493Z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_Agree_XButton" onclick="return beforeApprove(this,true);">
                <%= PageLangs.Get("Agree", "同意") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-lg" viewBox="0 0 16 16">
                    <path d="M12.736 3.97a.733.733 0 0 1 1.047 0c.286.289.29.756.01 1.05L7.88 12.01a.733.733 0 0 1-1.065.02L3.217 8.384a.757.757 0 0 1 0-1.06.733.733 0 0 1 1.047 0l3.052 3.093 5.4-6.425a.247.247 0 0 1 .02-.022Z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_Understand_XButton" onclick="return beforeApprove(this);">
                <%= PageLangs.Get("Understand", "瞭解") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-hand-index-thumb" viewBox="0 0 16 16">
                    <path d="M6.75 1a.75.75 0 0 1 .75.75V8a.5.5 0 0 0 1 0V5.467l.086-.004c.317-.012.637-.008.816.027.134.027.294.096.448.182.077.042.15.147.15.314V8a.5.5 0 0 0 1 0V6.435l.106-.01c.316-.024.584-.01.708.04.118.046.3.207.486.43.081.096.15.19.2.259V8.5a.5.5 0 1 0 1 0v-1h.342a1 1 0 0 1 .995 1.1l-.271 2.715a2.5 2.5 0 0 1-.317.991l-1.395 2.442a.5.5 0 0 1-.434.252H6.118a.5.5 0 0 1-.447-.276l-1.232-2.465-2.512-4.185a.517.517 0 0 1 .809-.631l2.41 2.41A.5.5 0 0 0 6 9.5V1.75A.75.75 0 0 1 6.75 1zM8.5 4.466V1.75a1.75 1.75 0 1 0-3.5 0v6.543L3.443 6.736A1.517 1.517 0 0 0 1.07 8.588l2.491 4.153 1.215 2.43A1.5 1.5 0 0 0 6.118 16h6.302a1.5 1.5 0 0 0 1.302-.756l1.395-2.441a3.5 3.5 0 0 0 .444-1.389l.271-2.715a2 2 0 0 0-1.99-2.199h-.581a5.114 5.114 0 0 0-.195-.248c-.191-.229-.51-.568-.88-.716-.364-.146-.846-.132-1.158-.108l-.132.012a1.26 1.26 0 0 0-.56-.642 2.632 2.632 0 0 0-.738-.288c-.31-.062-.739-.058-1.05-.046l-.048.002zm2.094 2.025z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_ReportTo_XButton" onclick="return Approve(this);">
                <%= PageLangs.Get("Upto", "上呈") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-capslock" viewBox="0 0 16 16">
                    <path fill-rule="evenodd" d="M7.27 1.047a1 1 0 0 1 1.46 0l6.345 6.77c.6.638.146 1.683-.73 1.683H11.5v1a1 1 0 0 1-1 1h-5a1 1 0 0 1-1-1v-1H1.654C.78 9.5.326 8.455.924 7.816L7.27 1.047zM14.346 8.5 8 1.731 1.654 8.5H4.5a1 1 0 0 1 1 1v1h5v-1a1 1 0 0 1 1-1h2.846zm-9.846 5a1 1 0 0 1 1-1h5a1 1 0 0 1 1 1v1a1 1 0 0 1-1 1h-5a1 1 0 0 1-1-1v-1zm6 0h-5v1h5v-1z" />
                </svg>
            </button>
            <button class="btnicon d-none" type="button" id="btnDelete" onclick="doDeleteForm();">
                <%= PageLangs.Get("Delete", "刪除") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-trash" viewBox="0 0 16 16">
                    <path d="M5.5 5.5A.5.5 0 0 1 6 6v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm2.5 0a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5zm3 .5a.5.5 0 0 0-1 0v6a.5.5 0 0 0 1 0V6z" />
                    <path fill-rule="evenodd" d="M14.5 3a1 1 0 0 1-1 1H13v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V4h-.5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1H6a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1h3.5a1 1 0 0 1 1 1v1zM4.118 4 4 4.059V13a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1V4.059L11.882 4H4.118zM2.5 3V2h11v1h-11z" />
                </svg>
            </button>
        </div>
    </div>
    <div class="col-4">
        <div class="Btns">
            <button runat="server" class="btnicon d-none" type="button" id="Custom_Resend_XButton" onclick="return Approve(this,true);">
                <%= PageLangs.Get("Resend", "重送") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-arrow-repeat" viewBox="0 0 16 16">
                    <path d="M11.534 7h3.932a.25.25 0 0 1 .192.41l-1.966 2.36a.25.25 0 0 1-.384 0l-1.966-2.36a.25.25 0 0 1 .192-.41zm-11 2h3.932a.25.25 0 0 0 .192-.41L2.692 6.23a.25.25 0 0 0-.384 0L.342 8.59A.25.25 0 0 0 .534 9z" />
                    <path fill-rule="evenodd" d="M8 3c-1.552 0-2.94.707-3.857 1.818a.5.5 0 1 1-.771-.636A6.002 6.002 0 0 1 13.917 7H12.9A5.002 5.002 0 0 0 8 3zM3.1 9a5.002 5.002 0 0 0 8.757 2.182.5.5 0 1 1 .771.636A6.002 6.002 0 0 1 2.083 9H3.1z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_PostSaveDraft_XButton" onclick="return PostSave(this);">
                <%= PageLangs.Get("Draft", "暫存") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-archive" viewBox="0 0 16 16">
                    <path d="M0 2a1 1 0 0 1 1-1h14a1 1 0 0 1 1 1v2a1 1 0 0 1-1 1v7.5a2.5 2.5 0 0 1-2.5 2.5h-9A2.5 2.5 0 0 1 1 12.5V5a1 1 0 0 1-1-1V2zm2 3v7.5A1.5 1.5 0 0 0 3.5 14h9a1.5 1.5 0 0 0 1.5-1.5V5H2zm13-3H1v2h14V2zM5 7.5a.5.5 0 0 1 .5-.5h5a.5.5 0 0 1 0 1h-5a.5.5 0 0 1-.5-.5z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="Custom_RecedeBack_XButton" onclick="return RecedeBack(this);">
                <%= PageLangs.Get("Reject", "退件") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-x-lg" viewBox="0 0 16 16">
                    <path d="M2.146 2.854a.5.5 0 1 1 .708-.708L8 7.293l5.146-5.147a.5.5 0 0 1 .708.708L8.707 8l5.147 5.146a.5.5 0 0 1-.708.708L8 8.707l-5.146 5.147a.5.5 0 0 1-.708-.708L7.293 8 2.146 2.854Z" />
                </svg>
            </button>
            <button runat="server" class="btnicon d-none" type="button" id="btnAppendSigns" onclick="btnAppendSignsClick(this);">
                <%= PageLangs.Get("uceformapply_btnAppendSigns", "加簽") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-vector-pen" viewBox="0 0 16 16">
                    <path fill-rule="evenodd" d="M10.646.646a.5.5 0 0 1 .708 0l4 4a.5.5 0 0 1 0 .708l-1.902 1.902-.829 3.313a1.5 1.5 0 0 1-1.024 1.073L1.254 14.746 4.358 4.4A1.5 1.5 0 0 1 5.43 3.377l3.313-.828L10.646.646zm-1.8 2.908-3.173.793a.5.5 0 0 0-.358.342l-2.57 8.565 8.567-2.57a.5.5 0 0 0 .34-.357l.794-3.174-3.6-3.6z" />
                    <path fill-rule="evenodd" d="M2.832 13.228 8 9a1 1 0 1 0-1-1l-4.228 5.168-.026.086.086-.026z" />
                </svg>
            </button>
        </div>
    </div>
    <div class="col-4">
        <div class="Btns">
            <button runat="server" class="btnAll" type="button" id="ibtnBack" onclick="backTo(this);">
                <%= PageLangs.Get("BackToInbox", "回收件匣") %>
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-reply" viewBox="0 0 16 16">
                    <path d="M6.598 5.013a.144.144 0 0 1 .202.134V6.3a.5.5 0 0 0 .5.5c.667 0 2.013.005 3.3.822.984.624 1.99 1.76 2.595 3.876-1.02-.983-2.185-1.516-3.205-1.799a8.74 8.74 0 0 0-1.921-.306 7.404 7.404 0 0 0-.798.008h-.013l-.005.001h-.001L7.3 9.9l-.05-.498a.5.5 0 0 0-.45.498v1.153c0 .108-.11.176-.202.134L2.614 8.254a.503.503 0 0 0-.042-.028.147.147 0 0 1 0-.252.499.499 0 0 0 .042-.028l3.984-2.933zM7.8 10.386c.068 0 .143.003.223.006.434.02 1.034.086 1.7.271 1.326.368 2.896 1.202 3.94 3.08a.5.5 0 0 0 .933-.305c-.464-3.71-1.886-5.662-3.46-6.66-1.245-.79-2.527-.942-3.336-.971v-.66a1.144 1.144 0 0 0-1.767-.96l-3.994 2.94a1.147 1.147 0 0 0 0 1.946l3.994 2.94a1.144 1.144 0 0 0 1.767-.96v-.667z" />
                </svg>
            </button>
        </div>
    </div>
</div>
<div class="w-100 text-center pt-2 d-none" id="divRecedeBack">
    <span id="lblDesignatedReturnee"><%= PageLangs.Get("DesignatedReturnee","指定退件人：") %></span>
    <aspxform:XDropDownList ID="Custom_RecedeBack_XDropDownList" runat="server" CssClass="w-25"></aspxform:XDropDownList>
</div>
<div class="FBtn">
    <button type="button" id="btnPrint" name="btnPrint" runat="server" class="btnPrint d-none" onclick="TOPCO.print();">
        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-printer-fill" viewBox="0 0 16 16">
            <path d="M5 1a2 2 0 0 0-2 2v1h10V3a2 2 0 0 0-2-2H5zm6 8H5a1 1 0 0 0-1 1v3a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1v-3a1 1 0 0 0-1-1z" />
            <path d="M0 7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v3a2 2 0 0 1-2 2h-1v-2a2 2 0 0 0-2-2H5a2 2 0 0 0-2 2v2H2a2 2 0 0 1-2-2V7zm2.5 1a.5.5 0 1 0 0-1 .5.5 0 0 0 0 1z" />
        </svg>
    </button>
</div>
<script>
    TOPCO.isValidateRecedeBackReason = '<%= IsValidateRecedeBackReason %>'.toLowerCase() === true.toString();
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

            validateInputSizeText = '<%= PageLangs.Get("validateInputSizeText", "以下資料長度超出限制，請調整輸入內容") %>';
            hintInputSizeText = '<%= PageLangs.Get("hintInputSizeText", "上限字數") %>';
            hintUploadingText = '<%= PageLangs.Get("hintUploadingText", "檔案上傳中，請稍後") %>';
        },
        afterSave: function (actioName, result) {

            var isGoToInBoxAfterSave = '<%= IsGoToInBoxAfterSave %>'.toLowerCase() == true.toLocaleString();

            if (TOPCO.isSimulationMode() === true || isGoToInBoxAfterSave === false) return true;

            var inboxType = actioName == 'SaveDraft' ? 'TEMP' : undefined;
            if (result.success === true && (TOPCO.isDoneToInBox === undefined || TOPCO.isDoneToInBox === true)) {
                TOPCO.showLoading();
                TOPCO.gotoInBox(inboxType);
            }
        }
    });

    PostSave = function (btn_ele, isDoneToInBox) {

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

            if (isDoneToInBox !== undefined) TOPCO.isDoneToInBox = isDoneToInBox;

            btn.click();
        }

        return false;
    }

    RecedeBack = function (btn_ele) {

        if (typeof (TOPCO.FnBeforeRecede) === 'function' && TOPCO.FnBeforeRecede() === false) return false;
        if (YZSoft.TOPCO.HiddenPostResultMessage === false && !confirm('<%= PageLangs.Get("EForm_FormApprove_Msg_1", "注意:您確定要退件嗎?") %>')) return false;

        var $txtComment = $('#uceFormComment_txtComment');
        if (TOPCO.isValidateRecedeBackReason === true && $txtComment.val().trim().length === 0) {
            alert('<%= PageLangs.Get("EForm_FormApprove_Msg_4", "退件必須寫意見才可退件!") %>');
            return false;
        }
        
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
        if ($(btn_ele).data('type') == 'apply') {
            //申請發單回收件匣不用暫存紀錄
            localStorage.setItem('CLEAR_INBOX_RECORD', 'Y');
            localStorage.removeItem('INBOX_SCROLL_Y');
        }

        if (!YZSoft.TOPCO.Custom_initComplete) return false;

        var postBtnIndex = btn_ele.alt;
        if (postBtnIndex == '' || postBtnIndex === undefined) {
            if (ext === true) postBtnIndex = agent.tryGetChechedEle(YZSoft.TOPCO.Custom_PostButtonList_XDropDownList).getValue();
            else {
                if (window.frameElement.containerPanel.ownerCt.ownerCt.btnDirectSend !== undefined) {
                    TOPCO.showLoading();
                    window.frameElement.containerPanel.ownerCt.ownerCt.btnDirectSend.click();
                }
                return false
            };
        }

        TOPCO.showLoading();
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

            var urlParams = TOPCO.getUrlParams();
            var postData = {
                taskid: urlParams.tid,
                stepid: urlParams.pid,
                dfaftid: urlParams.did
            };
            var data = TOPCO.ajax('../../Handlers/Shared.ashx?method=DeleteForm', postData);

            if (data == null) return;
            if (data.success == false) {
                TOPCO.alert(data.msg);
                return;
            }

            var inboxType = postData.dfaftid !== undefined ? 'TEMP' : undefined;
            TOPCO.alert(data.msg, function () {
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

        var matchItems = matchCookies[0].trimLeft().replace('INBOX_QUERY=', '').split('&').filter(function (p) { return p.indexOf('Type=') == 0 });
        if (matchItems.length == 0) {
            TOPCO.gotoInBox();
            return;
        }

        var inboxType = matchItems[0].replaceAll('Type=', '');

        TOPCO.showLoading(true);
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

    function beforeApprove(obj) {

        var isShowChairmanFonfirm = '<%= IsShowGroupManConfirm %>'.toLowerCase() == true.toLocaleString();
        if (!isShowChairmanFonfirm) return Approve(obj);

        if ($('#Custom_ReportTo_XButton').length === 0 || $('#Custom_ReportTo_XButton').hasClass('d-none') === true) return Approve(obj);

        TOPCO.Approve = obj;
        TOPCO.confirm('<%= PageLangs.Get("EForm_FormApprove_Msg_3", "將略過集董轉至下關，是否繼續？") %>', function (isConfirm) {
            if (isConfirm == false) return false;
            return Approve(TOPCO.Approve);
        }, 'warning');
    }
</script>
