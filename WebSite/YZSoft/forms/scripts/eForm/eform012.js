var formId = "FRM012";

function validation(data) { 
    var msg = '';
    var frm012 = data['FormData']['FRM012'];

    if (frm012['DutyDate'] == '') { 
        msg += (validateMsg['dtpDutyDateValue'] + '\n');
        result = false;
    }
    if (frm012['DutyArea'] == '0') { //value是0 ，未選區域
        msg += (validateMsg['ddlDutyAreaValue'] + '\n');
        result = false;
    }
    if (frm012['ODEmpNo'] == '') { //值星主管
        msg += (validateMsg['atcODValue'] + '\n');
        result = false;
    }
    

    if (msg != '') alert(msg);

    return msg == '';

   
}

function setValue() {//寫入db
 
}
