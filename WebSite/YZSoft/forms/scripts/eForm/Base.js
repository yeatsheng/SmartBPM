var INBOX_URL = '/TopcoWebCore/InBox'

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
//依照BPM工具列按鈕名稱取得索引位置
function getToolBarItmeIndex(name) {
    var items = GetOwnerCtItems();
    var length = items.length;
    for (var i = 0; i < length; i++) {
        if (items[i].text == name) return i;
    }
    return -1;
}

$(document).ready(function (e) {
    agent.on({
        ready: function () {
            //表單送件時轉址位置設定
            parent.yzfuncbuffer_windowclose = gotoInBox;
        }
    })
});