function applyDoTransaction(data, action) {

    var frm208 = data['FormData']['FRM208'];

    TOPCO.tempData = data;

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
    $('#txtPurchasingDesc input').prop('disabled', true);//關閉輸入
    $('#txtPMPDesc input').prop('disabled', true);//關閉輸入
    $('#txtOperationDesc input').prop('disabled', true);//關閉輸入
    $('#txtSytemDesc input').prop('disabled', true);//關閉輸入
    $('#txtShippingDesc input').prop('disabled', true);//關閉輸入
    $('#txtOtherDesc input').prop('disabled', true);//關閉輸入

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
    if (agent.FormTablesByName['FRM208'].Rows.length > 0) {
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].PurchasingValue, 'chkPurchasing', 'txtPurchasingDesc');
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].PMPValue, 'chkPMP', 'txtPMPDesc');
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].OperationValue, 'chkOperation', 'txtOperationDesc');
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].SytemValue, 'chkSytem', 'txtSytemDesc');
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].ShippingValue, 'chkShipping', 'txtShippingDesc');
        initCheckboxValue(agent.FormTablesByName['FRM208'].Rows[0].OtherValue, 'chkOther', 'txtOtherDesc');
        if (agent.FormTablesByName['FRM208'].Rows[0].CaseNo == '') $('#lblExceptionHandlingMSG').addClass('d-none');

    }

    if ($('#hidBpStation').val() == 'L') {
        $("div[name='divL']").removeClass('d-none');
        $("div[name='divL']").removeClass('d-none');//radioButton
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
        $("div[name='divL']").addClass('d-none');//radioButton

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

 