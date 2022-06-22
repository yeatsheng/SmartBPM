$(document).ready(function () {

});

function rangeValueChange(val, e, target) {
    $(target).val($('#ddlAnnounceRangeValue select option:selected').text());

    var $divMail = $('#divMail');
    var $divEIP = $('#divEIP');

    $divMail.hide();
    $divEIP.hide();

    switch (val) {
        case "01":
            $divEIP.show();
            $('#libEIPAnnounceCocodes select option').show();
            $('#libEIPAnnounceCocodeList select option').remove();
            $divMail.find('input').val('');
            break;
        case "02":
            $divMail.show();
            $('#libEmailAnnounceCocodes select option').show();
            $('#libEmailAnnounceCocodeList select option').remove();
            $divEIP.find('input').val('');
            break;
        case "03":
            $divMail.show();
            $divEIP.show();
            break;
        default:
    }
}

function rangeClassValueChange(val, e, target) {
    $(target).val($('#ddlAnnounceRangeClassValue select option:selected').text());

    var $divRoutineAnnounceDeptno = $('#divRoutineAnnounceDeptno');
    if (val == "01") {
        $divRoutineAnnounceDeptno.show();
        return;
    }

    $divRoutineAnnounceDeptno.hide();
    $divRoutineAnnounceDeptno.find('input').val('');
}

function addEIPCoCodes() {
    var $left = $('#libEIPAnnounceCocodes select');
    var $right = $('#libEIPAnnounceCocodeList select');

    debugger;
}

function minusEIPCoCodes() {
    var $left = $('#libEIPAnnounceCocodes select');
    var $right = $('#libEIPAnnounceCocodeList select');

    debugger;
}