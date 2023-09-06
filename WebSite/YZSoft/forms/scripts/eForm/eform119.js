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
        //TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        ////若申請人與窗口人員不同且會簽人員不包含窗口人員，會簽人員欄位第一位插入窗口人員
        //if (data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm119['ContactEmpNo'] && cosignusers.indexOf(frm119['ContactEmpNo']) == -1) {
        //    TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(0, 0, {
        //        CosignUser: frm119['ContactEmpNo'],
        //        CosignUserName: frm119['ContactEmpName']
        //    });
        //}
        //if (frm119['SubAccountName'] == '' || frm119['SubAccountName'] == null) {
        //    TOPCO.setFormValue('FRM119', 'SubAccountName', 'N/A');
        //}

        //var frm119_D3 = data['FormData']['FRM119_D3'];
        //for (var i = 0; i < frm119_D3.length; i++) {
        //    if (frm119[i].ApplyType == '1') {
        //        //清除非必要參數(異動B2B網址儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3',[i], 'ChangeB2BUrl', '');
        //        //清除非必要參數(異動帳號儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeAccountName', '');
        //        TOPCO.setFormValue('FRM119_D3', 'ChangeSubAccountName', '');
        //    } else if (frm119[i].ApplyType == '2') {
        //        //清除非必要參數(異動窗口人員)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmail', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpName', '');
        //        //清除非必要參數(異動B2B網址儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeB2BUrl', '');
        //        //清除非必要參數(異動帳號儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeAccountName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeSubAccountName', '');
        //    } else if (frm119[i].ApplyType == '3') {
        //        //清除非必要參數(異動窗口人員)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmail', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpName', '');
        //        //清除非必要參數(異動帳號儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeAccountName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeSubAccountName', '');
        //    } else if (frm119[i].ApplyType == '4') {
        //        //清除非必要參數(異動窗口人員)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactDeptName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmpName', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ContactEmail', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactCoCode', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactDeptNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpNo', '');
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeContactEmpName', '');
        //        //清除非必要參數(異動B2B網址儲存欄位)
        //        TOPCO.setFormValue('FRM119_D3' + [i], 'ChangeB2BUrl', '');

        //    }
        //}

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
//2023.09.01 追加FINISH抄寫功能
function FinishHandle(d, topcoData) {
    var data = TOPCO.ajax('../../Handlers/eForm119.ashx?method=FinishHandle', topcoData['FormData']);
    console.log(data);
    //return data.success === true;
    return data.checkType;
}
function validation(data) {//FRM119
    var msg = '';
    var result = true;
    var frm119 = data['FormData']['FRM119'];

    if ($('#hidBpStation').val() == '' && frm119['ApplyType'] == '1' && validationD1(data) != '') {//使用帳號申請單 檢核 B2B帳號
        result = false;
        alert(validationD1(data));
        return result;
    } else if ($('#hidBpStation').val() == '' && frm119['ApplyType'] == '1' && validationD2(data) != '') {//使用帳號申請單 檢核 窗口申請執行之作業範圍(可複選)
        result = false;
        alert(validationD2(data));
        return result;
    } else if ($('#hidBpStation').val() == '' && frm119['ApplyType'] == '2' && validationD3(data) != '') {//異動作業
        result = false;
        alert(validationD3(data));
        return result;
    }
    //else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && CheckAccountInfo(frm119['B2BUrl'], frm119['AccountName'], frm119['SubAccountName']) > 0) {//該用戶已經存在！
    //    msg += (validateMsg['accountError'] + '\n');
    //    result = false;
    //    //$("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
    //    if (msg != '') alert(msg);
    //    return result;
    //}

    if (msg != '') alert(msg);

    return result;
}

