function applyDoTransaction(data, action) {

    var frm208 = data['FormData']['FRM208'];

    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })


    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + ' - ' + frm208['ProductName']);
    }
    if ($('#hidBpStation').val() == 'L') {
        TOPCO.setFormValue('FRM208', 'ExceptionHandling', $('input[name=rblExceptionHandling]').prop('checked'));// 異常處理，0：否；1：是

        //取得checkbox 原物料採購 選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'PurchasingValue', getCheckBoxValues('chkPurchasing'));
        TOPCO.setFormValue('FRM208', 'PurchasingName', getCheckBoxTexts('chkPurchasing', frm208['PurchasingDesc']));
        //取得checkbox 生產製程選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'PMPValue', getCheckBoxValues('chkPMP'));
        TOPCO.setFormValue('FRM208', 'PMPName', getCheckBoxTexts('chkPMP', frm208['PMPDesc']));
        //取得checkbox 人員操作選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'OperationValue', getCheckBoxValues('chkOperation'));
        TOPCO.setFormValue('FRM208', 'OperationName', getCheckBoxTexts('chkOperation', frm208['OperationDesc']));
        //取得checkbox 系統作業選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'SytemValue', getCheckBoxValues('chkSytem'));
        TOPCO.setFormValue('FRM208', 'SytemName', getCheckBoxTexts('chkSytem', frm208['SytemDesc']));
        //取得checkbox 出貨運輸選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'ShippingValue', getCheckBoxValues('chkShipping'));
        TOPCO.setFormValue('FRM208', 'ShippingName', getCheckBoxTexts('chkShipping', frm208['ShippingDesc']));
        //取得checkbox 其他選項值，以「,」間隔開
        TOPCO.setFormValue('FRM208', 'OtherValue', getCheckBoxValues('chkOther'));
        TOPCO.setFormValue('FRM208', 'OtherName', getCheckBoxTexts('chkOther', frm208['OtherDesc']));
    }

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm208.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM208', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm208 = data['FormData']['FRM208'];
    var BpStation = $('#hidBpStation').val();
    $("div[id=lblProductNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductBatchNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblDivisionHandlerTitle]").find('span').removeClass('font-red');
    $("div[id=lblQuestionDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblUnitDirectorTitle]").find('span').removeClass('font-red');

    $("div[id=lblCustomerFeedbackTitle]").find('span').removeClass('font-red');
    $("div[id=lblQuestionResponseTitle]").find('span').removeClass('font-red');
    $("div[id=lblExceptionHandlingTitle]").find('span').removeClass('font-red');
    $("#rblExceptionHandling1Title").removeClass('font-red');
    $("div[id=lblQuestionTitle]").find('span').removeClass('font-red');

    $("#chkPurchasingValue0Title").removeClass('font-red');
    $("#chkPMPValue0Title").removeClass('font-red');
    $("#chkOperationValue0Title").removeClass('font-red');
    $("#chkSytemValue0Title").removeClass('font-red');
    $("#chkShippingValue0Title").removeClass('font-red');
    $("#chkOtherValue0Title").removeClass('font-red');

    if (BpStation == '' && frm208['ProductName'] == '') {
        msg += (validateMsg['lblProductNameValue'] + '\n');
        result = false;
        $("div[id=lblProductNameTitle]").find('span').addClass('font-red');
        //產品名稱為必填！
    } else if (BpStation == '' && frm208['ProductBatchNo'] == '') {
        msg += (validateMsg['lblProductBatchNoValue'] + '\n');
        result = false;
        $("div[id=lblProductBatchNoTitle]").find('span').addClass('font-red');
        //產品批號為必填！
        //} else if (frm208['DivisionHandler'] == '') {
    } else if (BpStation == 'B' && $('#atcQA input[id *= _txt_Text]').val() == '') {
        msg += (validateMsg['lblDivisionHandlerValue'] + '\n');
        result = false;
        $("div[id=lblDivisionHandlerTitle]").find('span').addClass('font-red');
        //分案指定人員為必填！
    } else if (BpStation == 'C' && frm208['QuestionDesc'] == '') {
        msg += (validateMsg['lblQuestionDescValue'] + '\n');
        result = false;
        $("div[id=lblQuestionDescTitle]").find('span').addClass('font-red');
        //反映事項問題分析為必填！
        //} else if (BpStation == 'C' && frm208['UnitDirector'] == '') {
    } else if (BpStation == 'C' && $('#atcGlobalUser input[id *= _txt_Text]').val() == '') {
        msg += (validateMsg['lblUnitDirectorValue'] + '\n');
        result = false;
        $("div[id=lblUnitDirectorTitle]").find('span').addClass('font-red');
        //指派權責單位主管為必填！
    } else if (BpStation == 'D' && frm208['QuestionResponse'] == '') {
        msg += (validateMsg['lblQuestionResponseValue'] + '\n');
        result = false;
        $("div[id=lblQuestionResponseTitle]").find('span').addClass('font-red');
        //反映事項回覆為必填！
    } else if (BpStation == 'I' && frm208['CustomerFeedback'] == '') {
        msg += (validateMsg['lblCustomerFeedbackValue'] + '\n');
        result = false;
        $("div[id=lblCustomerFeedbackTitle]").find('span').addClass('font-red');
        //客戶回饋為必填！

    } else if (BpStation == 'L' && ($('#rblExceptionHandling1').prop('checked') == false && $('#rblExceptionHandling0').prop('checked') == false)) {
        msg += (validateMsg['lblExceptionHandlingValue'] + '\n');
        result = false;
        $("div[id=lblExceptionHandlingTitle]").find('span').addClass('font-red');
        //異常處理為必填！
    } else if (BpStation == 'L' && frm208['ExceptionHandling'] == '1' && frm208['CaseNo'] == '') {
        msg += (validateMsg['txtCaseNoValue'] + '\n');
        result = false;
        $("#rblExceptionHandling1Title").addClass('font-red');
        //案件編號為必填！
    }
    else if (BpStation == 'L' && frm208['PurchasingValue'] == '' && frm208['PMPValue'] == '' && frm208['OperationValue'] == '' && frm208['SytemValue'] == '' && frm208['ShippingValue'] == '' && frm208['OtherValue'] == '') {
        msg += (validateMsg['lblQuestionValue'] + '\n');
        result = false;
        $("div[id=lblQuestionTitle]").find('span').addClass('font-red');
    }//問題分類為必填！

    else if (BpStation == 'L' && frm208['PurchasingValue'].indexOf('0') != -1 && frm208['PurchasingDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtPurchasingDescValue'] + '\n');
        result = false;
        $("#chkPurchasingValue0Title").addClass('font-red');
    } else if (BpStation == 'L' && frm208['PMPValue'].indexOf('0') != -1 && frm208['PMPDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtPMPDescValue'] + '\n');
        result = false;
        $("#chkPMPValue0Title").addClass('font-red');
    } else if (BpStation == 'L' && frm208['OperationValue'].indexOf('0') != -1 && frm208['OperationDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtOperationDescValue'] + '\n');
        result = false;
        $("#chkOperationValue0Title").addClass('font-red');
    } else if (BpStation == 'L' && frm208['SytemValue'].indexOf('0') != -1 && frm208['SytemDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtSytemDescValue'] + '\n');
        result = false;
        $("#chkSytemValue0Title").addClass('font-red');
    } else if (BpStation == 'L' && frm208['ShippingValue'].indexOf('0') != -1 && frm208['ShippingDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtShippingDescValue'] + '\n');
        result = false;
        $("#chkShippingValue0Title").addClass('font-red');
    } else if (BpStation == 'L' && frm208['OtherValue'].indexOf('0') != -1 && frm208['OtherDesc'] == '') {//其他為必填！
        msg += (validateMsg['txtOtherDescValue'] + '\n');
        result = false;
        $("#chkOtherValue0Title").addClass('font-red');
    }

    if (msg != '') alert(msg);
    return result;
}

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
function atcQAValueChange(e, row, text) {
    if (row != null) {
        //$('#hidDivisionHandler input').val(row.EMPNO);
        //$('#hidDivisionHandlerName input').val(row.EMPNAMEC);
        ////$('#loadingModal').on('hidden.bs.modal', function (e) {
        ////    $('#atcQA input').focus();
        ////})
    }
}
function atcGlobalUserValueChange(e, row, text) {
    if (row != null) {
        //$('#hidUnitDirector input').val(row.EMPNO);
        //$('#hidUnitDirectorName input').val(row.EMPNAMEC);
    }

}
//取得同種類的value值
function getCheckBoxValues(name) {
    var checkboxValues = $("input[name=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
    //console.log(checkboxValues);
    return checkboxValues.join(',');
}
//取得同種類的text值

function getCheckBoxTexts(name, val) {
    var checkboxTexts = $("input[name=" + name + "]:checked").map(function () {
        if (this.value == '0') {
            return $(this).next('label').text().trim() + '-' + val;
        } else {
            return $(this).next('label').text().trim();
        }
    }).get();
    //console.log(checkboxTexts);
    if (checkboxTexts.length == 0) checkboxTexts.push('N/A');
    return checkboxTexts.join(',');
}

function GetExceptionHandling() {
    var type = $('input[name=rblExceptionHandling]').prop('checked');
    $('#txtCaseNo input').prop('disabled', true);
    if (type) $('#txtCaseNo input').prop('disabled', false);
}

function GetOtherTextBox(targetID, setID) {
    var type = $('#' + targetID).prop('checked');
    $('#' + setID + ' input').prop('disabled', true);//關閉輸入
    $('#' + setID + ' input').val('');
    if (type) $('#' + setID + ' input').prop('disabled', false);//開啟輸入
}

function initCheckboxValue(data, name, txtID) {
    data = data.split(',');
    for (var i = 0; i < data.length; i++) {
        $("input:checkbox[name^='" + name + "'][value='" + data[i] + "']").prop('checked', true);
        if (data[i] == '0') {//將其他後方的textBox文字填入
            //var disableType = true;//預設不鎖定
            //$('#' + txtID + ' input').prop('disabled', disableType);//預設不鎖定
            //$("input:checkbox[name^='" + name +"'][value='" + data[i] + "']").parent().find('div').find('input').val(data[i].);
        }
    }
}

//初始化UI
function initUI() {
    //UI相關欄位控制
    if ($('#hidBpStation').val() == '') {
        $('#spanProductNameTitle').removeClass('d-none');
        $('#spanProductBatchNoTitle').removeClass('d-none');
    } else if ($('#hidBpStation').val() == 'B') {
        $('#spanDivisionHandlerTitle').removeClass('d-none');
    } else if ($('#hidBpStation').val() == 'C') {
        $('#spanQuestionDescTitle').removeClass('d-none');
        $('#spanUnitDirectorTitle').removeClass('d-none');
    } else if ($('#hidBpStation').val() == 'D') {
        $('#spanQuestionResponseTitle').removeClass('d-none');
    } else if ($('#hidBpStation').val() == 'E') {

    } else if ($('#hidBpStation').val() == 'I') {
        $('#spanCustomerFeedbackTitle').removeClass('d-none');
    } else if ($('#hidBpStation').val() == 'L') {
        $('#spanExceptionHandlingTitle').removeClass('d-none');
        $('#spanQuestionTitle').removeClass('d-none');
    }
}

function initLoadBP_L() {
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) {
        if (agent.FormTablesByName['FRM208'].Rows[0].ExceptionHandling) {
            $('#rblExceptionHandling1').prop('checked', true);
            $('#lblExceptionHandlingMSG').removeClass('d-none');
            $('#lblCaseNo').removeClass('d-none');

        } else {
            $('#rblExceptionHandling0').prop('checked', false);
            $('#lblExceptionHandlingMSG').addClass('d-none');
            $('#lblCaseNo').addClass('d-none');
        }
    }

    //載入問題分類資料
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].PurchasingValue, 'chkPurchasing', 'txtPurchasingDesc');
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].PMPValue, 'chkPMP', 'txtPMPDesc');
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].OperationValue, 'chkOperation', 'txtOperationDesc');
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].SytemValue, 'chkSytem', 'txtSytemDesc');
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].ShippingValue, 'chkShipping', 'txtShippingDesc');
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].OtherValue, 'chkOther', 'txtOtherDesc');

    if ($('#hidBpStation').val() == 'L') {
        $("div[name='divL']").removeClass('d-none');
        $('#lblExceptionHandlingMSG').addClass('d-none');
        $('#lblCaseNo').addClass('d-none');

        $('#lblPurchasingName').addClass('d-none');
        $('#lblPMPName').addClass('d-none');
        $('#lblOperationName').addClass('d-none');
        $('#lblSytemName').addClass('d-none');
        $('#lblShippingName').addClass('d-none');
        $('#lblOtherName').addClass('d-none');

    } else {
        $("div[name='divL']").addClass('d-none');

        $('#lblPurchasingName').removeClass('d-none');
        $('#lblPMPName').removeClass('d-none');
        $('#lblOperationName').removeClass('d-none');
        $('#lblSytemName').removeClass('d-none');
        $('#lblShippingName').removeClass('d-none');
        $('#lblOtherName').removeClass('d-none');
    }
}

