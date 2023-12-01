function applyDoTransaction(data) {

    if (!validation(data)) return false;


    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm078.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM078', key, val);
        }
    }
    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm078.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM078', key, val);
        }
    }
    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm078 = data['FormData']['FRM078'];

    $("div[id=lblReportDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblReportScriptTitle1]").find('span').removeClass('font-red');
    $("div[id=lblReportScriptTitle2]").find('span').removeClass('font-red');

    if (frm078['SreportDate'] == '' || frm078['SreportDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("div[id=lblReportDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpSreportDate').focus();
        return false;
    }
    if (frm078['EreportDate'] == '' || frm078['EreportDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("div[id=lblReportDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpEreportDate').focus();
        return false;
    }
    if (frm078['SreportDate'] != '' && frm078['EreportDate'] != '') {
        var specificDateS = new Date(frm078['SreportDate']);
        var specificDateE = new Date(frm078['EreportDate']);

        specificDateS.setHours(0, 0, 0, 0);
        specificDateE.setHours(0, 0, 0, 0);

        if (specificDateS > specificDateE) {//截止日小於起始日
            msg += validateMsg['SreportDatelateValue'] + '\n';
            $("div[id=lblReportDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#dtpSreportDate').focus();
            return false;
        }
    }
    if (frm078['ReportScript'] == '' || frm078['ReportScript'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoReportScriptValue'] + '\n';
        $("div[id=lblReportScriptTitle1]").find('span').addClass('font-red');
        $("div[id=lblReportScriptTitle2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtReportScript').focus();
        return false;
    }  
    return result;
}

function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {

    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}





