function applyDoTransaction(data, action) {
    var frm215 = data['FormData']['FRM215'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    return false;
    //if ([''].some(value => $('#hidBpStation').val() == value)) {
    //    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//首次發單、暫存
    //        TOPCO.setFormValue('FRM215', 'IsAYCSstaff', $('#hidIsAYCSstaff').val());
    //        TOPCO.setFormValue('FRM215', 'HasApplySend', "N");
    //        TOPCO.setFormValue('FRM215', 'HasStationASend', "N");

    //        //取得radioButton  
    //        TOPCO.setFormValue('FRM215', 'QuestionType', getRadioButtonValues('rblQuestionType'));
    //        TOPCO.setFormValue('FRM215', 'QuestionTypeName', getRadioButtonTexts('rblQuestionType'));

    //        TOPCO.setFormValue('FRM215', 'CustomerGender', getRadioButtonValues('rblCustomerGender'));
    //        TOPCO.setFormValue('FRM215', 'CustomerGenderName', getRadioButtonTexts('rblCustomerGender'));

    //        TOPCO.setFormValue('FRM215', 'CaseStatus', getRadioButtonValues('rblCaseStatus'));
    //        TOPCO.setFormValue('FRM215', 'CaseStatusName', getRadioButtonTexts('rblCaseStatus'));

    //        var HH = $('#ddlHH option:selected').val();
    //        var MM = $('#ddlMM option:selected').val();
    //        if ((HH != null && HH != '') && (MM != null && MM != '')) {
    //            var time = HH + ':' + MM + ':' + '00';
    //            var dtCaseDateTime = $('#dtpCaseDateTime input').val() + ' ' + time;
    //            var d = new Date(dtCaseDateTime);
    //            data['FormData']['FRM215']['CaseDateTime'] = d.toString();
    //        }

    //    }
    //    //發單、暫存、退件
    //    TOPCO.setFormValue('FRM215', 'ComplainTypeName', $('#ddlComplainType').parent().find('select option:selected').text());
    //    TOPCO.setFormValue('FRM215', 'HandleManagerEmpName', $('#ddlHandleManagerEmpNo').parent().find('select option:selected').text());
    //    TOPCO.setFormValue('FRM215', 'ComplainGradeName', $('#ddlComplainGrade').parent().find('select option:selected').text());//避免客戶諮詢鎖定時無法觸發事件存入變數

    //} else if (['A'].some(value => $('#hidBpStation').val() == value)) {
    //    TOPCO.setFormValue('FRM215', 'ComplainTypeName', $('#ddlComplainType').parent().find('select option:selected').text());
    //    TOPCO.setFormValue('FRM215', 'HandleManagerEmpName', $('#ddlHandleManagerEmpNo').parent().find('select option:selected').text());
    //    TOPCO.setFormValue('FRM215', 'ComplainGradeName', $('#ddlComplainGrade').parent().find('select option:selected').text());//避免客戶諮詢鎖定時無法觸發事件存入變數
    //} else if (['E'].some(value => $('#hidBpStation').val() == value)) {
    //    TOPCO.setFormValue('FRM215', 'Satisfaction', getRadioButtonValues('rblSatisfaction'));
    //    TOPCO.setFormValue('FRM215', 'SatisfactionName', getRadioButtonTexts('rblSatisfaction'));
    //}

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm215.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM215', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm215 = data['FormData']['FRM215'];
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

    $("div[id=lblSatisfactionTitle]").find('span').removeClass('font-red');
    $("div[id=lblClosedCaseMemoTitle]").find('span').removeClass('font-red');

    $("div[id=lblPreventMemoTitle]").find('span').removeClass('font-red');
    var CaseDateTime = '';
    var ApplyDate = '';
    if (frm215['CaseDateTime'] != '') CaseDateTime = new Date(frm215['CaseDateTime']);
    if (frmCommon['ApplyDate'] != '') ApplyDate = new Date(frmCommon['ApplyDate']);


    if ([''].some(value => $('#hidBpStation').val() == value) && frm215['QuestionType'] == '') {//問題分類為必填！
        msg += (validateMsg['rblQuestionTypeValue'] + '\n');
        result = false;
        $("div[id=lblQuestionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['CaseSource'] == '') {//進案來源為必填！
        msg += (validateMsg['ddlCaseSourceValue'] + '\n');
        result = false;
        $("div[id=lblCaseSourceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && (frm215['Channel'] == '' || frm215['SubChannelName'] == '')) {//購買通路為必填！
        msg += (validateMsg['ddlChannelValue'] + '\n');
        result = false;
        $("div[id=lblChannelTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['QuestionType'] == '2' && frm215['CustomerName'] == '') {//客戶姓名為必填！
        msg += (validateMsg['txtCustomerNameTitleValue'] + '\n');
        result = false;
        $("div[id=lblCustomerNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['QuestionType'] == '2' && frm215['CustomerGender'] == '') {//客戶性別為必填！
        msg += (validateMsg['rblCustomerGenderValue'] + '\n');
        result = false;
        $("div[id=lblCustomerGenderTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['QuestionType'] == '2' && frm215['Mobile'] == '' && frm215['Tel'] == '' && frm215['Email'] == '' && frm215['Address'] == '') {//聯絡方式為必填！
        msg += (validateMsg['lblContactTitle1Value'] + '\n');
        result = false;
        $("div[id=lblContactTitle1]").find('span').addClass('font-red');
        $("div[id=lblContactTitle2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['Qdesc'] == '') {//問題說明為必填！
        msg += (validateMsg['txtQdescValue'] + '\n');
        result = false;
        $("div[id=lblQdescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['ProductCuno'] == '') {//料號/條碼(擇一填寫)為必填！
        msg += (validateMsg['txtProductCunoValue'] + '\n');
        result = false;
        $("div[id=lblProductCunoTitle1]").find('span').addClass('font-red');
        $("div[id=lblProductCunoTitle2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['ProductName'] == '') {//名稱為必填為必填！
        msg += (validateMsg['txtProductNameValue'] + '\n');
        result = false;
        $("div[id=lblProductNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['ProductSpec'] == '') {//規格為必填！
        msg += (validateMsg['txtProductSpecValue'] + '\n');
        result = false;
        $("div[id=lblProductSpecTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['ProductQty'] == '') {//數量為必填！
        msg += (validateMsg['txtProductQtyValue'] + '\n');
        result = false;
        $("div[id=lblProductQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['ProductCompanyName'] == '') {//廠商名稱為必填！
        msg += (validateMsg['txtProductCompanyNameValue'] + '\n');
        result = false;
        $("div[id=lblProductCompanyNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && ApplyDate.getTime() > CaseDateTime.getTime()) {//受理時間不得晚於申請時間！
        msg += (validateMsg['CaseDateTimeErrValue'] + '\n');
        result = false;
        $("div[id=lblCaseDateTimeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //分案
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'Y' && frm215['QuestionType'] == '1' && frm215['ComplainType'] == '') {//分類明細為必填！
        msg += (validateMsg['lblComplainTypeTitleValue'] + '\n');
        result = false;
        $("div[id=lblComplainTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['A'].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'N' && frm215['QuestionType'] == '1' && frm215['ComplainType'] == '') {//分類明細為必填！
        msg += (validateMsg['lblComplainTypeTitleValue'] + '\n');
        result = false;
        $("div[id=lblComplainTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'Y' && frm215['QuestionType'] == '2' && frm215['ComplainType'] == '') {//分類明細為必填！
        msg += (validateMsg['lblComplainTypeTitleValue'] + '\n');
        result = false;
        $("div[id=lblComplainTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'Y' && frm215['QuestionType'] == '2' && frm215['HandleManagerEmpNo'] == '') {//權責單位主管為必填！
        msg += (validateMsg['lblHandleManagerEmpNameValue'] + '\n');
        result = false;
        $("div[id=lblHandleManagerEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'Y' && frm215['QuestionType'] == '2' && frm215['ComplainGrade'] == '') {//申訴等級為必填！
        msg += (validateMsg['lblComplainGradeNameValue'] + '\n');
        result = false;
        $("div[id=lblComplainGradeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['A'].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'N' && frm215['QuestionType'] == '2' && frm215['ComplainType'] == '') {//分類明細為必填！
        msg += (validateMsg['lblComplainTypeTitleValue'] + '\n');
        result = false;
        $("div[id=lblComplainTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['A'].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'N' && frm215['QuestionType'] == '2' && frm215['HandleManagerEmpNo'] == '') {//權責單位主管為必填！
        msg += (validateMsg['lblHandleManagerEmpNameValue'] + '\n');
        result = false;
        $("div[id=lblHandleManagerEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['A'].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'N' && frm215['QuestionType'] == '2' && frm215['ComplainGrade'] == '') {//申訴等級為必填！
        msg += (validateMsg['lblComplainGradeNameValue'] + '\n');
        result = false;
        $("div[id=lblComplainGradeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm215['IsAYCSstaff'] == 'Y' && frm215['QuestionType'] == '2' && frm215['HandleManagerEmpNo'] == '') {//目前無權責單位主管資料，請聯絡客服主管或表單管理員！
        msg += (validateMsg['HandleManagerEmpNoValue'] + '\n');
        result = false;
        $("div[id=lblHandleManagerEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //指派區塊
    } else if (['C'].some(value => $('#hidBpStation').val() == value) && frm215['QuestionType'] == '2' && frm215['HandleEmpNo'] == '') {//處理人員為必填！
        msg += (validateMsg['atcHandleEmpNoNameValue'] + '\n');
        result = false;
        $("div[id=lblHandleEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //處理區塊
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm215['HandleDays'] == '') {//處理天數為必填！
        msg += (validateMsg['txtHandleDaysValue'] + '\n');
        result = false;
        $("div[id=lblHandleDaysTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm215['HandleDesc'] == '') {//處理說明為必填！
        msg += (validateMsg['txtHandleDescValue'] + '\n');
        result = false;
        $("div[id=lblHandleDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm215['CauseAnalysis'] == '') {//原因分析為必填！
        msg += (validateMsg['txtCauseAnalysisValue'] + '\n');
        result = false;
        $("div[id=lblCauseAnalysisTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //回覆與結案區塊
    } else if (['E'].some(value => $('#hidBpStation').val() == value) && frm215['Satisfaction'] == '') {//滿意度為必填！
        msg += (validateMsg['rblSatisfactionValue'] + '\n');
        result = false;
        $("div[id=lblSatisfactionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['E'].some(value => $('#hidBpStation').val() == value) && frm215['ClosedCaseMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtClosedCaseMemoValue'] + '\n');
        result = false;
        $("div[id=lblClosedCaseMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

        //矯正預防區塊
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && frm215['PreventMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtPreventMemoValue'] + '\n');
        result = false;
        $("div[id=lblPreventMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//FINISH-薪資負責人，送件後
//	若表單公司別為H或H01，將明細BY員工的小計加總後，逐一寫入HRM
function RejectHandle(taskID, caseStatus) {
    var postData = {
        TaskID: taskID,
        CaseStatus: caseStatus
    };
    var data = TOPCO.ajax('../../Handlers/eForm215.ashx?method=RejectHandle', postData);
    return data.checkType;
}

/// 自動完成-取得員工SQL語法
function atcEmpNoInfoValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblEmpNameInfo span').text(row.EMPNAMEC);
        $($this).parent().parent().find('#lblDeptNoInfo span').text(row.DEPTNO);
        $($this).parent().parent().find('#lblDeptNameInfo span').text(row.DEPTABBV);
        $($this).parent().parent().find('#lblHireDateInfo span').text(row.HIREDATE);
        $($this).parent().parent().find('#lblQuitDateInfo span').text(row.QUITDATE);
        //{
        //    "COCODE": "A",
        //        "EMPNO": "00003",
        //            "EMPNAMEC": "潘重良",
        //                "DEPTNO": "000A0",
        //                    "DEPTABBV": "董事長室",
        //                        "ESTATUS": "1",
        //                            "HIREDATE": "19900217",
        //                                "QUITDATE": null
        //} 
    } else {
        $($this).parent().parent().find('#lblEmpNameInfo span').text('');
        $($this).parent().parent().find('#lblDeptNoInfo span').text('');
        $($this).parent().parent().find('#lblDeptNameInfo span').text('');
        $($this).parent().parent().find('#lblHireDateInfo span').text('');
        $($this).parent().parent().find('#lblQuitDateInfo span').text('');

    }
    initAtcChildNameSource();
}

function atcChildNameValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblChildIDInfo span').text(row.CHILDID);
        $($this).parent().parent().find('#lblChildBirthdayInfo span').text(row.CHILDBIRTHDAY);
        $($this).parent().parent().find('#lblAllowanceDateInfo span').text(row.ALLOWANCEDATE);
        $($this).parent().parent().find('#lblFilingDateInfo span').text(row.FILINGDATE);
        //{
        //    "CHILDNAME": "A2",
        //        "CHILDID": "B123456780",
        //            "CHILDBIRTHDAY": "20240702",
        //                "ALLOWANCE": 1111,
        //                    "ALLOWANCEDATE": "20240706",
        //                        "FILINGDATE": "20240705",
        //                            "FORMSOURCE": "BPM"
        //}
    } else {
        $($this).parent().parent().find('#lblChildIDInfo span').text('');
        $($this).parent().parent().find('#lblChildBirthdayInfo span').text('');
        $($this).parent().parent().find('#lblAllowanceDateInfo span').text('');
        $($this).parent().parent().find('#lblFilingDateInfo span').text('');
    }
}


//呼叫API取得資料並變更autoComplete資料來源
function initAtcChildNameSource() {
    try {
        var Proj_Name = 'FRM215';
        var applyEmpNo = $('#atcEmpNoInfo input').val();
        var atcChildNameCacheName = atcChildNameInfo_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
        var AtcPostData = {
            CoCode: YZSoft.LoginUser.CoCode,
            cacheName: atcChildNameCacheName,
            ApplyEmpNo: applyEmpNo,
            AsNoData: null
        };
        TOPCO.ajax('../../Handlers/eForm215.ashx?method=initAtcChildName', AtcPostData);//更換autoComplete data
    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcChildNameSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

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

//初始化
function init(type) {
    //var IsCustomer = $('#hidIsAYCSstaff').val();
    //var valQuestionType = '';
    //var ComplainType = '';
    //var HandleManagerEmpNo = '';

    //var disabledType = true;//預設全鎖定
    //var disabledType_E = true;
    ////控制RadioButton-退件鎖定
    //if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
    //    disabledType = false;
    //}
    //else if (['E'].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖
    //    disabledType_E = false;
    //}

    ////載入表單資料
    //if (agent.FormTablesByName['FRM215'].Rows.length > 0) {
    //    //取得受理時間
    //    if (agent.FormTablesByName['FRM215'].Rows[0].CaseDateTime != null && agent.FormTablesByName['FRM215'].Rows[0].CaseDateTime != '') {
    //        var CaseDateTime = new Date(agent.FormTablesByName['FRM215'].Rows[0].CaseDateTime);
    //        var hh = CaseDateTime.getHours().toString().padStart(2, '0');
    //        var mm = CaseDateTime.getMinutes().toString().padStart(2, '0');
    //        $('#dtpCaseDateTime input').val(formatInputDate(CaseDateTime));
    //        $('#ddlHH select option[value=' + hh + '] ').prop('selected', true);
    //        $('#ddlMM select option[value=' + mm + '] ').prop('selected', true);
    //    }
    //    //控制"天"顯示
    //    if (agent.FormTablesByName['FRM215'].Rows[0].HandleDays != null && agent.FormTablesByName['FRM215'].Rows[0].HandleDays != '') {
    //        $('#lblDaysTitle').removeClass('d-none');
    //    }
    //    //控制緊急度顏色
    //    if (agent.FormTablesByName['FRM215'].Rows[0].ComplainGrade != null && agent.FormTablesByName['FRM215'].Rows[0].ComplainGrade != '4') {
    //        $('#lblComplainGradeName').addClass('font-red');
    //    }
    //    //取得客戶諮詢、客戶申訴
    //    if (agent.FormTablesByName['FRM215'].Rows[0].QuestionType != null) {
    //        valQuestionType = agent.FormTablesByName['FRM215'].Rows[0].QuestionType;
    //    }
    //    //分案類別
    //    if (agent.FormTablesByName['FRM215'].Rows[0].ComplainType != null) {
    //        ComplainType = agent.FormTablesByName['FRM215'].Rows[0].ComplainType;
    //    }
    //    //分案主管
    //    if (agent.FormTablesByName['FRM215'].Rows[0].HandleManagerEmpNo != null) {
    //        HandleManagerEmpNo = agent.FormTablesByName['FRM215'].Rows[0].HandleManagerEmpNo
    //    }

    //    //初始化-分案區塊控制(起單、暫存)
    //    QuestionTypeUIControl(valQuestionType, IsCustomer);

    //    initRadioButtonValue(agent.FormTablesByName['FRM215'].Rows[0].QuestionType, 'rblQuestionType', disabledType);
    //    initRadioButtonValue(agent.FormTablesByName['FRM215'].Rows[0].CustomerGender, 'rblCustomerGender', disabledType);
    //    initRadioButtonValue(agent.FormTablesByName['FRM215'].Rows[0].CaseStatus, 'rblCaseStatus', true);
    //    initRadioButtonValue(agent.FormTablesByName['FRM215'].Rows[0].Satisfaction, 'rblSatisfaction', disabledType_E);
    //}

    ////控制案件狀態
    ////客戶諮詢 -判斷A關卡之後的案件狀態
    //if (valQuestionType == '1' && ['A'].some(value => $('#hidBpStation').val() == value)) {
    //    initRadioButtonValue('3', 'rblCaseStatus', true);//案件狀況
    //    //客戶申訴
    //} else if (valQuestionType == '2' && ['A', 'B', 'C', 'D', 'I'].some(value => $('#hidBpStation').val() == value)) {
    //    initRadioButtonValue('2', 'rblCaseStatus', true);//案件狀況

    //} else if (valQuestionType == '2' && ['E', 'F', 'H', 'G', 'FINISH'].some(value => $('#hidBpStation').val() == value)) {
    //    initRadioButtonValue('3', 'rblCaseStatus', true);//案件狀況
    //}
    //$('#hidCaseStatusName input').val(getRadioButtonTexts('rblCaseStatus'));
    //$('#lblCaseStatusNameInfo span').text(getRadioButtonTexts('rblCaseStatus'));


    ////A-分案區塊
    ////分類明細 
    //var aryComplainType = ['ddlComplainType', 'ddlHandleManagerEmpNo', 'ddlComplainGrade', 'spanComplainType', 'spanComplain'];
    //var aryComplainTypeLabel = ['lblComplainTypeName', 'lblHandleManagerEmpName', 'lblComplainGradeName'];
    //if (([''].some(value => $('#hidBpStation').val() == value) && IsCustomer == 'Y' && valQuestionType != '') || //暫存(客服人員)、退件
    //    (['A'].some(value => $('#hidBpStation').val() == value)) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//A關卡 
    //    //初始化分類明細
    //    GetComplainTypeData(valQuestionType);
    //    $("#ddlComplainType select option[value='" + ComplainType + "']").prop('selected', true);
    //    //初始化權責單位主管
    //    if (ComplainType != '') {
    //        var valComplainType = $('#ddlComplainType option:selected').val();
    //        getHandleManagerEmpNoData(valQuestionType, valComplainType);
    //        $("#ddlHandleManagerEmpNo select option[value='" + HandleManagerEmpNo + "']").prop('selected', true);
    //    }
    //} else {
    //    idHide(aryComplainType);
    //    $("#ddlComplainGrade select").prop('disabled', true);
    //    idShow(aryComplainTypeLabel);
    //}

    //var aryHandleEmpNoTextBox = ['atcHandleEmpNo', 'spanDelegation'];
    //var aryHandleEmpNameLabel = ['lblHandleEmpName'];
    //if (['C'].some(value => $('#hidBpStation').val() == value)) {
    //    idShow(aryHandleEmpNoTextBox);
    //    idHide(aryHandleEmpNameLabel);
    //} else {
    //    idHide(aryHandleEmpNoTextBox);
    //    idShow(aryHandleEmpNameLabel);
    //}
    ////D-處理區塊
    //var aryHandleTextBox = ['txtHandleDays', 'txtHandleDesc', 'txtCauseAnalysis', 'txtCaseRemarks', 'spanHandleDaysTitle', 'spanHandleDescTitle', 'spanCauseAnalysisTitle'];
    //var aryHandleLabel = ['lblHandleDays'];
    //if (['D'].some(value => $('#hidBpStation').val() == value)) {
    //    idShow(aryHandleTextBox);
    //    $('div[id^="uctHandleDesc"]').addClass('d-none');
    //    $('div[id^="uctCauseAnalysis"]').addClass('d-none');
    //    $('div[id^="uctCaseRemarks"]').addClass('d-none');
    //    $('#lblDaysTitle').removeClass('d-none');//D關卡需顯示，其他關卡依序是否填入天數決定
    //    idHide(aryHandleLabel);
    //} else {
    //    idHide(aryHandleTextBox);
    //    $('div[id^="uctHandleDesc"]').removeClass('d-none');
    //    $('div[id^="uctCauseAnalysis"]').removeClass('d-none');
    //    $('div[id^="uctCaseRemarks"]').removeClass('d-none');
    //    idShow(aryHandleLabel);
    //}
    ////E-回覆與結案區塊
    //var aryReplyRadioButton = ['divSatisfaction', 'txtClosedCaseMemo', 'spanReplyTitle'];
    //var aryReplyLabel = ['lblSatisfactionName'];
    //if (['E'].some(value => $('#hidBpStation').val() == value)) {
    //    $('input[name^="rblSatisfaction"]').removeClass('d-none');
    //    $('label[id^="rblSatisfaction"]').removeClass('d-none');
    //    idShow(aryReplyRadioButton);

    //    $('div[id^="uctClosedCaseMemo"]').addClass('d-none');
    //    idHide(aryReplyLabel);
    //} else {
    //    $('input:radio[name^="rblSatisfaction"]').addClass('d-none');
    //    $('label[id^="rblSatisfaction"]').addClass('d-none');
    //    idHide(aryReplyRadioButton);

    //    $('div[id^="uctClosedCaseMemo"]').removeClass('d-none');
    //    idShow(aryReplyLabel);
    //}
    ////F-矯正預防區塊
    //var aryPreventTextBox = ['txtPreventMemo', 'spanPreventTitle'];
    //var aryPreventLabel = ['uctPreventMemo'];
    //if (['F'].some(value => $('#hidBpStation').val() == value)) {
    //    idShow(aryPreventTextBox);

    //    $('div[id^="uctPreventMemo"]').addClass('d-none');
    //} else {
    //    idHide(aryPreventTextBox);
    //    $('div[id^="uctPreventMemo"]').removeClass('d-none');
    //}
}


function setValueDetail() {
    //測試OK
    var $YM = $('#txtYM input').val();
    if (isNaN($YM)) {
        alert(validateMsg['txtProductNameValue'] + '\n');
        return false;
    }
    var year = $YM.substr(0, 4);
    var month = $YM.substr(4, 2);

    var AtcPostData = {
        CoCode: YZSoft.LoginUser.CoCode,
        CurrentYear: year,
        CurrentMonth: month
    };
    var dbData = TOPCO.ajax('../../Handlers/eForm215.ashx?method=GetChildAllwanceData', AtcPostData);//更換autoComplete data
    agent.findGridFromTableName('', 'FRM215_D1').clearBlocks();
    if (dbData != null && dbData.length > 0) {
        for (var i = 0; i < dbData.length; i++) {
            //addD1Row();
            var grid = agent.findGridFromTableName('', 'FRM215_D1');//取得BPM明細物件
            grid.appendBlock(0);//增加1行明細

            var targetID = $($('tr[name=trD1]')[i]);
            $(targetID).find('#lblItemDocSeq span').text((i + 1).toString().padStart(2, '0'));
            $(targetID).find('#lblEmpNo span').text(dbData[i].EmpNo);
            $(targetID).find('#lblEmpName span').text(dbData[i].EmpName);
            $(targetID).find('#lblDeptNo span').text(dbData[i].DeptNo);
            $(targetID).find('#lblDeptName span').text(dbData[i].DeptName);
            $(targetID).find('#lblHireDate span').text(dbData[i].HireDate);
            $(targetID).find('#lblQuitDate span').text(dbData[i].QuitDate);
            //{
            //    "COCODE": "A",
            //        "EMPNO": "00003",
            //            "EMPNAMEC": "潘重良",
            //                "DEPTNO": "000A0",
            //                    "DEPTABBV": "董事長室",
            //                        "ESTATUS": "1",
            //                            "HIREDATE": "19900217",
            //                                "QUITDATE": null
            //} 

            $(targetID).find('#lblChildName span').text(dbData[i].ChildName);
            $(targetID).find('#lblChildID span').text(dbData[i].ChildID);
            $(targetID).find('#lblChildBirthday span').text(dbData[i].ChildBirthday);
            $(targetID).find('#lblAllowanceDate span').text(dbData[i].AllowanceDate);
            $(targetID).find('#lblFilingDate span').text(dbData[i].FilingDate);
            //{
            //    "CHILDNAME": "A2",
            //        "CHILDID": "B123456780",
            //            "CHILDBIRTHDAY": "20240702",
            //                "ALLOWANCE": 1111,
            //                    "ALLOWANCEDATE": "20240706",
            //                        "FILINGDATE": "20240705",
            //                            "FORMSOURCE": "BPM"
            //}
            //{
            //    "RelationRowGuid": 1,
            //        "RowPrimaryKeys": "",
            //            "ItemDocSeq": "01",
            //                "EmpNo": "",
            //                    "EmpName": "謝宏杰",
            //                        "DeptNo": "00253",
            //                            "DeptName": "專案系統部",
            //                                "SubTotal": "",
            //                                    "HireDate": "",
            //                                        "QuitDate": "",
            //                                            "ChildName": "",
            //                                                "ChildID": "A123456789",
            //                                                    "ChildBirthday": "20220301",
            //                                                        "AllowanceDate": "20220501",
            //                                                            "FilingDate": "20220510",
            //                                                                "EffectDays": "",
            //                                                                    "IsPreMonth": ""
            //}
        }
    }

}

//明細表-新增
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM215_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
    var $trCount = $($('tr[name=trD1]')).length - 1;

    var targetID = $($('tr[name=trD1]')[$trCount]);
    $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
    $(targetID).find('#lblEmpNo span').text($('#atcEmpNoInfo input').val());
    $(targetID).find('#lblEmpName span').text($('#lblEmpNameInfo span').text());
    $(targetID).find('#lblDeptNo span').text($('#lblDeptNoInfo span').text());
    $(targetID).find('#lblDeptName span').text($('#lblDeptNameInfo span').text());
    $(targetID).find('#lblHireDate span').text($('#lblHireDateInfo span').text());
    $(targetID).find('#lblQuitDate span').text($('#lblQuitDateInfo span').text());

    $(targetID).find('#lblChildName span').text($('#atcChildNameInfo input').val());
    $(targetID).find('#lblChildID span').text($('#lblChildIDInfo span').text());
    $(targetID).find('#lblChildBirthday span').text($('#lblChildBirthdayInfo span').text());
    $(targetID).find('#lblAllowanceDate span').text($('#lblAllowanceDateInfo span').text());
    $(targetID).find('#lblFilingDate span').text($('#lblFilingDateInfo span').text());


    //if ($trCount > 1) {
    //    $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    //} else {
    //    $('#tableD1').find('td[name="divGno"]').addClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    //}

    //$("div[id=txtAsNo] ").find('input').last().prop('disabled', true);
    //$("div[id=txtAsNo] ").last().addClass('bg-light');
    //if ($('#ddlApplyType option:selected').val() == '5') $('#tableD1').find('div[name="divNewKeepUser"]').removeClass('d-none');
    //initAutocomplete();
    //$('#txtLeeamt input').on('blur', function () {
    //    checkLeeamt(this);
    //})
}
//明細表-刪除
var delCount = 0;//紀錄目前刪除數量
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM022_D1');
    grid.deleteBlocks(index - 1, 1);
    delCount++;
    var gonCount = agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom();

    if (agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom() == '1') {//UI控制
        $('#tableD1').find('td[name="divGno"]').addClass('d-none');
        $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    } else {
        $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
        $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    }
}





//	計算當月在職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[在職，quitdate = 空白]
function a1(nowMonth, childBirthday) {
    var FilingDate = '';//歸檔日
    var AllowanceDate = '';//津貼起算日
    var resultDay = 0;//計算後的有效天數

    //var $YM = $('#txtYM input').val();
    //var year = $YM.substr(0, 4), month = $YM.substr(4, 2), now = new Date();
    var now = new Date();
    var $nowMonth01 = new Date.UTC(now.getFullYear(), now.getMonth(), 1);//當月1號
    var $nextMonth01 = new Date.UTC(now.getFullYear(), now.getMonth() + 1, 1);//下月1號


    var $ChildBirthday = new Date(childBirthday);

    var ChildBirthdayAdd6Year = new Date.UTC($ChildBirthday.getFullYear() + 6, $ChildBirthday.getMonth(), $ChildBirthday.getDate());
    console.log('nowDate:' + nowDate);
    console.log('add6Year:' + add6Year);

    //-	當月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 當月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 下月1號
    if (ChildBirthdayAdd6Year >= $nowMonth01 && ChildBirthdayAdd6Year < $nextMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        //	例：2016 / 4 / 3出生，2022 / 4 / 3滿6歲 => 2022年4月有效天數 = 3 - 1=2
        resultDay = moment(childBirthday).format('D') - 1
    }
    //-	已滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 < 當月1號
    else if (ChildBirthdayAdd6Year < $nowMonth01) {
        //	有效天數：0
        resultDay = 0;
    }
    //-	當月出生：若[兒童出生年月，ChildBirthday]>= 當月1號
    else if (childBirthday >= $nowMonth01) {
        //	有效天數：30 - [兒童出生年月，ChildBirthday]的日期 + 1
        //	例：2022 /04 / 10出生 => 有效天數 = 30 - 10 + 1=21
        resultDay = 30 - moment(childBirthday).format('days') + 1;
    }
    //-	追溯起算日：若[歸檔日，FilingDate]>= 當月1號 且[津貼起算日，AllowanceDate]>= [兒童出生年月，ChildBirthday]
    else if (FilingDate >= $nowMonth01 && AllowanceDate >= childBirthday) {
        //	有效天數：津貼起算日按月計算天數，有效總月數 * 30 + 有效總天數
        //	有效總月數：((([歸檔日，FilingDate]的年份 - [津貼起算日，AllowanceDate]的年份)* 12) +[歸檔日，FilingDate]的月份 - [津貼起算日，AllowanceDate]的月份)
        var totalMonth = (((moment(FilingDate).format('YYYY') - moment(AllowanceDate).format('YYYY')) * 12) + moment(FilingDate).format('M') - moment(AllowanceDate).format('M'));
        //	津貼起算的有效總天數：30 - [津貼起算日，AllowanceDate]的日期 + 1
        var allowanceDay = 30 - moment(AllowanceDate).format('D') + 1;
        //	例：4 / 14歸檔，津貼起算日2 / 10 => 有效天數 = 21天(2月) + 30天(3月) + 30天(4月) = 81
        resultDay = totalMonth * 30 + allowanceDay;
    }
    else {
        resultDay = 30;
    }

    return resultDay;
}



//	計算當月離職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[離職日，quitdate]> 當月1號
function a2(nowMonth, childBirthday) {
    var resultDay = 0;
    var $nowMonth01 = new Date.UTC(now.getFullYear(), now.getMonth(), 1);//當月1號
    var $nextMonth01 = new Date.UTC(now.getFullYear(), now.getMonth() + 1, 1);//下月1號
    var ChildBirthdayAdd6Year = new Date.UTC($ChildBirthday.getFullYear() + 6, $ChildBirthday.getMonth(), $ChildBirthday.getDate());

    var d = [];
    var quitdate = '';
    //- 離職日的有效天數：
    //	有效天數：[離職日，quitdate]的日期
    var a1 = quitdate;
    d.push(a1);
    //- 當月出生：若[兒童出生年月，ChildBirthday]>= 當月1號
    //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
    if (childBirthday > $nowMonth01) {
        var a2 = moment(childBirthday).format('D') - 1;
        d.push(a2);
    }
    //- 當月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 當月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 下月1號
    //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
    if (ChildBirthdayAdd6Year >= $nowMonth01 && ChildBirthdayAdd6Year < $nextMonth01) {
        var a3 = moment(childBirthday).format('D') - 1;
        d.push(a2);
    }
    //    上述3種有效天數取最小
    //    例：2022 /04 / 10離職，兒童4 / 5滿6歲，則有效天數 = 4

    //resultDay = Math.min(a1, a2, a3);
    resultDay = Math.min(...d);//array比較方式

    return resultDay;
}
//	計算當月轉調新公司：若[計算當月，IsPreMonth = N]且[虛擬，estatus = 3]且[在職，quitdate = 空白]且[當月轉調調出(即到職日已變新公司到職日)，到職日期，hiredate]>= 當月1號
function a3() {
    //-	原公司離職日：取得原公司離職日SQL語法
    //	有效天數：[原公司離職日，valdate]的日期
    //	例：2022 / 4 / 10崇越離職，4 / 11建越到職。則崇越有效天數 = 10；建越有效天數30 - 11 + 1=20
    //        - 更新此筆資料的[離職日，quitdate]，改顯示[原公司離職日，valdate]

}

//	補算上月：若[計算當月，IsPreMonth = Y]且[正職，estatus = 1]且[在職，quitdate = 空白]
function a4() {
    var resultDay = 0;

    var FilingDate = '';//歸檔日
    var AllowanceDate = '';//津貼起算日

    var $nowMonth01 = new Date.UTC(now.getFullYear(), now.getMonth(), 1);//當月1號
    var $preMonth01 = new Date.UTC(now.getFullYear(), now.getMonth() - 1, 1);//上月1號
    var $nextMonth01 = new Date.UTC(now.getFullYear(), now.getMonth() + 1, 1);//下月1號
    var ChildBirthdayAdd6Year = new Date.UTC($ChildBirthday.getFullYear() + 6, $ChildBirthday.getMonth(), $ChildBirthday.getDate());


    //-	上月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 上月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 當月1號
    if (ChildBirthdayAdd6Year >= $preMonth01 && ChildBirthdayAdd6Year < $nowMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        //	例：2022 / 3 / 25歸檔，3 / 28滿6歲，則4月補算3月份 => 有效天數 = 28 - 1=27
        resultDay = moment(childBirthday).format('D') - 1;
    }
    //    - 已滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 < 上月1號
    else if (ChildBirthdayAdd6Year < $preMonth01) {
        //	有效天數：0
        resultDay = 0;
    }
    //    - 上月出生：若[兒童出生年月，ChildBirthday]>= 上月1號
    else if (childBirthday >= $preMonth01) {
        //	有效天數：30 - [兒童出生年月，ChildBirthday]的日期 + 1
        //	例：2022 /03 / 10出生，3 / 25歸檔，4月補算3月份 => 有效天數 = 30 - 10 + 1=21
        resultDay = 30 - moment(childBirthday).format('D') + 1;
    }
    //    - 追溯起算日：若[歸檔日，FilingDate]>= 上月1號 且[津貼起算日，AllowanceDate]>= [兒童出生年月，ChildBirthday]
    else if (FilingDate >= $preMonth01 && AllowanceDate >= childBirthday) {
        //	有效天數：津貼起算日按月計算天數，有效總月數 * 30 + 有效總天數
        //	有效總月數：((([歸檔日，FilingDate]的年份 - [津貼起算日，AllowanceDate]的年份)* 12) +[歸檔日，FilingDate]的月份 - [津貼起算日，AllowanceDate]的月份)
        var totalMonth = (((moment(FilingDate).format('YYYY') - moment(AllowanceDate).format('YYYY')) * 12) + moment(FilingDate).format('M') - moment(AllowanceDate).format('M'));
        //	津貼起算的有效總天數：30 - [津貼起算日，AllowanceDate]的日期 + 1
        var allowanceDay = 30 - moment(AllowanceDate).format('D') + 1;
        //	例：3 / 25歸檔，津貼起算日2 / 10 => 有效天數 = 21天(2月) + 30天(3月) = 51
        resultDay = totalMonth * 30 + allowanceDay;
    }
    //    - 其他：
    else {
        //	有效天數：30
        resultDay = 30;
    }
    return resultDay;
}

//	其他：有效天數：0

function a5() {
    return 30;
}



