function GetEmpInfo(EmpNo, EmpName, stre, el) {
    var EmpInfo = '';
    if (EmpNo.length > 0 || EmpName.length > 0) EmpInfo = EmpName + '(' + EmpNo + ')'
    $(el).find('span').append(EmpInfo);
    return false;
}







//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}













console.log('待刪除')

////取得B2B帳號資訊勾選的清單(input版本)
//function GetB2BAccountList() {
//    //var dt = null;
//    //agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
//    var dt = $("input:checkbox[name^='chkPurchasing']:checked").map(function () {
//        var $target = $(this).closest('tr').find('label');
//        var B2BNameValue = $($target[0]).text();
//        var B2BUrlValue = $($target[1]).text();
//        var AccountNameValue = $($target[2]).text();
//        var SubAccountNameValue = $($target[3]).text();
//        var temp = '';
//        temp = { 'B2BName': B2BNameValue, 'B2BUrl': B2BUrlValue, 'AccountName': AccountNameValue, 'SubAccountName': SubAccountNameValue }
//        return temp;
//    })

//    if (dt.length > 0) {
//        for (var i = 0; i < dt.length; i++) {
//            if (agent.findGridFromTableName('', 'FRM119_D1') != undefined) {
//                agent.findGridFromTableName('', 'FRM119_D1').appendBlock(0);
//                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[1].setValue(dt[i].B2BName);
//                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[2].setValue(dt[i].B2BUrl);
//                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[3].setValue(dt[i].AccountName);
//                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[4].setValue(dt[i].SubAccountName);
//            }
//        }
//    }

