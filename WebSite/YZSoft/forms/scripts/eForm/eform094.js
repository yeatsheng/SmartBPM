$(document).ready(function () {
   
    TOPCO.FnBeforeDraft = function (data) {
        TOPCO.tempData = data;
        
        if (!validation(data)) {
            return false;
        }
        return true;
    }

    TOPCO.FnBeforeSubmit = function (data) {
        
        TOPCO.tempData = data;

        if (!validation(data)) return false;

        TOPCO.showLoading();
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm094.ashx?method=DoTransaction',
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {

                try {
                    var data = JSON.parse(result);

                    //將要寫入的資料補充進去
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'BPstation', data.BPstation);
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'DestinationUser', data.DestinationUser);

                } catch (e) {
                    return false;
                }

                TOPCO.showLoading(false);
            },
            error: function (jqXHR, textStatus, errorThrown) {
                TOPCO.showLoading(false);
                return false;
            }
        });

        return true;
    }

    TOPCO.FnsReady.push(function () {
        debugger;
        setCtlCoCode(agent.FormTables[2].Rows[0].EIPAnnounceCocodeList, 'libEIPAnnounceCocodes', 'libEIPAnnounceCocodeList');
        setCtlCoCode(agent.FormTables[2].Rows[0].EmailAnnounceCocodeList, 'libEmailAnnounceCocodes', 'libEmailAnnounceCocodeList');
    });

    function validation(data) {

        var msg = '';
        var frm094 = data['FormData']['FRM094'];
        if (frm094['AnnounceRangeValue'] == '') {
            msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
            result = false;
        }

        if (frm094['AnnounceRangeClassValue'] == '') {
            msg += (validateMsg['ddlAnnounceRangeClassValue'] + '\n');
            result = false;
        }

        if (!$('#divRoutineAnnounceDeptno').is(':hidden') && frm094['RoutineAnnounceDeptno'] == '') {
            msg += (validateMsg['atcRoutineAnnounceDeptno'] + '\n');
            result = false;
        }

        if (!$('#divMail').is(':hidden')) {

            var $cocodeOptions = $('#libEmailAnnounceCocodeList select').find('option');
            TOPCO.setFormValue('FRM094', 'EmailAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));
            
            if ($cocodeOptions.length === 0) {
                msg += (validateMsg['libEmailAnnounceCocodeList'] + '\n');
                result = false;
            }

            if (frm094['EmailAnnounceTopic'] == '') {
                msg += (validateMsg['txtEmailAnnounceTopic'] + '\n');
                result = false;
            }

            if (frm094['EmailAnnounceContent'] == '') {
                msg += (validateMsg['txtEmailAnnounceContent'] + '\n');
                result = false;
            }
        }

        if (!$('#divEIP').is(':hidden')) {

            var $cocodeOptions = $('#libEIPAnnounceCocodeList select').find('option');
            TOPCO.setFormValue('FRM094', 'EIPAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));
            $cocodeOptions.prop("selected", true);

            if (frm094['EIPAnnounceDeptValue'] == '') {
                msg += (validateMsg['ddlEIPAnnounceDeptValue'] + '\n');
                result = false;
            }

            if (frm094['EIPAnnounceClassValue'] == '') {
                msg += (validateMsg['ddlEIPAnnounceClassValue'] + '\n');
                result = false;
            }

            if ($cocodeOptions.length === 0) {
                msg += (validateMsg['libEIPAnnounceCocodeList'] + '\n');
                result = false;
            }

            if (frm094['EIPAnnounceTopic'] == '') {
                msg += (validateMsg['txtEIPAnnounceTopic'] + '\n');
                result = false;
            }

            if (frm094['EIPAnnounceContent'] == '') {
                msg += (validateMsg['txtEIPAnnounceContent'] + '\n');
                result = false;
            }

            if (frm094['EIPAnnounceDateS'] == '' || frm094['EIPAnnounceDateE'] == '') {
                msg += (validateMsg['dtpEIPAnnounceDate'] + '\n');
                result = false;
            }

            if (frm094['EIPAnnounceDateS'] > frm094['EIPAnnounceDateE'] && frm094['EIPAnnounceDateE'] != '') {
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
