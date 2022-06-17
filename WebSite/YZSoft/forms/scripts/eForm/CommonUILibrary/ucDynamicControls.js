function OpenView(src, cocode, forminstid, sn, bpStation, quitEmpno, quitDate, id) {
    loadingText = '讀取頁面中，請稍待...';
    TOPCO.showLoading();
    var oFrm = document.getElementById('iframe1');
    var divframe = document.getElementById('divframe');

    oFrm.onreadystatechange = function () {
        if (oFrm.readyState == 'complete') {
            divframe.style.zIndex = 9999;
            divframe.style.top = getScrollTop() + 15;
            divframe.style.display = '';
            ResizeIframeWidth(oFrm);
            oFrm.onreadystatechange = null;
        }
    };
    ShowCloseButton();
    oFrm.src = src + (src.indexOf('?') == -1 ? '?' : '&') + 'cocode=' + cocode + '&FormInstSN=' + forminstid + '&sn=' + sn + '&BpStation=' + bpStation + '&Empno=' + quitEmpno + '&QuitDate=' + quitDate + '&ID=' + id;
}
function CloseView() {
    var divframe = document.getElementById('divframe');
    var oFrm = document.getElementById('iframe1');
    oFrm.width = 700;
    divframe.style.display = 'none';
    TOPCO.showLoading();
    HideCloseButton();

    return false;
}
function CloseViewAndPostBack() {
    CloseView();
    //history.go(-1);
    //location.href = window.parent.location;
    //location.href = window.location;
    __doPostBack('UpdateLinkPost', '');
    return false;
}
function ResizeIframeWidth(oFrm) {
    var scrollWidth = oFrm.contentWindow.document.body.scrollWidth + 20;
    oFrm.width = scrollWidth > 700 ? scrollWidth : 700;
}
function ShowCloseButton() {
    var divframe = document.getElementById('divframe');
    var img = document.createElement('img');
    img.id = 'imgCloseButton1';
    img.src = '../../images/window_close.gif';
    img.style.zIndex = 9999;
    img.style.position = 'absolute';
    img.style.top = 0;
    img.style.right = 0;
    img.onclick = CloseView;
    divframe.firstChild.appendChild(img);
}
function ActivateCloseButtonPostBack() {
    var img = document.getElementById('imgCloseButton1');
    if (img != null) {
        img.onclick = CloseViewAndPostBack;
    }
}
function HideCloseButton() {
    var img = document.getElementById('imgCloseButton1');
    img.parentNode.removeChild(img);
}
function getScrollTop() {
    var scrollTop = 0;
    if (document.documentElement && document.documentElement.scrollTop) {
        scrollTop = document.documentElement.scrollTop;
    }
    else if (document.body) {
        scrollTop = document.body.scrollTop;
    }
    return scrollTop;
}
function autoCutForInput(input1ID, input2ID, input3ID) {
    var input1 = document.getElementById(input1ID);
    var input2 = document.getElementById(input2ID);
    var value1 = isNaN(input1.value) ? 0 : parseFloat(input1.value);
    var value2 = isNaN(input2.value) ? 0 : parseFloat(input2.value);
    document.getElementById(input3ID).value = value1 - value2;
}
function autoSumForInput(input1ID, input2ID, input3ID) {
    var input1 = document.getElementById(input1ID);
    var input2 = document.getElementById(input2ID);
    var value1 = isNaN(input1.value) ? 0 : parseFloat(input1.value);
    var value2 = isNaN(input2.value) ? 0 : parseFloat(input2.value);
    document.getElementById(input3ID).value = value1 + value2;
}
function panel_onmouseover(panel) {
    panel.style.backgroundColor = '#BFDFFF';
}
function panel_onmouseout(panel) {
    panel.style.backgroundColor = 'Transparent';
}
function enableElement(id, enabled) {
    var ele = document.getElementById(id);

    if (ele != null && typeof (ele) != 'undefined') {

        ele.disabled = !enabled;
        var name = ele.name.substring(0, 5);
        var lblTitle = document.getElementById(name + '_lblTitle_0');

        if (lblTitle != null) {
            if (enabled) {
                lblTitle.style.color = 'Black';
                lblTitle.style.fontWeight = 'bold';
                lblTitle.title = '必填項目';
            }
            else {
                lblTitle.style.color = '#333333';
                lblTitle.style.fontWeight = '';
                lblTitle.title = '';
            }
        }
    }
}
function clearInputValue(id) {
    var ele = document.getElementById(id);
    if (ele != null && typeof (ele) != 'undefined' && ele.tagName.toUpperCase() == 'INPUT') {
        if (ele.type == 'checkbox' || ele.type == 'radio') ele.checked = false;
        if (ele.type == 'text' || ele.type == 'hidden') ele.value = '';
    }
}
function addLoadEvent(func) {
    var oldonload = window.onload;
    if (typeof (window.onload) != 'function') {
        window.onload = func;
    } else {
        window.onload = function () {
            oldonload();
            func();
        };
    }
}