//}
/////取得窗口申請執行之作業範圍勾選的清單(input版本)
//function GetCheckBoxListInput() {
//    var dt = null;
//    //agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
//    var dt1 = $("input:checkbox[name^='chkPurchasing']:checked").map(function () {
//        var PurchasingValue = this.value;
//        var PurchasingName = $(this).siblings().text().trim();
//        var temp = '';
//        //if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
//        //    $('#txtWorkScopeItemName1').prop('disabled', false);
//        //    WorkScopeItemNameValue = $('#txtWorkScopeItemName1').val();
//        //    WorkScopeItemKeyValue = $('#txtWorkScopeItemName1').val();
//        //}
//        temp = { 'PurchasingValue': PurchasingValue, 'PurchasingName': PurchasingName }
//        return temp;
//    })

//    //if (agent.urlParams.tid != undefined) {
//    //    $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
//    //    $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
//    //}
//    ////退件鎖定
//    //if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
//    //    var lockType = true;//鎖定
//    //    $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
//    //    $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
//    //}

//}


//function getPurchasing() {
//    var checkboxValues = $("input[name='chkPurchasing']").map(function () {
//        return {
//            PurchasingValue: this.value,
//            PurchasingName: $(this).next('label').text().trim()
//        };
//    }).get();
//    checkboxValues.join(',');
//    console.log(checkboxValues);
//}

