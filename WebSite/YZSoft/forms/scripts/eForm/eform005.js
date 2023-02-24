function applyDoTransaction(data, action) {
    var approvetype = null;
    var frm005 = data['FormData']['FRM005'];
    if (frm005 != null) {
        frm005['ProjNo'] = $('#uctApproveType_ddlProjNo select').val();
        frm005['ProjName'] = $('#uctApproveType_ddlProjNo select :selected').text();
        if (frm005['ApproveType'] == 'PRJ')
            approvetype = $('#uctApproveType_ddlProjNo select :selected').text();
    }
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm005.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    if (resultData.DestinationUserP != null && resultData.DestinationUserP.indexOf('API') != -1) {
        alert(resultData.DestinationUserP);
        return false;
    }
    //將要寫入的資料補充進去
    TOPCO.setFormValue('FRM005', 'ProjNo', $('#uctApproveType_ddlProjNo select').val());
    TOPCO.setFormValue('FRM005', 'ProjName', approvetype);
    TOPCO.setFormValue('FRM005', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM005', 'DestinationUserP', resultData.DestinationUserP);
    TOPCO.setFormValue('FRM005', 'DestinationUserA', resultData.DestinationUserA);

    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserA = $("#hidDestinationUserA").val();
        if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
            destinationuserA = destinationuserA.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM005', 'DestinationUserA', destinationuserA);
    }

    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm005 = data['FormData']['FRM005'];

    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblContextTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsReportToChairmanTitle]").find('span').removeClass('font-red');
    $('#ddlDocNo').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        //沒選擇簽核類別
        if (frm005['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm005['ApproveType'] == 'PRJ' && frm005['ProjNo'] == '') {
            msg += (validateMsg['uctProjValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }

    }
    else {
        if (frm005['Topic'] == '') {
            msg += (validateMsg['txtTopicValue'] + '\n');
            result = false;
            $("div[id=lblTopicTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm005['Context'] == '') {
            msg += (validateMsg['txtContextValue'] + '\n');
            result = false;
            $("div[id=lblContextTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm005['IsReportToChairman'] == '') {
            msg += (validateMsg['rblIsReportToChairmanValue'] + '\n');
            result = false;
            $("div[id=lblIsReportToChairmanTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
       
    if (msg != '') alert(msg);

    return result;
}

function ApplyTypeValueChange(val, e, target) {
    if ($(target).parent().parent().find('select option:selected').attr('applytypetip') != '') {
        $('#divExp').removeClass('d-none');
    }
    else {
        $('#divExp').addClass('d-none');
    }
    $(target).find('span').text($(target).parent().parent().find('select option:selected').attr('applytypetip'));
    return false;
}
function ApplyTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}