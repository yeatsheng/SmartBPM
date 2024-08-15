var Proj_Name='FRM179'
function applyDoTransaction(data, action) {
    var frm179 = data['FormData']['FRM179'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去

    if ([''].some(value => $('#hidBpStation').val() == value)) {
        if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//首次發單、暫存
            TOPCO.setFormValue('FRM179', 'HasSend', "N");

            //取得radioButton  
            TOPCO.setFormValue('FRM179', 'QuestionType', getRadioButtonValues('rblQuestionType'));
            TOPCO.setFormValue('FRM179', 'QuestionTypeName', getRadioButtonTexts('rblQuestionType'));

            TOPCO.setFormValue('FRM179', 'CustomerGender', getRadioButtonValues('rblCustomerGender'));
            TOPCO.setFormValue('FRM179', 'CustomerGenderName', getRadioButtonTexts('rblCustomerGender'));


            var HH = $('#ddlHH option:selected').val();
            var MM = $('#ddlMM option:selected').val();
            if ((HH != null && HH != '') && (MM != null && MM != '')) {
                var time = HH + ':' + MM + ':' + '00';
                var dtCaseDateTime = $('#dtpCaseDateTime input').val() + ' ' + time;
                var d = new Date(dtCaseDateTime);
                data['FormData']['FRM179']['CaseDateTime'] = d.toString();
            }

        }

    } else if (['B'].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('FRM179', 'ComplainTypeName', $('#hidComplainTypeName input').val());
        TOPCO.setFormValue('FRM179', 'HandleManagerEmpName', $('#hidHandleManagerEmpName input').val());
        TOPCO.setFormValue('FRM179', 'ComplainGradeName', $('#hidComplainGradeName input').val());//避免客戶諮詢鎖定時無法觸發事件存入變數
    } else if (['D'].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('FRM179', 'Satisfaction', getRadioButtonValues('rblSatisfaction'));
        TOPCO.setFormValue('FRM179', 'SatisfactionName', getRadioButtonTexts('rblSatisfaction'));
    }

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm179.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM179', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm179 = data['FormData']['FRM179'];
    var frmCommon = data['FormData']['APP_EFORM_COMMON'];
    $("div[id=lblQuestionTitle]").find('span').removeClass('font-red');
    $("div[id=lblCaseSourceTitle]").find('span').removeClass('font-red');
    $("div[id=lblChannelTitle]").find('span').removeClass('font-red');
    $("div[id=lblCustomerNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblCustomerGenderTitle]").find('span').removeClass('font-red');
    $("div[id=lblContactTitle1]").find('span').removeClass('font-red');
    $("div[id=lblContactTitle2]").find('span').removeClass('font-red');
    $("div[id=lblQdescTitle]").find('span').removeClass('font-red');
    $("div[id=lblCaseDateTimeTitle]").find('span').removeClass('font-red');

    $("div[id=lblComplainTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblHandleManagerEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblComplainGradeTitle]").find('span').removeClass('font-red');
    
    $("div[id=lblProductTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductCunoTitle1]").find('span').removeClass('font-red');
    $("div[id=lblProductCunoTitle2]").find('span').removeClass('font-red');
    $("div[id=lblProductNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductSpecTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductQtyTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductCompanyNameTitle]").find('span').removeClass('font-red');

    $("div[id=lblHandleEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblHandleDaysTitle]").find('span').removeClass('font-red');
    $("div[id=lblHandleDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblCauseAnalysisTitle]").find('span').removeClass('font-red');

    $("div[id=lblClosedCaseMemoTitle]").find('span').removeClass('font-red');

    $("div[id=lblPreventMemoTitle]").find('span').removeClass('font-red');
    var CaseDateTime = '';
    var ApplyDate = '';
    if (frm179['CaseDateTime'] != '') CaseDateTime = new Date(frm179['CaseDateTime']);
    if (frmCommon['ApplyDate'] != '') ApplyDate = new Date(frmCommon['ApplyDate']);


    if ([''].some(value => $('#hidBpStation').val() == value) && frm179['QuestionType'] == '') {//問題分類為必填！
        msg += (validateMsg['rblQuestionTypeValue'] + '\n');
        result = false;
        $("div[id=lblQuestionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['CaseSource'] == '') {//進案來源為必填！
        msg += (validateMsg['ddlCaseSourceValue'] + '\n');
        result = false;
        $("div[id=lblCaseSourceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && (frm179['Channel'] == '' || frm179['SubChannelName'] == '')) {//購買通路為必填！
        msg += (validateMsg['ddlChannelValue'] + '\n');
        result = false;
        $("div[id=lblChannelTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['QuestionType'] == '2' && frm179['CustomerName'] == '') {//客戶姓名為必填！ 
        msg += (validateMsg['txtCustomerNameTitleValue'] + '\n');
        result = false;
        $("div[id=lblCustomerNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['QuestionType'] == '2' && frm179['CustomerGender'] == '') {//客戶性別為必填！ 
        msg += (validateMsg['rblCustomerGenderValue'] + '\n');
        result = false;
        $("div[id=lblCustomerGenderTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['QuestionType'] == '2' && frm179['Mobile'] == '' && frm179['Tel'] == '' && frm179['Email'] == '' && frm179['Address'] == '') {//聯絡方式為必填！ 
        msg += (validateMsg['lblContactTitle1Value'] + '\n');
        result = false;
        $("div[id=lblContactTitle1]").find('span').addClass('font-red');
        $("div[id=lblContactTitle2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['Qdesc'] == '') {//問題說明為必填！
        msg += (validateMsg['txtQdescValue'] + '\n');
        result = false;
        $("div[id=lblQdescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductCuno'] == '' && frm179['ProductName'] == '' && frm179['ProductSpec'] == '' && frm179['ProductQty'] == '' && frm179['ProductCompanyName'] == '') {//產品資料為必填！
        msg += (validateMsg['lblProductTitleValue'] + '\n');
        result = false;
        $("div[id=lblProductTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductCuno'] == '') {//料號/條碼(擇一填寫)為必填！
        msg += (validateMsg['txtProductCunoValue'] + '\n');
        result = false;
        $("div[id=lblProductCunoTitle1]").find('span').addClass('font-red');
        $("div[id=lblProductCunoTitle2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductName'] == '') {//名稱為必填為必填！
        msg += (validateMsg['txtProductNameValue'] + '\n');
        result = false;
        $("div[id=lblProductNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductSpec'] == '') {//規格為必填！
        msg += (validateMsg['txtProductSpecValue'] + '\n');
        result = false;
        $("div[id=lblProductSpecTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductQty'] == '') {//數量為必填！
        msg += (validateMsg['txtProductQtyValue'] + '\n');
        result = false;
        $("div[id=lblProductQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductCompanyName'] == '') {//廠商名稱為必填！
        msg += (validateMsg['txtProductCompanyNameValue'] + '\n');
        result = false;
        $("div[id=lblProductCompanyNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && ApplyDate.getTime() < CaseDateTime.getTime()) {//受理時間不得晚於申請時間！
        msg += (validateMsg['CaseDateTimeErrValue'] + '\n');
        result = false;
        $("div[id=lblCaseDateTimeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //分案
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm179['ComplainType'] == '') {//分類明細為必填！
        msg += (validateMsg['lblComplainTypeTitleValue'] + '\n');
        result = false;
        $("div[id=lblComplainTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm179['HandleManagerEmpNo'] == '') {//權責單位主管為必填！
        msg += (validateMsg['lblHandleManagerEmpNameValue'] + '\n');
        result = false;
        $("div[id=lblHandleManagerEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm179['ComplainGrade'] == '') {//申訴等級為必填！
        msg += (validateMsg['lblComplainGradeNameValue'] + '\n');
        result = false;
        $("div[id=lblComplainGradeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //指派區塊
    } else if (['C'].some(value => $('#hidBpStation').val() == value) && frm179['QuestionType'] == '2' && frm179['HandleEmpNo'] == '') {//處理人員為必填！ 
        msg += (validateMsg['atcHandleEmpNoNameValue'] + '\n');
        result = false;
        $("div[id=lblHandleEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //處理區塊
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['HandleDays'] == '') {//預計處理天數為必填！
        msg += (validateMsg['txtHandleDaysValue'] + '\n');
        result = false;
        $("div[id=lblHandleDaysTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['HandleDesc'] == '') {//處理說明為必填！
        msg += (validateMsg['txtHandleDescValue'] + '\n');
        result = false;
        $("div[id=lblHandleDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['CauseAnalysis'] == '') {//原因分析為必填！
        msg += (validateMsg['txtCauseAnalysisValue'] + '\n');
        result = false;
        $("div[id=lblCauseAnalysisTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //回覆與結案區塊
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['ClosedCaseMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtClosedCaseMemoValue'] + '\n');
        result = false;
        $("div[id=lblClosedCaseMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

        //矯正預防區塊
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['PreventMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtPreventMemoValue'] + '\n');
        result = false;
        $("div[id=lblPreventMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

function FinishHandle(d, topcoData) {
    var type = false;
    try {
        if (topcoData['FormData']['FRM179']['QuestionType'] == '2' && topcoData['FormData']['FRM179']['ComplainGrade'] == '1' && topcoData['FormData']['FRM179']['HasSend'] == 'N') {
            var data = TOPCO.ajax('../../Handlers/eForm179.ashx?method=SendRemindEmail', topcoData['FormData']);
            if (data == null) return false;//其他錯誤回傳null
            if (data.success != null && data.success == true) { type = true }
        } else {
            type = true;
        }
    } catch (e) {
        type = false;
        var msg = Proj_Name + ':' + 'FinishHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;

}

//問題分類-radioButton--起單頁面控制
function QuestionTypeValueChange(target) {
    var textQuestionType = $('input:radio[name^="rblQuestionType"]:checked').parent().text().trim();
    $('#hidQuestionTypeName').find('input').val(textQuestionType);
}


function GetComplainTypeData(valQuestionType) {
    TOPCO.showLoading(true);
    var postComplainData = {
        QuestionType: valQuestionType
    };
    var resultComplainData = TOPCO.ajax('../../Handlers/eForm179.ashx?method=GetComplainTypeData', postComplainData);
    if (resultComplainData != null) {
        $('#ddlComplainType select').empty();
        $('#ddlComplainType select').append($('<option>').val('').text(''));
        for (var i = 0; i < resultComplainData.length; i++) {
            var $text = resultComplainData[i]['ComplainTypeName'];
            var $option = $('<option>').text($text).val(resultComplainData[i]['ComplainType']);
            $('#ddlComplainType select').append($option);
        }
    }
    TOPCO.showLoading(false);
}
//取得權責單位主管
function getHandleManagerEmpNoData(valQuestionType, valComplainType) {
    TOPCO.showLoading(true);
    var postHandleEmpNo = {
        CoCode: YZSoft.LoginUser.CoCode,
        QuestionType: valQuestionType,
        ComplainType: valComplainType
    };
    var resultHandleManagerEmpNoData = TOPCO.ajax('../../Handlers/eForm179.ashx?method=GetHandleEmpNoData', postHandleEmpNo);
    if (resultHandleManagerEmpNoData != null) {
        $('#ddlHandleManagerEmpNo select').empty();
        $('#ddlHandleManagerEmpNo select').append($('<option>').val('').text(''));
        for (var i = 0; i < resultHandleManagerEmpNoData.length; i++) {
            var $text = resultHandleManagerEmpNoData[i]['EMPNAMEC'];
            var $option = $('<option>').text($text).val(resultHandleManagerEmpNoData[i]['EMPNO']);
            $('#ddlHandleManagerEmpNo select').append($option);
        }
    }
    TOPCO.showLoading(false);
}

//客戶性別-radioButton
function CustomerGenderValueChange(target) {
    var text = $('input:radio[name^="rblCustomerGender"]:checked').parent().text().trim();
    $('#hidCustomerGenderName').find('input').val(text);
}
//滿意度-radioButton
function SatisfactionValueChange(target) {
    var text = $('input:radio[name^="rblSatisfaction"]:checked').parent().text().trim();
    $('#hidSatisfactionName').find('input').val(text);
}
//進案來源-下拉選單
function CaseSourceValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//購買通路-下拉選單
function ChannelValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//分類明細-下拉選單
function ComplainTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    //取得權責單位主管
    var valQuestionType = '';
    var valComplainType = $('#ddlComplainType option:selected').val();

    if (['B'].some(value => $('#hidBpStation').val() == value)) {
        valQuestionType = $('#hidQuestionType input').val();
    }
    getHandleManagerEmpNoData(valQuestionType, valComplainType);

    return true;
}
//權責單位主管-下拉選單
function HandleManagerValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//申訴等級-下拉選單
function ComplainGradeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//進案來源
function SourceNameInfoValueChange(val, val2, e, target) {
    var result = '';
    if (val.length > 0 && val2.length > 0) {
        result = val + ' – ' + val2;
    } else {
        result = val;
    }
    $(target).find('span').append(result);
    return true;
}
//購買通路
function ChannelNameInfoValueChange(val, val2, e, target) {
    var result = '';
    if (val.length > 0 && val2.length > 0) {
        result = val + ' – ' + val2;
    } else {
        result = val;
    }
    $(target).find('span').append(result);
    return true;
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(str + '\n');
        $(el).find('input').val('');
    }
    return false;
}

////格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDateByYYYYMMDDHHSS(val, stre, el) {
    $(el).find('span').append(val.substring(0, 16).replace(/-/g, '/'));
    return false;
}

//檢核txtProductQty欄位資料
function checkProductQtyData() {
    var $txtProductQty = $('#txtProductQty input').val();
    IsNaN($txtProductQty, validateMsg['ProductQtyValue'], $('#txtProductQty'));
}
//檢核txtHandleDays欄位資料
function checkHandleDaysData() {
    var $HandleDays = $('#txtHandleDays input').val();
    IsNaN($HandleDays, validateMsg['HandleDaysValue'], $('#txtHandleDays'));
}

//取得RadioButton的共用value值
function getRadioButtonValues(name) {
    var radioButtonValues = $("input[name=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
    return radioButtonValues.join(',');
}
//取得RadioButton的共用text值
function getRadioButtonTexts(name, val) {
    var radioButtonTexts = $("input[name=" + name + "]:checked").map(function () {
        return $(this).next('label').text().trim();
    }).get();
    return radioButtonTexts.join(',');
}

//初始化
function init(type) {
    var valQuestionType = '';
    var ComplainType = '';

    var disabledType = true;//預設全鎖定
    var disabledType_D = true;
    //控制RadioButton-退件鎖定
    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
    }
    else if (['D'].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖
        disabledType_D = false;
    }

    //載入表單資料
    if (agent.FormTablesByName['FRM179'].Rows.length > 0) {
        //取得受理時間
        if (agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime != null && agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime != '') {
            var CaseDateTime = new Date(agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime);
            var hh = CaseDateTime.getHours().toString().padStart(2, '0');
            var mm = CaseDateTime.getMinutes().toString().padStart(2, '0');
            $('#dtpCaseDateTime input').val(formatInputDate(CaseDateTime));
            $('#ddlHH select option[value=' + hh + '] ').prop('selected', true);
            $('#ddlMM select option[value=' + mm + '] ').prop('selected', true);
        }
        //控制"天"顯示
        if (agent.FormTablesByName['FRM179'].Rows[0].HandleDays != null && agent.FormTablesByName['FRM179'].Rows[0].HandleDays != '') {
            $('#lblDaysTitle').removeClass('d-none');
        }
        //控制緊急度顏色
        if (agent.FormTablesByName['FRM179'].Rows[0].ComplainGrade != null && agent.FormTablesByName['FRM179'].Rows[0].ComplainGrade == '1') {
            $('#lblComplainGradeName').addClass('font-red');
        }
        //取得客戶諮詢、客戶申訴
        if (agent.FormTablesByName['FRM179'].Rows[0].QuestionType != null) {
            valQuestionType = agent.FormTablesByName['FRM179'].Rows[0].QuestionType;
        }
        //分案類別
        if (agent.FormTablesByName['FRM179'].Rows[0].ComplainType != null) {
            ComplainType = agent.FormTablesByName['FRM179'].Rows[0].ComplainType;
        }
        //分案主管
        if (agent.FormTablesByName['FRM179'].Rows[0].HandleManagerEmpNo != null) {
            HandleManagerEmpNo = agent.FormTablesByName['FRM179'].Rows[0].HandleManagerEmpNo
        }
        initRadioButtonValue(agent.FormTablesByName['FRM179'].Rows[0].QuestionType, 'rblQuestionType', disabledType);
        initRadioButtonValue(agent.FormTablesByName['FRM179'].Rows[0].CustomerGender, 'rblCustomerGender', disabledType);
        initRadioButtonValue(agent.FormTablesByName['FRM179'].Rows[0].Satisfaction, 'rblSatisfaction', disabledType_D);
    }


    //A-分案區塊
    //分類明細 
    var aryComplainType = ['ddlComplainType', 'ddlHandleManagerEmpNo', 'ddlComplainGrade', 'spanComplain'];
    var aryComplainTypeLabel = ['lblComplainTypeName', 'lblHandleManagerEmpName', 'lblComplainGradeName'];
    if (['B'].some(value => $('#hidBpStation').val() == value)) {
        //初始化分類明細
        GetComplainTypeData(valQuestionType);
        $("#ddlComplainType select option[value='" + ComplainType + "']").prop('selected', true);
        var valComplainType = $('#ddlComplainType option:selected').val();
        getHandleManagerEmpNoData(valQuestionType, valComplainType);
        $("#ddlHandleManagerEmpNo select option[value='" + HandleManagerEmpNo + "']").prop('selected', true);
        idShow(aryComplainType);
        idHide(aryComplainTypeLabel);
    } else {
        idHide(aryComplainType);
        $("#ddlComplainGrade select").prop('disabled', true);
        idShow(aryComplainTypeLabel);
    }

    //指派區塊
    var aryHandleEmpNoTextBox = ['atcHandleEmpNo', 'spanDelegation'];
    var aryHandleEmpNameLabel = ['lblHandleEmpName'];
    if (['C'].some(value => $('#hidBpStation').val() == value)) {
        idShow(aryHandleEmpNoTextBox);
        idHide(aryHandleEmpNameLabel);
    } else {
        idHide(aryHandleEmpNoTextBox);
        idShow(aryHandleEmpNameLabel);
    }
    //D-處理區塊
    var aryHandleTextBox = ['txtHandleDays', 'txtHandleDesc', 'txtCauseAnalysis', 'txtCaseRemarks', 'spanHandleDaysTitle', 'spanHandleDescTitle', 'spanCauseAnalysisTitle'];
    var aryHandleLabel = ['lblHandleDays'];
    if (['D'].some(value => $('#hidBpStation').val() == value)) {
        idShow(aryHandleTextBox);
        $('div[id^="uctHandleDesc"]').addClass('d-none');
        $('div[id^="uctCauseAnalysis"]').addClass('d-none');
        $('div[id^="uctCaseRemarks"]').addClass('d-none');
        $('#lblDaysTitle').removeClass('d-none');//D關卡需顯示，其他關卡依序是否填入天數決定
        idHide(aryHandleLabel);
    } else {
        idHide(aryHandleTextBox);
        $('div[id^="uctHandleDesc"]').removeClass('d-none');
        $('div[id^="uctCauseAnalysis"]').removeClass('d-none');
        $('div[id^="uctCaseRemarks"]').removeClass('d-none');
        idShow(aryHandleLabel);
    }
    //D-回覆與結案區塊
    var aryReplyRadioButton = ['divSatisfaction', 'txtClosedCaseMemo', 'spanClosedCaseMemoTitle'];
    var aryReplyLabel = ['lblSatisfactionName'];
    if (['D'].some(value => $('#hidBpStation').val() == value)) {
        $('input[name^="rblSatisfaction"]').removeClass('d-none');
        $('label[id^="rblSatisfaction"]').removeClass('d-none');
        idShow(aryReplyRadioButton);

        $('div[id^="uctClosedCaseMemo"]').addClass('d-none');
        idHide(aryReplyLabel);
    } else {
        $('input:radio[name^="rblSatisfaction"]').addClass('d-none');
        $('label[id^="rblSatisfaction"]').addClass('d-none');
        idHide(aryReplyRadioButton);

        $('div[id^="uctClosedCaseMemo"]').removeClass('d-none');
        idShow(aryReplyLabel);
    }
    //D-矯正預防區塊
    var aryPreventTextBox = ['txtPreventMemo', 'spanPreventTitle'];
    var aryPreventLabel = ['uctPreventMemo'];
    if (['D'].some(value => $('#hidBpStation').val() == value)) {
        idShow(aryPreventTextBox);

        $('div[id^="uctPreventMemo"]').addClass('d-none');
    } else {
        idHide(aryPreventTextBox);
        $('div[id^="uctPreventMemo"]').removeClass('d-none');
    }
}


//取得RadioButton的Value
function initRadioButtonValue(data, name, disabledType) {
    if (data != undefined || data == '') {
        $("input:radio[name^='" + name + "'][value='" + data + "']").prop('checked', true).css('opacity', '1');
    }
    $("input:radio[name^='" + name + "']").prop('disabled', disabledType);
}
//控制隱藏
function idHide(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('#' + ary[i]).addClass('d-none');
    }
}

//控制顯示
function idShow(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('#' + ary[i]).removeClass('d-none');
    }
}