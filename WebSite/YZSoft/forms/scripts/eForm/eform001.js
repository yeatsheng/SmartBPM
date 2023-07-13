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
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});

function DoTransaction(data) {
    TOPCO.tempData = data;
    //setValue();
    if (!validation(data)) return false;
    
    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM001', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM001', 'DestinationUserB', resultData.cosignusers);

    //TOPCO.setFormValue('FRM001', 'SBuisnessTripDate', $('#SBuisnessTripDate input').val());
    //TOPCO.setFormValue('FRM001', 'EBuisnessTripDate', $('#EBuisnessTripDate input').val());
    //TOPCO.setFormValue('FRM001', 'AreaId', $("[name = 'rblAreaId']:checked").val());

    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm001.ashx?DateFormat=text&method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);
    //            //將要寫入的資料補充進去

    //            var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=DoTransaction', data['FormData']);
    //            TOPCO.setFormValue('FRM001', 'DestinationUserA', resultData.DestinationUserA);
    //            TOPCO.setFormValue('FRM001', 'DestinationUserB', resultData.cosignusers);

    //        } catch (e) {
    //            return false;
    //        }

    //        TOPCO.showLoading(false);
    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        return false;
    //    }
    //});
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
    debugger;

    if (frm001['SBuisnessTripDate'] == '') {
        msg += (validateMsg['dptSBuisnessTripDateValue'] + '\n');
        result = false;
    }

    if (frm001['EBuisnessTripDate'] == '') {
        msg += (validateMsg['dptEBuisnessTripDateValue'] + '\n');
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

    // 循環檢查每一天是否是工作日
    while (currentDate <= targetDate) {
        // 如果是工作日（星期一到星期五），增加計數器
        if (currentDate.getDay() !== 0 && currentDate.getDay() !== 6) {
            count++;
        }

        currentDate.setDate(currentDate.getDate() + 1);
    }

    // 如果計數器大於等於5，表示工作日超過5天
    return count > 5;

}

//檢查啟程日期大於出差回程日期
function WorkingDaysCONFIRM(SBuisnessTripDate, EBuisnessTripDate) {
    var count = 0;
    var currentDate = new Date(SBuisnessTripDate);
    var targetDate = new Date(EBuisnessTripDate);
    if (currentDate > targetDate) {
        return false;
    }
}


function AttachListValueChange(val, e, target) {


}

//附加表單出差申請
function atcAttachListOnChange(e, row, text) {
    debugger;
    TOPCO.tempData = e;
    var COCODE = row.COCODE;
    var FORMINSTID = row.FORMINSTID;

    var cacheName = atcAttachList_txt_Text_parameter.extraParams.cacheName;
    var resultData = TOPCO.ajax('../../Handlers/eForm001.ashx?method=GetSDate&cacheName=' + cacheName + '&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID, e['FormData']);

    if (resultData.Area == "國內") {
        $('#rblAreaId_1 input').prop('checked', true);
        $('#rblAreaId_2 input').prop('checked', false);
    }
    else {
        $('#rblAreaId_2 input').prop('checked', true);
        $('#rblAreaId_1 input').prop('checked', false);
    }
    debugger;
    var SBuisnessTripDateValue = resultData.SbookingDate;
    var date = new Date(SBuisnessTripDateValue);
    var year = date.getFullYear();
    var month = String(date.getMonth() + 1).padStart(2, '0');
    var day = String(date.getDate()).padStart(2, '0');
    var formatSDate = year + '/' + month + '/' + day;
    $('#dptSBuisnessTripDate input').val(formatSDate);

    var EBuisnessTripDateValue = resultData.EbookingDate;
    var date = new Date(EBuisnessTripDateValue);
    var year = date.getFullYear();
    var month = String(date.getMonth() + 1).padStart(2, '0');
    var day = String(date.getDate()).padStart(2, '0');
    var formatEDate = year + '/' + month + '/' + day;
    $('#dptEBuisnessTripDate input').val(formatEDate);
    $('#txtBuisnessTripLocation input').val(formatEDate);

    //TOPCO.setFormValue('FRM001', 'SBuisnessTripDate', formatSDate);
    //TOPCO.setFormValue('FRM001', 'EBuisnessTripDate', formatEDate);
    //TOPCO.setFormValue('FRM001', 'EBuisnessTripDate', $('#dptEBuisnessTripDate input').val(formatEDate));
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

debugger;
function UsereFormHistory028001OnChange(e, row, text) {

    alert('JS001');
    var rblAreaId = row.Area;
    var SbookingDate = row.SbookingDate;
    var EbookingDate = row.EbookingDate;

    $('#dptSBuisnessTripDate input').val(SbookingDate);
    $('#dptEBuisnessTripDate input').val(EbookingDate);
}

function AreaIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}