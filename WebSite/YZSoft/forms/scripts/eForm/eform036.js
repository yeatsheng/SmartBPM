function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    
}
function validation(data) {
    var msg = '';
    var frm036 = data['FormData']['FRM036'];

    

    if (msg != '') alert(msg);

    return msg == '';
}

function SystemValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val !== '') {
        $('#divStep2').removeClass('d-none');
    }
    else {
        $('#divStep2').addClass('d-none');
    }
    if (val === '2' || val === '1' || val === '4') {
        $('#divEForm').removeClass('d-none');
    }
    else {
        $('#divEForm').addClass('d-none');
    }
    if (val === '3') {
        $('#divReport').removeClass('d-none');
    }
    else {
        $('#divReport').addClass('d-none');
    }
    if (val === '0' || val === '6') {
        $('#divERPTT').removeClass('d-none');
    }
    else {
        $('#divERPTT').addClass('d-none');
    }
    return true;
}
function ReportClassValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    if (val === '1' || val === '3') {
        $('#dtpReportDate').removeClass('d-none');
        $('#ddlWeek').addClass('d-none');
        $('#lblDateTitle').removeClass('d-none');
        $('#lblWeekTitle').addClass('d-none');
    }
    else if (val === '2') {
        $('#dtpReportDate').addClass('d-none');
        $('#ddlWeek').removeClass('d-none');
        $('#lblDateTitle').addClass('d-none');
        $('#lblWeekTitle').removeClass('d-none');
    }
    return true;
}

