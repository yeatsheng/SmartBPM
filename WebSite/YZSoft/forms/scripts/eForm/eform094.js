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

        TOPCO.setFormValue('FRM094', 'EIPAnnounceDept', $('#ddlEIPAnnounceDeptValue select option:selected').text());
        TOPCO.setFormValue('FRM094', 'EIPAnnounceClass', $('#ddlEIPAnnounceClassValue select option:selected').text());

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

function zoneInit(val, stru, el) {
    if (val == '') return true;

    var $select = $(el).next();
    var html = '<ul class="pl-0 text-start">'

    val.split(',').forEach(function (v) {
        var text = $select.find('option[value="' + v + '"]').text();
        if (text == "") return;
        html += ('<li>' + text + '</li>');
    })

    html += '</ul>';

    $select.parent().append(html);
    $(el).parent().parent().show();

    return true;
}

function genDateLabel(val, stre, el) {
    var sDate = $('#hidEIPAnnounceDateS input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEIPAnnounceDateE input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}

function tempExcludeDept(e, row, val) {
    tempExcludeDeptRow = row;
}

function excludeDeptChange() {
    if (tempExcludeDeptRow === undefined) return;

    var cocode = tempExcludeDeptRow['COCODE'];
    var coabbv = tempExcludeDeptRow['COABBV'];
    var deptno = tempExcludeDeptRow['DEPTNO'];
    var deptabbv = tempExcludeDeptRow['DEPTABBV'];

    var grid = agent.findGridFromTableName('', 'FRM094_D1');
    var index = grid.Blocks.length - 1;

    grid.appendBlock(0);
    index++;

    grid.Blocks[index].Eles[1].setValue(cocode);
    grid.Blocks[index].Eles[2].setValue(coabbv);
    grid.Blocks[index].Eles[3].setValue(deptno);
    grid.Blocks[index].Eles[4].setValue(deptabbv);

    $('#atcExcludeDept').find('input').val('');
}

function removeD1(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    var grid = agent.findGridFromTableName('', 'FRM094_D1');
    grid.deleteBlocks(index - 1, 1);
}

function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    doTransactionresult = false;
    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm094.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    doTransactionresult = false;
                    return;
                }

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM094', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM094', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM094', 'DestinationUserC', data.DestinationUserC);

            } catch (e) {
                doTransactionresult = false;
                return;
            }

            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            doTransactionresult = false;
            return;
        }
    });

    TOPCO.showLoading(false);
    return doTransactionresult;
}