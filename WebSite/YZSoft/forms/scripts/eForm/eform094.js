$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {
        
        if (!validation(data)) return false;

        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm094.ashx?method=GetProcessInfo',
            async: false,
            success: function (result) {
                debugger;                
                TOPCO.showLoading(false);
            },
            error: function (jqXHR, textStatus, errorThrown) {
                debugger;
                TOPCO.showLoading(false);
                return false;
            }
        });

        debugger;

        return true;
    }
  
    TOPCO.FnBeforeSubmit = function (data) {
        if (!validation(data)) return false;

        return true;
    }

    TOPCO.FnsReady.push(function () {
        setCtlCoCode(agent.FormTables[2].Rows[0].EIPAnnounceCocodeList, 'libEIPAnnounceCocodes', 'libEIPAnnounceCocodeList');
        setCtlCoCode(agent.FormTables[2].Rows[0].EmailAnnounceCocodeList, 'libEmailAnnounceCocodes', 'libEmailAnnounceCocodeList');
    });   

    function validation(data) {

        var msg = '';
        debugger;
        if ($('#ddlAnnounceRangeValue select').val() == '') {
            msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
            result = false;
        }

        if ($('#ddlAnnounceRangeClassValue select').val() == '') {
            msg += (validateMsg['ddlAnnounceRangeClassValue'] + '\n');
            result = false;
        }

        if (!$('#divRoutineAnnounceDeptno').is(':hidden') && $('#atcRoutineAnnounceDeptno input[type="hidden"]').val() == '') {
            msg += (validateMsg['atcRoutineAnnounceDeptno'] + '\n');
            result = false;
        }

        if (!$('#divMail').is(':hidden')) {

            var $cocodeOptions = $('#libEmailAnnounceCocodeList').find('option');
            $cocodeOptions.prop("selected", true);

            if ($cocodeOptions.length === 0) {
                msg += (validateMsg['libEmailAnnounceCocodeList'] + '\n');
                result = false;
            }

            if ($('#txtEmailAnnounceTopic input').val() == '') {
                msg += (validateMsg['txtEmailAnnounceTopic'] + '\n');
                result = false;
            }

            if ($('#txtEmailAnnounceContent input').val() == '') {
                msg += (validateMsg['txtEmailAnnounceContent'] + '\n');
                result = false;
            }
        }

        if (!$('#divEIP').is(':hidden')) {

            var $cocodeOptions = $('#libEIPAnnounceCocodeList').find('option');
            $cocodeOptions.prop("selected", true);

            if ($('#ddlEIPAnnounceDeptValue select').val() == '') {
                msg += (validateMsg['ddlEIPAnnounceDeptValue'] + '\n');
                result = false;
            }

            if ($('#ddlEIPAnnounceClassValue select').val() == '') {
                msg += (validateMsg['ddlEIPAnnounceClassValue'] + '\n');
                result = false;
            }

            if ($cocodeOptions.length === 0) {
                msg += (validateMsg['libEIPAnnounceCocodeList'] + '\n');
                result = false;
            }

            if ($('#txtEIPAnnounceTopic input').val() == '') {
                msg += (validateMsg['txtEIPAnnounceTopic'] + '\n');
                result = false;
            }

            if ($('#txtEIPAnnounceContent input').val() == '') {
                msg += (validateMsg['txtEIPAnnounceContent'] + '\n');
                result = false;
            }

            var $dtpEIPAnnounceDateS = $('#dtpEIPAnnounceDateS input');
            var dtpEIPAnnounceDateE = $('#dtpEIPAnnounceDateE input');

            if ($dtpEIPAnnounceDateS.val() == '' || dtpEIPAnnounceDateE.val() == '') {
                msg += (validateMsg['dtpEIPAnnounceDate'] + '\n');
                result = false;
            }

            if ($dtpEIPAnnounceDateS.val() > dtpEIPAnnounceDateE.val() && dtpEIPAnnounceDateE.val() != '') {
                msg += (validateMsg['dtpEIPAnnounceDateSE'] + '\n');
                result = false;
            }
        }

        if (msg != '') alert(msg);

        return msg == '';
    }

    function setCtlCoCode(values, leftCtrId, rightCtrId) {
        if (values == "" || values == undefined) return;
        
        var cocodes = values.split(',');
        cocodes.forEach(function (cocode) {
            var $leftCtrId = $('#' + leftCtrId + ' select');
            var $rightCtrId = $('#' + rightCtrId + ' select');
            var $matchOption = $leftCtrId.find('option[value="' + cocode + '"]');

            $matchOption.hide();
            $rightCtrId.append($("<option></option>").attr("value", $matchOption.val()).text($matchOption.text()));
        });
    }
});



function rangeValueChange(val, e, target) {
    $(target).find('input').val($('#ddlAnnounceRangeValue select option:selected').text());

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
    return true;
}

function rangeClassValueChange(val, e, target) {
    $(target).find('input').val($('#ddlAnnounceRangeClassValue select option:selected').text());

    var $divRoutineAnnounceDeptno = $('#divRoutineAnnounceDeptno');
    if (val == "01") {
        $divRoutineAnnounceDeptno.show();
        return true;
    }

    $divRoutineAnnounceDeptno.hide();
    $divRoutineAnnounceDeptno.find('input').val('');
    return true;
}

function addCoCodes(leftCtl, rightCtl) {
    var $left = $('#' + leftCtl + ' select');
    var $right = $('#' + rightCtl + ' select');
    var $selectedOptions = $left.find('option:selected');

    $selectedOptions.each(function () {
        $right.append($("<option></option>").attr("value", $(this).val()).text($(this).text()));
    });

    $selectedOptions.hide();
    $selectedOptions.prop("selected", false);
}

function minusCoCodes(leftCtl, rightCtl) {
    var $left = $('#' + leftCtl + ' select');
    var $right = $('#' + rightCtl + ' select');
    var $selectedOptions = $right.find('option:selected');

    $selectedOptions.each(function () {
        $left.find('option[value="' + $(this).val() + '"]').show();
    })

    $selectedOptions.remove();
}
