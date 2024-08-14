var formId = "FRM014";

$(document).ready(function () {


});


function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    return true;
}


function validation(data) { //必填欄位控卡
    var msg = '';
    var frm014 = data['FormData']['FRM014'];

    if (frm014['DutyDate'] == '') { 
        msg += (validateMsg['dtpDutyDateValue'] + '\n');
        result = false;
    }
    if (frm014['DutyArea'] == '0') { //value是0 ，未選區域
        msg += (validateMsg['ddlDutyAreaValue'] + '\n');
        result = false;
    }
    if (frm014['ODEmpNo'] == '') { //值星主管
        msg += (validateMsg['atcODValue'] + '\n');
        result = false;
    }
    

    if (msg != '') alert(msg);

    return msg == '';

   
}

function setValue() {//寫入db

    
}