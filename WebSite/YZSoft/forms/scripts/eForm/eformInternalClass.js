var formId = "FRMInternalClass";

function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;
    var frm217 = data['FormData']['FRM217'];
   
    var resultData = TOPCO.ajax('../../Handlers/eForm217.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM217', 'DestinationUserB', resultData.DestinationUserB);


    var ScheduledDate = frm217['ScheduledDate'];
    var ScheduledDateVal = ScheduledDate.substring(0, 10);
    var titleFolio = valueText["titleFolioText"];
    var updateFolio = titleFolio + "(" + ScheduledDateVal + ")";
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', updateFolio);

    return true;
}

function approveDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;

    return true;
}

function validation(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm217 = data['FormData']['FRM217'];

    if (frm217['VisitorName'] == '') {
        msg += (validateMsg['txtVisitorNameValue'] + '\n');
        result = false;
    }
    if (frm217['IntervieweeID'] == '') {
        msg += (validateMsg['atcIntervieweeIDValue'] + '\n');
        result = false;
    }


    if (bpStation == "D") {
        if (frm217['ArrivalDate'] == '') {
            msg += (validateMsg['dtpArrivalDateValue'] + '\n');
            result = false;
        }
        if (frm217['ArrivalTime'] == '') {
            msg += (validateMsg['txtArrivalTimeValue'] + '\n');
            result = false;
        }
        debugger;
        if (frm217['ArrivalTime'] !== '') {
            // 定义 HH:MM 格式的正则表达式
            var timeRegex = /^([01]\d|2[0-3]):([0-5]\d)$/;
            // 检查 ArrivalTime 是否符合 HH:MM 格式
            if (!timeRegex.test(frm217['ArrivalTime'])) {
                msg += (validateMsg['errorArrivalTimeValue'] + '\n');
                result = false;
            }
        }

        if (frm217['LeaveDate'] == '') {
            msg += (validateMsg['dtpLeaveDateValue'] + '\n');
            result = false;
        }
        if (frm217['LeaveTime'] == '') {
            msg += (validateMsg['txtLeaveTimeValue'] + '\n');
            result = false;
        }
        if (frm217['LeaveTime'] !== '') {
            var timeRegex = /^([01]\d|2[0-3]):([0-5]\d)$/;
            if (!timeRegex.test(frm217['LeaveTime'])) {
                msg += (validateMsg['errorLeaveTimeValue'] + '\n');
                result = false;
            }
        }
    }
  

    if (msg != '') alert(msg + msgTRUE);

     return msg == '' ;

}




