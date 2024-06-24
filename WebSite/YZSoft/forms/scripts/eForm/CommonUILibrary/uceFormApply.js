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

        if (TOPCO.isSimulationMode() === true || window['UceFormApply_isGoToInBoxAfterSave'] === false) return true;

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

    if (YZSoft.TOPCO.HiddenPostResultMessage === false && !confirm(window['UceFormApply_EForm_FormApprove_Msg_1'])) return false;

    var $txtComment = $('#uceFormComment_txtComment');
    if (UceFormApply_IsValidateRecedeBackReason === true && $txtComment.val().trim().length === 0) {
        alert(UceFormApply_EForm_FormApprove_Msg_4);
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
    TOPCO.confirm(window['UceFormApply_ConfirmDeleteForm'], function (isConfirm) {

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
    if (window['UceFormApply_isShowChairmanFonfirm'] === false) return Approve(obj);

    if ($('#Custom_ReportTo_XButton').length === 0 || $('#Custom_ReportTo_XButton').hasClass('d-none') === true) return Approve(obj);

    TOPCO.Approve = obj;
    TOPCO.confirm(window['UceFormApply_EForm_FormApprove_Msg_3'], function (isConfirm) {
        if (isConfirm == false) return false;
        return Approve(TOPCO.Approve);
    }, 'warning');
}