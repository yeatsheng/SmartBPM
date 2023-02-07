function validation(data) {

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm054 = data['FormData']['FRM054'];

    if (frm054['AnnounceRangeValue'] == '') {
        msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
        result = false;
    }

    if (frm054['AnnounceRangeClassValue'] == '') {
        msg += (validateMsg['ddlAnnounceRangeClassValue'] + '\n');
        result = false;
    }
 
    if (!$('#atcRoutineAnnounceDeptno').is(':hidden') && frm054['RoutineAnnounceDeptno'] == '') {
        msg += (validateMsg['atcRoutineAnnounceDeptno'] + '\n');
        result = false;
    }

    if (!$('#divMail').is(':hidden')) {

        var $cocodeOptions = $('#libEmailAnnounceCocodeList select').find('option');
        TOPCO.setFormValue('FRM054', 'EmailAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));

        if ($cocodeOptions.length === 0) {
            msg += (validateMsg['libEmailAnnounceCocodeList'] + '\n');
            result = false;
        }

        if (frm054['EmailAnnounceTopic'] == '') {
            msg += (validateMsg['txtEmailAnnounceTopic'] + '\n');
            result = false;
        }

        if (frm054['EmailAnnounceContent'] == '') {
            msg += (validateMsg['txtEmailAnnounceContent'] + '\n');
            result = false;
        }
    }

    if (!$('#divEIP').is(':hidden')) {

        var $cocodeOptions = $('#libEIPAnnounceCocodeList select').find('option');
        TOPCO.setFormValue('FRM054', 'EIPAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));
        $cocodeOptions.prop("selected", true);

        TOPCO.setFormValue('FRM054', 'EIPAnnounceDept', $('#ddlEIPAnnounceDeptValue select option:selected').text());
        TOPCO.setFormValue('FRM054', 'EIPAnnounceClass', $('#ddlEIPAnnounceClassValue select option:selected').text());

        if (frm054['EIPAnnounceDeptValue'] == '') {
            msg += (validateMsg['ddlEIPAnnounceDeptValue'] + '\n');
            result = false;
        }

        if (frm054['EIPAnnounceClassValue'] == '') {
            msg += (validateMsg['ddlEIPAnnounceClassValue'] + '\n');
            result = false;
        }

        if ($cocodeOptions.length === 0) {
            msg += (validateMsg['libEIPAnnounceCocodeList'] + '\n');
            result = false;
        }

        if (frm054['EIPAnnounceTopic'] == '') {
            msg += (validateMsg['txtEIPAnnounceTopic'] + '\n');
            result = false;
        }

        if (frm054['EIPAnnounceContent'] == '') {
            msg += (validateMsg['txtEIPAnnounceContent'] + '\n');
            result = false;
        }

        if (frm054['EIPAnnounceDateS'] == '' || frm054['EIPAnnounceDateE'] == '') {
            msg += (validateMsg['dtpEIPAnnounceDate'] + '\n');
            result = false;
        }

        if (frm054['EIPAnnounceDateS'] > frm054['EIPAnnounceDateE'] && frm054['EIPAnnounceDateE'] != '') {
            msg += (validateMsg['dtpEIPAnnounceDateSE'] + '\n');
            result = false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}


function ddlAppTypechangeapply(val, e, target) {

    var bpStation = $("#hfBpStation").val();

    if (bpStation == "" || bpStation == undefined) {
        bpStation = "Apply";
    }

    if (val == '0') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ext-element-14')[0].selectedIndex = 0;
            $('#ext-element-16')[0].selectedIndex = 0;
        }

        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue'])

    }

    if (val == '01') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ddlSexHH select').val('01');
            $('#ddlEexHH select').val('01');
        }
        $('#divFloorOption').hide();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);

    }

    if (val == '02') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ddlSexHH select').val('08');
            $('#ddlEexHH select').val('18');
        }
        $('#divFloorOption').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);
    }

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
        $divRoutineAnnounceDeptno.children().show();
        return true;
    }

    $divRoutineAnnounceDeptno.children().hide();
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

    var grid = agent.findGridFromTableName('', 'FRM054_D1');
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

    var grid = agent.findGridFromTableName('', 'FRM054_D1');
    grid.deleteBlocks(index - 1, 1);
}

function doTransaction(data) {
  
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm054.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    TOPCO.setFormValue('FRM054', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM054', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('FRM054', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM054', 'MailTo', resultData.MailTo);

    return true;
}