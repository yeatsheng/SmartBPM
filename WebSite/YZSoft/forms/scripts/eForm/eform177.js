var Proj_Name = 'FRM177';
var logData = [];
function applyDoTransaction(data, action) {
    var frm177 = data['FormData']['FRM177'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + ' ' + frm177['Topic']);

        //取得checkbox 稽核類型 選項值，以「;」間隔開
        TOPCO.setFormValue('FRM177', 'AuditType', getCheckBoxValues('chkAuditType'));
        TOPCO.setFormValue('FRM177', 'AuditTypeName', getCheckBoxTexts('chkAuditType'));
        //取得checkbox 循環別 選項值，以「;」間隔開
        TOPCO.setFormValue('FRM177', 'CycleType', getCheckBoxValues('chkCycleType'));
        TOPCO.setFormValue('FRM177', 'CycleTypeName', getCheckBoxTexts('chkCycleType'));
        //取得checkbox 風險類型 選項值，以「;」間隔開
        TOPCO.setFormValue('FRM177', 'RiskType', getCheckBoxValues('chkRiskType'));
        TOPCO.setFormValue('FRM177', 'RiskTypeName', getCheckBoxTexts('chkRiskType'));

        //取得radioButton 風險等級
        TOPCO.setFormValue('FRM177', 'RiskGrade', getCheckBoxValues('rblRiskGrade'));
        TOPCO.setFormValue('FRM177', 'RiskGradeName', getCheckBoxTexts('chkRiskGrade'));

    } else if (['F'].some(value => $('#hidBpStation').val() == value)) {
        //取得radioButton 矯正覆查結果
        TOPCO.setFormValue('FRM177', 'RemedyCheckResult', getCheckBoxValues('rblRemedyCheckResult'));
        TOPCO.setFormValue('FRM177', 'RemedyCheckResultName', getCheckBoxTexts('rblRemedyCheckResult'));

    }

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm177.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM177', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm177 = data['FormData']['FRM177'];

    $("div[id=lblTopicTitle]").removeClass('font-red');
    $("div[id=lblAuditTypeTitle]").removeClass('font-red');
    $("div[id=lblAuditCoCodeTitle]").removeClass('font-red');
    $("div[id=lblAuditDeptNoTitle]").removeClass('font-red');
    $("div[id=lblAuditPeriodTitle]").removeClass('font-red');
    $("div[id=lblAuditEmpNoTitle]").removeClass('font-red');
    $("div[id=lblCycleTypeTitle]").removeClass('font-red');
    $("div[id=lblOpMethodTitle]").removeClass('font-red');
    $("div[id=lblReasonConfirmTitle]").removeClass('font-red');
    $("div[id=lblRiskGradeTitle]").removeClass('font-red');
    $("div[id=lblRiskTypeTitle]").removeClass('font-red');

    $("div[id=lblAuditReplyTitle]").removeClass('font-red');
    $("div[id=lblRemedyTitle]").removeClass('font-red');
    $("div[id=lblPreventionTitle]").removeClass('font-red');
    $("div[id=lblRemedyScheduleDateTitle]").removeClass('font-red');

    $("div[id=lblRemedyCheckDateTitle]").removeClass('font-red');
    $("div[id=lblRemedyCheckExplainTitle]").removeClass('font-red');
    $("div[id=lblRemedyCheckResultTitle]").removeClass('font-red');
    $("div[id=lblPreventionScheduleDateTitle]").removeClass('font-red');

    var $AuditPeriodStart = moment(frm177['AuditPeriodStart']);
    var $AuditPeriodEnd = moment(frm177['AuditPeriodEnd']);
    var $PreventionScheduleDate = moment(frm177['PreventionScheduleDate']);
    var $RemedyCheckDate = moment(frm177['RemedyCheckDate']);

    if ([''].some(value => $('#hidBpStation').val() == value) && frm177['Topic'] == '') {//主旨為必填！
        msg += (validateMsg['lblTopicTitleError1Value'] + '\n');
        result = false;
        $('#lblTopicTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm177['AuditType'] == '') {//稽核類型為必填！
        msg += (validateMsg['lblAuditTypeTitleErrorValue'] + '\n');
        result = false;
        $('#lblAuditTypeTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm177['AuditCoCode'] == '') {//受查公司為必填！
        msg += (validateMsg['lblAuditCoCodeTitleErrorValue'] + '\n');
        result = false;
        $('#lblAuditCoCodeTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm177['AuditDeptNo'] == '') {//受查部門為必填！
        msg += (validateMsg['lblAuditDeptNoTitleErrorValue'] + '\n');
        result = false;
        $('#lblAuditDeptNoTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && (frm177['AuditPeriodStart'] == '' || frm177['AuditPeriodEnd'] == '')) {//查核期間為必填！
        msg += (validateMsg['lblAuditPeriodTitleError1Value'] + '\n');
        result = false;
        $('#lblAuditPeriodTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && ($AuditPeriodStart).isAfter($AuditPeriodEnd)) {//查核期間的起始日期不可大於結束日期！ 
        msg += (validateMsg['lblAuditPeriodTitleError2Value'] + '\n');
        result = false;
        $('#lblAuditPeriodTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $('#rblAuditEmpNo0').prop('checked') == false && $('#rblAuditEmpNo1').prop('checked') == false) {//受查部門之回覆人為必填！
        msg += (validateMsg['lblAuditEmpNoTitleError1Value'] + '\n');
        result = false;
        $('#lblAuditEmpNoTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $('#rblAuditEmpNo1').prop('checked') == true && frm177['AuditEmpNo'] == '') {//受查部門之回覆人為必填！
        msg += (validateMsg['lblAuditEmpNoTitleError1Value'] + '\n');
        result = false;
        $('#lblAuditEmpNoTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020' && frm177['CycleType'] == '') {//循環別為必填！
        msg += (validateMsg['lblCycleTypeTitleErrorValue'] + '\n');
        result = false;
        $('#lblCycleTypeTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020' && frm177['OpMethod'] == '') {//作業別為必填！
        msg += (validateMsg['lblOpMethodTitleErrorValue'] + '\n');
        result = false;
        $('#lblOpMethodTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm177['ReasonConfirm'] == '') {//查核發現與原因確認為必填！
        msg += (validateMsg['lblReasonConfirmTitleErrorValue'] + '\n');
        result = false;
        $('#lblReasonConfirmTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020' && frm177['RiskGrade'] == '') {//風險等級為必填！
        msg += (validateMsg['lblRiskGradeTitleErrorValue'] + '\n');
        result = false;
        $('#lblRiskGradeTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020' && frm177['AuditEmpNo'] != '' && frm177['RiskGrade'] == '4') {//若有選擇指定回覆人員時，風險等級無法選擇提醒！！
        msg += (validateMsg['lblAuditEmpNoTitleError2Value'] + '\n');
        result = false;
        $('#lblAuditEmpNoTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020' && frm177['RiskType'] == '') {//風險類型為必填！
        msg += (validateMsg['lblRiskTypeTitleErrorValue'] + '\n');
        result = false;
        $('#lblRiskTypeTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //第二階段
    else if (['B'].some(value => $('#hidBpStation').val() == value) && frm177['AuditReply'] == '') {//受查說明為必填！
        msg += (validateMsg['lblAuditReplyTitleErrorValue'] + '\n');
        result = false;
        $('#lblAuditReplyTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm177['Remedy'] == '') {//矯正措施為必填！
        msg += (validateMsg['lblRemedyTitleErrorValue'] + '\n');
        result = false;
        $('#lblRemedyTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm177['Prevention'] == '') {//預防機制為必填！
        msg += (validateMsg['lblPreventionTitleErrorValue'] + '\n');
        result = false;
        $('#lblPreventionTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B'].some(value => $('#hidBpStation').val() == value) && frm177['RemedyScheduleDate'] == '') {//矯正指定完成日為必填！
        msg += (validateMsg['lblRemedyScheduleDateTitleErrorValue'] + '\n');
        result = false;
        $('#lblRemedyScheduleDateTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //第三階段
    else if (['F'].some(value => $('#hidBpStation').val() == value) && frm177['RemedyCheckDate'] == '') {//矯正覆查日期為必填！
        msg += (validateMsg['lblRemedyCheckDateTitleError1Value'] + '\n');
        result = false;
        $('#lblRemedyCheckDateTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && moment().isAfter($RemedyCheckDate)) {//矯正預定完成日不可小於簽核日期！
        msg += (validateMsg['lblRemedyCheckDateTitleError2Value'] + '\n');
        result = false;
        $('#lblRemedyCheckDateTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && frm177['RemedyCheckExplain'] == '') {//矯正覆查說明為必填！
        msg += (validateMsg['lblRemedyCheckExplainTitleErrorValue'] + '\n');
        result = false;
        $('#lblRemedyCheckExplainTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && frm177['RemedyCheckResult'] == '') {//矯正覆查結果為必填！
        msg += (validateMsg['lblRemedyCheckResultTitleErrorValue'] + '\n');
        result = false;
        $('#lblRemedyCheckResultTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && frm177['PreventionScheduleDate'] == '') {//預計追蹤預防機制成效日期為必填！
        msg += (validateMsg['lblPreventionScheduleDateTitleError1Value'] + '\n');
        result = false;
        $('#lblPreventionScheduleDateTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && moment().isAfter($PreventionScheduleDate)) {//預計追蹤預防機制成效日期不可小於簽核日期！
        msg += (validateMsg['lblPreventionScheduleDateTitleError2Value'] + '\n');
        result = false;
        $('#lblPreventionScheduleDateTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }


    if (msg != '') alert(msg);

    return result;
}

/// 自動完成-取得受查公司
function atcAuditCoCodeInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    $('#atcAuditDeptNoInfo input').val('');
    $('#atcAuditEmpNoInfo input').val('');
    if (row != null) {
        //$($this).parent().parent().find('#lblEmpNameInfo span').text(row.EMPNAMEC);
        //$($this).parent().parent().find('#lblHireDateInfo span').text(moment(row.HIREDATE).format('YYYY/MM/DD'));
    } else {
        //$($this).parent().parent().find('#lblEmpNameInfo span').text('');
        //$($this).parent().parent().find('#lblHireDateInfo span').text('');

    }
}
/// 自動完成-取得受查部門
function atcAuditDeptNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();

    if ($('#atcAuditCoCodeInfo input').val() == '') {
        $('#atcAuditDeptNoInfo input').val('');
        alert(validateMsg['atcAuditDeptNoError1Value'] + '\n');
        return false;
    }

    if (row != null) {
        //$($this).parent().parent().find('#lblAssiEmpNameInfo span').text(row.EMPNAMEC);
        //$($this).parent().parent().find('#hidAssiDeptNoInfo input').val(row.DEPTNO);
        //$($this).parent().parent().find('#hidAssiHireDateInfo input').val(moment(row.HIREDATE).add(-row.STARTYEAR, 'd').format('YYYY/MM/DD'));
    } else {
        //$($this).parent().parent().find('#lblAssiEmpNameInfo span').text('');
        //$($this).parent().parent().find('#hidAssiDeptNoInfo input').val('');
        //$($this).parent().parent().find('#hidAssiHireDateInfo input').val('');
    }
}
/// 自動完成-取得指定人員
function atcAuditEmpNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        //$($this).parent().parent().find('#lblAssiEmpNameInfo span').text(row.EMPNAMEC);
        //$($this).parent().parent().find('#hidAssiDeptNoInfo input').val(row.DEPTNO);
        //$($this).parent().parent().find('#hidAssiHireDateInfo input').val(moment(row.HIREDATE).add(-row.STARTYEAR, 'd').format('YYYY/MM/DD'));
    } else {
        //$($this).parent().parent().find('#lblAssiEmpNameInfo span').text('');
        //$($this).parent().parent().find('#hidAssiDeptNoInfo input').val('');
        //$($this).parent().parent().find('#hidAssiHireDateInfo input').val('');
    }
}
//RadioButton - 受查部門之回覆人
function GetAuditEmpNo() {
    var text = $('input:radio[name^="rblAuditEmpNo"]:checked').parent().text().trim();
    var val = $('input:radio[name^="rblAuditEmpNo"]:checked').val();
    if (val == '0') {
        $('#atcAuditEmpNoInfo').addClass('d-none');
        $('#atcAuditEmpNoInfo input').val('');
    } else if (val == '1') {
        $('#atcAuditEmpNoInfo').removeClass('d-none');
    }
}

//格式化千分位
function formatNum(number) {
    return numeral(number).format('0,0');
}
function GetFormatNumber(val, stre, el) {
    $(el).find('span').append(formatNum(val));
    return false;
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
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
function GetFormatSymbol(val, stre, el) {
    $(el).find('span').append(val.replace(';', '、'));
    return false;
}
// 初始化 
function init(type) {
    //控制UI
    //起單頁面、暫存葉面
    //載入預設值
    if (type == 'apply') {
        initAtcAuditEmpNoInfoSource();//初始化Autocomplete

        if (YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020') {
        } else {
            TOPCO.OrigAlert(validateMsg['PermissionError1Value']);//提醒您，稽核結果通知單僅能由稽核室相關人員發起，謝謝！
            window.open('', '_self').close();
            window.close();
        }

        if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined && TOPCO.RecedeStep == '') {//起單代入預設值
            initRadioButtonValue('0', 'rblAuditEmpNo', false);
            $('#atcAuditEmpNoInfo').addClass('d-none');
            var nowVal = formatInputDate(new Date());
            $('#dtpAuditPeriodStart input').val(nowVal);
            $('#dtpAuditPeriodEnd input').val(nowVal);
        }

    }



    //UI 起單、簽核都適用
    //	預設隱藏，若簽核人員的公司別為崇越(A)且部門為稽核室(00020)，即為稽核室人員才顯示此欄位
    if (YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00020') {
        $('#trCycleType').removeClass('d-none');//循環別
        $('#trOpMethod').removeClass('d-none');//作業別
        $('#trRiskGrade').removeClass('d-none');//風險等級
        $('#trRiskType').removeClass('d-none');//風險類型
    }

    //簽核頁(退回開始關卡)
    //若“受查部門之回覆人”未指定，不顯示第二階段及第三階段區塊
    //若“受查部門之回覆人”有指定，依關卡顯示各區塊
    if (agent.FormTablesByName['FRM177'].Rows.length > 0) {
        var $AudiEmpNo = null;
        if (agent.FormTablesByName['FRM177'].Rows[0]['AuditEmpNo'] != null) $AudiEmpNo = agent.FormTablesByName['FRM177'].Rows[0]['AuditEmpNo'];

        if ($AudiEmpNo == null) {
            $('#divSecondStage').addClass('d-none');//第二階段
            $('#divThirdStage').addClass('d-none');//第三階段
        } else if (['B'].some(value => $('#hidBpStation').val() == value) && $AudiEmpNo != null && $AudiEmpNo != '') {
            $('#SecondStage').removeClass('d-none');
            $('#spanlblAuditReply').removeClass('d-none');
            $('#spanlblRemedy').removeClass('d-none');
            $('#spanPrevention').removeClass('d-none');
            $('#spanRemedyScheduleDate').removeClass('d-none');
        } else if (['C', 'D', 'E'].some(value => $('#hidBpStation').val() == value) && $AudiEmpNo != null && $AudiEmpNo != '') {
            $('#divSecondStage').removeClass('d-none');//第二階段
        } else if (['F'].some(value => $('#hidBpStation').val() == value) && $AudiEmpNo != null && $AudiEmpNo != '') {
            $('#spanThirdStage').removeClass('d-none');
            $('#spanRemedyCheckDate').removeClass('d-none');
            $('#spanRemedyCheckExplain').removeClass('d-none');
            $('#spanRemedyCheckResult').removeClass('d-none');
            $('#spanPreventionScheduleDate').removeClass('d-none');
            $('#divRemedyCheckResult').removeClass('d-none');
        } else if (['G', 'FINISH'].some(value => $('#hidBpStation').val() == value) && $AudiEmpNo != null && $AudiEmpNo != '') {
            $('#divRemedyCheckResult').addClass('d-none');
        }
    }

}

//初始化CheckBox
function initCheckBox() {
    var disabledType = true;//預設全鎖定

    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
    }

    //載入暫存資料

    if (Object.keys(agent.FormTablesByName['FRM177'].Rows[0]).filter(key => key != 'DumpRow').length > 0) {
        initCheckboxValue(agent.FormTablesByName['FRM177'].Rows[0].AuditType, 'chkAuditType', '', disabledType);
        initCheckboxValue(agent.FormTablesByName['FRM177'].Rows[0].CycleType, 'chkCycleType', '', disabledType);
        initCheckboxValue(agent.FormTablesByName['FRM177'].Rows[0].RiskType, 'chkRiskType', '', disabledType);
    }

}

//取得CheckBox的共用value值
function getCheckBoxValues(name) {
    var checkboxValues = $("input[name^=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
    return checkboxValues.join(';');
}

//取得CheckBox的共用text值
function getCheckBoxTexts(name, val) {
    var checkboxTexts = $("input[name^=" + name + "]:checked").map(function () {
        return $(this).next('label').text().trim();
    }).get();
    return checkboxTexts.join(';');
}

//載入資料(暫存、簽核)並初始化Checkbox、textBox控制
function initCheckboxValue(data, name, txtID, disabledType) {
    if (data != undefined || data == '') {
        if (data.indexOf(',') > 0) data = data.split(',');
        for (var i = 0; i < data.length; i++) {
            $("input:checkbox[name^='" + name + "'][value='" + data[i] + "']").prop('checked', true).css('opacity', '1');

        }
    }
    $("input:checkbox[name^='" + name + "']").prop('disabled', disabledType);//解決退件時候判斷
}

//初始化RadioButton
function initRadioButton() {
    var disabledType = true;//預設全鎖定

    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
        //} else if (['C', 'F'].some(value => $('#hidBpStation').val()) == value && TOPCO.RecedeStep == '') {//特殊關卡解鎖-退件
    } else if (['C', 'F'].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖-退件
        disabledType = false;
    }

    if (agent.FormTablesByName['FRM177'].Rows.length > 0) {

        //若主表的“受查部門之回覆人工號(AuditEmpNo)”欄位為空時，顯示“無”；不為空時，顯示主表的“受查部門之回覆人姓名(AuditEmpName)”欄位
        if (agent.FormTablesByName['FRM177'].Rows[0].AuditEmpNo != null && agent.FormTablesByName['FRM177'].Rows[0].AuditEmpNo != '') {
            initRadioButtonValue('1', 'rblAuditEmpNo', disabledType);
            $('#atcAuditEmpNoInfo').removeClass('d-none');
        }

        initRadioButtonValue(agent.FormTablesByName['FRM177'].Rows[0].RiskGrade, 'rblRiskGrade', disabledType);
        initRadioButtonValue(agent.FormTablesByName['FRM177'].Rows[0].RemedyCheckResult, 'rblRemedyCheckResult', disabledType);
    }
}

//取得RadioButton的Value
function initRadioButtonValue(data, name, disabledType) {
    if (data != undefined || data == '') {
        $("input:radio[name^='" + name + "'][value='" + data + "']").prop('checked', true).css('opacity', '1');
    }
    $("input:radio[name^='" + name + "']").prop('disabled', disabledType);
}


//初始化-條件控制可退回的指定關卡
function initReturnSteps() {

    var start = ['退回發起人', '开始', 'Start'];//開始節點

    //顯示指定退件人：只顯示與允許退件至“F-發起人”
    //-	G - 稽核室階層主管

    if (['G'].some(value => $('#hidBpStation').val() == value)) {
        setReturnSteps(['F'], ['F']);
    }
}

//設定條件控制可退回的指定關卡
//參數:保留的關卡,預設選取的關卡
function setReturnSteps(allowedValues, selectedValues) {
    $("#divRecedeBack select option").filter(function () {
        var isAllowed = allowedValues.some(value => $(this).text().includes(value));//移除非必要關卡
        var isSelected = selectedValues.some(value => $(this).text().includes(value));//選取預設選項
        if (!isAllowed) { $(this).remove(); }
        if (isSelected) { $(this).prop('selected', true); }
        return true;
    });

}

//呼叫API取得資料並變更autoComplete資料來源
function initAtcAuditEmpNoInfoSource() {
    try {
        var Proj_Name = 'FRM0177'
        var atcAuditEmpNoInfoCacheName = atcAuditEmpNoInfo_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
        if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined && TOPCO.RecedeStep == '') {//起單、暫存
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,
                cacheName: atcAuditEmpNoInfoCacheName,
                type: 'apply'
            };
            $.ajax({
                type: 'POST',
                url: '../../Handlers/eForm177.ashx?method=initAtcAuditEmpNo',
                data: JSON.stringify(AtcPostData),
                cache: false,
                async: true,
            }).done(function (data) {//上傳成功
                //console.log(JSON.parse(data)); 
                //var result = JSON.parse(data);
            }).fail(function (xhr, status, error) {
                var msg = Proj_Name + ':' + 'initAtcAuditEmpNoInfoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
                TOPCO.log(TOPCO.LogLevel.Information, msg);
                return;
            });
        } else if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined && TOPCO.RecedeStep != '') {//退件
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,
                cacheName: atcAuditEmpNoInfoCacheName,
                type: ' '
            };
            $.ajax({
                type: 'POST',
                url: '../../Handlers/eForm177.ashx?method=initAtcAuditEmpNo',
                data: JSON.stringify(AtcPostData),
                cache: false,
                async: true,
            }).done(function (data) {//上傳成功
                //console.log(JSON.parse(data)); 
                //var result = JSON.parse(data);
            }).fail(function (xhr, status, error) {
                var msg = Proj_Name + ':' + 'initAtcAuditEmpNoInfoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
                TOPCO.log(TOPCO.LogLevel.Information, msg);
                return;
            });
        }

    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcAuditEmpNoInfoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

} 