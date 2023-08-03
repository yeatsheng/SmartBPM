function applyDoTransaction(data, action) {
    var frm118 = data['FormData']['FRM118'];
    TOPCO.tempData = data;

    if (!validation(data)) return false;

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
            if (msg != '') alert(msg);
            return result;
        } else if (frm118['PassLength'] < 8) {
            //密碼長度必須為不小於8的正整數
            msg += (validateMsg['txtPassLengthErrorValue'] + '\n');
            result = false;
            $("div[id=lblPassLengthTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        } else if (frm118['PassUpdateFreq'] == '') {
            //密碼更新頻率為必填
            msg += (validateMsg['ddlPassUpdateFreqValue'] + '\n');
            result = false;
            $("div[id=lblPassUpdateFreqTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        }
    }

    if (frm118['PassFormat'] == '') {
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
    } else if (RegExp(strRegex).test(frm118['B2BUrl']) == false) {
        msg += (validateMsg['txtB2BUrlRegexValue'] + '\n');
        result = false;
        $("div[id=lblB2BUrlTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

    } else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && checkURL() > 0) {//該用戶已經存在！
        msg += (validateMsg['accountError'] + '\n');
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
    var frm118_D1 = data['FormData']['FRM118_D1'];

    $("div[id=lblWorkScopeItemIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName1]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm118_D1.length == 0) {
        msg += (validateMsg['cb1WorkScopeIDValue'] + '!!!' + '\n');
        result = false;
        $("div[id=lblWorkScopeItemIDTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    } else {
        //WorkScopeID 一、接收、確認/回覆資訊
        var checkCount1 = 0;
        var checkCount2 = 0;
        for (var i = 0; i < frm118_D1.length; i++) {
            if (frm118_D1[i]['WorkScopeID'] == '1' && frm118_D1[i]['WorkScopeItemID'] == '10' && frm118_D1[i]['WorkScopeItemName'] == '') checkCount1++;
            if (frm118_D1[i]['WorkScopeID'] == '2' && frm118_D1[i]['WorkScopeItemID'] == '10' && frm118_D1[i]['WorkScopeItemName'] == '') checkCount2++;
        }
        if (checkCount1 > 0) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $("div[id=lblWorkScopeName1]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }
        if (checkCount2 > 0) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $("div[id=lblWorkScopeName1]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }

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
////離開焦點判斷是否為數字
//$('#txtPassLength').blur(function () {
//    console.log('~~~~');
//    var $val = $('#txtPassLength input').val();
//    if (isNaN == false) return;
//})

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
    var data = { FRM118_WorkScope: { WorkScopeID: '1', eFormID: '118' } };
    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=GetWorkScope', data);
    return true;
}


/// 取得窗口人員
function GetContact() {

    var data = { FRM118_WorkScope: { WorkScopeID: '1', eFormID: '118' } };
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=GetContact', data);
    return true;
}

function blurWorkScopeItemName(val, e, target) {
    console.log('txtWorkScopeItemName');
    $(target).find('input').blur(function () {
        GetCheckBoxList();
    });
}
//$('#txtWorkScopeItemName1 input').blur(function () {
//    console.log('txtWorkScopeItemName1');
//    GetCheckBoxList();
//});
//$('#txtWorkScopeItemName2').find('input').blur(function () {
//    console.log('txtWorkScopeItemName2');
//    GetCheckBoxList();
//});
///取得窗口申請執行之作業範圍勾選的清單
function GetCheckBoxList() {
    console.log('GetCheckBoxList');
    $('#txtWorkScopeItemName1 input').attr('disabled', true);
    $('#txtWorkScopeItemName2 input').attr('disabled', true);
    var dt = null;
    agent.findGridFromTableName('', 'FRM118_D1').clearBlocks();
    var dt1 = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID1 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName1 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).parent().text();
        var temp = '';
        if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
            $('#txtWorkScopeItemName1 input').removeAttr('disabled');
            WorkScopeItemNameValue = $('#txtWorkScopeItemName1 input').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue }
        return temp;
    })
    var dt2 = $("input:checkbox[name^='cbxWorkScope2']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID2 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName2 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).parent().text();
        if (this.value == '10') {
            $('#txtWorkScopeItemName2 input').removeAttr('disabled');
            WorkScopeItemNameValue = $('#txtWorkScopeItemName2 input').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue }
        return temp;
    })
    dt = $.merge(dt1, dt2);
    //console.log(dt);
    if (dt.length > 0) {
        var checkCount1 = 0;
        var checkCount2 = 0;
        for (var i = 0; i < dt.length; i++) {
            //console.log(dt[i].WorkScopeItemID + ':' + dt[i].WorkScopeItemName);
            if (dt[i].WorkScopeID == '1' && dt[i].WorkScopeItemID == '10') checkCount1++;
            if (dt[i].WorkScopeID == '2' && dt[i].WorkScopeItemID == '10') checkCount2++;
            agent.findGridFromTableName('', 'FRM118_D1').appendBlock(0);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[0].setValue(dt[i].WorkScopeID);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[1].setValue(dt[i].WorkScopeName);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[2].setValue(dt[i].WorkScopeItemID);
            agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[3].setValue(dt[i].WorkScopeItemName);
        }
        if (checkCount1 == 0) $('#txtWorkScopeItemName1 input').val('');
        if (checkCount2 == 0) $('#txtWorkScopeItemName2 input').val('');
    }

}
///checkURL
function checkURL() {
    console.log('checkUrlStart');
    var data = { FRM118: { url: 'http://tw.yahoo.com', account: '04930', subAccount: '04930' } };
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=CheckAccountInfo', data);
    console.log(resultData)
    console.log(resultData.length)
    console.log('checkUrkEnd');
    return resultData.length;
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
