function applyDoTransaction(data, action) {
    var frm119 = data['FormData']['FRM119'];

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
        if (data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm119['ContactEmpNo'] && cosignusers.indexOf(frm119['ContactEmpNo']) == -1) {
            TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
                CosignUser: frm119['ContactEmpNo'],
                CosignUserName: frm119['ContactEmpName']
            });
        }
        if (frm119['SubAccountName'] == '' || frm119['SubAccountName'] == null) {
            TOPCO.setFormValue('FRM119', 'SubAccountName', 'N/A');
        }
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM119', key, val);
        }
    }

    return true;
}

function validation(data) {//FRM119
    var msg = '';
    var result = true;
    var frm119 = data['FormData']['FRM119'];

    $("div[id=lblB2BNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblB2BUrlTitle]").find('span').removeClass('font-red');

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

    if (frm119['B2BName'] == '') {
        msg += (validateMsg['txtB2BNameValue'] + '\n');
        result = false;
        $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm119['B2BUrl'] == '') {
        msg += (validateMsg['txtB2BUrlValue'] + '\n');
        result = false;
        $("div[id=lblB2BUrlTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (frm119['PassFormat'] == '') {
        msg += (validateMsg['ddlPassFormatValue'] + '\n');
        result = false;
        $("div[id=lblPassFormatTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && validationD1(data) != '') {
        result = false;
        alert(validationD1(data));
        return result;
    } else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && CheckAccountInfo(frm119['B2BUrl'], frm119['AccountName'], frm119['SubAccountName']) > 0) {//該用戶已經存在！
        msg += (validateMsg['accountError'] + '\n');
        result = false;
        //$("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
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
//異動後-窗口人員
function atcChangeContactValueChange(e, row, text) {
    if (row != null) {
        $('#hidChangeContactCoCode input').val(YZSoft.LoginUser.CoCode);
        $('#hidChangeContactDeptNo input').val(row.DEPTNO);
        $('#hidChangeContactDeptName input').val(row.DEPTABBV);
        $('#lblChangeContactEmail span').text(row.MAILBOX);
    } else {
        $('#hidChangeContactCoCode input').val('');
        $('#hidChangeContactDeptNo input').val('');
        $('#hidChangeContactDeptName input').val('');
        $('#lblChangeContactEmail span').text('');
    }
} 
//公司/網域名稱

function B2BNameValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var $this = $(target).parent().find('select option:selected'); 
    $(target).closest('td').find('#lblB2BUrl span').text($this.attr('data-B2BUrl'))
    $(target).closest('td').find('#lblAccountName span').text($this.attr('data-AccountName'))
    $(target).closest('td').find('#lblSubAccountName span').text($this.attr('data-SubAccountName'))
    $(target).closest('td').find('#lblContactEmpName span').text($this.attr('data-ContactEmpName'))
    $(target).closest('td').find('#lblContactEmail span').text($this.attr('data-ContactEmail'))
     
    return true;
}

//異動明細-新增
function addD3Row() {
    var grid = agent.findGridFromTableName('', 'FRM119_D3');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
}
//異動明細-刪除
function delD3Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM119_D3');
    grid.deleteBlocks(index - 1, 1);
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

//初始化公司/網域名稱
function initB2BNameInfo() {
    var data = { FRM119: { CoCode: YZSoft.LoginUser.CoCode } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetB2BNameInfo', data);
    if (resultData.length > 0) {
        for (var i = 0; i < resultData.length; i++) {
            var B2BName = resultData[i].B2BName;
            var AccountName = resultData[i].AccountName;
            var SubAccountName = resultData[i].SubAccountName;
            var ContactCoCode = resultData[i].ContactCoCode;
            var ContactDeptNo = resultData[i].ContactDeptNo;
            var ContactDeptName = resultData[i].ContactDeptName;
            var ContactEmpNo = resultData[i].ContactEmpNo;
            var ContactEmpName = resultData[i].ContactEmpName;
            var ContactEmail = resultData[i].ContactEmail;
            $('#ddlB2BNameInfo select').append($('<option></option>').text(B2BName).val(B2BName)
                .data("AccountName", AccountName)
                .data("SubAccountName", SubAccountName)
                .data("ContactCoCode", ContactCoCode)
                .data("ContactDeptNo", ContactDeptNo)
                .data("ContactDeptName", ContactDeptName)
                .data("ContactEmpNo", ContactEmpNo)
                .data("ContactEmpName", ContactEmpName)
                .data("ContactEmail", ContactEmail)
            );
        }
    }
}


//初始化WorkScopeItemName
function init_txtWorkScopeItemName(workScopeID) {
    var $div = $('<div>');
    var $input = $('<input>');
    $input.attr('id', 'txtWorkScopeItemName' + workScopeID + '').attr('type', 'text').prop('disabled', true);
    //$input.attr('BorderColor', '#DCDCDC').attr('BorderWidth', '1')
    $input.addClass('BPMelementA').addClass('form-control');
    $input.css('display', 'inline');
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
            $("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true);
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemName1').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScope1'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }
        if (data[i].WorkScopeID == '2') {
            $("input:checkbox[name^='cbxWorkScope2'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true).prop('disabled', disableType);
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemName2').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScope2'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }

    }
    GetCheckBoxListInput();//依照勾選資料產生FRM119_D2
}

///取得窗口申請執行之作業範圍勾選的清單(input版本)
function GetCheckBoxListInput() {
    var dt = null;
    agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
    var dt1 = $("input:checkbox[name^='cbxWorkScope1']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID1 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName1 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var temp = '';
        if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
            $('#txtWorkScopeItemName1').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemName1').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue }
        return temp;
    })
    var dt2 = $("input:checkbox[name^='cbxWorkScope2']:checked").map(function () {
        var WorkScopeIDValue = $('#hidWorkScopeID2 input').val();
        var WorkScopeNameValue = $('#lblWorkScopeName2 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        if (this.value == '10') {
            $('#txtWorkScopeItemName2').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemName2').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue }
        return temp;
    })
    dt = $.merge(dt1, dt2);
    var checkCount1 = 0;
    var checkCount2 = 0;
    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            if (dt[i].WorkScopeID == '1' && dt[i].WorkScopeItemID == '10') checkCount1++;
            if (dt[i].WorkScopeID == '2' && dt[i].WorkScopeItemID == '10') checkCount2++;
            agent.findGridFromTableName('', 'FRM119_D2').appendBlock(0);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[1].setValue(dt[i].WorkScopeID);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[2].setValue(dt[i].WorkScopeName);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[3].setValue(dt[i].WorkScopeItemID);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[4].setValue(dt[i].WorkScopeItemName);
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
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
        var lockType = true;//鎖定
        $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
    }
}


///取得B2B帳號資訊勾選的清單(input版本)//2023.08.17 追加
function GetB2BAccountList() {
    var dt = null;
    agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
    var dt = $("input:checkbox[name^='cbxB2BAccount']:checked").map(function () {
        var $target = $(this).closest('tr').find('label');
        var B2BNameValue = $($target[0]).text();
        var B2BUrlValue = $($target[1]).text();
        var AccountNameValue = $($target[2]).text();
        var SubAccountNameValue = $($target[3]).text();
        var temp = '';
        temp = { 'B2BName': B2BNameValue, 'B2BUrl': B2BUrlValue, 'AccountName': AccountNameValue, 'SubAccountName': SubAccountNameValue }
        return temp;
    })

    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            agent.findGridFromTableName('', 'FRM119_D1').appendBlock(0);
            agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[1].setValue(dt[i].B2BName);
            agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[2].setValue(dt[i].B2BUrl);
            agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[3].setValue(dt[i].AccountName);
            agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[4].setValue(dt[i].SubAccountName);
        }
    }

}






