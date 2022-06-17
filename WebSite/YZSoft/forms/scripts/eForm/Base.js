var INBOX_URL = '/TopcoWebCore/InBox'
var FnsReady = [];
var FnsBeforeSubmit = [];
var FnsSubmit = [];
var FnsAfterSubmit = [];
var FnsBeforeSave = [];
var FnsAfterSaveDraft = [];
var isShowLoading = false;//是否顯示遮罩
var isExecDatePickerOnChange = false;//是否執行日期選擇器OnChange事件

TOPCO = {};
TOPCO.ConvertToHTML = convertToHTML;

//取得BPM表單工具列物件
function GetOwnerCt() {
    return window.frameElement.containerPanel.ownerCt.ownerCt;
}
//取得BPM表單工具列項目
function GetOwnerCtItems(targetOwnerCt) {
    if (targetOwnerCt === undefined) targetOwnerCt = GetOwnerCt();
    return targetOwnerCt.toolbar.items.items;
}
//觸發BPM工具列按鈕
function triggerClick(index) {
    var targetOwnerCt = GetOwnerCt();
    var items = GetOwnerCtItems(targetOwnerCt);
    targetOwnerCt.post(items[index].link);
    return false;
}
//觸發BPM工具列按鈕
function triggerClickByName(name) {
    var index = getToolBarItmeIndex(name);
    triggerClick(index);
    return false;
}
//回到收件匣
function gotoInBox() {
    window.parent.location.href = INBOX_URL;
}

function showLoading(isShow) {

    if (isShow == undefined) isShow = true;

    if (isShow === true) {
        isShowLoading = true;
        loadingModal.show(loadingModalEL);
        return;
    }

    loadingModal.hide(loadingModalEL);
    isShowLoading = false;
}
//依照BPM工具列按鈕名稱取得索引位置
function getToolBarItmeIndex(name) {
    var items = GetOwnerCtItems();
    var length = items.length;
    for (var i = 0; i < length; i++) {
        if (items[i].text == name) return i;
    }
    return -1;
}

//沒有權限的表單處理
function handleNoPermisson(msg) {
    alert(msg);
    $('form').remove();
    window.parent.history.go(-1);
}

function convertToHTML(val) {
    if (val === undefined || val == null) return "";
    return val.substring(1, val.length - 1).replaceAll('\\r', '').replaceAll('\\n', '').replaceAll('\\t', '').replaceAll('\\', '');
}

$(document).ready(function (e) {
    //表單送件時轉址位置設定
    parent.yzfuncbuffer_windowclose = gotoInBox;
    loadingModalEL = document.getElementById('loadingModal');
    if (loadingModalEL != null) {
        loadingModal = new bootstrap.Modal(loadingModalEL);
        loadingModalEL.addEventListener('shown.bs.modal', function (event) {
            if (isShowLoading === false) loadingModal.hide(loadingModalEL);
        })
    }
});

agent.on({
    ready: function () {
        isExecDatePickerOnChange = true;
        FnsReady.forEach(function (f) {
            f();
        });
    },
    beforeSubmit: function (event, action, validationGroup, params) {
        FnsBeforeSubmit.forEach(function (f) {
            f(event, action, validationGroup, params);
        });
    },
    Submit: function (event, action, validationGroup, data, params_data, params) {
        FnsSubmit.forEach(function (f) {
            f(event, action, validationGroup, data, params_data, params);
        });
    },
    afterSubmit: function (event, params) {
        FnsAfterSubmit.forEach(function (f) {
            f(event, params);
        });
    },
    beforeSave: function (event) {
        FnsBeforeSave.forEach(function (f) {
            f(event);
        });
    },
    afterSaveDraft: function (params, success, fail) {
        FnsAfterSaveDraft.forEach(function (f) {
            f(params, success, fail);
        });
    }
});