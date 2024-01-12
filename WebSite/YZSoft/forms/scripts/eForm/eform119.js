function applyDoTransaction(data, action) {

    var frm119 = data['FormData']['FRM119'];
    for (var i = 0; i < data['FormData']['FRM119_D3'].length; i++) {
        data['FormData']['FRM119_D3'][i].ChangeB2BUrl = data['FormData']['FRM119_D3'][i].ChangeB2BUrl.trim();
        data['FormData']['FRM119_D3'][i].ChangeAccountName = data['FormData']['FRM119_D3'][i].ChangeAccountName.trim();
        data['FormData']['FRM119_D3'][i].ChangeSubAccountName = data['FormData']['FRM119_D3'][i].ChangeSubAccountName.trim();

        data['FormData']['FRM119_D3'][i].B2BUrl = $('#tableD3').find('tr #lblB2BUrl:eq(' + i + ') span').text();
        data['FormData']['FRM119_D3'][i].AccountName = $('#tableD3').find('tr #lblAccountName:eq(' + i + ') span').text();
        data['FormData']['FRM119_D3'][i].SubAccountName = $('#tableD3').find('tr #lblSubAccountName:eq(' + i + ') span').text();
        if (data['FormData']['FRM119_D3'][i].ChangeType == "1") {
            data['FormData']['FRM119_D3'][i].ContactEmpName = $('#tableD3').find('tr #lblContactEmpName:eq(' + i + ') span').text();
            data['FormData']['FRM119_D3'][i].ContactEmail = $('#tableD3').find('tr #lblContactEmail:eq(' + i + ') span').text();

            data['FormData']['FRM119_D3'][i].ChangeContactEmail = $('#tableD3').find('tr #lblChangeContactEmail:eq(' + i + ') span').text();
        }

    }
    //異動資料-窗口人員
    if ($('#hidBpStation').val() == '' && frm119.ApplyType == '2') {
        var frm119_D2 = data['FormData']['FRM119_D2'];
        var frm119_D3 = data['FormData']['FRM119_D3'];
        data['FormData']['FRM119_D2'] = [];
        for (var i = 0; i < frm119_D3.length; i++) {
            var temp = null;
            /*  var D2_ItemDocSeq = 0;*/
            //if (data['FormData']['FRM119_D2'].length != undefined) D2_ItemDocSeq = data['FormData']['FRM119_D2'].length;//依此張資料表比數產生流水號
            var D2_ItemDocSeq = 0;
            var D3_ItemDocSeq = i + 1;//起始值1
            frm119_D3[i].ItemDocSeq = D3_ItemDocSeq;
            temp = GetCheckBoxListInputApplyType2($($('tr[name=trD3]')[i]), D3_ItemDocSeq, D2_ItemDocSeq);
            for (var j = 0; j < temp.length; j++) {
                data['FormData']['FRM119_D2'].push(temp[j]);
            }
        }
    }

    TOPCO.tempData = data;


    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })

    if (!validation(data)) return false;

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());


        if (frm119.ApplyType == '1') {//使用者帳號
            var frm119_D1 = getFRM119_D1();
            if (frm119_D1.length > 0) {
                var tempCosign = TOPCO.tempData.FormData.APP_EFORM_COSIGN;

                if (tempCosign.length > 0) {//移除暫存時的窗口人員,避免暫存前窗口人員與暫存後窗口人員不一樣
                    var oldFRM119_D1 = frm119_D1;//取得當前的窗口人員清單
                    var oldContactEmpNoArray = $.map(oldFRM119_D1, function (item) { return item.ContactEmpNo; })//取得物件的每個陣列值
                    TOPCO.tempData.FormData.APP_EFORM_COSIGN = tempCosign.filter(function (item) {//排除前次的窗口人員，並取出額外加簽的會簽人員名單
                        return !oldContactEmpNoArray.includes(item.CosignUser);
                    });
                }


                var ContactEmpNoArray = $.map(frm119_D1, function (item) { return item.ContactEmpNo; })//取得物件的每個陣列值

                var resultDistinctArray = Array.from(new Set(ContactEmpNoArray));//排除重複的值
                var resultNullArray = resultDistinctArray.filter(function (item) { return item !== ''; }) //排除空白
                //resultNullArray.push('04936');//離職測試
                //排除離職人員
                var dataContactEmp = { FRM119_D3ContactEmpList: { CoCode: YZSoft.LoginUser.CoCode, ContactEmpList: resultNullArray.toString() } };
                var resultDataEmpQuit = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetIsEmployeeQuit', dataContactEmp);
                if (resultDataEmpQuit == null) {
                    return false;
                }
                var pos = 0;//避免額外加簽人員陣列位置<窗口人員(i)的陣列位置導致額外加簽人員順序>窗口人員順序
                for (var i = 0; i < frm119_D1.length; i++) {
                    if (data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm119_D1[i]['ContactEmpNo']) {
                        var CosignUserArray = $.map(TOPCO.tempData.FormData.APP_EFORM_COSIGN, function (item) { return item.CosignUser; });//取得額外加簽人員
                        if (resultDataEmpQuit.indexOf(frm119_D1[i]['ContactEmpNo']) != -1 && CosignUserArray.indexOf(frm119_D1[i]['ContactEmpNo']) == -1) {//將窗口人員(排除空白、離職、重複)及排除額外加簽人員
                            //TOPCO.tempData.FormData.APP_EFORM_COSIGN.push({
                            TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(pos, 0, {
                                CosignUser: frm119_D1[i]['ContactEmpNo'],
                                CosignUserName: frm119_D1[i]['ContactEmpName']
                            });
                            pos++;
                        }

                    }
                }
            }
        } else if (frm119.ApplyType == '2') {//異動資料
            var frm119_D3 = data['FormData']['FRM119_D3'];
            if (frm119_D3.length > 0) {
                var tempCosign = TOPCO.tempData.FormData.APP_EFORM_COSIGN;

                if (tempCosign.length > 0) {//移除暫存時的窗口人員,避免暫存前窗口人員與暫存後窗口人員不一樣
                    var oldFRM119_D3 = agent.FormTablesByName['FRM119_D3'].Rows;//暫存前窗口人員
                    var oldContactEmpNoArray = $.map(oldFRM119_D3, function (item) { return item.ContactEmpNo; })//取得物件的每個陣列值
                    TOPCO.tempData.FormData.APP_EFORM_COSIGN = tempCosign.filter(function (item) {//排除前次的窗口人員，並取出額外加簽的會簽人員名單
                        return !oldContactEmpNoArray.includes(item.CosignUser);
                    });
                }


                var ContactEmpNoArray = $.map(frm119_D3, function (item) { return item.ContactEmpNo; })//取得物件的每個陣列值
                var resultDistinctArray = Array.from(new Set(ContactEmpNoArray));//排除重複的值
                var resultNullArray = resultDistinctArray.filter(function (item) { return item !== ''; }) //排除空白
                //resultNullArray.push('04936');//離職測試
                //排除離職人員
                var dataContactEmp = { FRM119_D3ContactEmpList: { CoCode: YZSoft.LoginUser.CoCode, ContactEmpList: resultNullArray.toString() } };
                var resultDataEmpQuit = TOPCO.ajax('../../Handlers/eForm119.ashx?method=GetIsEmployeeQuit', dataContactEmp);
                if (resultDataEmpQuit == null) {
                    return false;
                }
                var pos = 0;//避免額外加簽人員陣列位置<窗口人員(i)的陣列位置導致額外加簽人員順序>窗口人員順序
                for (var i = 0; i < frm119_D3.length; i++) {
                    if (data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm119_D3[i]['ContactEmpNo']) {
                        var CosignUserArray = $.map(TOPCO.tempData.FormData.APP_EFORM_COSIGN, function (item) { return item.CosignUser; });//取得額外加簽人員
                        if (resultDataEmpQuit.indexOf(frm119_D3[i]['ContactEmpNo']) != -1 && CosignUserArray.indexOf(frm119_D3[i]['ContactEmpNo']) == -1) {//將窗口人員(排除空白、離職、重複)及排除額外加簽人員
                            //TOPCO.tempData.FormData.APP_EFORM_COSIGN.push({
                            TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(pos, 0, {
                                CosignUser: frm119_D3[i]['ContactEmpNo'],
                                CosignUserName: frm119_D3[i]['ContactEmpName']
                            });
                            pos++;
                        }

                    }
                }

            }
        }

    }

    //使用者帳號申請-顯示提示訊息
    if ($('#hidBpStation').val() == 'FINISH') {
        var checkType = true;
        if (frm119.ApplyType == '1') {
            //{ B2B網址 } || { 帳號總號 } || { 個別帳號 } 已更新申請執行之作業範圍!
            var msg = '';
            var frm119_D1 = data['FormData']['FRM119_D1'];
            for (var i = 0; i < frm119_D1.length; i++) {
                msg += ('{' + frm119_D1[i].B2BUrl + '} || {' + frm119_D1[i].AccountName + '} || {' + frm119_D1[i].SubAccountName + '} ' + validateMsg['UpdataWorkScopeItemValue'] + '\n');
            }

            checkType = confirm(msg);
            if (!checkType) return false;

            //var checkType = '';
            //TOPCO.confirm(msg, function (isConfirm) {
            //    console.log('isConfirm:' + isConfirm);
            //    checkType = isConfirm;
            //    if (!isConfirm) checkType = false;
            //    console.log('checkType:' + checkType);
            //});
            //console.log('');
            //if (checkType != '') {
            //    if (checkType == true) {
            //        return '';
            //    } else {
            //        return false;
            //    }
            //} else {
            //    return false;
            //} 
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
//2023.09.01 追加FINISH抄寫功能
function FinishHandle(d, topcoData) {
    var data = TOPCO.ajax('../../Handlers/eForm119.ashx?method=FinishHandle', topcoData['FormData']);
    return data.checkType;
}
function validation(data) {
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


    if (msg != '') alert(msg);

    return result;
}

//使用帳號功能-B2B帳號是否有選取
function validationD1(data) {
    var msg = '';
    var frm119_D1 = data['FormData']['FRM119_D1'];
    $("div[id=lblB2BTitle1]").find('span').removeClass('font-red');
    $("div[id=lblB2BTitle2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm119_D1.length == 0) {
        msg += (validateMsg['lblB2BTitleValue'] + '\n');
        result = false;
        $("div[id=lblB2BTitle1]").find('span').addClass('font-red');
        $("div[id=lblB2BTitle2]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    return msg;
}

//使用帳號功能-窗口申請執行之作業範圍(可複選)
function validationD2(data) {
    var msg = '';
    var frm119_D2 = data['FormData']['FRM119_D2'];

    $("div[id=lblApplyType1WorkScopeItemIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName1]").find('span').removeClass('font-red');
    $("div[id=lblWorkScopeName2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm119_D2.length == 0) {
        msg += (validateMsg['cb1WorkScopeIDValue'] + '\n');
        result = false;
        $("div[id=lblApplyType1WorkScopeItemIDTitle]").find('span').addClass('font-red');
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
        if (checkCount1 > 0 && checkCount2 > 0) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $("div[id=lblWorkScopeName1]").find('span').addClass('font-red');
            $("div[id=lblWorkScopeName2]").find('span').addClass('font-red');
            if (msg != '')
                return msg;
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
    var frm119_D2 = data['FormData']['FRM119_D2'];
    var frm119_D3 = data['FormData']['FRM119_D3'];
    var strRegex = "^((https|http|ftp|rtsp|mms)?:\\/\\/)?" +
        "(([0-9a-zA-Z_!~*'().&=+$%-]+:)?[0-9a-zA-Z_!~*'().&=+$%-]+@)?" + //ftp的user@
        "(([0-9]{1,3}\\.){3}[0-9]{1,3}" + // IP URL- 123.123.123.123
        "|" + // allow IP和DOMAIN
        "([0-9a-zA-Z_!~*'()-]+\\.)*" + // DOMAIN- www.
        "([0-9a-zA-Z][0-9a-zA-Z-]{0,61})?[0-9a-zA-Z]\\." + // second DOMAIN
        "[a-z]{2,6})" + // first level domain- .com or .museum
        "(:[0-9]{1,4})?" + // port- :80
        "((\\/?)|(\\/[0-9a-zA-Z_!~*'().;?:@&=+$,%#-]+)+\\/?)$"; // a slash isn't required if there is no file name

    $("div[id=lblB2BNameTitle]").removeClass('font-red');
    $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
    $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
    $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

    $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
    $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


    $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
    $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

    $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
    $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');
    $("div[id=gnoD3]").find('span').removeClass('font-red');

    $("div[id=lblApplyType2WorkScopeItemIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblApplyType2WorkScopeName1]").find('span').removeClass('font-red');
    $("div[id=lblApplyType2WorkScopeName2]").find('span').removeClass('font-red');

    //確認是否有選取

    for (var i = 0; i < frm119_D3.length; i++) {
        var frm119_D2Count = 0;
        //WorkScopeID 一、接收、確認/回覆資訊
        var checkCount1 = 0;
        var checkCount2 = 0;
        for (var j = 0; j < frm119_D2.length; j++) {
            if (frm119_D3[i].ItemDocSeq == frm119_D2[j].ChangeDocSeq) {
                frm119_D2Count++;
                //判斷其他是否有填寫textBox
                if (frm119_D2[j]['WorkScopeID'] == '1' && frm119_D2[j]['WorkScopeItemID'] == '10' && frm119_D2[j]['WorkScopeItemName'] == '') checkCount1++;
                if (frm119_D2[j]['WorkScopeID'] == '2' && frm119_D2[j]['WorkScopeItemID'] == '10' && frm119_D2[j]['WorkScopeItemName'] == '') checkCount2++;
            }
        }
        if (frm119_D3[i]['B2BName'].length == 0) {//公司/網域名稱為必填！
            msg += (validateMsg['ddlB2BNameInfoValue'] + '\n');
            result = false;
            $($("div[id=lblB2BNameTitle]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if ($('#tableD3').find('tr #divAtcB2BNameData:eq(' + i + ') input[id *= _txt_Text]').val().length == 0) {//公司/網域名稱為必填！
            msg += (validateMsg['ddlB2BNameInfoValue'] + '\n');
            result = false;
            $($("div[id=lblB2BNameTitle]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && $('#tableD3').find('tr #divAtcChangeContact:eq(' + i + ') input[id *= _txt_Text]').val().length == 0) {//異動後窗口人員為必填！
            msg += (validateMsg['atcChangeContactValue'] + '\n');
            result = false;
            $($("span[id=lblChangeContactEmpTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeContactEmpTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && frm119_D3[i]['ChangeContactEmpNo'].length == 0) {//異動後窗口人員為必填！
            msg += (validateMsg['atcChangeContactValue'] + '\n');
            result = false;
            $($("span[id=lblChangeContactEmpTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeContactEmpTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '4' && frm119_D3[i]['ChangeAccountName'].length == 0) {//異動後帳號總號為必填！
            msg += (validateMsg['txtChangeAccountNameValue'] + '\n');
            result = false;
            $($("span[id=lblChangeAccountNameTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeAccountNameTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '4' && frm119_D3[i]['ChangeSubAccountName'].length == 0) {//異動後個別帳號為必填！
            msg += (validateMsg['txtChangeSubAccountNameValue'] + '\n');
            result = false;
            $($("span[id=lblChangeSubAccountNameTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeSubAccountNameTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '3' && frm119_D3[i]['ChangeB2BUrl'].length == 0) {//異動後B2B網址為必填！
            msg += (validateMsg['txtChangeB2BUrlValue'] + '\n');
            result = false;
            $($("span[id=lblChangeB2BUrlTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '3' && frm119_D3[i]['ChangeB2BUrl'].length > 0 && RegExp(strRegex).test(frm119_D3[i]['ChangeB2BUrl']) == false) {//異動後B2B網址格式不正確 需檢核URL
            msg += (validateMsg['txtChangeB2BUrlRegexValue'] + '\n');
            result = false;
            $($("span[id=lblChangeB2BUrlTitle1]")[i]).addClass('font-red');
            $($("span[id=lblChangeB2BUrlTitle2]")[i]).addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeReason'].length == 0) {//異動原因
            msg += (validateMsg['txtChangeReasonValue'] + '\n');
            result = false;
            $($("div[id=lblChangeReasonTitle]")[i]).find('span').addClass('font-red');
            $($("div[id=lblChangeReasonTitle]")[i]).find('span').addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && frm119_D2Count == 0) {// 窗口申請執行之作業範圍(可複選)   //確認是否有選取
            msg += (validateMsg['cb1WorkScopeIDValue'] + '\n');
            result = false;
            $($("div[id=lblApplyType2WorkScopeItemIDTitle]")[i]).find('span').addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && (checkCount1 > 0 && checkCount2 > 0)) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $($("div[id=lblApplyType2WorkScopeName1]")[i]).find('span').addClass('font-red');
            $($("div[id=lblApplyType2WorkScopeName2]")[i]).find('span').addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && checkCount1 > 0) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $($("div[id=lblApplyType2WorkScopeName1]")[i]).find('span').addClass('font-red');
            if (msg != '')
                return msg;
        } else if (frm119_D3[i]['ChangeType'] == '1' && checkCount2 > 0) {
            msg += (validateMsg['cb1WorkScopeNameValue'] + '\n');
            result = false;
            $($("div[id=lblApplyType2WorkScopeName2]")[i]).find('span').addClass('font-red');
            if (msg != '')
                return msg;
        }

    }
    var checkIndex = -1;
    checkIndex = checkRepeatApply(frm119_D3);
    if (checkIndex != -1) {
        msg += (validateMsg['checkRepeatApplyValue1'] + (checkIndex + 1) + validateMsg['checkRepeatApplyValue2'] + '\n');
        result = false;
        $($("div[id=gnoD3]")[checkIndex]).find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    return msg;
}

//申請項目-UI控制
function ApplyTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val == '1') {//控制申請項目UI-新增使用人員
        $('#dviApplyType1').removeClass('d-none');
        $('#dviApplyType2').addClass('d-none');
        $('#divApplyTypeUI').addClass('d-none');
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');
    } else if (val == '2') {//控制申請項目UI-異動窗口人員
        var BlockCount = 0;
        if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom()
            BlockCount = agent['FormTablesByName']['FRM119_D3'].Rows.length;
        } else {//發單、暫存夾
            BlockCount = agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom();
        }
        //if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位 //待刪除
        if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
            $('#divTDGon1').addClass('d-none');
            $('#divTDGon3').addClass('d-none');
        } else {
            $('#divTDGon1').removeClass('d-none');
            $('#divTDGon3').removeClass('d-none');
        }
        $('#dviApplyType1').addClass('d-none');
        $('#dviApplyType2').removeClass('d-none');
        $('#divApplyTypeUI').removeClass('d-none');
    }
    //清除切換申請項目時控件變數與狀態
    //if ($('#hidBpStation').val() == '') {
    if ($('#hidDataTid').val() == undefined) {
        $("input:checkbox[name^='cbxB2BAccount_']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScopeApplyType1_1']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScopeApplyType1_2']").prop('checked', false);
        $("#txtWorkScopeItemNameApplyType1_1").val('');
        $("#txtWorkScopeItemNameApplyType1_1").prop('disabled', true);
        $("#txtWorkScopeItemNameApplyType1_2").val('');
        $("#txtWorkScopeItemNameApplyType1_2").prop('disabled', true);
        $('#txtRemarks input').val('');
        if (val == '1') {//新增使用人員
            agent.findGridFromTableName('', 'FRM119_D3').clearBlocks();
        } else if (val == '2') {//異動窗口人員
            agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
            agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
            if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == 0) {
                addD3Row();
            }
        }
    }

    return true;
}
//異動作業-UI控制
function ChangeTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var $this = $(target).parent().parent().parent();
    if ($('#hidDataTid').val() == undefined) {
        //清除非必要參數(公司/網域名稱)
        $($this).find('#lblB2BUrl span').text('');
        $($this).find('#lblAccountName span').text('');
        $($this).find('#lblSubAccountName span').text('');
        $($this).find('#lblContactEmpName span').text('');
        $($this).find('#lblContactEmpName span').text('');
        $($this).find('#hidSeqNo input').val('');
        //清除非必要參數(異動窗口人員)
        $($this).find('#hidContactCoCode input').val('');
        $($this).find('#hidContactDeptNo input').val('');
        $($this).find('#hidContactDeptName input').val('');
        $($this).find('#hidContactEmpNo input').val('');
        $($this).find('#hidContactEmpName input').val('');
        $($this).find('#lblContactEmail span').text('');
        //清除非必要參數(異動後窗口人員)
        $($this).find('#hidChangeContactCoCode input').val('');
        $($this).find('#hidChangeContactDeptNo input').val('');
        $($this).find('#hidChangeContactEmpNo input').val('');
        //$($this).find('#hidChangeContactEmpName input').val('');
        $($this).find('#hidChangeContactDeptName input').val('');
        $($this).find('#lblChangeContactEmail span').text('');
        //清除非必要參數(異動B2B網址儲存欄位)
        $($this).find('#txtChangeB2BUrl input').val('');
        //清除非必要參數(異動帳號儲存欄位)
        $($this).find('#txtChangeAccountName input').val('');
        $($this).find('#txtChangeSubAccountName input').val('');
        //清除非必要參數(異動原因儲存欄位)
        $($this).find('#txtChangeReason input').val('');
        $($this).find('input[name^=UcAtcB2BNameInfo]').val('');
        $($this).find('input[name^=UcAtcChangeContact]').val('');
        //清除非必要參數(異動原因儲存欄位)
        $($this).find("input:checkbox[name^='cbxWorkScopeApplyType2_']").prop('checked', false);
        $($this).find('#txtWorkScopeItemNameApplyType2_1').prop('disabled', false);
        $($this).find("input[name^='txtWorkScopeItemNameApplyType2_1']").val('')
        $($this).find('#txtWorkScopeItemNameApplyType2_2').prop('disabled', false);
        $($this).find("input[name^='txtWorkScopeItemNameApplyType2_2']").val('')
        //清除紅色提示字
        $("div[id=lblB2BNameTitle]").removeClass('font-red');
        $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
        $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
        $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

        $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
        $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


        $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
        $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

        $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
        $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');

        $("div[id=lblApplyType2WorkScopeItemIDTitle]").find('span').removeClass('font-red');
        $("div[id=lblApplyType2WorkScopeName1]").find('span').removeClass('font-red');
        $("div[id=lblApplyType2WorkScopeName2]").find('span').removeClass('font-red');
    }
    var BlockCount = 0;
    if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom()
        BlockCount = agent['FormTablesByName']['FRM119_D3'].Rows.length;
    } else {//發單、暫存夾
        BlockCount = agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom();
    }
    if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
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
    //UI控制
    $('#lblGon1 span').text(BlockCount);
    if (BlockCount.toString().length == 1) {
        $('#lblGon1 span').text('0');
    } else if (BlockCount.toString().length == 2) {
        $('#lblGon1 span').text('99');
    } else {
        $('#lblGon1 span').text(BlockCount.length);
    }
    //清除切換異動作業時的控件變數與狀態
    if (val == '1') {//異動窗口人員
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').removeClass('d-none');
        $($this).find('#divChangeContactEmp').removeClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
        $($this).find('#divWorkScope').removeClass('d-none');
    } else if (val == '2') {//刪除帳號
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
        $($this).find('#divWorkScope').addClass('d-none');
    } else if (val == '3') {//異動B2B網址
        $($this).find('#lblB2BUrlTitle1').removeClass('d-none');
        $($this).find('#lblB2BUrlTitle2').addClass('fw-bold');
        $($this).find('#divChangeB2BUrl').removeClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');

        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeB2BUrl'));
        $($this).find('#divWorkScope').addClass('d-none');
    } else if (val == '4') {//異動帳號
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').removeClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').removeClass('d-none');
        $($this).find('#lblAccountNameTitle2').addClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').addClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').removeClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
        $($this).find('#divWorkScope').addClass('d-none');
    }

    return true;
}


//公司/網域名稱-初始化-切換帶出原始資料控件 AutoComplete
function B2BNameInfoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcB2BNameData table');
    var rowd3Num = $tr.parent().parent().find('#gnoD3 span').html();
    var rowNum = parseInt(rowd3Num) + delCount;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcB2BNameData #' + realId).removeClass('d-none');
    $tr.find('#hidChangeContactEmpNo').addClass('d-none');
}
//公司/網域名稱-填值

function atcB2BNameValueChange(e, row, text) {//UcAtcChangeContact擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#atcB2BName input').val(row.B2BNAME);
        $($this).parent().parent().find('#lblB2BUrl span').text(row.B2BURL).addClass('text-break');
        $($this).parent().parent().find('#lblAccountName span').text(row.ACCOUNTNAME).addClass('text-break');
        $($this).parent().parent().find('#lblSubAccountName span').text(row.SUBACCOUNTNAME).addClass('text-break');
        $($this).find('#hidContactEmpNo input').val(row.CONTACTEMPNO);
        $($this).find('#hidContactEmpName input').val(row.CONTACTEMPNAME);//窗口人員
        $($this).find('#hidSeqNo input').val(row.SEQNO);
        if ($($this).parent().parent().find('#ddlChangeType option:selected').val() == '1') {

            $($this).parent().parent().find('#lblContactEmpName span').text(row.CONTACTEMPNAME).addClass('text-break');// 異動前窗口人員
            $($this).parent().parent().find('#lblContactEmail span').text(row.CONTACTEMAIL).addClass('text-break');

            $($this).find('#hidContactCoCode input').val(row.CONTACTCOCODE);
            $($this).find('#hidContactDeptNo input').val(row.CONTACTDEPTNO);
            $($this).find('#hidContactDeptName input').val(row.CONTACTDEPTNAME);

        }
    } else {
        $($this).parent().parent().find('#lblB2BUrl span').text('');
        $($this).parent().parent().find('#lblAccountName span').text('');
        $($this).parent().parent().find('#lblSubAccountName span').text('');
        $($this).parent().parent().find('#lblContactEmpName span').text('');
        $($this).parent().parent().find('#lblContactEmail span').text('');

        $($this).find('#hidContactCoCode input').val('');
        $($this).find('#hidContactDeptNo input').val('');
        $($this).find('#hidContactDeptName input').val('');
        $($this).find('#hidContactEmpNo input').val('');
        $($this).find('#hidContactEmpName input').val('');
        $($this).find('#hidSeqNo input').val('');
    }
}
//異動後窗口人員-初始化-切換帶出原始資料控件 AutoComplete
function ChangeContactEmpNoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcChangeContact table');
    var rowd3Num = $tr.parent().parent().find('#gnoD3 span').html();
    var rowNum = parseInt(rowd3Num) + delCount;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcChangeContact #' + realId).removeClass('d-none');
    $tr.find('#hidChangeContactEmpNo').addClass('d-none');
}
//異動後-窗口人員-填值
function atcChangeContactValueChange(e, row, text) {//UcAtcChangeContact擴充套件裡會呼叫
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).find('#hidChangeContactEmpNo input').val(row.EMPNO);
        $($this).find('#hidChangeContactEmpName input').val(row.EMPNAMEC);
        $($this).find('#hidChangeContactCoCode input').val(YZSoft.LoginUser.CoCode);
        $($this).find('#hidChangeContactDeptNo input').val(row.DEPTNO);
        $($this).find('#hidChangeContactDeptName input').val(row.DEPTABBV);
        $($this).parent().find('#lblChangeContactEmail span').text(row.MAILBOX);
    } else {
        $($this).find('#hidChangeContactEmpNo input').val('');
        $($this).find('#hidChangeContactEmpName input').val('');
        $($this).find('#hidChangeContactCoCode input').val('');
        $($this).find('#hidChangeContactDeptNo input').val('');
        $($this).find('#hidChangeContactDeptName input').val('');
        $($this).find('#lblChangeContactEmail span').text('');
    }
}


//暫存頁面autoComplete填值
function initD3AutoComplete(data) {
    for (var i = 0; i < data.length; i++) {
        var $tr = $('#tableD3').find('tr #ddlChangeType:eq(' + i + ')').parent().parent().parent();
        var $table = $tr.find('div#divAtcB2BNameData table');
        var rowd1num = $tr.parent().find('#gnoD3 span').html();
        var rownum = rowd1num;
        var realId = TOPCO.resetAutoComplete($table, rownum);
        if (realId != '') $tr.find('div#divAtcB2BNameData #' + realId).removeClass('d-none');

        $('#tableD3').find('tr #divAtcB2BNameData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].B2BName);
        $('#tableD3').find('tr #lblContactEmpName:eq(' + i + ') span').text(data[i].ContactEmpName);

        var $trAtcSourceData = $('#tableD3').find('tr #ddlChangeType:eq(' + i + ')').parent().parent().parent();
        var $tableAtcSourceData = $trAtcSourceData.find('div#divAtcChangeContact table');
        var rowd1NumAtcSourceData = $trAtcSourceData.parent().find('#gnoD3 span').html();
        var rowNumAtcSourceData = rowd1NumAtcSourceData;
        var realIdAtcSourceData = TOPCO.resetAutoComplete($tableAtcSourceData, rowNumAtcSourceData);
        if (realIdAtcSourceData != '') $trAtcSourceData.find('div#divAtcChangeContact #' + realIdAtcSourceData).removeClass('d-none');
        $('#tableD3').find('tr #divAtcChangeContact:eq(' + i + ') input[id *= _txt_Text]').val(data[i].ChangeContactEmpName);
    }
    if (data.length.toString().length == 1) {
        $('#lblGon1 span').text('0');
    } else if (data.length.toString().length == 2) {
        $('#lblGon1 span').text('99');
    } else {
        $('#lblGon1 span').text(data.length);
    }
}


//異動明細-新增
function addD3Row() {
    var grid = agent.findGridFromTableName('', 'FRM119_D3');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
    init_txtWorkScopeItemNameApplyType2('1', $('tr[name=trD3]').length - 1);
    init_txtWorkScopeItemNameApplyType2('2', $('tr[name=trD3]').length - 1);
}
//異動明細-刪除
var delCount = 0;//紀錄目前刪除數量
function delD3Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM119_D3');
    grid.deleteBlocks(index - 1, 1);
    delCount++;
    var gonCount = agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom();

    if (gonCount.toString().length == 1) {
        $('#lblGon1 span').text('0');
    } else if (gonCount.toString().length == 2) {
        $('#lblGon1 span').text('99');
    } else {
        $('#lblGon1 span').text(gonCount.length);
    }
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
    $input.attr('id', 'txtWorkScopeItemNameApplyType1_' + workScopeID + '').attr('type', 'text').prop('disabled', true);
    //$input.attr('BorderColor', '#DCDCDC').attr('BorderWidth', '1')
    $input.addClass('BPMelementA').addClass('form-control');
    $input.css('display', 'inline');
    $input.css('padding-left', '6px');
    $input.css('padding-right', '6px');
    $div.append($input);
    $("input:checkbox[name^='cbxWorkScopeApplyType1_" + workScopeID + "'][value='" + 10 + "']").parent().append($div);
}
//WorkScopeItemName數據填充共用apply、approve
function init_WorkScopeItemData(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    $("input:checkbox[name^='cbxWorkScopeApplyType1_1']").prop('disabled', disableType);
    $("input:checkbox[name^='cbxWorkScopeApplyType1_2']").prop('disabled', disableType);
    for (var i = 0; i < data.length; i++) {
        if (data[i].WorkScopeID == '1') {
            $("input:checkbox[name^='cbxWorkScopeApplyType1_1'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true).css('opacity', '1');
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScopeApplyType1_1'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }
        if (data[i].WorkScopeID == '2') {
            $("input:checkbox[name^='cbxWorkScopeApplyType1_2'][value='" + data[i].WorkScopeItemID + "']").prop('checked', true).prop('disabled', disableType).css('opacity', '1');
            if (data[i].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', disableType);
                $("input:checkbox[name^='cbxWorkScopeApplyType1_2'][value='" + data[i].WorkScopeItemID + "']").parent().find('div').find('input').val(data[i].WorkScopeItemName);
            }
        }

    }
    if ($('#hidDataTid').val() == undefined) {//解決經辦夾、代辦夾異常問題
        GetCheckBoxListInput();//依照勾選資料產生FRM119_D2
    }
}

///取得窗口申請執行之作業範圍勾選的清單(input版本)
function GetCheckBoxListInput() {
    var dt = null;
    agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
    var dt1 = $("input:checkbox[name^='cbxWorkScopeApplyType1_1']:checked").map(function () {
        var WorkScopeIDValue = $('#hidApplyType1WorkScopeID1 input').val();
        var WorkScopeNameValue = $('#lblApplyType1WorkScopeName1 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        var temp = '';
        if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
            $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemNameApplyType1_1').val();
            WorkScopeItemKeyValue = $('#txtWorkScopeItemNameApplyType1_1').val();
        }
        temp = { 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue, 'WorkScopeItemKey': WorkScopeItemKeyValue }
        return temp;
    })
    var dt2 = $("input:checkbox[name^='cbxWorkScopeApplyType1_2']:checked").map(function () {
        var WorkScopeIDValue = $('#hidApplyType1WorkScopeID2 input').val();
        var WorkScopeNameValue = $('#lblApplyType1WorkScopeName2 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        if (this.value == '10') {
            $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', false);
            WorkScopeItemNameValue = $('#txtWorkScopeItemNameApplyType1_2').val();
            WorkScopeItemKeyValue = $('#txtWorkScopeItemNameApplyType1_2').val();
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
            agent.findGridFromTableName('', 'FRM119_D2').appendBlock(0);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[1].setValue(dt[i].WorkScopeID);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[2].setValue(dt[i].WorkScopeName);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[3].setValue(dt[i].WorkScopeItemID);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[4].setValue(dt[i].WorkScopeItemName);
            agent.findGridFromTableName('', 'FRM119_D2').Blocks[i].Eles[5].setValue(dt[i].WorkScopeItemKey);
        }
    }

    if (checkCount1 == 0) {
        $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', true);
        $('#txtWorkScopeItemNameApplyType1_1').val('');
    };
    if (checkCount2 == 0) {
        $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', true);
        $('#txtWorkScopeItemNameApplyType1_2').val('')
    };
    if (agent.urlParams.tid != undefined) {
        $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', true);//鎖定
    }
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
        var lockType = true;//鎖定
        $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', true);//鎖定
    }
}


//使用帳號功能-B2B帳號(可選取)資料表數據填充共用apply、approve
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

//取得B2B帳號資訊勾選的清單(input版本) 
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
            if (agent.findGridFromTableName('', 'FRM119_D1') != undefined) {
                agent.findGridFromTableName('', 'FRM119_D1').appendBlock(0);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[1].setValue(dt[i].B2BName);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[2].setValue(dt[i].B2BUrl);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[3].setValue(dt[i].AccountName);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[4].setValue(dt[i].SubAccountName);
            }
        }
    }

}
//取得B2B帳號資訊勾選的清單(含ContactEmpNo版本)
function getFRM119_D1() {
    var dt = $("input:checkbox[name^='cbxB2BAccount']:checked").map(function () {
        var $target = $(this).closest('tr').find('label');
        var B2BNameValue = $($target[0]).text();
        var B2BUrlValue = $($target[1]).text();
        var AccountNameValue = $($target[2]).text();
        var SubAccountNameValue = $($target[3]).text();
        var ContactEmpNoValue = $($target[4]).text();
        var ContactEmpNameValue = $($target[5]).text();

        var temp = '';
        temp = { 'B2BName': B2BNameValue, 'B2BUrl': B2BUrlValue, 'AccountName': AccountNameValue, 'SubAccountName': SubAccountNameValue, 'ContactEmpNo': ContactEmpNoValue, 'ContactEmpName': ContactEmpNameValue }
        return temp;
    });
    return dt;
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}
//確認是否有重複申請項目
function checkRepeatApply(d) {
    var array = [];
    for (let i = 0; i < d.length; i++) {
        var checkCount = 0;
        for (let j = 0; j < d.length; j++) {
            if (d[i].B2BUrl == d[j].B2BUrl && d[i].ChangeType == d[j].ChangeType) {
                checkCount++;
            }
        }
        if (checkCount > 1) {
            array[i] = true;
        } else {
            array[i] = false;
        }
    }
    return array.lastIndexOf(true);
}


//異動資料區塊20240112
//初始化WorkScopeItemName-異動資料
function init_txtWorkScopeItemNameApplyType2(workScopeID, BlockIndex) {
    var $div = $('<div>');
    var $input = $('<input>');
    $input.attr('name', 'txtWorkScopeItemNameApplyType2_' + workScopeID + '').attr('type', 'text').prop('disabled', true);
    //$input.attr('BorderColor', '#DCDCDC').attr('BorderWidth', '1')
    $input.addClass('BPMelementA').addClass('form-control');
    $input.css('display', 'inline');
    $input.css('padding-left', '6px');
    $input.css('padding-right', '6px');
    $div.append($input);
    //if (BlockIndex == null) BlockIndex = $('tr[name=trD3]').length - 1;
    $($("input:checkbox[name^='cbxWorkScopeApplyType2_" + workScopeID + "'][value='" + 10 + "']")[BlockIndex]).parent().append($div);
    //初始化"其他"事件
    $($("input:checkbox[name^='cbxWorkScopeApplyType2_" + workScopeID + "'][value='" + 10 + "']")[BlockIndex]).on('click', function () {
        txtWorkScopeItemEvent(this);
    })
}
//WorkScopeItemName數據填充共用apply、approve-異動資料
function init_WorkScopeItemDataApplyType2(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    $("input:checkbox[name^='cbxWorkScopeApplyType2_1']").prop('disabled', disableType);
    $("input:checkbox[name^='cbxWorkScopeApplyType2_2']").prop('disabled', disableType);

    var dataD2 = agent['FormTablesByName']['FRM119_D2'].Rows; //作業範圍
    var dataD3 = agent['FormTablesByName']['FRM119_D3'].Rows; //Row

    for (var i = 0; i < dataD3.length; i++) {
        init_txtWorkScopeItemNameApplyType2('1', i);
        init_txtWorkScopeItemNameApplyType2('2', i);
        for (var j = 0; j < dataD2.length; j++) {
            if (dataD3[i].ItemDocSeq == dataD2[j].ChangeDocSeq) {

                if (dataD2[j].WorkScopeID == '1') {
                    $($("input:checkbox[name^='cbxWorkScopeApplyType2_1'][value='" + dataD2[j].WorkScopeItemID + "']")[i]).prop('checked', true).css('opacity', '1');
                    if (dataD2[j].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                        $($("input[name^='txtWorkScopeItemNameApplyType2_1']")[i]).prop('disabled', disableType);
                        $($("input:checkbox[name^='cbxWorkScopeApplyType2_1'][value='" + dataD2[j].WorkScopeItemID + "']")[i]).parent().find('div').find('input').val(dataD2[j].WorkScopeItemName);
                    }
                }
                if (dataD2[j].WorkScopeID == '2') {
                    $($("input:checkbox[name^='cbxWorkScopeApplyType2_2'][value='" + dataD2[j].WorkScopeItemID + "']")[i]).prop('checked', true).prop('disabled', disableType).css('opacity', '1');
                    if (dataD2[j].WorkScopeItemID == '10') {//將其他後方的textBox文字填入
                        $($("input[name^='txtWorkScopeItemNameApplyType2_2']")[i]).prop('disabled', disableType);
                        $($("input:checkbox[name^='cbxWorkScopeApplyType2_2'][value='" + dataD2[j].WorkScopeItemID + "']")[i]).parent().find('div').find('input').val(dataD2[j].WorkScopeItemName);
                    }
                }
            }

        }
    }
    //if ($('#hidDataTid').val() == undefined) {//解決經辦夾、代辦夾異常問題
    //    GetCheckBoxListInput();//依照勾選資料產生FRM119_D2
    //}
}

//異動資料-點選"其他"對textBox控制
function txtWorkScopeItemEvent(e) {
    if ($(e).prop('checked')) {
        $(e).parent().find("input[name^='txtWorkScopeItemNameApplyType2_']").prop('disabled', false)
    } else {
        $(e).parent().find("input[name^='txtWorkScopeItemNameApplyType2_']").prop('disabled', true)
        $(e).parent().find("input[name^='txtWorkScopeItemNameApplyType2_']").val('');
    }
    if (agent.urlParams.tid != undefined) {
        $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', true);//鎖定
    }
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
        var lockType = true;//鎖定
        $('#txtWorkScopeItemNameApplyType1_1').prop('disabled', true);//鎖定
        $('#txtWorkScopeItemNameApplyType1_2').prop('disabled', true);//鎖定
    }
}

///取得窗口申請執行之作業範圍勾選的清單(input版本)
function GetCheckBoxListInputApplyType2(target, D3ItemDocSeq, D2ItemDocSeq) {
    var dt = null;
    var frm119_D2 = [];

    //agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
    var dt1 = $(target).find("input:checkbox[name^='cbxWorkScopeApplyType2_1']:checked").map(function () {
        D2ItemDocSeq = D2ItemDocSeq + 1;
        var WorkScopeIDValue = $($(this).closest("tr[name='trD3']")).find('#hidApplyType2WorkScopeID1 input').val();
        var WorkScopeNameValue = $($(this).closest("tr[name='trD3']")).find('#lblApplyType2WorkScopeName1 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        var temp = '';
        if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
            $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_1']").prop('disabled', false);;
            WorkScopeItemNameValue = $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_1']").val();
            WorkScopeItemKeyValue = $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_1']").val();
        }
        temp = { 'ItemDocSeq': D2ItemDocSeq, 'ChangeDocSeq': D3ItemDocSeq, 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue, 'WorkScopeItemKey': WorkScopeItemKeyValue }
        return temp;
    })
    var dt2 = $(target).find("input:checkbox[name^='cbxWorkScopeApplyType2_2']:checked").map(function () {
        D2ItemDocSeq = D2ItemDocSeq + 1;
        var WorkScopeIDValue = $($(this).closest("tr[name='trD3']")).find('#hidApplyType2WorkScopeID2 input').val();
        var WorkScopeNameValue = $($(this).closest("tr[name='trD3']")).find('#lblApplyType2WorkScopeName2 span').text();
        var WorkScopeItemIDValue = this.value;
        var WorkScopeItemNameValue = $(this).siblings().text();
        var WorkScopeItemKeyValue = $(this).siblings().data('workscopeitemkey');
        if (this.value == '10') {
            $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_2']").prop('disabled', false);;
            WorkScopeItemNameValue = $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_2']").val();
            WorkScopeItemKeyValue = $(this).parent().find("input[name^='txtWorkScopeItemNameApplyType2_2']").val();
        }
        temp = { 'ItemDocSeq': D2ItemDocSeq, 'ChangeDocSeq': D3ItemDocSeq, 'WorkScopeID': WorkScopeIDValue, 'WorkScopeName': WorkScopeNameValue, 'WorkScopeItemID': WorkScopeItemIDValue, 'WorkScopeItemName': WorkScopeItemNameValue, 'WorkScopeItemKey': WorkScopeItemKeyValue }
        return temp;
    })
    dt = $.merge(dt1, dt2);
    var checkCount1 = 0;
    var checkCount2 = 0;
    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            if (dt[i].WorkScopeID == '1' && dt[i].WorkScopeItemID == '10') checkCount1++;
            if (dt[i].WorkScopeID == '2' && dt[i].WorkScopeItemID == '10') checkCount2++;
            frm119_D2[i] = dt[i];
            console.log('');
        }
    }
    return frm119_D2;

}


//異動資料區塊20240112