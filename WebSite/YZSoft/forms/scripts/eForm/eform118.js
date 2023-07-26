function applyDoTransaction(data, action) {
    var frm118 = data['FormData']['FRM118'];

    TOPCO.tempData = data;

    ////取得會簽人員
    //var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
    //    return cos.CosignUser;
    //})
    ////取的附加檔案
    //var files = TOPCO.getUploadFiles().map(function (file) {
    //    return file.fileid;
    //})

    //if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM118', key, val);
        }
    }
    ////action為送件則略過集董簽核
    //if ($('#hidIsReportToChairman').val() == 'NO') {
    //    var groupChairman = $('#hidGroupChairman').val();
    //    var destinationuserA = resultData.DestinationUserA;
    //    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0) {
    //        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
    //        TOPCO.setFormValue('FRM005', 'DestinationUserA', destinationuserA);
    //    }
    //}
    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm118 = data['FormData']['FRM118'];
    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        //沒選擇簽核類別
        if (frm118['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm118['ApproveType'] == 'PRJ' && frm118['ProjNo'] == '') {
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
    var frm118 = data['FormData']['FRM118'];
    if (frm118['ApplyType'] == '') {
        msg += (validateMsg['ddlApplyTypeValue'] + '\n');
        result = false;
        $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    if ($('#hidBpStation').val() == '') {
        if (frm118['Topic'] == '' || frm118['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtTopicValue'] + '\n');
            result = false;
            $("div[id=lblTopicTitle]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }
        if (frm118['Context'] == '' || frm118['Context'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtContextValue'] + '\n');
            result = false;
            $("div[id=lblContextTitle]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }
    }
    if (frm118['IsReportToChairman'] == '') {
        msg += (validateMsg['rblIsReportToChairmanValue'] + '\n');
        result = false;
        $("div[id=lblIsReportToChairmanTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    return msg;
}

function PassUpdateFreqChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PassFormatChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PersonalUseChange(val, e, target) {
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $("input:radio[name='rblPersonalUse']:checked").val();
    return true;
}
function atcContactValueChange(e, row, text) {
    if (row != null) {
        $('#hidContactCoCode input').val(YZSoft.LoginUser.CoCode);
        $('#hidContactDeptNo input').val(row.DEPTNO);
        $('#hidContactDeptName input').val(row.DEPTABBV);
        $('#lblContactEmail span').text(row.MAILBOX);
    }
}
//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['txtQtyIsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

///取得窗口申請執行之作業範圍
function GetWorkScope() {
    //$('#hidAchievementDate input').val($('#hidYYYY').find('input').val() + '-' + $('#hidMM').find('input').val() + '-' + '01');
    //var strYM = $('#hidYYYY').find('input').val() + $('#hidMM').find('input').val();
    //var deptno = $('#atcDept_txt_Value').val();
    //if (strYM != '' && deptno != '') {
    var data = { FRM118_WorkScope: { WorkScopeID: '1', eFormID: '118' } };
    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=GetWorkScope', data);

    //agent.findGridFromTableName('', 'FRM020_D1').clearBlocks();
    //$('#trNoData').remove();

    //if (resultData.length > 0) {
    //    for (var i = 0; i < resultData.length; i++) {
    //        agent.findGridFromTableName('', 'FRM020_D1').appendBlock(0);
    //        var Acct_Attr_name = resultData[i].Acct_Attr_name;
    //        var ACTUAL_AMT = resultData[i].ACTUAL_AMT;
    //        var BG_AMT = resultData[i].BG_AMT;
    //        var Diff_Amt = resultData[i].Diff_Amt;
    //        var Diff_Rate = resultData[i].Diff_Rate;
    //        var ACH_Rate = resultData[i].ACH_Rate;
    //        var DifferenceDesc = resultData[i].DifferenceDesc;

    //        var YM = resultData[i].YM;
    //        var DeptNo = resultData[i].DeptNo;
    //        var DeptName = resultData[i].DeptName;
    //        var BI_RPT_ID = resultData[i].BI_RPT_ID;
    //        var Acct_Attr_id = resultData[i].Acct_Attr_id;

    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[0].setValue(Acct_Attr_name);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[1].setValue(formatNum(ACTUAL_AMT));
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[2].setValue(formatNum(BG_AMT));
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[3].setValue(formatNum(Diff_Amt));
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[4].setValue(formatPer(Diff_Rate));
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[5].setValue(formatPer(ACH_Rate));
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[6].setValue(DifferenceDesc);

    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[7].setValue(ACTUAL_AMT);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[8].setValue(BG_AMT);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[9].setValue(Diff_Amt);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[10].setValue(Diff_Rate);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[11].setValue(ACH_Rate);

    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[12].setValue(YM);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[13].setValue(DeptNo);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[14].setValue(DeptName);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[15].setValue(BI_RPT_ID);
    //        agent.findGridFromTableName('', 'FRM020_D1').Blocks[i].Eles[16].setValue(Acct_Attr_id);

    //    }
    //    TOPCO.showLoading(false);
    //} else {
    //    $('#tableD1 tbody').append($('<tr></tr>').attr('id', 'trNoData').addClass('BorderedLR').append($('<td></td>').attr('colspan', '8').text(validateMsg['NoProfitandLossDataValue'])));
    //    $('#trData').addClass('d-none');
    //    TOPCO.showLoading(false);
    //}
    //}
    return true;
}


/// 取得窗口人員
function GetContact() {

    var data = { FRM118_WorkScope: { WorkScopeID: '1', eFormID: '118' } };
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=GetContact', data);
    return true;
}


    //function ApplyTypeValueChange(val, e, target) {
//    if (val != '' && $(target).parent().parent().find('select option:selected').attr('applytypetip') != '') {
//        $('#divExp').removeClass('d-none');
//    }
//    else {
//        $('#divExp').addClass('d-none');
//    }
//    $(target).find('span').text($(target).parent().parent().find('select option:selected').attr('applytypetip'));
//    return false;
//}
//function ApplyTypeValueChange1(val, e, target) {
//    $(target).find('input').val($(target).parent().parent().find('select option:selected').attr('tiptitlekey'));
//    return true;
//}
