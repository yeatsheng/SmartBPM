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

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })
    //取的附加檔案
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    })

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm005.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    if ($('#hidBpStation').val() == '') {
        var arrA = resultData.DestinationUserA.split(';'); //取階層主管轉陣列
        var result = $(cosignusers).filter(arrA).toArray() //取會簽人員和階層主管的交集，有交集就是重複
        //會簽人員為階層主管
        if (cosignusers.length > 0 && resultData.DestinationUserA != null && result.length > 0) {
            alert(validateMsg['CosignUserIndexOfValue']);
            return false;
        }
        //若類別選擇"組織異動(3)"或"職務授權及代理人辦法(4)"時，無上傳附加檔案
        if ((frm005['ApplyType'] == '3' || frm005['ApplyType'] == '4') && files.length == 0) {
            alert(validateMsg['ApplyType_' + frm005['ApplyType'] + '']);
            return false;
        }
    }

    //專案簽核API出錯訊息
    if (resultData.DestinationUserP != null && resultData.DestinationUserP.indexOf('API') != -1) {
        alert(resultData.DestinationUserP);
        return false;
    }
    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('FRM005', 'ProjNo', $('#uctApproveType_ddlProjNo select').val());
        TOPCO.setFormValue('FRM005', 'ProjName', approvetype);
        TOPCO.setFormValue('FRM005', 'DestinationUserB', resultData.DestinationUserB);
        TOPCO.setFormValue('FRM005', 'DestinationUserP', resultData.DestinationUserP);
        TOPCO.setFormValue('FRM005', 'DestinationUserF', resultData.DestinationUserF);
        if (frm005['ApplyType'] == '3' || frm005['ApplyType'] == '4')
            TOPCO.setFormValue('FRM005', 'MailReceiver', resultData.MailReceiver);
    }

    //為了不要上呈後，將階層主管簽核資料蓋掉，需要加上判斷
    if ($('#hidBpStation').val() == '' || ($('#hidBpStation').val() == 'A' && YZSoft.LoginUser.Account != $('#hidGroupChairman').val()))
        TOPCO.setFormValue('FRM005', 'DestinationUserA', resultData.DestinationUserA);

    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserA = resultData.DestinationUserA;
        if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0) {
            destinationuserA = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM005', 'DestinationUserA', destinationuserA);
        }
    }

    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm005 = data['FormData']['FRM005'];
    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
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
        //簽核類別後欄位依序檢核
        else {
            if (validationD1(data) != '') {
                result = false;
                alert(validationD1(data));
            }
            return result;
        }
    }
    //無專案簽核時依序檢核各欄位
    else {
        if (validationD1(data) != '') {
            result = false;
            alert(validationD1(data));
        }
        return result;
    }
       
    if (msg != '') alert(msg);

    return result;
}
function validationD1(data) {
    var msg = '';
    $("div[id=lblApplyTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblContextTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsReportToChairmanTitle]").find('span').removeClass('font-red');
    var frm005 = data['FormData']['FRM005'];
    if (frm005['ApplyType'] == '') {
        msg += (validateMsg['ddlApplyTypeValue'] + '\n');
        result = false;
        $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    if ($('#hidBpStation').val() == '') {
        if (frm005['Topic'] == '' || frm005['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtTopicValue'] + '\n');
            result = false;
            $("div[id=lblTopicTitle]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }
        if (frm005['Context'] == '' || frm005['Context'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtContextValue'] + '\n');
            result = false;
            $("div[id=lblContextTitle]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }
    }    
    if (frm005['IsReportToChairman'] == '') {
        msg += (validateMsg['rblIsReportToChairmanValue'] + '\n');
        result = false;
        $("div[id=lblIsReportToChairmanTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    return msg;
}
function ApplyTypeValueChange(val, e, target) {
    if (val != '' && $(target).parent().parent().find('select option:selected').attr('applytypetip') != '') {
        $('#divExp').removeClass('d-none');
    }
    else {
        $('#divExp').addClass('d-none');
    }
    $(target).find('span').text($(target).parent().parent().find('select option:selected').attr('applytypetip'));
    return false;
}
function ApplyTypeValueChange1(val, e, target) {
    $(target).find('input').val($(target).parent().parent().find('select option:selected').attr('tiptitlekey'));
    return true;
}
function ApplyTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}