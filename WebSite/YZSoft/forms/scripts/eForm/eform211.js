var formId = "FRM211";
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm211.ashx?method=DoTransaction', data['FormData']);

    return true;
}
function approveDoTransaction(data) {
    return true;
}
function validation(data) {
    var msg = '';

    if ($('#hidReceiverEnvi').val() == '') {
        msg += (validateMsg['ddlReceiverEnviEmpty'] + '\n');
    }
    if ($('#hidReceiverProj').val() == '') {
        msg += (validateMsg['ddlReceiverProjEmpty'] + '\n');
    }

    if (msg.length > 0) {
        alert(msg);
    }

    return msg == '';
}

function showErrorDetail(id) {
    $('#divErrorDetail_' + id).toggleClass('hidden');
}
function ReceiverValueChange(val, e, target) {
    let receiverContent = $(target).parent().find('select option:selected').text();
    if (receiverContent.length > 0) {
        let receiver = receiverContent.split(' ')[0];
        $(target).find('input').val(receiver);
    }

    //alert(receiverContent);
    //;
    return true;
}