function CheckAccountInfo(url, account, subAccount) {
    var data = { FRM119: { Url: url, Account: account, SubAccount: subAccount } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=CheckAccountInfo', data);
    return resultData.length;
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
function initTable() {
    var resultData = GetB2BAcountInfo('A');
    var target = $('#B2BAcconutTable tbody');
    var chk = $('<input>').attr('type', 'checkbox');
    //<input class="form-check-input" type="checkbox" id='<%# "cbxWorkScope1_" + Container.ItemIndex %>'
    //name='<%# "cbxWorkScope1_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
    for (var i = 0; i < resultData.length; i++) {
        var tr = $('<tr>');
        tr.append($('<td>').append(chk));
        tr.append($('<td>').text(resultData[i].AccountName));
        tr.append($('<td>').text(resultData[i].B2BName));
        tr.append($('<td>').text(resultData[i].B2BUrl));
        tr.append($('<td>').text(resultData[i].ContactEmpNo));
        tr.append($('<td>').text(resultData[i].SubAccountName));
        $(target).append(tr);
    }
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

//測試service
/// <summary>
///取得B2B帳號資訊SQL語法
/// </summary>
/// <param name="cocode"></param>
/// <returns></returns>
function GetB2BAcountInfo(cocode) {
    var data = { FRM119: { cocode: cocode } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetB2BAcountInfo', data);
    return resultData;
}
/// <summary>
///取得窗口申請執行之作業範圍
/// </summary>
/// <param name="workscopeid"></param>
/// <param name="eformid"></param>
/// <returns></returns>
function GetWorkScope(workscopeid, eformid) {
    var data = { FRM119: { workscopeid: workscopeid, eformid: eformid } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetWorkScope', data);
    return resultData.length;
}
/// <summary>
///判斷是否已有核准人員SQL語法
/// </summary>
/// <param name="b2bUrl"></param>
/// <param name="accountName"></param>
/// <param name="subAccountName"></param>
/// <param name="permitCoCode"></param>
/// <param name="permitDeptNo"></param>
/// <param name="permitEmpNo"></param>
/// <returns></returns>
function GetApplyInfo(b2bUrl, accountName, subAccountName, permitCoCode, permitDeptNo, permitEmpNo) {
    var data = { FRM119: { b2bUrl: b2bUrl, accountName: accountName, subAccountName: subAccountName, permitCoCode: permitCoCode, permitDeptNo: permitDeptNo, permitEmpNo: permitEmpNo } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetApplyInfo', data);
    return resultData.length;
}

///////////////////////////////////////備存區///////////////////////////////////////

//function validation(data) {
//    var msg = '';
//    var result = true;
//    var frm119 = data['FormData']['FRM119'];

//    $("div[id=lblB2BNameTitle]").find('span').removeClass('font-red');
//    $("div[id=lblB2BUrlTitle]").find('span').removeClass('font-red');
//    $("div[id=lblAccountNameTitle]").find('span').removeClass('font-red');
//    $("div[id=lblSubAccountNameTitle]").find('span').removeClass('font-red');
//    $("div[id=lblContactEmpTitle]").find('span').removeClass('font-red');
//    $("div[id=lblPassCanChangeTitle]").find('span').removeClass('font-red');

//    $("div[id=lblPassLengthTitle]").find('span').removeClass('font-red');
//    $("div[id=lblPassUpdateFreqTitle]").find('span').removeClass('font-red');

//    $("div[id=lblPassFormatTitle]").find('span').removeClass('font-red');
//    $("div[id=lblNowPasswordTitle]").find('span').removeClass('font-red');
//    $("div[id=lblPersonalUseTitle]").find('span').removeClass('font-red');

//    $("div[id=lblWorkScopeItemIDTitle]").find('span').removeClass('font-red');

//    var strRegex = "^((https|http|ftp|rtsp|mms)?://)"
//        + "?(([0-9a-zA-Z_!~*'().&=+$%-]+: )?[0-9a-zA-Z_!~*'().&=+$%-]+@)?" //ftp的user@
//        + "(([0-9]{1,3}.){3}[0-9]{1,3}" // IP URL- 123.123.123.123
//        + "|" // allow IP和DOMAIN
//        + "([0-9a-zA-Z_!~*'()-]+.)*" // DOMAIN- www.
//        + "([0-9a-zA-Z][0-9a-zA-Z-]{0,61})?[0-9a-zA-Z]." // second DOMAIN
//        + "[a-z]{2,6})" // first level domain- .com or .museum
//        + "(:[0-9]{1,4})?" // port- :80
//        + "((/?)|" // a slash isn't required if there is no file name
//        + "(/[0-9a-zA-Z_!~*'().;?:@&=+$,%#-]+)+/?)$";

//    if (frm119['B2BName'] == '') {
//        msg += (validateMsg['txtB2BNameValue'] + '\n');
//        result = false;
//        $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (frm119['B2BUrl'] == '') {
//        msg += (validateMsg['txtB2BUrlValue'] + '\n');
//        result = false;
//        $("div[id=lblB2BUrlTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (RegExp(strRegex).test(frm119['B2BUrl']) == false) {
//        msg += (validateMsg['txtB2BUrlRegexValue'] + '\n');
//        result = false;
//        $("div[id=lblB2BUrlTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (frm119['AccountName'] == '') {
//        msg += (validateMsg['txtAccountNameValue'] + '\n');
//        result = false;
//        $("div[id=lblAccountNameTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//        //} else if (frm119['SubAccountName'] == '') {
//        //    msg += (validateMsg['txtSubAccountNameValue'] + '\n');
//        //    result = false;
//        //    $("div[id=lblSubAccountNameTitle]").find('span').addClass('font-red');
//        //    if (msg != '') alert(msg);
//        //    return result;
//    } else if (frm119['ContactEmpNo'] == '') {
//        msg += (validateMsg['atcChangeContactValue'] + '\n');
//        result = false;
//        $("div[id=lblContactEmpTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (frm119['PassCanChange'] == '') {
//        msg += (validateMsg['rblPassCanChangeValue'] + '\n');
//        result = false;
//        $("div[id=lblPassCanChangeTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (frm119['PassCanChange'] == '1') {
//        //若密碼能變更欄位選擇“能”：
//        //	密碼長度及密碼更新頻率為必填
//        //	若密碼長度 < 8，提示「密碼長度必須為不小於8的正整數」
//        if (frm119['PassLength'] == '') {
//            //密碼長度為必填
//            msg += (validateMsg['txtPassLengthValue'] + '\n');
//            result = false;
//            $("div[id=lblPassLengthTitle]").find('span').addClass('font-red');
//            if (msg != '') alert(msg);
//            return result;
//        } else if (frm119['PassLength'] < 8) {
//            //密碼長度必須為不小於8的正整數
//            msg += (validateMsg['txtPassLengthErrorValue'] + '\n');
//            result = false;
//            $("div[id=lblPassLengthTitle]").find('span').addClass('font-red');
//            if (msg != '') alert(msg);
//            return result;
//        } else if (frm119['PassUpdateFreq'] == '') {
//            //密碼更新頻率為必填
//            msg += (validateMsg['ddlPassUpdateFreqValue'] + '\n');
//            result = false;
//            $("div[id=lblPassUpdateFreqTitle]").find('span').addClass('font-red');
//            if (msg != '') alert(msg);
//            return result;
//        }
//    }

//    if (frm119['PassFormat'] == '') {
//        msg += (validateMsg['ddlPassFormatValue'] + '\n');
//        result = false;
//        $("div[id=lblPassFormatTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if ($('#hidBpStation').val() == '' && frm119['NowPassword'] == '') {
//        msg += (validateMsg['txtNowPasswordValue'] + '\n');
//        result = false;
//        $("div[id=lblNowPasswordTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if (frm119['PersonalUse'] == '') {
//        msg += (validateMsg['rblPersonalUseValue'] + '\n');
//        result = false;
//        $("div[id=lblPersonalUseTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    } else if ($('#hidBpStation').val() == '' && validationD1(data) != '') {
//        result = false;
//        alert(validationD1(data));
//        return result;
//    } else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && CheckAccountInfo(frm119['B2BUrl'], frm119['AccountName'], frm119['SubAccountName']) > 0) {//該用戶已經存在！
//        msg += (validateMsg['accountError'] + '\n');
//        result = false;
//        //$("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
//        if (msg != '') alert(msg);
//        return result;
//    }

//    if (msg != '') alert(msg);

//    return result;
//}
//function validationD1(data) {
//    var msg = '';
//    var frm119_D2 = data['FormData']['FRM119_D2'];

//    $("div[id=lblWorkScopeItemIDTitle]").find('span').removeClass('font-red');
//    $("div[id=lblWorkScopeName1]").find('span').removeClass('font-red');
//    $("div[id=lblWorkScopeName2]").find('span').removeClass('font-red');

//    //確認是否有選取
//    if (frm119_D2.length == 0) {
//        msg += (validateMsg['cb1WorkScopeIDValue'] + '\n');
//        result = false;
//        $("div[id=lblWorkScopeItemIDTitle]").find('span').addClass('font-red');
//        if (msg != '')
//            return msg;
//    } else {
//        //WorkScopeID 一、接收、確認/回覆資訊
//        var checkCount1 = 0;
//        var checkCount2 = 0;
//        //判斷其他是否有填寫textBox
//        for (var i = 0; i < frm119_D2.length; i++) {
//            if (frm119_D2[i]['WorkScopeID'] == '1' && frm119_D2[i]['WorkScopeItemID'] == '10' && frm119_D2[i]['WorkScopeItemName'] == '') checkCount1++;
//            if (frm119_D2[i]['WorkScopeID'] == '2' && frm119_D2[i]['WorkScopeItemID'] == '10' && frm119_D2[i]['WorkScopeItemName'] == '') checkCount2++;
//        }
//        if (checkCount1 > 0) {
//            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
//            result = false;
//            $("div[id=lblWorkScopeName1]").find('span').addClass('font-red');
//            if (msg != '')
//                return msg;
//        }
//        if (checkCount2 > 0) {
//            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
//            result = false;
//            $("div[id=lblWorkScopeName2]").find('span').addClass('font-red');
//            if (msg != '')
//                return msg;
//        }

//    }

//    return msg;
//}
