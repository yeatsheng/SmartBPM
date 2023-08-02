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
    //$('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    ////有專案簽核時先檢核簽核類別再依序檢核各欄位
    //if ($('#hidIsShowApproveType').val() == '') {
    //    //沒選擇簽核類別
    //    if (frm118['ApproveType'] == '') {
    //        msg += (validateMsg['uctApproveTypeValue'] + '\n');
    //        $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
    //        if (msg != '') {
    //            result = false;
    //            alert(msg);
    //        }
    //        return result;
    //    }
    //    //選擇專案但沒選專案編號
    //    else if (frm118['ApproveType'] == 'PRJ' && frm118['ProjNo'] == '') {
    //        msg += (validateMsg['uctProjValue'] + '\n');
    //        $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
    //        if (msg != '') {
    //            result = false;
    //            alert(msg);
    //        }
    //        return result;
    //    }
    //    //簽核類別後欄位依序檢核
    //    else {
    //        if (validationD1(data) != '') {
    //            result = false;
    //            alert(validationD1(data));
    //        }
    //        return result;
    //    }

    //}
    ////無專案簽核時依序檢核各欄位
    //else {
    //    if (validationD1(data) != '') {
    //        result = false;
    //        alert(validationD1(data));
    //    }
    //    return result;
    //}

    $("div[id=lblB2BNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblB2BUrlTitle]").find('span').removeClass('font-red');
    $("div[id=lblAccountNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblSubAccountNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblContactEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblPassCanChangeTitle]").find('span').removeClass('font-red');

    $("div[id=lblPassLengthTitle]").find('span').removeClass('font-red');
    $("div[id=lblPassUpdateFreqTitle]").find('span').removeClass('font-red');

    $("div[id=lblPassFormatTitle]").find('span').removeClass('font-red');
    $("div[id=lblNowPasswordTitle]").find('span').removeClass('font-red');
    $("div[id=lblPersonalUseTitle]").find('span').removeClass('font-red');

    $("div[id=lblWorkScopeItemIDTitle]").find('span').removeClass('font-red');

    var strRegex = "^((https|http|ftp|rtsp|mms)?://)"
        + "?(([0-9a-zA-Z_!~*'().&=+$%-]+: )?[0-9a-zA-Z_!~*'().&=+$%-]+@)?" //ftp的user@
        + "(([0-9]{1,3}.){3}[0-9]{1,3}" // IP URL- 123.123.123.123
        + "|" // allow IP和DOMAIN
        + "([0-9a-zA-Z_!~*'()-]+.)*" // DOMAIN- www.
        + "([0-9a-zA-Z][0-9a-zA-Z-]{0,61})?[0-9a-zA-Z]." // second DOMAIN
        + "[a-z]{2,6})" // first level domain- .com or .museum
        + "(:[0-9]{1,4})?" // port- :80
        + "((/?)|" // a slash isn't required if there is no file name
        + "(/[0-9a-zA-Z_!~*'().;?:@&=+$,%#-]+)+/?)$";

    if (frm118['B2BName'] == '') {
        msg += (validateMsg['txtB2BNameValue'] + '\n');
        result = false;
        $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['B2BUrl'] == '') {
        msg += (validateMsg['txtB2BUrlValue'] + '\n');
        result = false;
        $("div[id=lblB2BUrlTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['AccountName'] == '') {
        msg += (validateMsg['txtAccountNameValue'] + '\n');
        result = false;
        $("div[id=lblAccountNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['SubAccountName'] == '') {
        msg += (validateMsg['txtSubAccountNameValue'] + '\n');
        result = false;
        $("div[id=lblSubAccountNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['Contact'] == '') {
        msg += (validateMsg['atcContactValue'] + '\n');
        result = false;
        $("div[id=lblContactEmpTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['PassCanChange'] == '') {
        msg += (validateMsg['rblPassCanChangeValue'] + '\n');
        result = false;
        $("div[id=lblPassCanChangeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['PassCanChange'] == '1') {
        //若密碼能變更欄位選擇“能”：
        //	密碼長度及密碼更新頻率為必填
        //	若密碼長度 < 8，提示「密碼長度必須為不小於8的正整數」
        if (frm118['PassLength'] == '') {
            //密碼長度為必填
            msg += (validateMsg['txtPassLengthValue'] + '\n');
            result = false;
            $("div[id=lblPassLengthTitle]").find('span').addClass('font-red');
        } else if (frm118['PassLength'].length < 8) {
            //密碼長度必須為不小於8的正整數
            msg += (validateMsg['txtPassLengthErrorValue'] + '\n');
            result = false;
            $("div[id=lblPassLengthTitle]").find('span').addClass('font-red');
        } else if (frm118['PassUpdateFreq'] == '') {
            //密碼更新頻率為必填
            msg += (validateMsg['ddlPassUpdateFreq'] + '\n');
            result = false;
            $("div[id=lblPassUpdateFreqTitle]").find('span').addClass('font-red');
        }
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['PassFormat'] == '') {
        msg += (validateMsg['ddlPassFormatValue'] + '\n');
        result = false;
        $("div[id=lblPassFormatTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['NowPassword'] == '') {
        msg += (validateMsg['txtNowPasswordValue'] + '\n');
        result = false;
        $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['PersonalUse'] == '') {
        msg += (validateMsg['rblPersonalUseValue'] + '\n');
        result = false;
        $("div[id=lblPersonalUseTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (validationD1(data) != '') {
        result = false;
        alert(validationD1(data));
        return result;

    } else if (strRegex.test(frm118['B2BName']) == false) {
        msg += (validateMsg['txtB2BUrlRegexValue'] + '\n');
        result = false;
        $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

    } else if ($('#hidBpStation').val() == 'FINISH') {//該用戶已經存在！
        msg += (validateMsg['txtB2BUrlRegexValue'] + '\n');
        result = false;
        $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}
function validationD1(data) {
    var msg = '';
    //$("div[id=lblApplyTypeTitle]").find('span').removeClass('font-red');
    //$("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    //$("div[id=lblContextTitle]").find('span').removeClass('font-red');
    //$("div[id=lblIsReportToChairmanTitle]").find('span').removeClass('font-red');
    var frm118 = data['FormData']['FRM118'];
    //if (frm118['ApplyType'] == '') {
    //    msg += (validateMsg['ddlApplyTypeValue'] + '\n');
    //    result = false;
    //    $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
    //    if (msg != '')
    //        return msg;
    //}
    //if ($('#hidBpStation').val() == '') {
    //    if (frm118['Topic'] == '' || frm118['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
    //        msg += (validateMsg['txtTopicValue'] + '\n');
    //        result = false;
    //        $("div[id=lblTopicTitle]").find('span').addClass('font-red');
    //        if (msg != '')
    //            return msg;
    //    }
    //    if (frm118['Context'] == '' || frm118['Context'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
    //        msg += (validateMsg['txtContextValue'] + '\n');
    //        result = false;
    //        $("div[id=lblContextTitle]").find('span').addClass('font-red');
    //        if (msg != '')
    //            return msg;
    //    }
    //}
    //if (frm118['IsReportToChairman'] == '') {
    //    msg += (validateMsg['rblIsReportToChairmanValue'] + '\n');
    //    result = false;
    //    $("div[id=lblIsReportToChairmanTitle]").find('span').addClass('font-red');
    //    if (msg != '')
    //        return msg;
    //}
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
    $(target).find('input').val($("input:radio[name='rblPersonalUse']:checked").parent().text());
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
//離開焦點判斷是否為數字
$('#txtPassLength').blur(function () {
    var $val = $('#txtPassLength input').val();
    if (isNaN == false) return;
})

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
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


///測試
function GetCheckBoxList() {
    //var val = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
    //    return this.value;
    //}).get().join(",");
    //console.log(val);
    //var txt = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
    //    return $(this).parent().text();
    //}).get().join(",");

    var dt = null;
    agent.findGridFromTableName('', 'FRM118_D1').clearBlocks();
    var dt1 = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
        var WorkScopeID = $('#hidWorkScopeID1 input').val();
        var WorkScopeName = $('#lblWorkScopeName1 span').text();
        var temp = { 'WorkScopeID': WorkScopeID, 'WorkScopeName': WorkScopeName, 'WorkScopeItemID': this.value, 'WorkScopeItemName': $(this).parent().text() }
        return temp;
    })
    var dt2 = $("input:checkbox[name^='cbxWorkScope2']:checked").map(function () {
        var WorkScopeID = $('#hidWorkScopeID2 input').val();
        var WorkScopeName = $('#lblWorkScopeName2 span').text();
        var temp = { 'WorkScopeID': WorkScopeID, 'WorkScopeName': WorkScopeName, 'WorkScopeItemID': this.value, 'WorkScopeItemName': $(this).parent().text() }
        return temp;
    })
    dt = $.merge(dt1, dt2);
    console.log(dt);
    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            agent.findGridFromTableName('', 'FRM118_D1').appendBlock(0);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[0].setValue(dt[i].WorkScopeID);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[1].setValue(dt[i].WorkScopeName);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[2].setValue(dt[i].WorkScopeItemID);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[3].setValue(dt[i].WorkScopeItemName);
        }
    }

}
///checkURL
function checkURL() {
    console.log('checkUrlStart');
    var data = { FRM118: { url: 'http://tw.yahoo.com', account: '04930', subAccount: '04930' } };
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=CheckAccountInfo', data);
    console.log('checkUrkEnd');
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
