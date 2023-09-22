var formId = "FRM056";
$(document).ready(function () {

});


function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm056.ashx?method=DoTransaction', data['FormData']);
    var frm056 = data['FormData']['FRM056'];
    TOPCO.setFormValue('FRM056', 'DestinationUserA', resultData.DestinationUserA);  
    var element = document.getElementById("lblApplyProveEmpNo");
    var txtApplyProveEmpNo = element.querySelector("input").value;   
    TOPCO.setFormValue('FRM056', 'ApplyProveEmpNo', txtApplyProveEmpNo);

    var inputtxtNAameValue = $('#txtNAame input').val();
    if (inputtxtNAameValue) {
        TOPCO.setFormValue('FRM056', 'ApplyProveEmpName', inputtxtNAameValue);
    } else {


    }


    var titleFolio = frm056['ApplyProveEmpName'] + "：服務證明單";
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    return true;

}
function approveDoTransaction(data) {


    TOPCO.tempData = data;

    return true;
}
function atcApplyProveEmpNoOnChange(e, row, text) {
    //切換人員塞入值
    var EMPNO = row.EMPNO;
    var EMPNAMEC = row.EMPNAMEC;
    var BIRTHDAY = row.BIRTHDAY;
    var BIRTHPLACE = row.BIRTHPLACE;
    var DEPTABBV = row.DEPTABBV;
    var DUTYSCRIPT = row.DUTYSCRIPT;
    var EMPID = row.EMPID;
    var EMPNAMEC = row.EMPNAMEC;
    var HIREDATE = row.HIREDATE;

    var birthdayAD = formatDateToAD(BIRTHDAY);
    var HIREDATETW = formatDateToTaiwanese(HIREDATE) + '~現在';
    var HIREDATETW1 = formatDateToTaiwanese(HIREDATE) + '~';//離職用
    var HIREDATEAD = formatDateToAD(HIREDATE);

    var QUITDATE = row.QUITDATE;
    

    if (QUITDATE != '') {//已離職
        var QUITDATETW = formatDateToTaiwanese(QUITDATE);
        var QUITDATEAD = formatDateToAD(QUITDATE);
        $('#tempEndServiceDate input').val(QUITDATEAD);
        $('#tempStartServiceDate input').val(HIREDATETW1);

        $('#txtEndServiceDate input').val(QUITDATEAD);
    }
    else {
        $('#tempStartServiceDate input').val(HIREDATETW);
    }

    $('#txtNAame input').val(EMPNAMEC);
    $('#lblApplyProveEmpNo input').val(EMPNO);
    $('#txtBirthDate input').val(birthdayAD);
    $('#txtBirthPlace input').val(BIRTHPLACE);
    $('#txtIDCard input').val(EMPID);
    $('#txtServiceUnit input').val(DEPTABBV);
    $('#txtJobTitle input').val(DUTYSCRIPT);
    
    $('#txtStartServiceDate input').val(HIREDATEAD);
    $('#tempEndServiceDate input').val(QUITDATETW);
    
    
}

function formatDateToTaiwanese(dateString) {
    if (dateString.length !== 8) {
        throw new Error("Invalid date format. The input should be in the format 'YYYYMMDD'.");
    }
    //const year = parseInt(dateString.substr(0, 4), 10);
    //const month = parseInt(dateString.substr(4, 2), 10);
    //const day = parseInt(dateString.substr(6, 2), 10);
    const year = dateString.substring(0, 4);
    const month = dateString.substring(4, 6);
    const day = dateString.substring(6, 8);


    // 使用字符串模板返回格式化后的日期
    //return '${year}/${month}/${day}';
    return year + '/' + month + '/' + day;
}

function formatDateToAD(dateString) {
    const year = dateString.substring(0, 4);
    const month = dateString.substring(4, 6);
    const day = dateString.substring(6, 8);
    const ADdayVal = year + '/' + month + '/' + day ; 
    return ADdayVal;
}


function approveToTaiwanese(dateString) {
    debugger;
    const year = parseInt(dateString.substr(0, 4), 10);
    const month = parseInt(dateString.substr(6, 2), 10);
    const day = parseInt(dateString.substr(8, 2), 10);

    const ADdayVal = year + '/' + month + '/' + day;
    return ADdayVal;
    //const taiwaneseYear = year - 1911; // 西元年份轉民國年份
    //return '民國' + taiwaneseYear + '年' + month + '月' + day + '日';
}
function toTaiwaneseDate(adDate) {
    debugger;
    //var dateObj = new Date(adDate);
    //var year = dateObj.getFullYear() - 1911;
    //var month = ('0' + (dateObj.getMonth() + 1)).slice(-2);
    //var day = ('0' + dateObj.getDate()).slice(-2);
    //var starVal = '民國' + year + '年' + month + '月' + day + '日';


    var dateObj = new Date(adDate);
    var year = dateObj.getFullYear();
    var month = ('0' + (dateObj.getMonth() + 1)).slice(-2);
    var day = ('0' + dateObj.getDate()).slice(-2);
    var starVal = year + '/' + month + '/' + day;
    $('#tempStartServiceDate input').val(starVal);

    return starVal;
}
function toTaiwaneseEDate(adDate) {
    if (!adDate) {
        $('#tempEndServiceDate input').val("~現在");
        return "~現在";
    }
    var dateObj = new Date(adDate);
    var year = dateObj.getFullYear();
    var month = ('0' + (dateObj.getMonth() + 1)).slice(-2);
    var day = ('0' + dateObj.getDate()).slice(-2);
    var starVal = '~' + year + '/' + month + '/' + day;
    //var starVal = '~民國' + year + '年' + month + '月' + day + '日';
    $('#tempEndServiceDate input').val(starVal);
    return starVal;
}


function GetDatetimeNow() {
    var now = new Date();

    var year = now.getFullYear();
    var month = String(now.getMonth() + 1).padStart(2, '0');
    var day = String(now.getDate()).padStart(2, '0');
    var hours = String(now.getHours()).padStart(2, '0');
    var minutes = String(now.getMinutes()).padStart(2, '0');
    var seconds = String(now.getSeconds()).padStart(2, '0');

    return year + '/' + month + '/' + day + ' ' + hours + ':' + minutes + ':' + seconds;

}

function validation(data) {

    var msg = '';
    var frm056 = data['FormData']['FRM056'];

    if (frm056['ApplyProveEmpNo'] == '') { //系統種類
        msg += (validateMsg['atcApplyProveEmpNoValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}

function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}

function ApplyProveEmpStatusChange(val, e, target) { //切換離職、在職人員
    debugger;
    $('#atcApplyProveEmpNo input').val('');

    if (val == 'N')//離職
    {
        var cocode = "A";
        var assistCacheName = atcApplyProveEmpNo_txt_Text_parameter.extraParams.cacheName;
        TOPCO.clearAutoComplete($('#atcApplyProveEmpNo'));
        TOPCO.ajax('../../Handlers/eForm056.ashx?method=SetAssistListCache&cacheName=' + assistCacheName + '&newcocode=' + cocode);
    }
    if (val == 'Y')//在職重撈
    {
        var cocode = "A";
        var assistCacheName = atcApplyProveEmpNo_txt_Text_parameter.extraParams.cacheName;
        TOPCO.clearAutoComplete($('#atcApplyProveEmpNo'));
        TOPCO.ajax('../../Handlers/eForm056.ashx?method=SetStartServiceDateCache&cacheName=' + assistCacheName + '&newcocode=' + cocode);
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}