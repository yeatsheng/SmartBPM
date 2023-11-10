var formId = "FRM217";
function DoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
    var bpStation = $("#hfBpStation").val();

    if (!validation(data)) return false;



    var frm217 = data['FormData']['FRM217'];
   
    var resultData = TOPCO.ajax('../../Handlers/eForm217.ashx?method=DoTransaction', data['FormData']);


    if (bpStation == "D") {//開放填寫到訪時間、離開時間、來賓證號
        
    }


    return true;
}


function validation(data) {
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
        if (frm217['ArrivalTime'] == '') {
            msg += (validateMsg['dtpArrivalTimeValue'] + '\n');
            result = false;
        }
        if (frm217['LeaveTime'] == '') {
            msg += (validateMsg['dtpLeaveTimeValue'] + '\n');
            result = false;
        }
    }
  

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}






