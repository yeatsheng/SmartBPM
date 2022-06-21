
TOPCO = {
    INBOX_URL: '/TopcoWebCore/InBox',
    FnsReady: [],
    FnsBeforeSubmit: [],
    FnsSubmit: [],
    FnsAfterSubmit: [],
    FnsBeforeSave: [],
    FnsAfterSaveDraft: [],
    isShowLoading: false, //是否顯示遮罩
    getOwnerCt: function () { //取得BPM表單工具列物件
        return window.frameElement.containerPanel.ownerCt.ownerCt;
    },
    getOwnerCtItems: function (targetOwnerCt) { //取得BPM表單工具列項目
        if (targetOwnerCt === undefined) targetOwnerCt = GetOwnerCt();
        return targetOwnerCt.toolbar.items.items;
    },
    triggerClick: function (index) { //觸發BPM工具列按鈕
        var targetOwnerCt = GetOwnerCt();
        var items = GetOwnerCtItems(targetOwnerCt);
        targetOwnerCt.post(items[index].link);
        return false;
    },
    triggerClickByName: function (name) { //觸發BPM工具列按鈕
        var index = getToolBarItmeIndex(name);
        TOPCO.triggerClick(index);
        return false;
    },
    gotoInBox: function () { //回到收件匣
        window.parent.location.href = TOPCO.INBOX_URL;
    },
    showLoading: function (isShow) { //遮罩開關
        if (isShow == undefined) isShow = true;

        if (isShow === true) {
            TOPCO.isShowLoading = true;
            loadingModal.show(loadingModalEL);
            return;
        }

        loadingModal.hide(loadingModalEL);
        TOPCO.isShowLoading = false;
    },
    getToolBarItmeIndex: function () { //依照BPM工具列按鈕名稱取得索引位置
        var items = GetOwnerCtItems();
        var length = items.length;
        for (var i = 0; i < length; i++) {
            if (items[i].text == name) return i;
        }
        return -1;
    },
    handleNoPermisson: function (msg) { //沒有權限的表單處理
        alert(msg);
        $('form').remove();
        window.parent.history.go(-1);
    },
    convertToHTML: function (val) { //將文字內容轉換成html
        if (val === undefined || val == null) return "";
        return val.substring(1, val.length - 1).replaceAll('\\r', '').replaceAll('\\n', '').replaceAll('\\t', '').replaceAll('\\', '');
    },
    baseApprove: function () { //實際送件處理函式
        var $btn = $('#Custom_Approve_XButton');
        if ($btn.length === 0) return false;

        return Approve($btn[0], true);
    },
    doApprove: function () { //送件按鈕觸發函式
        return baseApprove();
    },
    baseSaveDraft: function () { //實際暫存處理函式
        var $btn = $('#Custom_PostSaveDraft_XButton');
        if ($btn.length === 0) return false;

        return PostSaveDraft($btn[0]);
    },
    doSaveDraft: function () { //暫存按鈕觸發函式
        return baseSaveDraft();
    }
};


$(document).ready(function (e) {
    //表單送件時轉址位置設定
    parent.yzfuncbuffer_windowclose = TOPCO.gotoInBox;
    loadingModalEL = document.getElementById('loadingModal');
    if (loadingModalEL != null) {
        loadingModal = new bootstrap.Modal(loadingModalEL);
        loadingModalEL.addEventListener('shown.bs.modal', function (event) {
            if (TOPCO.isShowLoading === false) loadingModal.hide(loadingModalEL);
        })
    }
});

agent.on({
    ready: function () {
        TOPCO.isExecDatePickerOnChange = true;
        TOPCO.FnsReady.forEach(function (f) {
            f();
        });
    },
    beforeSubmit: function (event, action, validationGroup, params) {
        TOPCO.FnsBeforeSubmit.forEach(function (f) {
            f(event, action, validationGroup, params);
        });
    },
    Submit: function (event, action, validationGroup, data, params_data, params) {
        TOPCO.FnsSubmit.forEach(function (f) {
            f(event, action, validationGroup, data, params_data, params);
        });
    },
    afterSubmit: function (event, params) {
        TOPCO.FnsAfterSubmit.forEach(function (f) {
            f(event, params);
        });
    },
    beforeSave: function (event) {
        TOPCO.FnsBeforeSave.forEach(function (f) {
            f(event);
        });
    },
    afterSaveDraft: function (params, success, fail) {
        TOPCO.FnsAfterSaveDraft.forEach(function (f) {
            f(params, success, fail);
        });
    }
});