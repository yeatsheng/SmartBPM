var formId = "FRM056";
$(document).ready(function () {
    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});

function applyDoTransaction(data) {
    TOPCO.tempData = data;

    debugger;
    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm056.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM056', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM056', 'DestinationUserB', resultData.cosignusers);

    return true;
}
function approveDoTransaction(data) {


    TOPCO.tempData = data;

    return true;
}


function atcApplyProveEmpNoOnChange(e, row, text) {
    debugger;
    //切換人員塞入值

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
    var HIREDATEAD = formatDateToAD(HIREDATE);

    $('#txtNAame input').val(EMPNAMEC);
    //$('#lblBirthDate input').val(birthdayTW);
    $('#txtBirthDate input').val(birthdayAD);
    $('#txtBirthPlace input').val(BIRTHPLACE);
    $('#txtIDCard input').val(EMPID);
    $('#txtServiceUnit input').val(DEPTABBV);
    $('#txtJobTitle input').val(DUTYSCRIPT);
    $('#tempStartServiceDate input').val(HIREDATETW);
    $('#txtStartServiceDate input').val(HIREDATEAD);
}

function formatDateToTaiwanese(dateString) {
    debugger;
    if (dateString.length !== 8) {
        throw new Error("Invalid date format. The input should be in the format 'YYYYMMDD'.");
    }
    const year = parseInt(dateString.substr(0, 4), 10);
    const month = parseInt(dateString.substr(4, 2), 10);
    const day = parseInt(dateString.substr(6, 2), 10);
    const taiwaneseYear = year - 1911; // 西元年份轉民國年份
    return '民國' + taiwaneseYear + '年' + month + '月' + day + '日';
}
function formatDateToAD(dateString) {
    debugger;
    const year = dateString.substring(0, 4);
    const month = dateString.substring(4, 6);
    const day = dateString.substring(6, 8);
    const ADdayVal = year + '-' + month + '-' + day + ' 00:00:00.000'; 
    return ADdayVal;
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


    if (msg != '') alert(msg);

    return msg == '';
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}

function ApplyProveEmpStatusChange(val, e, target) { //切換離職、在職人員
    debugger;
    var empnoVal = $('#atcExcludeDept').find('input');
    //var empnoVal = $('#atcApplyProveEmpNo$txt_Value input');
    //alert(empnoVal);
    //var empnoVal = $('#atcContractCode_txt_Text input');
    //alert(empnoVal);
    if (val == 'N')//離職
    {
        //要去檢查有沒有離職日quitdate
    }

    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
