function applyDoTransaction(data, action) {
    var frm179 = data['FormData']['FRM179'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('FRM179', 'IsAYCSstaff', $('#hidIsAYCSstaff').val());
        //取得radioButton  
        TOPCO.setFormValue('FRM179', 'QuestionType', getRadioButtonValues('rblQuestionType'));
        TOPCO.setFormValue('FRM179', 'QuestionTypeName', getRadioButtonTexts('rblQuestionType'));

        TOPCO.setFormValue('FRM179', 'CustomerGender', getRadioButtonValues('rblCustomerGender'));
        TOPCO.setFormValue('FRM179', 'CustomerGenderName', getRadioButtonTexts('rblCustomerGender'));

        TOPCO.setFormValue('FRM179', 'CaseStatus', getRadioButtonValues('rblCaseStatus'));
        TOPCO.setFormValue('FRM179', 'CaseStatusName', getRadioButtonTexts('rblCaseStatus'));

        TOPCO.setFormValue('FRM179', 'ComplainTypeName', $('#ddlComplainType').parent().find('select option:selected').text());
        TOPCO.setFormValue('FRM179', 'HandleManagerEmpName', $('#ddlHandleManagerEmpNo').parent().find('select option:selected').text());
        TOPCO.setFormValue('FRM179', 'ComplainGradeName', $('#ddlComplainGrade').parent().find('select option:selected').text());//避免客戶諮詢鎖定時無法觸發事件存入變數

        var HH = $('#ddlHH option:selected').val();
        var MM = $('#ddlMM option:selected').val();
        if ((HH != null && HH != '') && (MM != null && MM != '')) {
            var time = HH + ':' + MM + ':' + '00';
            var dtCaseDateTime = $('#dtpCaseDateTime input').val() + ' ' + time;
            var d = new Date(dtCaseDateTime);
            data['FormData']['FRM179']['CaseDateTime'] = d.toString();
        }
    } else if (['A'].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('FRM179', 'ComplainTypeName', $('#ddlComplainType').parent().find('select option:selected').text());
        TOPCO.setFormValue('FRM179', 'HandleManagerEmpName', $('#ddlHandleManagerEmpNo').parent().find('select option:selected').text());
        TOPCO.setFormValue('FRM179', 'ComplainGradeName', $('#ddlComplainGrade').parent().find('select option:selected').text());//避免客戶諮詢鎖定時無法觸發事件存入變數
    } else if (['E'].some(value => $('#hidBpStation').val() == value)) {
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

    $("div[id=lblProductCunoTitle1]").find('span').removeClass('font-red');
    $("div[id=lblProductCunoTitle2]").find('span').removeClass('font-red');
    $("div[id=lblProductNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductSpecTitle]").find('span').removeClass('font-red');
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
        $("div[id=lblProductSpecTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['ProductCompanyName'] == '') {//廠商名稱為必填！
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
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm179['IsAYCSstaff'] == 'Y' && frm179['QuestionType'] == '2' && frm179['HandleManagerEmpNo'] == '') {//受理時間不得晚於申請時間！
        msg += (validateMsg['HandleManagerEmpNoValue'] + '\n');
        result = false;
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
    } else if (['D'].some(value => $('#hidBpStation').val() == value) && frm179['HandleDays'] == '') {//處理天數為必填！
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
    } else if (['E'].some(value => $('#hidBpStation').val() == value) && frm179['Satisfaction'] == '') {//滿意度為必填！
        msg += (validateMsg['rblSatisfactionValue'] + '\n');
        result = false;
        $("div[id=lblSatisfactionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['E'].some(value => $('#hidBpStation').val() == value) && frm179['ClosedCaseMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtClosedCaseMemoValue'] + '\n');
        result = false;
        $("div[id=lblClosedCaseMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

        //矯正預防區塊
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && frm179['PreventMemo'] == '') {//結案說明為必填！
        msg += (validateMsg['txtPreventMemoValue'] + '\n');
        result = false;
        $("div[id=lblPreventMemoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//2023.09.01 追加FINISH抄寫功能
function RejectHandle(d, topcoData) {
    var data = TOPCO.ajax('../../Handlers/eForm179.ashx?method=RejectHandle', topcoData['FormData']);
    return data.checkType;
}

//問題分類-radioButton--起單頁面控制
function QuestionTypeValueChange(target) {
    var IsCustomer = $('#hidIsAYCSstaff').val();

    var textQuestionType = $('input:radio[name^="rblQuestionType"]:checked').parent().text().trim();
    $('#hidQuestionTypeName').find('input').val(textQuestionType);

    $('#ddlComplainType select').empty();
    $('#ddlHandleManagerEmpNo select').empty();

    var valQuestionType = getRadioButtonValues('rblQuestionType');
    //問題分類區塊控制共用
    $("#ddlComplainGrade select option[value='']").prop('selected', true)//申訴等級
    QuestionTypeUIControl(valQuestionType, IsCustomer);

    //更新權責主管欄位
    if (IsCustomer == 'Y') {
        //分類明細 
        GetComplainTypeData(valQuestionType,);
    }
}

//控制問題分類的-客訴諮詢、客訴申訴
//起單、簽核共用
function QuestionTypeUIControl(valQuestionType, IsCustomer) {
    var aryComplainType = ['ddlComplainType', 'ddlHandleManagerEmpNo', 'ddlComplainGrade', 'spanComplainType', 'spanComplain'];
    var aryComplainTypeLabel = ['lblComplainTypeName', 'lblHandleManagerEmpName', 'lblComplainGradeName'];

    //控制UI顯示 配合退件
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        //起單頁面控制
        if (valQuestionType == '1') {//	客戶諮詢
            //隱藏必填
            var aryCase = [];
            $('#spanCustomerNameTitle').addClass('d-none');//客戶姓名
            $('#spanCustomerGenderTitle').addClass('d-none');//客戶性別
            $('#spanContactTitle').addClass('d-none');//聯絡方式
            $('#lblContactTitle2').addClass('d-none');//聯絡方式(四擇一必填)

            //控制分案區塊與案件狀態
            if (IsCustomer == 'N') { ////一般人員：
                initRadioButtonValue('1', 'rblCaseStatus', true);//“案件狀況”選取“新進案”
                //隱藏分案區塊，關閉編輯
                //$('#ddlComplainType').addClass('d-none');//分類明細
                $('#ddlComplainType').find('select').prop('disabled', true);//分類明細
                //$('#ddlHandleManagerEmpNo').addClass('d-none');//權責單位主管
                $('#ddlHandleManagerEmpNo').find('select').prop('disabled', true);//權責單位主管
                //$('#ddlComplainGrade').addClass('d-none');//申訴等級
                $('#ddlComplainGrade').find('select').prop('disabled', true);//申訴等級
                //$('#spanComplainType').addClass('d-none');
                //$('#spanComplain').addClass('d-none');
                idHide(aryComplainType);

                //分案區塊-唯讀模式
                //$('#lblComplainTypeName').removeClass('d-none');
                //$('#lblHandleManagerEmpName').removeClass('d-none');
                //$('#lblComplainGradeName').removeClass('d-none');
                idShow(aryComplainTypeLabel);
            } else {////客服人員：
                initRadioButtonValue('3', 'rblCaseStatus', true);//“案件狀況”選取“結案”
                //顯示分案區塊，開啟編輯
                //$('#ddlComplainType').removeClass('d-none');//分類明細
                $('#ddlComplainType').find('select').prop('disabled', false);//分類明細
                //$('#ddlHandleManagerEmpNo').removeClass('d-none');//權責單位主管
                $('#ddlHandleManagerEmpNo').find('select').prop('disabled', false);//權責單位主管
                //$('#ddlComplainGrade').removeClass('d-none');//申訴等級
                //	申訴等級：選取“非緊急事件(4)”並設定為唯讀
                $('#ddlComplainGrade').find('select').prop('disabled', true);//申訴等級
                $("#ddlComplainGrade select option[value='4']").prop('selected', true)//申訴等級

                //$('#spanComplainType').removeClass('d-none');
                //$('#spanComplain').addClass('d-none');
                idShow(aryComplainType);

                //分案區塊-編輯模式
                //$('#lblComplainTypeName').addClass('d-none');
                //$('#lblHandleManagerEmpName').addClass('d-none');
                //$('#lblComplainGradeName').addClass('d-none');
                idHide(aryComplainTypeLabel);
            }
        } else if (valQuestionType == '2') {//	客戶申訴
            //顯示必填
            $('#spanCustomerNameTitle').removeClass('d-none');//客戶姓名
            $('#spanCustomerGenderTitle').removeClass('d-none');//客戶性別
            $('#spanContactTitle').removeClass('d-none');//聯絡方式
            $('#lblContactTitle2').removeClass('d-none');//聯絡方式(四擇一必填)
            initRadioButtonValue('1', 'rblCaseStatus', true);//案件狀況-新進件

            //控制分案區塊與案件狀態
            if (IsCustomer == 'N') {////一般人員：
                //隱藏分案區塊，關閉編輯
                //$('#ddlComplainType').addClass('d-none');//分類明細
                $('#ddlComplainType').find('select').prop('disabled', true);//分類明細
                //$('#ddlHandleManagerEmpNo').addClass('d-none');//權責單位主管
                $('#ddlHandleManagerEmpNo').find('select').prop('disabled', true);//權責單位主管
                //$('#ddlComplainGrade').addClass('d-none');//申訴等級
                $('#ddlComplainGrade').find('select').prop('disabled', true);//申訴等級

                //$('#spanComplainType').addClass('d-none');
                //$('#spanComplain').addClass('d-none');
                idHide(aryComplainType);

                //分案區塊-唯讀模式
                //$('#lblComplainTypeName').removeClass('d-none');
                //$('#lblHandleManagerEmpName').removeClass('d-none');
                //$('#lblComplainGradeName').removeClass('d-none');
                idShow(aryComplainTypeLabel);
            } else {////客服人員：

                //隱藏分案區塊，關閉編輯
                //$('#ddlComplainType').removeClass('d-none');//分類明細
                $('#ddlComplainType').find('select').prop('disabled', false);//分類明細
                //$('#ddlHandleManagerEmpNo').removeClass('d-none');//權責單位主管
                $('#ddlHandleManagerEmpNo').find('select').prop('disabled', false);//權責單位主管
                //$('#ddlComplainGrade').removeClass('d-none');//申訴等級
                $('#ddlComplainGrade').find('select').prop('disabled', false);//申訴等級

                //$('#spanComplainType').addClass('d-none');//	分類明細：顯示必填符號
                //$('#spanComplain').removeClass('d-none');
                idShow(aryComplainType);
                //分案區塊-編輯模式
                //$('#lblComplainTypeName').addClass('d-none');
                //$('#lblHandleManagerEmpName').addClass('d-none');
                //$('#lblComplainGradeName').addClass('d-none');
                idHide(aryComplainTypeLabel);
            }
        }
    } else if (['A'].some(value => $('#hidBpStation').val() == value)) {
        if (valQuestionType == '1') {//	客戶諮詢
            console.log('A->客戶諮詢');
            initRadioButtonValue('3', 'rblCaseStatus', true);//“案件狀況”選取“結案” 
            //顯示分案區塊，開啟編輯
            //$('#ddlComplainType').removeClass('d-none');//分類明細
            $('#ddlComplainType').find('select').prop('disabled', false);//分類明細
            //$('#ddlHandleManagerEmpNo').removeClass('d-none');//權責單位主管
            $('#ddlHandleManagerEmpNo').find('select').prop('disabled', false);//權責單位主管
            //$('#ddlComplainGrade').removeClass('d-none');//申訴等級
            $('#ddlComplainGrade').find('select').prop('disabled', true);//申訴等級

            //$('#spanComplainType').removeClass('d-none');
            //$('#spanComplain').addClass('d-none');
            idShow(aryComplainType);
            //	申訴等級：選取“非緊急事件(4)”並設定為唯讀
            $("#ddlComplainGrade select").prop('disabled', true);//申訴等級
            $("#ddlComplainGrade select option[value='4']").prop('selected', true)//申訴等級

            //分案區塊-編輯模式
            //$('#lblComplainTypeName').addClass('d-none');
            //$('#lblHandleManagerEmpName').addClass('d-none');
            //$('#lblComplainGradeName').addClass('d-none');
            idHide(aryComplainTypeLabel);
        } else if (valQuestionType == '2') {//	客戶申訴
            console.log('A客服人員-理論上不會進入該區塊-客戶申訴')
            initRadioButtonValue('3', 'rblCaseStatus', true);//案件狀況
            //隱藏分案區塊，關閉編輯
            //$('#ddlComplainType').removeClass('d-none');//分類明細
            $('#ddlComplainType').find('select').prop('disabled', false);//分類明細
            //$('#ddlHandleManagerEmpNo').removeClass('d-none');//權責單位主管
            $('#ddlHandleManagerEmpNo').find('select').prop('disabled', false);//權責單位主管
            //$('#ddlComplainGrade').removeClass('d-none');//申訴等級
            $('#ddlComplainGrade').find('select').prop('disabled', false);//申訴等級

            //$('#spanComplainType').addClass('d-none');
            //$('#spanComplain').removeClass('d-none');
            idShow(aryComplainType);
            //分案區塊-編輯模式
            //$('#lblComplainTypeName').addClass('d-none');
            //$('#lblHandleManagerEmpName').addClass('d-none');
            //$('#lblComplainGradeName').addClass('d-none');
            idHide(aryComplainTypeLabel);
        }
    }

    //控制大區塊顯示UI，不限制起單、A關卡
    if (valQuestionType == '1') {//	客戶諮詢
        //隱藏
        $('#divDelegation').addClass('d-none');//	指派	
        $('#divHandle').addClass('d-none');//	處理
        $('#divReply').addClass('d-none');//	回覆與結案
        $('#divPrevent').addClass('d-none');//	矯正預防
        $('#lblContactTitle2').addClass('d-none');//(四擇一必填)
    } else if (valQuestionType == '2') {//	客戶申訴
        //顯示
        $('#divDelegation').removeClass('d-none');//	指派
        $('#divHandle').removeClass('d-none');//	處理
        $('#divReply').removeClass('d-none');//	回覆與結案
        $('#divPrevent').removeClass('d-none');//	矯正預防
        $('#lblContactTitle2').removeClass('d-none');//(四擇一必填)
    }


}

//取得分類明細
function GetComplainTypeData(valQuestionType) {
    //分類明細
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
    //權責單位主管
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
//案件狀況-radioButton
function CaseStatusValueChange(target) {
    var text = $('input:radio[name^="rblCaseStatus"]:checked').parent().text().trim();
    $('#hidCaseStatusName').find('input').val(text);
}
//分類明細-下拉選單
function ComplainTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    //取得權責單位主管
    var valQuestionType = '';
    var valComplainType = $('#ddlComplainType option:selected').val();
    if ([''].some(value => $('#hidBpStation').val() == value) && getRadioButtonValues('rblQuestionType') != '') {
        valQuestionType = getRadioButtonValues('rblQuestionType');
    } else if (['A'].some(value => $('#hidBpStation').val() == value)) {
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

////自動完成區塊 待確認是否刪除 2024 test
//function atcHandleEmpValueChange(e, row, text) {
//    var $this = $('#' + e.target.id).closest('#divAtcCustomer');
//    //if (row != null) {
//    //    $('#hidCustomerCode input').val(row.EMPNO); 
//    //    $('#hidCustomerName input').val(row.EMPNAMEC); 
//    //} else {
//    //    $('#hidCustomerCode input').val(''); 
//    //    $('#hidCustomerName input').val(''); 
//    //}

//}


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
////案件狀態  待確認是否刪除 2024 test
//function CaseStatusNameInfoValueChange(val, val2, e, target) {
//    var result = '';
//    if (['B'].some(value => $('#hidBpStation').val() == value)) {
//        $(target).parent().find('#hidCaseStatus ').val('2');
//        $(target).parent().find('#hidCaseStatusName ').val('處理中');//2024 test
//        result = '處理中';
//    } else if (['E'].some(value => $('#hidBpStation').val() == value)) {
//        $(target).parent().find('#hidCaseStatus ').val('3');
//        $(target).parent().find('#hidCaseStatusName ').val('結案');//2024 test
//        result = '結案';
//    } else {
//        result = val2;
//    }


//    $(target).find('span').append(result);
//    return true;
//}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['HandleDaysValue'] + '\n');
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

//檢核txtHandleDays欄位資料
function checkHandleDaysData() {
    var $HandleDays = $('#txtHandleDays input').val();
    IsNaN($HandleDays, '', $('#txtHandleDays'));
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
    var IsCustomer = $('#hidIsAYCSstaff').val();
    var valQuestionType = '';
    var ComplainType = '';
    var HandleManagerEmpNo = '';

    var disabledType = true;//預設全鎖定
    var disabledType_E = true;
    //控制RadioButton-退件鎖定
    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
    }
    else if (['E'].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖
        disabledType_E = false;
    }

    if (agent.FormTablesByName['FRM179'].Rows.length > 0) {
        //取得受理時間
        if (agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime != null && agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime != '') {
            var CaseDateTime = new Date(agent.FormTablesByName['FRM179'].Rows[0].CaseDateTime);
            var hh = CaseDateTime.getHours().toString().padStart(2, '0');
            var mm = CaseDateTime.getMinutes().toString().padStart(2, '0');
            $('#ddlHH select option[value=' + hh + '] ').prop('selected', true);
            $('#ddlMM select option[value=' + mm + '] ').prop('selected', true);
        }
        //控制"天"顯示
        if (agent.FormTablesByName['FRM179'].Rows[0].HandleDays != null && agent.FormTablesByName['FRM179'].Rows[0].HandleDays != '') {
            $('#lblDaysTitle').removeClass('d-none');
        }
        //控制緊急度顏色
        if (agent.FormTablesByName['FRM179'].Rows[0].ComplainGrade != null && agent.FormTablesByName['FRM179'].Rows[0].ComplainGrade != '4') {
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
        initRadioButtonValue(agent.FormTablesByName['FRM179'].Rows[0].CaseStatus, 'rblCaseStatus', true);
        initRadioButtonValue(agent.FormTablesByName['FRM179'].Rows[0].Satisfaction, 'rblSatisfaction', disabledType_E);
    }
    $('#divSelectCoSign').addClass('d-none');//預設會簽人員隱藏

    //控制案件狀態

    //客戶諮詢
    if (valQuestionType == '1' && ['A'].some(value => $('#hidBpStation').val() == value)) {
        //$('#hidCaseStatus input').val('3');
        //$('#hidCaseStatusName input').val('結案');//2024 test
        //$('#lblCaseStatusNameInfo span').text('結案');
        initRadioButtonValue('3', 'rblCaseStatus', true);//案件狀況
        //客戶申訴
    } else if (valQuestionType == '2' && [''].some(value => $('#hidBpStation').val() == value) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//退件
        //$('#hidCaseStatus input').val('1');
        //$('#hidCaseStatusName input').val('新進案');//2024 test
        //$('#lblCaseStatusNameInfo span').text('新進案');
        initRadioButtonValue('1', 'rblCaseStatus', true);//案件狀況
        $('#lblCaseStatusNameInfo span').text(getRadioButtonTexts)
    } else if (valQuestionType == '2' && ['', 'A', 'B', 'C', 'D', 'I'].some(value => $('#hidBpStation').val() == value)) {
        //$('#hidCaseStatus input').val('2');
        //$('#hidCaseStatusName input').val('處理中');//2024 test
        //$('#lblCaseStatusNameInfo span').text('處理中');
        initRadioButtonValue('2', 'rblCaseStatus', true);//案件狀況

    } else if (valQuestionType == '2' && ['E', 'F', 'H', 'G', 'FINISH'].some(value => $('#hidBpStation').val() == value)) {
        //$('#hidCaseStatus input').val('3');
        //$('#hidCaseStatusName input').val('結案');//2024 test
        //$('#lblCaseStatusNameInfo span').text('結案');
        $('#divSelectCoSign').removeClass('d-none');//開啟會簽人員
        initRadioButtonValue('3', 'rblCaseStatus', true);//案件狀況
    }
    $('#hidCaseStatusName input').val(getRadioButtonTexts('rblCaseStatus'));//2024 test
    $('#lblCaseStatusNameInfo span').text(getRadioButtonTexts('rblCaseStatus'));//2024 test

    QuestionTypeUIControl(valQuestionType, IsCustomer);//初始化 分案區塊控制

    //A-分案區塊
    //分類明細 
    var aryComplainType = ['ddlComplainType', 'ddlHandleManagerEmpNo', 'ddlComplainGrade', 'spanComplainType', 'spanComplain'];
    var aryComplainTypeLabel = ['lblComplainTypeName', 'lblHandleManagerEmpName', 'lblComplainGradeName'];
    if (([''].some(value => $('#hidBpStation').val() == value) && IsCustomer == 'Y' && valQuestionType != '' && agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) || //暫存(客服人員)
        (['A'].some(value => $('#hidBpStation').val() == value)) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//A關卡 
        //初始化分類明細
        GetComplainTypeData(valQuestionType);
        $("#ddlComplainType select option[value='" + ComplainType + "']").prop('selected', true);
        //初始化權責單位主管
        if (ComplainType != '') {
            var valComplainType = $('#ddlComplainType option:selected').val();
            getHandleManagerEmpNoData(valQuestionType, valComplainType);
            $("#ddlHandleManagerEmpNo select option[value='" + HandleManagerEmpNo + "']").prop('selected', true);
        }
    } else {
        //$('#ddlComplainType').addClass('d-none');
        //$('#ddlHandleManagerEmpNo').addClass('d-none');
        //$('#ddlComplainGrade').addClass('d-none');
        idHide(aryComplainType);
        //$('#lblComplainTypeName').removeClass('d-none');
        //$('#lblHandleManagerEmpName').removeClass('d-none');
        //$('#lblComplainGradeName').removeClass('d-none');
        $("#ddlComplainGrade select").prop('disabled', true);
        idShow(aryComplainTypeLabel);
    }

    var aryHandleEmpNoTextBox = ['atcHandleEmpNo', 'spanDelegation'];
    var aryHandleEmpNameLabel = ['lblHandleEmpName'];
    if (['C'].some(value => $('#hidBpStation').val() == value)) {
        //$('#atcHandleEmpNo').removeClass('d-none');
        //$('#spanDelegation').removeClass('d-none');
        idShow(aryHandleEmpNoTextBox);
        //$('#lblHandleEmpName').addClass('d-none');
        idHide(aryHandleEmpNameLabel);
    } else {
        //$('#atcHandleEmpNo').addClass('d-none');
        //$('#spanDelegation').addClass('d-none');
        idHide(aryHandleEmpNoTextBox);
        //$('#lblHandleEmpName').removeClass('d-none');
        idShow(aryHandleEmpNameLabel);
    }
    //D-處理區塊
    var aryHandleTextBox = ['txtHandleDays', 'txtHandleDesc', 'txtCauseAnalysis', 'txtCaseRemarks', 'spanHandleDaysTitle', 'spanHandleDescTitle', 'spanCauseAnalysisTitle'];
    var aryHandleLabel = ['lblHandleDays'];
    if (['D'].some(value => $('#hidBpStation').val() == value)) {
        //$('#txtHandleDays').removeClass('d-none');
        //$('#txtHandleDesc').removeClass('d-none');
        //$('#txtCauseAnalysis').removeClass('d-none');
        //$('#txtCaseRemarks').removeClass('d-none');
        //$('#spanHandleDaysTitle').removeClass('d-none');
        //$('#spanHandleDescTitle').removeClass('d-none');
        //$('#spanCauseAnalysisTitle').removeClass('d-none');
        idShow(aryHandleTextBox);
        //$('#lblHandleDays').addClass('d-none');
        $('div[id^="uctHandleDesc"]').addClass('d-none');
        $('div[id^="uctCauseAnalysis"]').addClass('d-none');
        $('div[id^="uctCaseRemarks"]').addClass('d-none');
        $('#lblDaysTitle').removeClass('d-none');//D關卡需顯示，其他關卡依序是否填入天數決定
        idHide(aryHandleLabel);
    } else {
        //$('#txtHandleDays').addClass('d-none');
        //$('#txtHandleDesc').addClass('d-none');
        //$('#txtCauseAnalysis').addClass('d-none');
        //$('#txtCaseRemarks').addClass('d-none');
        //$('#spanHandleDaysTitle').addClass('d-none');
        //$('#spanHandleDescTitle').addClass('d-none');
        //$('#spanCauseAnalysisTitle').addClass('d-none');
        idHide(aryHandleTextBox);
        //$('#lblHandleDays').removeClass('d-none');
        $('div[id^="uctHandleDesc"]').removeClass('d-none');
        $('div[id^="uctCauseAnalysis"]').removeClass('d-none');
        $('div[id^="uctCaseRemarks"]').removeClass('d-none');
        idShow(aryHandleLabel);
    }
    //E-回覆與結案區塊
    var aryReplyRadioButton = ['divSatisfaction', 'txtClosedCaseMemo', 'spanReplyTitle'];
    var aryReplyLabel = ['lblSatisfactionName'];
    if (['E'].some(value => $('#hidBpStation').val() == value)) {
        //$('#divSatisfaction').removeClass('d-none');
        $('input[name^="rblSatisfaction"]').removeClass('d-none');
        $('label[id^="rblSatisfaction"]').removeClass('d-none');
        //$('#txtClosedCaseMemo').removeClass('d-none');
        //$('#spanReplyTitle').removeClass('d-none');
        idShow(aryReplyRadioButton);

        //$('#lblSatisfactionName').addClass('d-none');
        $('div[id^="uctClosedCaseMemo"]').addClass('d-none');
        idHide(aryReplyLabel);
    } else {
        //$('#divSatisfaction').addClass('d-none');
        $('input:radio[name^="rblSatisfaction"]').addClass('d-none');
        $('label[id^="rblSatisfaction"]').addClass('d-none');
        //$('#txtClosedCaseMemo').addClass('d-none');
        //$('#spanReplyTitle').addClass('d-none');
        idHide(aryReplyRadioButton);

        //$('#lblSatisfactionName').removeClass('d-none');
        $('div[id^="uctClosedCaseMemo"]').removeClass('d-none');
        idShow(aryReplyLabel);
    }
    //F-矯正預防區塊
    var aryPreventTextBox = ['txtPreventMemo', 'spanPreventTitle'];
    var aryPreventLabel = ['uctPreventMemo'];
    if (['F'].some(value => $('#hidBpStation').val() == value)) {
        //$('#txtPreventMemo').removeClass('d-none');
        //$('#spanPreventTitle').removeClass('d-none');
        idShow(aryPreventTextBox);

        $('div[id^="uctPreventMemo"]').addClass('d-none');
    } else {
        //$('#txtPreventMemo').addClass('d-none');
        //$('#spanPreventTitle').addClass('d-none');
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

function idHide(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('#' + ary[i]).addClass('d-none');
    }
}
function idShow(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('#' + ary[i]).removeClass('d-none');
    }
}