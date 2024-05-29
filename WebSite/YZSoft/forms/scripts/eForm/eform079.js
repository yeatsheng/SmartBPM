function applyDoTransaction(data) {
    TimeUpdate(data);

    if (!validation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm079.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM079', key, val);
        }
    }

    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm079.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM079', key, val);
        }
    }

    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm079 = data['FormData']['FRM079'];

    $("div[id=lblDateTitle]").removeClass('font-red');
    $("label[id=lblTimeTitle]").removeClass('font-red');
    $("label[id=lblHolidayTitle]").removeClass('font-red');
    $("label[id=lblLeaveDayTitle]").removeClass('font-red');
    $("label[id=lblReasonTitle]").removeClass('font-red');

    if (frm079['SexpectDate'] == '' || frm079['SexpectDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("div[id=lblDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm079['EexpectDate'] == '' || frm079['EexpectDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("div[id=lblDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }

    var SexpectDate = new Date(frm079['SexpectDate']);
    var EexpectDate = new Date(frm079['EexpectDate']);
    SexpectDate.setHours(0, 0, 0, 0);
    EexpectDate.setHours(0, 0, 0, 0);

    if (SexpectDate.getTime() > EexpectDate.getTime()) {
        msg += validateMsg['DateLateValue'] + '\n';
        $("div[id=lblDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm079['SexpectTime'] == '' || frm079['SexpectTime'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTimeValue'] + '\n';
        $("label[id=lblTimeTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm079['EexpectTime'] == '' || frm079['EexpectTime'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTimeValue'] + '\n';
        $("label[id=lblTimeTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (SexpectDate.getTime() == EexpectDate.getTime()) {//處理同一天不同時間的大小
        let SexpectTimeArr = frm079['SexpectTime'].split(':');
        let EexpectTimeArr = frm079['EexpectTime'].split(':');
        SexpectDate.setHours(SexpectTimeArr[0], SexpectTimeArr[1], 0, 0);
        EexpectDate.setHours(EexpectTimeArr[0], EexpectTimeArr[1], 0, 0);
        if (SexpectDate.getTime() >= EexpectDate.getTime()) {
            msg += validateMsg['TimeLateValue'] + '\n';
            $("label[id=lblTimeTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
       
    }
    if (frm079['Holiday'] == '' || frm079['Holiday'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoHolidayValue'] + '\n';
        $("label[id=lblHolidayTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm079['LeaveDay'] == '' || frm079['LeaveDay'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoLeaveDayValue'] + '\n';
        $("label[id=lblLeaveDayTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm079['Reason'] == '' || frm079['Reason'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoReasonValue'] + '\n';
        $("label[id=lblReasonTitle]").addClass('font-red');
        if (msg != '') alert(msg);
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

function ApplyShowUI() {
   
    var now = new Date();
    var Today = formatInputDate(now);
    if ($("#dtpSexpectDate input").val() == "") {
        $("#dtpSexpectDate input").val(Today);
    }
    if ($("#dtpEexpectDate input").val() == "") {
        $("#dtpEexpectDate input").val(Today);
    }
    var SexpectTime = agent.FormTablesByName.FRM079.Rows[0].SexpectTime;
    if (typeof (SexpectTime) != "undefined") {
        var SexpectTimeTemp = SexpectTime.split(":");
        var countH = $("#txt2SexpectTimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2SexpectTimeH select").get(0).options[i].text == SexpectTimeTemp[0]) {
                $("#txt2SexpectTimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2SexpectTimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2SexpectTimeM select").get(0).options[i].text == SexpectTimeTemp[1]) {
                $("#txt2SexpectTimeM select").get(0).options[i].selected = true;
            }
        }
        
    }
    
    var EexpectTime = agent.FormTablesByName.FRM079.Rows[0].EexpectTime;
    if (typeof (EexpectTime) != "undefined") {
        var EexpectTimeTemp = EexpectTime.split(":");
        var countH = $("#txt2EexpectTimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2EexpectTimeH select").get(0).options[i].text == EexpectTimeTemp[0]) {
                $("#txt2EexpectTimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2EexpectTimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2EexpectTimeM select").get(0).options[i].text == EexpectTimeTemp[1]) {
                $("#txt2EexpectTimeM select").get(0).options[i].selected = true;
            }
        }

    }
  
}

function ApproveShowUI() {
    var SexpectDateTemp = new Date(agent.FormTablesByName.FRM079.Rows[0].SexpectDate);
    var SexpectDate = formatInputDate(SexpectDateTemp);
    $("div[id=lblSexpectDate]").find('span')[0].innerText = SexpectDate;
    var EexpectDateTemp = new Date(agent.FormTablesByName.FRM079.Rows[0].EexpectDate);
    var EexpectDate = formatInputDate(EexpectDateTemp);
    $("div[id=lblEexpectDate]").find('span')[0].innerText = EexpectDate;

  
}
function TimeUpdate(data) {
    var SexpectTime = "";
    var EexpectTime = "";
    txt2SexpectTimeH = $("#txt2SexpectTimeH").find('select option:selected').text();
    txt2SexpectTimeM = $("#txt2SexpectTimeM").find('select option:selected').text();
    if (txt2SexpectTimeH != '' && txt2SexpectTimeM != '') {
        SexpectTime = txt2SexpectTimeH + ":" + txt2SexpectTimeM;
    }
    txt2EexpectTimeH = $("#txt2EexpectTimeH").find('select option:selected').text();
    txt2EexpectTimeM = $("#txt2EexpectTimeM").find('select option:selected').text();
    if (txt2EexpectTimeH != '' && txt2EexpectTimeM != '') {
        EexpectTime = txt2EexpectTimeH + ":" + txt2EexpectTimeM;
    }

    data.FormData.FRM079.SexpectTime = SexpectTime;
    data.FormData.FRM079.EexpectTime = EexpectTime;
}
function txtHolidayIsNaN(val, str, el) {
    if ($(el).find('input').val() != '') {
        var realval = Number($(el).find('input').val());
        if (isNaN(realval) == true || realval<0) {
            alert(validateMsg['NanHolidayValue'] + '\n');
            $(el).find('input').val('');
        }       
    }
    return false;
}
function txtLeaveDayIsNaN(val, str, el) {
    if ($(el).find('input').val() != '') {
        var realval = Number($(el).find('input').val());
        if (isNaN(realval) == true || realval<0) {
            alert(validateMsg['NanLeaveDayValue'] + '\n');
            $(el).find('input').val('');
        }
    }
    return false;
}