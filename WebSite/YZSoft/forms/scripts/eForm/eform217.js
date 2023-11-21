var formId = "FRM217";
//$(document).ready(function () {
//    TOPCO.FnBeforeDraft = function (data) {
//        //暫存前事件
//        return DoTransaction(data);
//    }

//    TOPCO.FnBeforeSubmit = function (data) {
//        //送件前事件
//        return DoTransaction(data);
//    }
//});

function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
    var bpStation = $("#hfBpStation").val();

    if (!validation(data)) return false;


    debugger;
    var frm217 = data['FormData']['FRM217'];
   
    var resultData = TOPCO.ajax('../../Handlers/eForm217.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM217', 'DestinationUserB', resultData.DestinationUserB);

    //if (bpStation == "D") {//開放填寫到訪時間、離開時間、來賓證號
        
    //}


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
    //if (frm217['ScheduledTime'] != '') {
    //    debugger;
    //    // 使用正規表達式檢查時間格式
    //    var regex = /^([01]\d|2[0-3]):([0-5]\d)$/;
    //    var inputValue = ScheduledTime;

    //    if (!regex.test(inputValue)) {
    //        // 如果輸入不符合格式，可以清除或提示錯誤
    //        //input.value = '';
    //        //alert('請輸入正確的時間格式 (HH:MM)');

    //        msg += (validateMsg['atcIntervieweeIDValue'] + '\n');
    //        result = false;
    //    }

    //    //validateTimeFormat(ScheduledTime);
    //    /*msg += (validateMsg['txtVisitorNameValue'] + '\n');*/
    //    //result = false;
    //}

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

//function validateTimeFormat(input) {
//    debugger;
//    // 使用正規表達式檢查時間格式
//    var regex = /^([01]\d|2[0-3]):([0-5]\d)$/;
//    var inputValue = input.value;

//    if (!regex.test(inputValue)) {
//        // 如果輸入不符合格式，可以清除或提示錯誤
//        input.value = '';
//        alert('請輸入正確的時間格式 (HH:MM)');
//    }
//}