//B2B是否有選取
function validationD1(data) {
    var msg = '';
    var frm119_D1 = data['FormData']['FRM119_D1'];
    var checkCount1 = 0;
    var checkCount2 = 0;
    $("div[id=lblB2BTitle]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm119_D1.length == 0) {
        msg += (validateMsg['lblB2BTitleValue'] + '\n');
        result = false;
        $("div[id=lblB2BTitle]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    //else if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1)) {
    //    for (var i = 0; i < frm119_D1.length; i++) {
    //        if (CheckAccountInfo(frm119_D1[i]['B2BUrl'], frm119_D1[i]['AccountName'], frm119_D1[i]['SubAccountName']) > 0) checkCount1++;
    //    }
    //    msg += (validateMsg['lblB2BTitleValue'] + '\n');
    //    result = false;
    //    $("div[id=lblB2BTitle]").find('span').addClass('font-red');
    //    if (msg != '')
    //        return msg;
    //}

    //if ((Array('', 'FINISH').indexOf($('#hidBpStation').val()) != -1) && CheckAccountInfo(frm119['B2BUrl'], frm119['AccountName'], frm119['SubAccountName']) > 0) {//該用戶已經存在！
    //        msg += (validateMsg['accountError'] + '\n');
    //        result = false;
    //        //$("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
    //        if (msg != '') alert(msg);
    //    return result;


    return msg;
}

//使用帳號功能-B2B帳號(可複選)FRM119_D2
function validationD2(data) {
    var msg = '';
    var frm119_D2 = data['FormData']['FRM119_D2'];

    $("div[id=lblWorkScopeItemIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName1]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm119_D2.length == 0) {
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
        for (var i = 0; i < frm119_D2.length; i++) {
            if (frm119_D2[i]['WorkScopeID'] == '1' && frm119_D2[i]['WorkScopeItemID'] == '10' && frm119_D2[i]['WorkScopeItemName'] == '') checkCount1++;
            if (frm119_D2[i]['WorkScopeID'] == '2' && frm119_D2[i]['WorkScopeItemID'] == '10' && frm119_D2[i]['WorkScopeItemName'] == '') checkCount2++;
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

//異動作業功能(可複選)FRM119_D3
function validationD3(data) {
    var msg = '';
    var frm119_D3 = data['FormData']['FRM119_D3'];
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

    //$("div[id=lblB2BNameTitle]").find('span').removeClass('font-red');
    //$("div[id=lblChangeAccountNameTitle1]").find('span').removeClass('font-red');
    //$("div[id=lblChangeAccountNameTitle2]").find('span').removeClass('font-red');
    //$("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

    //$("div[id=lblChangeB2BUrlTitle1]").find('span').removeClass('font-red');
    //$("div[id=lblChangeB2BUrlTitle2]").find('span').removeClass('font-red');

    //$("div[id=lblChangeSubAccountNameTitle1]").find('span').removeClass('font-red');
    //$("div[id=lblChangeSubAccountNameTitle2]").find('span').removeClass('font-red');

    $("span[id=lblB2BNameTitle]").removeClass('font-red');
    $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
    $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
    $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

    $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
    $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


    $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
    $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

    $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
    $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');
    //確認是否有選取

    for (var i = 0; i < frm119_D3.length; i++) {
        //if (frm119_D2[i]['WorkScopeID'] == '1' && frm119_D2[i]['WorkScopeItemID'] == '10' && frm119_D2[i]['WorkScopeItemName'] == '') checkCount1++;
        //if ((Array('1', '2', '3', '4').indexOf(frm119_D3[i]['ChangeType']) != -1) && frm119_D3[i]['B2BName'].length == 0) {
        //    msg += (validateMsg['ddlB2BNameInfoValue'] + '\n');
        //    result = false;
        //    $("div[id=lblB2BNameTitle]").find('span').addClass('font-red');
        //    if (msg != '')
        //        return msg;
        //} else
        if ((Array('1', '2', '3').indexOf(frm119_D3[i]['ChangeType']) != -1) && frm119_D3[i]['ChangeReason'].length == 0) {
            msg += (validateMsg['txtChangeReasonValue'] + '\n');
            result = false;
            $($("div[id=lblChangeReasonTitle]")[i]).find('span').addClass('font-red');
            $($("div[id=lblChangeReasonTitle]")[i]).find('span').addClass('font-red');
            //$($("span[id=lblChangeReasonTitle]")[i]).addClass('font-red');
            //$($("span[id=lblChangeReasonTitle]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && frm119_D3[i]['ChangeContactEmpNo'].length == 0) {//異動後窗口人員為必填！
            msg += (validateMsg['atcChangeContactValue'] + '\n');
            result = false;
            //$($("div[id=lblChangeContactEmpTitle1]")[i]).find('span').addClass('font-red');
            //$($("div[id=lblChangeContactEmpTitle2]")[i]).find('span').addClass('font-red');
            $($("span[id=lblChangeContactEmpTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeContactEmpTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '3' && frm119_D3[i]['ChangeB2BUrl'].length == 0) {//異動後B2B網址為必填！
            msg += (validateMsg['txtChangeB2BUrlValue'] + '\n');
            result = false;
            //$($("div[id=lblChangeB2BUrlTitle1]")[i]).find('span').addClass('font-red');
            //$($("div[id=lblChangeB2BUrlTitle2]")[i]).find('span').addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '3' && frm119_D3[i]['ChangeB2BUrl'].length > 0 && RegExp(strRegex).test(frm119_D3[i]['ChangeB2BUrl']) == false) {//異動後B2B網址格式不正確 需檢核URL
            msg += (validateMsg['txtChangeB2BUrlRegexValue'] + '\n');
            result = false;
            //$($("div[id=lblChangeB2BUrlTitle1]")[i]).find('span').addClass('font-red');
            //$($("div[id=lblChangeB2BUrlTitle2]")[i]).find('span').addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '4' && frm119_D3[i]['ChangeAccountName'].length == 0) {//異動後帳號總號為必填！
            msg += (validateMsg['txtChangeAccountNameValue'] + '\n');
            result = false;
            //$($("div[id=lblChangeAccountNameTitle1]")[i]).find('span').addClass('font-red');
            //$($("div[id=lblChangeAccountNameTitle2]")[i]).find('span').addClass('font-red');
            $($("span[id=lblChangeAccountNameTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeAccountNameTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '4' && frm119_D3[i]['ChangeSubAccountName'].length == 0) {//異動後個別帳號為必填！
            msg += (validateMsg['txtChangeSubAccountNameValue'] + '\n');
            result = false;
            //$($("div[id=lblChangeSubAccountNameTitle1]")[i]).find('span').addClass('font-red');
            //$($("div[id=lblChangeSubAccountNameTitle2]")[i]).find('span').addClass('font-red');
            $($("span[id=lblChangeSubAccountNameTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeSubAccountNameTitle2]")[i]).addClass('font-red');

            if (msg != '')
                return msg;
        }
    }

    //異動窗口人員
    return msg;
}

//申請項目-UI控制
function ApplyTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val == '1') {//新增使用人員
        $('#dviApplyType1').removeClass('d-none');
        $('#dviApplyType2').addClass('d-none');
        $('#divApplyTypeUI').addClass('d-none');
        //2023.08.29
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');

    } else if (val == '2') {//異動窗口人員
        $('#dviApplyType1').addClass('d-none');
        $('#dviApplyType2').removeClass('d-none');
        $('#divApplyTypeUI').removeClass('d-none');

    }
    //$($('#tableD1').find('tr #divAtcChangeData:eq(' + i + ') input[id *= _txt_Text]').val(ChangeData1[i]);
    if ($('#hidBpStation').val() == '') {

        $("input:checkbox[name^='cbxB2BAccount_']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScope1']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScope2']").prop('checked', false);
        $('#txtRemarks input').val('');

        agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
        agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();

        //異動窗口人員
        $('input[name^=UAtcChangeContact]').val('');
        $('#hidChangeContactEmpNo input').val('');
        $('#hidChangeContactEmpName input').val('');
        $('#hidChangeContactCoCode input').val('');
        $('#hidChangeContactDeptNo input').val('');
        $('#hidChangeContactDeptName input').val('');

        $('#lblChangeContactEmail span').text('');

        $('#txtChangeReason input').val('');
        $('#txtChangeB2BUrl input').val('');
        $('#txtChangeAccountName input').val('');
        $('#txtChangeSubAccountName input').val('');
    }



    return true;
}
//異動作業-UI控制
function ChangeTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == '1') {//UI控制
        //divTDGon1
        //divTDGon3
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');
        $('#tableD3').find('#divGno').addClass('d-none');
        $('#tableD3').find('#divDel').addClass('d-none');
        //$(target).parent().parent().parent().parent().find('#divGno').addClass('d-none');
        //$(target).parent().parent().parent().parent().find('#divDel').addClass('d-none');
    } else {
        $('#divTDGon1').removeClass('d-none');
        $('#divTDGon3').removeClass('d-none');
        $('#tableD3').find('#divGno').removeClass('d-none');
        $('#tableD3').find('#divDel').removeClass('d-none');

    }

    if (val == '1') {//異動窗口人員
        $(target).parent().parent().parent().find('#lblB2BUrlTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $(target).parent().parent().parent().find('#divChangeB2BUrl').addClass('d-none');

        $(target).parent().parent().parent().find('#lblAccountNameTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblAccountNameTitle2').removeClass('fw-bold');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $(target).parent().parent().parent().find('#dviContactEmpName').removeClass('d-none');
        $(target).parent().parent().parent().find('#divChangeContactEmp').removeClass('d-none');
        $(target).parent().parent().parent().find('#divChangeAccountName').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeReason').insertAfter($(target).parent().parent().parent().find('#divChangeContactEmp'));

        //清除非必要參數(異動窗口人員)
        //$(target).parent().parent().parent().find('#hidContactCoCode input').val('');//ContactCoCode
        //$(target).parent().parent().parent().find('#hidContactDeptNo input').val('');//hidContactDeptNo
        //$(target).parent().parent().parent().find('#hidContactDeptName input').val('');//hidContactDeptName
        //$(target).parent().parent().parent().find('#hidContactEmpNo input').val('');//hidContactEmpNo
        //$(target).parent().parent().parent().find('#hidContactEmpName input').val('');//hidContactEmpName
        //$(target).parent().parent().parent().find('#lblContactEmail span').text('');//lblContactEmail

        //$(target).parent().parent().parent().find('#hidChangeContactCoCode input').val('');//hidChangeContactCoCode
        //$(target).parent().parent().parent().find('#hidChangeContactDeptNo input').val('');//hidChangeContactDeptNo
        //$(target).parent().parent().parent().find('#hidChangeContactEmpNo input').val('');//hidChangeContactEmpNo
        //$(target).parent().parent().parent().find('#hidChangeContactEmpName input').val('');//hidChangeContactEmpName

        //清除非必要參數(異動B2B網址儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeB2BUrl input').val('');//txtChangeB2BUrl

        //清除非必要參數(異動帳號儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeAccountName input').val('');//txtChangeAccountName
        $(target).parent().parent().parent().find('#txtChangeSubAccountName input').val('');//txtChangeSubAccountName

    } else if (val == '2') {//刪除帳號
        $(target).parent().parent().parent().find('#lblB2BUrlTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $(target).parent().parent().parent().find('#divChangeB2BUrl').addClass('d-none');

        $(target).parent().parent().parent().find('#lblAccountNameTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblAccountNameTitle2').removeClass('fw-bold');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $(target).parent().parent().parent().find('#dviContactEmpName').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeContactEmp').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeAccountName').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeReason').insertAfter($(target).parent().parent().parent().find('#divChangeContactEmp'));

        //清除非必要參數(異動窗口人員)
        $(target).parent().parent().parent().find('#hidContactCoCode input').val('');//ContactCoCode
        $(target).parent().parent().parent().find('#hidContactDeptNo input').val('');//hidContactDeptNo
        $(target).parent().parent().parent().find('#hidContactDeptName input').val('');//hidContactDeptName
        $(target).parent().parent().parent().find('#hidContactEmpNo input').val('');//hidContactEmpNo
        $(target).parent().parent().parent().find('#hidContactEmpName input').val('');//hidContactEmpName
        $(target).parent().parent().parent().find('#lblContactEmail span').text('');//lblContactEmail

        $(target).parent().parent().parent().find('#hidChangeContactCoCode input').val('');//hidChangeContactCoCode
        $(target).parent().parent().parent().find('#hidChangeContactDeptNo input').val('');//hidChangeContactDeptNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpNo input').val('');//hidChangeContactEmpNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpName input').val('');//hidChangeContactEmpName

        //清除非必要參數(異動B2B網址儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeB2BUrl input').val('');//txtChangeB2BUrl

        //清除非必要參數(異動帳號儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeAccountName input').val('');//txtChangeAccountName
        $(target).parent().parent().parent().find('#txtChangeSubAccountName input').val('');//txtChangeSubAccountName

    } else if (val == '3') {//異動B2B網址
        $(target).parent().parent().parent().find('#lblB2BUrlTitle1').removeClass('d-none');
        $(target).parent().parent().parent().find('#lblB2BUrlTitle2').addClass('fw-bold');
        $(target).parent().parent().parent().find('#divChangeB2BUrl').removeClass('d-none');

        //$(target).parent().parent().parent().find('#lblAccountNameTitle1').removeClass('d-none');
        //$(target).parent().parent().parent().find('#lblSubAccountNameTitle1').removeClass('d-none');
        //$(target).parent().parent().parent().find('#lblAccountNameTitle2').removeClass('fw-bold');
        //$(target).parent().parent().parent().find('#lblSubAccountNameTitle2').removeClass('fw-bold'); 

        $(target).parent().parent().parent().find('#dviContactEmpName').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeContactEmp').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeAccountName').addClass('d-none');

        $(target).parent().parent().parent().find('#divChangeReason').insertAfter($(target).parent().parent().parent().find('#divChangeB2BUrl'));

        //清除非必要參數(異動窗口人員)
        $(target).parent().parent().parent().find('#hidContactCoCode input').val('');//ContactCoCode
        $(target).parent().parent().parent().find('#hidContactDeptNo input').val('');//hidContactDeptNo
        $(target).parent().parent().parent().find('#hidContactDeptName input').val('');//hidContactDeptName
        $(target).parent().parent().parent().find('#hidContactEmpNo input').val('');//hidContactEmpNo
        $(target).parent().parent().parent().find('#hidContactEmpName input').val('');//hidContactEmpName
        $(target).parent().parent().parent().find('#lblContactEmail span').text('');//lblContactEmail

        $(target).parent().parent().parent().find('#hidChangeContactCoCode input').val('');//hidChangeContactCoCode
        $(target).parent().parent().parent().find('#hidChangeContactDeptNo input').val('');//hidChangeContactDeptNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpNo input').val('');//hidChangeContactEmpNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpName input').val('');//hidChangeContactEmpName

        //清除非必要參數(異動帳號儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeAccountName input').val('');//txtChangeAccountName
        $(target).parent().parent().parent().find('#txtChangeSubAccountName input').val('');//txtChangeSubAccountName

    } else if (val == '4') {//異動帳號
        $(target).parent().parent().parent().find('#lblB2BUrlTitle1').addClass('d-none');
        $(target).parent().parent().parent().find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $(target).parent().parent().parent().find('#divChangeB2BUrl').addClass('d-none');

        $(target).parent().parent().parent().find('#lblAccountNameTitle1').removeClass('d-none');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle1').removeClass('d-none');
        $(target).parent().parent().parent().find('#lblAccountNameTitle2').addClass('fw-bold');
        $(target).parent().parent().parent().find('#lblSubAccountNameTitle2').addClass('fw-bold');

        $(target).parent().parent().parent().find('#dviContactEmpName').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeContactEmp').addClass('d-none');
        $(target).parent().parent().parent().find('#divChangeAccountName').removeClass('d-none');
        $(target).parent().parent().parent().find('#divChangeReason').insertAfter($(target).parent().parent().parent().find('#divChangeContactEmp'));

        //清除非必要參數(異動窗口人員)
        $(target).parent().parent().parent().find('#hidContactCoCode input').val('');//ContactCoCode
        $(target).parent().parent().parent().find('#hidContactDeptNo input').val('');//hidContactDeptNo
        $(target).parent().parent().parent().find('#hidContactDeptName input').val('');//hidContactDeptName
        $(target).parent().parent().parent().find('#hidContactEmpNo input').val('');//hidContactEmpNo
        $(target).parent().parent().parent().find('#hidContactEmpName input').val('');//hidContactEmpName
        $(target).parent().parent().parent().find('#lblContactEmail span').text('');//lblContactEmail

        $(target).parent().parent().parent().find('#hidChangeContactCoCode input').val('');//hidChangeContactCoCode
        $(target).parent().parent().parent().find('#hidChangeContactDeptNo input').val('');//hidChangeContactDeptNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpNo input').val('');//hidChangeContactEmpNo
        $(target).parent().parent().parent().find('#hidChangeContactEmpName input').val('');//hidChangeContactEmpName

        //清除非必要參數(異動B2B網址儲存欄位)
        $(target).parent().parent().parent().find('#txtChangeB2BUrl input').val('');//txtChangeB2BUrl

    }





    return true;
}
//異動後-窗口人員
function atcChangeContactValueChange(e, row, text) {//UcAtcChangeContact擴充套件裡會呼叫

    if (row != null) {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactEmpNo input').val(row.EMPNO);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactEmpName input').val(row.EMPNAMEC);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactCoCode input').val(YZSoft.LoginUser.CoCode);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactDeptNo input').val(row.DEPTNO);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactDeptName input').val(row.DEPTABBV);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().find('#lblChangeContactEmail span').text(row.MAILBOX);
    } else {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactCoCode input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactDeptNo input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeContactDeptName input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#lblChangeContactEmail span').text('');
    }
}

//異動欄位切換帶出原始資料控件 AutoComplete
function ChangeContactEmpNoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcSourceData table');
    var rowd3Num = $tr.parent().parent().find('#gnoD3 span').html();
    var rowNum = rowd3Num;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcSourceData #' + realId).removeClass('d-none');
    $tr.find('#hidChangeContactEmpNo').addClass('d-none');
}
function B2BNameInfoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcB2BNameData table');
    var rowd3Num = $tr.parent().parent().find('#gnoD3 span').html();
    var rowNum = rowd3Num;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcB2BNameData #' + realId).removeClass('d-none');
    //$tr.find('#hidChangeContactEmpNo').addClass('d-none');
}
//異動後窗口人員-填值
function initD3AutoComplete(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    //$("input:checkbox[name^='cbxB2BAccount_']").prop('disabled', disableType);
    for (var i = 0; i < data.length; i++) {
        $('#tableD3').find('tr #divAtcSourceData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].ChangeContactEmpName);
        $("input:checkbox[name^='cbxB2BAccount_']").val(data[i].ChangeContactEmpName);

    }
}

//公司/網域名稱
function B2BNameValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var $this = $(target).parent().find('select option:selected');
    $(target).closest('td').find('#lblB2BUrl span').text($this.attr('data-B2BUrl'));
    $(target).closest('td').find('#lblAccountName span').text($this.attr('data-AccountName'));
    $(target).closest('td').find('#lblSubAccountName span').text($this.attr('data-SubAccountName'));
    $(target).closest('td').find('#lblContactEmpName span').text($this.attr('data-ContactEmpName'));
    $(target).closest('td').find('#lblContactEmail span').text($this.attr('data-ContactEmail'));
    $(target).closest('td').find('#hidContactCoCode input').val($this.attr('data-ContactCoCode'));
    $(target).closest('td').find('#hidContactDeptNo input').val($this.attr('data-ContactDeptNo'));
    $(target).closest('td').find('#hidContactDeptName input').val($this.attr('data-ContactDeptName'));

    return true;
}
//公司/網域名稱ATC
function atcB2BNameValueChange(e, row, text) {//UcAtcChangeContact擴充套件裡會呼叫 
    if (row != null) {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#atcB2BName input').val(row.B2BNAME);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblB2BUrl span').text(row.B2BURL);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblAccountName span').text(row.ACCOUNTNAME);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblSubAccountName span').text(row.SUBACCOUNTNAME);

        if ($('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#ddlChangeType option:selected').val() == '1') {

            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblContactEmpName span').text(row.CONTACTEMPNAME);// 異動前窗口人員
            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblContactEmail span').text(row.CONTACTEMAIL);

            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactCoCode input').val(row.CONTACTCOCODE);
            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactDeptNo input').val(row.CONTACTDEPTNO);
            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactDeptName input').val(row.CONTACTDEPTNAME);
            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactEmpNo input').val(row.CONTACTEMPNO);
            $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactEmpName input').val(row.CONTACTEMPNAME);//窗口人員
        }
    } else {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblB2BUrl span').text('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblAccountName span').text('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblSubAccountName span').text('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblContactEmpName span').text('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().parent().find('#lblContactEmail span').text('');

        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactCoCode input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactDeptNo input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactDeptName input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactEmpNo input').val('');
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidContactEmpName input').val('');
    }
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


    if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == '1') {//UI控制
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');
        $('#tableD3').find('#divGno').addClass('d-none');
        $('#tableD3').find('#divDel').addClass('d-none');
    } else {
        $('#divTDGon1').removeClass('d-none');
        $('#divTDGon3').removeClass('d-none');
        $('#tableD3').find('#divGno').removeClass('d-none');
        $('#tableD3').find('#divDel').removeClass('d-none');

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


//B2B帳號(可選取)資料表數據填充共用apply、approve
function initB2BAccountData(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    $("input:checkbox[name^='cbxB2BAccount_']").prop('disabled', disableType);
    for (var i = 0; i < data.length; i++) {
        $("input:checkbox[name^='cbxB2BAccount_'][value='" + data[i].B2BUrl + "']").prop('checked', true);
    }
    GetB2BAccountList();//依照勾選資料產生FRM119_D1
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




//確認帳號是否已存在
function CheckAccountInfo(url, account, subAccount) {
    var data = { FRM119: { Url: url, Account: account, SubAccount: subAccount } };
    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=CheckAccountInfo', data);
    return resultData.length;
}




//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}