//帶刪除


////申請項目-UI控制
//function ApplyTypeChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    if (val == '1') {//控制申請項目UI-新增使用人員
//        $('#dviApplyType1').removeClass('d-none');
//        $('#dviApplyType2').addClass('d-none');
//        $('#divApplyTypeUI').addClass('d-none');
//        $('#divTDGon1').addClass('d-none');
//        $('#divTDGon3').addClass('d-none');
//    } else if (val == '2') {//控制申請項目UI-異動窗口人員
//        var BlockCount = 0;
//        if (agent['FormTablesByName']['FRM208_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom()
//            BlockCount = agent['FormTablesByName']['FRM208_D3'].Rows.length;
//        } else {//發單、暫存夾
//            BlockCount = agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom();
//        }
//        //if (agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom() == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位 //待刪除
//        if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
//            $('#divTDGon1').addClass('d-none');
//            $('#divTDGon3').addClass('d-none');
//        } else {
//            $('#divTDGon1').removeClass('d-none');
//            $('#divTDGon3').removeClass('d-none');
//        }
//        $('#dviApplyType1').addClass('d-none');
//        $('#dviApplyType2').removeClass('d-none');
//        $('#divApplyTypeUI').removeClass('d-none');
//    }
//    //清除切換申請項目時控件變數與狀態
//    //if ($('#hidBpStation').val() == '') {
//    if ($('#hidDataTid').val() == undefined) {
//        $("input:checkbox[name^='cbxB2BAccount_']").prop('checked', false);
//        $("input:checkbox[name^='cbxWorkScope1']").prop('checked', false);
//        $("input:checkbox[name^='cbxWorkScope2']").prop('checked', false);
//        $('#txtRemarks input').val('');
//        if (val == '1') {//新增使用人員
//            agent.findGridFromTableName('', 'FRM208_D3').clearBlocks();
//        } else if (val == '2') {//異動窗口人員
//            agent.findGridFromTableName('', 'FRM208_D1').clearBlocks();
//            agent.findGridFromTableName('', 'FRM208_D2').clearBlocks();
//            if (agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom() == 0) {
//                addD3Row();
//            }
//        }
//    }

