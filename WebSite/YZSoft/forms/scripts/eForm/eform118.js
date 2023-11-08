function applyDoTransaction(data, action) {
    var frm118 = data['FormData']['FRM118'];

    data['FormData']['FRM118'].B2BUrl = data['FormData']['FRM118'].B2BUrl.trim();
    data['FormData']['FRM118'].AccountName = data['FormData']['FRM118'].AccountName.trim();
    data['FormData']['FRM118'].SubAccountName = data['FormData']['FRM118'].SubAccountName.trim();
    data['FormData']['FRM118'].NowPassword = data['FormData']['FRM118'].NowPassword.trim();

    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })

    if (!validation(data)) return false;

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        //若申請人與窗口人員不同且會簽人員不包含窗口人員，會簽人員欄位第一位插入窗口人員
        if (data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm118['ContactEmpNo'] && cosignusers.indexOf(frm118['ContactEmpNo']) == -1) {
            TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
                CosignUser: frm118['ContactEmpNo'],
                CosignUserName: frm118['ContactEmpName']
            });
        }
        if (frm118['SubAccountName'] == '' || frm118['SubAccountName'] == null) {
            TOPCO.setFormValue('FRM118', 'SubAccountName', 'N/A');
        }
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM118', key, val);
        }
    }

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
    } else if (RegExp(strRegex).test(frm118['B2BUrl']) == false) {
        msg += (validateMsg['txtB2BUrlRegexValue'] + '\n');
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
        //} else if (frm118['SubAccountName'] == '') {
        //    msg += (validateMsg['txtSubAccountNameValue'] + '\n');
        //    result = false;
        //    $("div[id=lblSubAccountNameTitle]").find('span').addClass('font-red');
        //    if (msg != '') alert(msg);
        //    return result;
    } else if (frm118['ContactEmpNo'] == '') {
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
    } else if ($('#hidBpStation').val() == '' && frm118['NowPassword'] == '') {
        msg += (validateMsg['txtNowPasswordValue'] + '\n');
        result = false;
        $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm118['PassCanChange'] == '1' || frm118['PassCanChange'] == '0') {
        //若密碼能變更欄位選擇“能”：
        var $PassFormat = frm118['PassFormat'];
        var $nowPassword = frm118['NowPassword'];
        var $length = 0;

        if (frm118['PassCanChange'] == '1') {//能:1
            $length = frm118['PassLength'];
        } else {//不能:0
            $length = $nowPassword.length;
        }
        var regex2 = new RegExp("^[A-Za-z\\d]{" + $length + "}$");//大小寫英數字（不限制每種都有）
        var regex3 = new RegExp("^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)[A-Za-z\\d]{" + $length + "}$");//大小寫英數字（三種都有）
        var regex4 = new RegExp("^[A-Za-z\\d!@#$%^&*]{" + $length + "}$");//數字、特殊符號、大寫英文字（三種都有）
        var regex5 = new RegExp("^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)(?=.*[!@#$%^&*])[A-Za-z\\d!@#$%^&*]{" + $length + "}$");//大小寫英數字、特殊符號（四種都有）

        if ($PassFormat == '2' && !regex2.test($nowPassword)) {
            if (frm118['PassCanChange'] == '1') {
                msg += (validateMsg['regexNowPasswordValue1'] + '\n');
            } else {
                msg += (validateMsg['regexNowPasswordValue0'] + '\n');
            }
            result = false;
            $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        } else if ($PassFormat == '3' && !regex3.test($nowPassword)) {
            if (frm118['PassCanChange'] == '1') {
                msg += (validateMsg['regexNowPasswordValue1'] + '\n');
            } else {
                msg += (validateMsg['regexNowPasswordValue0'] + '\n');
            }
            result = false;
            $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        } else if ($PassFormat == '4' && !regex4.test($nowPassword)) {
            if (frm118['PassCanChange'] == '1') {
                msg += (validateMsg['regexNowPasswordValue1'] + '\n');
            } else {
                msg += (validateMsg['regexNowPasswordValue0'] + '\n');
            }
            result = false;
            $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        } else if ($PassFormat == '5' && !regex5.test($nowPassword)) {
            if (frm118['PassCanChange'] == '1') {
                msg += (validateMsg['regexNowPasswordValue1'] + '\n');
            } else {
                msg += (validateMsg['regexNowPasswordValue0'] + '\n');
            }
            result = false;
            $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return result;
        }

    }
    else if (frm118['PersonalUse'] == '') {
        msg += (validateMsg['rblPersonalUseValue'] + '\n');
        result = false;
        $("div[id=lblPersonalUseTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && validationD1(data) != '') {
        result = false;
        alert(validationD1(data));
        return result;
    } else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && CheckAccountInfo(frm118['B2BUrl'], frm118['AccountName'], frm118['SubAccountName']) > 0) {//該用戶已經存在！
        msg += (validateMsg['accountError'] + '\n');
        result = false;
        //$("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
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
        msg += (validateMsg['cb1WorkScopeIDValue'] + '\n');
        result = false;
        $("div[id=lblWorkScopeItemIDTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    } else {
        //WorkScopeID 一、接收、確認/回覆資訊
        var checkCount1 = 0;
        var checkCount2 = 0;
        //判斷其他是否有填寫textBox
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
            $("div[id=lblWorkScopeName2]").find('span').addClass('font-red');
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
    } else {
        $('#hidContactCoCode input').val('');
        $('#hidContactDeptNo input').val('');
        $('#hidContactDeptName input').val('');
        $('#lblContactEmail span').text('');
    }
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

//初始化WorkScopeItemName
function init_txtWorkScopeItemName(workScopeID) {
    var $div = $('<div>');
    var $input = $('<input>');
    $input.attr('id', 'txtWorkScopeItemName' + workScopeID + '').attr('type', 'text').prop('disabled', true);
    //$input.attr('BorderColor', '#DCDCDC').attr('BorderWidth', '1')
    $input.addClass('BPMelementA').addClass('form-control');
    $input.css('display', 'inline');
    $input.css('padding-left', '6px');
    $input.css('padding-right', '6px');
    $div.append($input);
    $("input:checkbox[name^='cbxWorkScope" + workScopeID + "'][value='" + 10 + "']").parent().append($div);
}
//WorkScopeItemName數據填充共用apply、approve
function init_WorkScopeItemData(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    $("input:checkbox[name^='cbxWorkScope1']").prop('disabled', disableType);
    $("input:checkbox[name^='cbxWorkScope2']").prop('disabled', disableType);
    for (var i = 0; i < data.length; i++) {
        if (data[i].WorkScopeID == '1') {
            $("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true).css('opacity', '1');
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemName1').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }
        if (data[i].WorkScopeID == '2') {
            $("input:checkbox[name^='cbxWorkScope2'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true).prop('disabled', disableType).css('opacity', '1');
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemName2').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScope2'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }

    }
    GetCheckBoxListInput();//依照勾選資料產生FRM118_D1
}

///取得窗口申請執行之作業範圍勾選的清單(input版本)
function GetCheckBoxListInput() {
    var dt = null;
    if (agent.findGridFromTableName('', 'FRM118_D1') != undefined) agent.findGridFromTableName('', 'FRM118_D1').clearBlocks();
    var dt1 = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID1 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName1 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        var temp = '';
        if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
            $('#txtWorkScopeItemName1').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemName1').val();
            WorkScopeItemKeyValue = $('#txtWorkScopeItemName1').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue, 'WorkScopeItemKey': WorkScopeItemKeyValue }
        return temp;
    })
    var dt2 = $("input:checkbox[name^='cbxWorkScope2']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID2 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName2 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        if (this.value == '10') {
            $('#txtWorkScopeItemName2').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemName2').val();
            WorkScopeItemKeyValue = $('#txtWorkScopeItemName2').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue, 'WorkScopeItemKey': WorkScopeItemKeyValue }
        return temp;
    })
    dt = $.merge(dt1, dt2);
    var checkCount1 = 0;
    var checkCount2 = 0;
    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            if (dt[i].WorkScopeID == '1' && dt[i].WorkScopeItemID == '10') checkCount1++;
            if (dt[i].WorkScopeID == '2' && dt[i].WorkScopeItemID == '10') checkCount2++;
            if (agent.findGridFromTableName('', 'FRM118_D1') != undefined) {
                agent.findGridFromTableName('', 'FRM118_D1').appendBlock(0);
                agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[1].setValue(dt[i].WorkScopeID);
                agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[2].setValue(dt[i].WorkScopeName);
                agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[3].setValue(dt[i].WorkScopeItemID);
                agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[4].setValue(dt[i].WorkScopeItemName);
                agent.findGridFromTableName('', 'FRM118_D1').Blocks[i].Eles[5].setValue(dt[i].WorkScopeItemKey);
            }
        }
    }

    if (checkCount1 == 0) {
        $('#txtWorkScopeItemName1').prop('disabled', true);
        $('#txtWorkScopeItemName1').val('');
    };
    if (checkCount2 == 0) {
        $('#txtWorkScopeItemName2').prop('disabled', true);
        $('#txtWorkScopeItemName2').val('')
    };
    if (agent.urlParams.tid != undefined) {
        $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
    }
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
        var lockType = true;//鎖定
        $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
    }


}
function CheckAccountInfo(url, account, subAccount) {
    var data = { FRM118: { Url: url, Account: account, SubAccount: subAccount } };
    var resultData = TOPCO.ajax('../../Handlers/eForm118.ashx?method=CheckAccountInfo', data);
    return resultData.length;
}
