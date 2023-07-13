var formId = "FRM001";

$(document).ready(function () { 
    TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return DoTransaction(data);
    }
    
    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
        return DoTransaction(data);
    }
});
//TOPCO.FnsReady.push(function () {
//    TOPCO.lockRejectForm();
//});

function DoTransaction(data) {
    TOPCO.tempData = data;

    debugger;
    var bpStation = $("#hidBpStation").val();
    alert(bpStation);

    if (!validation(data)) return false;

    
    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM001', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM001', 'DestinationUserB', resultData.cosignusers);

    return true;
}


function validation(data) {

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm001 = data['FormData']['FRM001'];
    debugger;
    if (frm001['AttachList'] == '') {
        msg += (validateMsg['AttachListValue'] + '\n');
        result = false;
    }

    var isWorkingDaysCONFIRM = WorkingDaysCONFIRM(frm001['SBuisnessTripDate'], frm001['EBuisnessTripDate']);
    if (isWorkingDaysCONFIRM === false) {
        msg += (validateMsg['isWorkingDaysCONFIRMValue'] + '\n');
        result = false;
    }

    var isOverValue = isWorkingDaysGreaterThan5(frm001['SBuisnessTripDate'], frm001['EBuisnessTripDate']);
    if (isOverValue === true) {
        var starS = frm001['SBuisnessTripDate'];
        starS = starS.split(' ')[0];
        var starE = frm001['EBuisnessTripDate'];
        starE = starE.split(' ')[0];
        msg += (validateMsg['starS'] + starS + validateMsg['starE'] + starE + validateMsg['isOverValue'] + '\n');
        result = false;
    }

    if (frm001['SBuisnessTripDate'] == '') {
        msg += (validateMsg['dptSBuisnessTripDateValue'] + '\n');
        result = false;
    }

    if (frm001['EBuisnessTripDate'] == '') {
        msg += (validateMsg['dtpEBuisnessTripDateValue'] + '\n');
        result = false;
    }
    if (frm001['AreaId'] == '') {
        msg += (validateMsg['rblAreaIdValue'] + '\n');
        result = false;
    }
    if (frm001['BuisnessTripLocation'] == '') {
        msg += (validateMsg['txtBuisnessTripLocationValue'] + '\n');
        result = false;
    }
    if (frm001['BuisnessTripList'] == '') {
        msg += (validateMsg['txtBuisnessTripListValue'] + '\n');
        result = false;
    }
  

    if (msg != '') alert(msg);

    return msg == '';
}

function genBuisnessTripDate(val, stre, el) {

    var sDate = $('#hidSBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}
//檢查工作日
function isWorkingDaysGreaterThan5(SBuisnessTripDate, EBuisnessTripDate) {
    debugger;
    var count = 0;
    var currentDate = new Date(SBuisnessTripDate);
    var targetDate = new Date(EBuisnessTripDate);
    if (currentDate > targetDate) {
        return false;
    }


    while (currentDate <= targetDate) {
        if (currentDate.getDay() !== 0 && currentDate.getDay() !== 6) {
            count++;
        }

        currentDate.setDate(currentDate.getDate() + 1);
    }
    return count > 5;

}

//檢查啟程日期大於出差回程日期
//function WorkingDaysCONFIRM(SBuisnessTripDate, EBuisnessTripDate) {
//    var count = 0;
//    var currentDate = new Date(SBuisnessTripDate);
//    var targetDate = new Date(EBuisnessTripDate);
//    if (currentDate > targetDate) {
//        return false;
//    }
//}
function WorkingDaysCONFIRM(SBuisnessTripDate, EBuisnessTripDate) {
    var count = 0;
    var currentDate = new Date(SBuisnessTripDate);
    var targetDate = new Date(EBuisnessTripDate);
    if (currentDate > targetDate) {
        return false;
    }

    return true;
}


//附加表單出差申請
function atcAttachListOnChange(e, row, text) {
    debugger;
    TOPCO.tempData = e;
    var COCODE = row.COCODE;
    var FORMINSTID = row.FORMINSTID;

    var cacheName = atcAttachList_txt_Text_parameter.extraParams.cacheName;
    var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=GetSDate&cacheName=' + cacheName + '&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID, e['FormData']);

    var isDomestic = resultData.Area == "國內";
    $('#rblAreaId_1 input').prop('checked', isDomestic);
    $('#rblAreaId_2 input').prop('checked', !isDomestic);

    $('#rblAreaId_1 input').prop('disabled', true).parent().addClass('disabled');
    $('#rblAreaId_2 input').prop('disabled', true).parent().addClass('disabled');

    var SBuisnessTripDateValue = resultData.SbookingDate;
    var EBuisnessTripDateValue = resultData.EbookingDate;

    var formatSDate = formatTripDate(SBuisnessTripDateValue);
    var formatEDate = formatTripDate(EBuisnessTripDateValue);

    $('#dtpSBuisnessTripDate input').val(formatSDate);
    $('#dtpEBuisnessTripDate input').val(formatEDate);

    //isWorkingDaysGreaterThan5(formatSDate, formatEDate);
}

function formatTripDate(dateValue) {
    var date = new Date(dateValue);
    var year = date.getFullYear();
    var month = String(date.getMonth() + 1).padStart(2, '0');
    var day = String(date.getDate()).padStart(2, '0');
    return year + '/' + month + '/' + day;
}

function setValue() {
    debugger;
    TOPCO.setFormValue('FRM001', 'SBuisnessTripDate', $('#SBuisnessTripDate input').val());
    TOPCO.setFormValue('FRM001', 'EBuisnessTripDate', $('#EBuisnessTripDate input').val());
    TOPCO.setFormValue('FRM001', 'AreaId', $("[name = 'rblAreaId']:checked").val());
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

function AreaIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}