//    return true;
//}
////異動作業-UI控制
//function ChangeTypeChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    var $this = $(target).parent().parent().parent();
//    if ($('#hidDataTid').val() == undefined) {
//        //清除非必要參數(公司/網域名稱)
//        $($this).find('#lblB2BUrl span').text('');
//        $($this).find('#lblAccountName span').text('');
//        $($this).find('#lblSubAccountName span').text('');
//        $($this).find('#lblContactEmpName span').text('');
//        $($this).find('#lblContactEmpName span').text('');
//        $($this).find('#hidSeqNo input').val('');
//        //清除非必要參數(異動窗口人員)
//        $($this).find('#hidContactCoCode input').val('');
//        $($this).find('#hidContactDeptNo input').val('');
//        $($this).find('#hidContactDeptName input').val('');
//        $($this).find('#hidContactEmpNo input').val('');
//        $($this).find('#hidContactEmpName input').val('');
//        $($this).find('#lblContactEmail span').text('');
//        //清除非必要參數(異動後窗口人員)
//        $($this).find('#hidChangeContactCoCode input').val('');
//        $($this).find('#hidChangeContactDeptNo input').val('');
//        $($this).find('#hidChangeContactEmpNo input').val('');
//        //$($this).find('#hidChangeContactEmpName input').val('');
//        $($this).find('#hidChangeContactDeptName input').val('');
//        $($this).find('#lblChangeContactEmail span').text('');
//        //清除非必要參數(異動B2B網址儲存欄位)
//        $($this).find('#txtChangeB2BUrl input').val('');
//        //清除非必要參數(異動帳號儲存欄位)
//        $($this).find('#txtChangeAccountName input').val('');
//        $($this).find('#txtChangeSubAccountName input').val('');
//        //清除非必要參數(異動原因儲存欄位)
//        $($this).find('#txtChangeReason input').val('');
//        $($this).find('input[name^=UcAtcB2BNameInfo]').val('');
//        $($this).find('input[name^=UcAtcChangeContact]').val('');
//        //清除紅色提示字
//        $("div[id=lblB2BNameTitle]").removeClass('font-red');
//        $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
//        $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
//        $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

//        $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
//        $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


//        $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
//        $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

//        $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
//        $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');
//    }
//    var BlockCount = 0;
//    if (agent['FormTablesByName']['FRM208_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom()
//        BlockCount = agent['FormTablesByName']['FRM208_D3'].Rows.length;
//    } else {//發單、暫存夾
//        BlockCount = agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom();
//    }
//    if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
//        $('#divTDGon1').addClass('d-none');
//        $('#divTDGon3').addClass('d-none');
//        $('#tableD3').find('#divGno').addClass('d-none');
//        $('#tableD3').find('#divDel').addClass('d-none');
//    } else {
//        $('#divTDGon1').removeClass('d-none');
//        $('#divTDGon3').removeClass('d-none');
//        $('#tableD3').find('#divGno').removeClass('d-none');
//        $('#tableD3').find('#divDel').removeClass('d-none');
//    }
//    //UI控制
//    $('#lblGon1 span').text(BlockCount);
//    if (BlockCount.toString().length == 1) {
//        $('#lblGon1 span').text('0');
//    } else if (BlockCount.toString().length == 2) {
//        $('#lblGon1 span').text('99');
//    } else {
//        $('#lblGon1 span').text(BlockCount.length);
//    }
//    //清除切換異動作業時的控件變數與狀態
//    if (val == '1') {//異動窗口人員
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').removeClass('d-none');
//        $($this).find('#divChangeContactEmp').removeClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    } else if (val == '2') {//刪除帳號
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    } else if (val == '3') {//異動B2B網址
//        $($this).find('#lblB2BUrlTitle1').removeClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').addClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').removeClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');

//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeB2BUrl'));
//    } else if (val == '4') {//異動帳號
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').removeClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').removeClass('d-none');
//        $($this).find('#lblAccountNameTitle2').addClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').addClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').removeClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    }

//    return true;
//}