function applyDoTransaction(data, action) {

    var frm027 = data['FormData']['FRM027'];

    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })


    //將要寫入的資料補充進去
    if (Array("", "C", "F").indexOf($('#hidBpStation').val()) != -1) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.APP_EFORM_COMMON.CoAbbv + ' ' + $('#hidFormName').val());
        //TOPCO.setFormValue('FRM027', 'TransType', 'CA'); //2024 test
        //TOPCO.setFormValue('FRM027', 'DocNo', '2108000001'); //2024 test
        //TOPCO.setFormValue('FRM027', 'DocNos', '00'); //2024 test
        //TOPCO.setFormValue('FRM027', 'DocType', 'CA'); //2024 test


        //取得radioButton 客訴狀況分類(請3擇1)
        TOPCO.setFormValue('FRM027', 'FlowType', getCheckBoxValues('rblFlowType'));


        //取得checkbox 產品品質 選項值，以「,」間隔開
        TOPCO.setFormValue('FRM027', 'ProductQuality', getCheckBoxValues('chkProductQuality'));
        TOPCO.setFormValue('FRM027', 'ProductQualityName', getCheckBoxTexts('chkProductQuality', frm027['ProductQualityDesc']));
        //取得checkbox 作業品質選項值，以「,」間隔開
        TOPCO.setFormValue('FRM027', 'WorkQuality', getCheckBoxValues('chkWorkQuality'));
        TOPCO.setFormValue('FRM027', 'WorkQualityName', getCheckBoxTexts('chkWorkQuality', frm027['WorkQualityDesc']));
        //取得checkbox 交期問題選項值，以「,」間隔開
        TOPCO.setFormValue('FRM027', 'DeliveryIssue', getCheckBoxValues('chkDeliveryIssue'));
        TOPCO.setFormValue('FRM027', 'DeliveryIssueName', getCheckBoxTexts('chkDeliveryIssue', frm027['DeliveryIssueDesc']));
        //取得checkbox 服務不良選項值，以「,」間隔開
        TOPCO.setFormValue('FRM027', 'PoorService', getCheckBoxValues('chkPoorService'));
        TOPCO.setFormValue('FRM027', 'PoorServiceName', getCheckBoxTexts('chkPoorService', frm027['PoorServiceDesc']));

        //取得radioButton 訂單處置
        TOPCO.setFormValue('FRM027', 'IsCar', getCheckBoxValues('rblIsCar'));
        //取得radioButton 訂單處置
        TOPCO.setFormValue('FRM027', 'OrderDisposal', getCheckBoxValues('rblOrderDisposal'));
        //取得radioButton 產品處置
        TOPCO.setFormValue('FRM027', 'ProductDisposal', getCheckBoxValues('rblProductDisposal'));

    }

    if (!validation(data)) return false;


    var resultData = TOPCO.ajax('../../Handlers/eForm027.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM027', key, val);
        }
    }

    return true;
}
////2023.09.01 追加FINISH抄寫功能
function UpdataHandle(d, topcoData) {

    if (Array("CA", "W5").indexOf(topcoData['FormData'].TransType) != -1) {
        var data = TOPCO.ajax('../../Handlers/eForm119.ashx?method=UpdateCAW5', topcoData['FormData']);
    } else if (Array("FA", "FC").indexOf(topcoData['FormData'].TransType) != -1) {
        var data = TOPCO.ajax('../../Handlers/eForm119.ashx?method=UpdateFAFC', topcoData['FormData']);
    }
    return data.checkType;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm027 = data['FormData']['FRM027'];
    $("div[id=lblFlowTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblPreFormTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblComplainDateTitle]").find('span').removeClass('font-red');


    $("div[id=lblProductNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductClassTitle]").find('span').removeClass('font-red');
    $("div[id=lblComplainWayTitle]").find('span').removeClass('font-red');
    $("div[id=lblCustomerTitle]").find('span').removeClass('font-red');
    $("div[id=lblPoNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblInvoiceTitle]").find('span').removeClass('font-red');
    $("div[id=lblSalesTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblTscPoNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblSupplierTitle]").find('span').removeClass('font-red');




    $("div[id=lblProductQualityTitle]").find('span').removeClass('font-red');
    $("div[id=lblWorkQualityTitle]").find('span').removeClass('font-red');
    $("div[id=lblDeliveryIssueTitle]").find('span').removeClass('font-red');
    $("div[id=lblPoorServiceTitle]").find('span').removeClass('font-red');

    $("div[id=lblIsCarTitle]").find('span').removeClass('font-red');

    $("div[id=lblStage1Title]").find('span').removeClass('font-red');
    $("div[id=lblOrderDisposalTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductDisposalTitle]").find('span').removeClass('font-red');


    $("div[id=lblPrecautionTitle]").find('span').removeClass('font-red');
    $("div[id=lblPrecautionSupplierTitle]").find('span').removeClass('font-red');


    $("div[id=lblQtyDescTitle]").find('span').removeClass('font-red');

    $("div[id=lblQtyTitle]").find('span').removeClass('font-red');

    $("div[id=lblStage3Title2]").find('span').removeClass('font-red');





    if ($('#hidBpStation').val() == '' && frm027['FlowType'] == '') {//請選擇客訴狀況分類！
        msg += (validateMsg['rblFlowTypeValue'] + '\n');
        result = false;
        $("div[id=lblFlowTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm027['FlowType'] == '3' && frm027['PreFormInstId'] == '') {//請選擇客訴處理記錄表！
        msg += (validateMsg['ddlPreFormInstIdValue'] + '\n');
        result = false;
        $("div[id=lblPreFormTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //受理區塊
        //受理日期為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['ComplainDate'] == '') {
        msg += (validateMsg['dtpComplainDateValue'] + '\n');
        result = false;
        $("div[id=lblComplainDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //受理方式為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['ComplainWay'] == '') {
        msg += (validateMsg['ddlComplainWayValue'] + '\n');
        result = false;
        $("div[id=lblComplainWayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //客戶名稱為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['CustomerCode'] == '') {
        msg += (validateMsg['atcCustomerTitleValue'] + '\n');
        result = false;
        $("div[id=lblCustomerTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //客戶 PO NO為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['PoNo'] == '') {
        msg += (validateMsg['txtPoNoValue'] + '\n');
        result = false;
        $("div[id=lblPoNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

        //料號為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['ProductNo'] == '') {//請選擇正確料號！ //2024 test 暫時ByPass
        msg += (validateMsg['lblProductClassValue'] + '\n');
        result = false;
        //$("div[id=lblProductClassTitle]").find('span').addClass('font-red');
        $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //料號為必填！
        //} else if ($('#hidBpStation').val() == '' && frm027['ProductClass'] == '') {//請選擇正確料號！ //2024 test 暫時ByPass
        //    msg += (validateMsg['lblProductClassValue'] + '\n');
        //    result = false;
        //    //$("div[id=lblProductClassTitle]").find('span').addClass('font-red');
        //    $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        //    if (msg != '') alert(msg);
        //    return result;
        //發票號碼為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['Invoice'] == '') {
        msg += (validateMsg['txtInvoiceValue'] + '\n');
        result = false;
        $("div[id=lblInvoiceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //銷售方式為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['SalesType'] == '') {
        msg += (validateMsg['ddlSalesTypeValue'] + '\n');
        result = false;
        $("div[id=lblSalesTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //內部PO NO為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['TscPoNo'] == '') {
        msg += (validateMsg['txtTscPoNoValue'] + '\n');
        result = false;
        $("div[id=lblTscPoNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //供應商為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['Supplier'] == '') {
        msg += (validateMsg['atcSupplierValue'] + '\n');
        result = false;
        $("div[id=lblSupplierTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm027['ProductQuality'] == '') { //產品品質//[客訴原因] 請至少點選一個！
        msg += ($('#lblProductQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue1'] + '\n');
        result = false;
        $("div[id=lblProductQualityTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && Array("4").indexOf(frm027['ProductQuality']) != -1 && frm027['ProductQualityDesc'] == '') { //產品品質//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblProductQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("div[id=lblProductQualityTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm027['WorkQuality'] == '') { //作業品質//[客訴原因] 請至少點選一個！
        msg += ($('#lblWorkQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue1'] + '\n');
        result = false;
        $("div[id=lblWorkQualityTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && Array("4").indexOf(frm027['WorkQuality']) != -1 && frm027['WorkQualityDesc'] == '') { //作業品質//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblWorkQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("div[id=lblWorkQualityTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm027['DeliveryIssue'] == '') { //交期問題//[客訴原因] 請至少點選一個！
        msg += ($('#lblDeliveryIssueTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue1'] + '\n');
        result = false;
        $("div[id=lblDeliveryIssueTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && Array("4").indexOf(frm027['DeliveryIssue']) != -1 && frm027['DeliveryIssueDesc'] == '') { //交期問題//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblDeliveryIssueTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("div[id=lblDeliveryIssueTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm027['PoorService'] == '') { //服務不良//[客訴原因] 請至少點選一個！
        msg += ($('#lblPoorServiceTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue1'] + '\n');
        result = false;
        $("div[id=lblPoorServiceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && Array("4").indexOf(frm027['PoorService']) != -1 && frm027['PoorServiceDesc'] == '') { //服務不良//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblPoorServiceTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("div[id=lblPoorServiceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //矯正措施要求單為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['IsCar'] == '') {
        msg += (validateMsg['rblIsCarValue'] + '\n');
        result = false;
        $("div[id=lblIsCarTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //請輸入矯正措施要求單(CAR)單號！
    else if ($('#hidBpStation').val() == '' && frm027['IsCar'] == '1' && frm027['CarNo'] == '') { //請輸入矯正措施要求單(CAR)單號！
        msg += (validateMsg['lblIsCarTitleValue'] + '\n');
        result = false;
        $("div[id=lblIsCarTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //受理區塊End
    //2.4.	第一階段受理情況說明區塊
    //受理情況說明為必填！
    else if ($('#hidBpStation').val() == '' && frm027['Anomaly'] == '') {
        msg += (validateMsg['txtAnomalyValue'] + '\n');
        result = false;
        $("div[id=lblStage1Title]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //訂單處置為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['OrderDisposal'] == '') {
        msg += (validateMsg['rblOrderDisposalValue'] + '\n');
        result = false;
        $("div[id=lblOrderDisposalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //產品處置為必填！
    } else if ($('#hidBpStation').val() == '' && frm027['ProductDisposal'] == '') {
        msg += (validateMsg['rblProductDisposalValue'] + '\n');
        result = false;
        $("div[id=lblProductDisposalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //數量需為整數或小數！
    else if ($('#hidBpStation').val() == '' && frm027['Qty'] > 0 && !checkNumber(frm027['Qty'])) { //數量需為整數或小數！
        msg += (validateMsg['lblQtyTitleValue1'] + '\n');
        result = false;
        $("div[id=lblQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //整數只支援15位數！
    else if ($('#hidBpStation').val() == '' && frm027['Qty'].length > 15) { //整數只支援15位數！
        msg += (validateMsg['lblQtyTitleValue2'] + '\n');
        result = false;
        $("div[id=lblQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //當數量為0時，說明原因必填！
    else if ($('#hidBpStation').val() == '' && frm027['Qty'] == '0' && frm027['QtyDesc'] == '') { //當數量為0時，說明原因必填！
        msg += (validateMsg['lblQtyDescTitleValue'] + '\n');
        result = false;
        $("div[id=lblQtyDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //第一階段受理情況說明區塊End
    //2.5.	第二階段提出矯正與預防措施區塊
    //公司為必填！
    else if ($('#hidBpStation').val() == '' && Array('2', '3').indexOf(frm027['FlowType']) != -1 && frm027['Precaution'] == '') {
        msg += (validateMsg['txtPrecautionValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //供應商為必填！
    else if ($('#hidBpStation').val() == '' && Array('2', '3').indexOf(frm027['FlowType']) != -1 && frm027['PrecautionSupplier'] == '') {
        msg += (validateMsg['txtPrecautionSupplierValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionSupplierTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //2.6.	第三階段結案確認區塊
    //第二階段提出矯正與預防措施區塊End
    //結案確認為必填！
    else if ($('#hidBpStation').val() == '' && Array('3').indexOf(frm027['FlowType']) != -1 && frm027['CloseCase'] == '') {
        msg += (validateMsg['txtCloseCaseValue'] + '\n');
        result = false;
        $("div[id=lblStage3Title2]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//2.1.客訴狀況分類區塊
//function FlowTypeValueChange(val, e, target) {
function FlowTypeValueChange(target) {
    var text = $('input:radio[name^="rblFlowType"]:checked').parent().text().trim();
    var val = $('input:radio[name^="rblFlowType"]:checked').val();
    $('#hidFlowTypeName').find('input').val(text);
    $('#ddlPreFormInstId select').prop('disabled', true);
    if (val == '1') {
        //–	清空“第一階段受理情況說明區塊”、“第二階段提出矯正與預防措施區塊”及“第三階段結案確認區塊”的“輸入框”內容
        //第一階段受理情況說明區塊
        $('#txtAnomaly textarea').val('');
        //第二階段提出矯正與預防措施區塊
        $('#txtPrecaution textarea').val('');
        $('#txtPrecautionSupplier textarea').val('');
        //第三階段結案確認區塊
        $('#txtCloseCase textarea').val('');
    } else if (val == '2') {
        //–	清空“第一階段受理情況說明區塊”、“第二階段提出矯正與預防措施區塊”及“第三階段結案確認區塊”的“輸入框”內容 
        //第一階段受理情況說明區塊
        $('#txtAnomaly textarea').val('');
        //第二階段提出矯正與預防措施區塊
        $('#txtPrecaution textarea').val('');
        $('#txtPrecautionSupplier textarea').val('');
        //第三階段結案確認區塊
        $('#txtCloseCase textarea').val('');
    } else if (val == '3') {
    }
    FlowTypeUI();

}
//FlowTypeUI控制
function FlowTypeUI() {
    $('#divCoSign_ucSelectCoSign2').parent().parent().addClass('d-none');
    var val = $('input:radio[name^="rblFlowType"]:checked').val();
    if (val == '1') {
        $("#ddlPreFormInstId select option[value='']").prop('selected', true);
        $("#ddlPreFormInstId select").prop('disabled', true);//唯讀
        $('#divFlowTypeTitle2').addClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text('第一階段會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text('第二階段會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().removeClass('d-none');

        //-       第一階段受理情況說明區塊
        $('#txtAnomaly textarea').prop('disabled', false);
        //–	“第二階段提出矯正與預防措施區塊”及“第三階段結案確認區塊”設定成唯讀
        $('#txtPrecaution textarea').prop('disabled', true);
        $('#txtPrecautionSupplier textarea').prop('disabled', true);
        $('#txtCloseCase textarea').prop('disabled', true);
        //$('#txtCloseCase textarea').prop('readonly', true);

        //1.1.5.C – 發起人_一般客訴處理“第二階段提出矯正與預防措施區塊”
        if (Array("C").indexOf($('#hidBpStation').val()) != -1) {
            $('#txtPrecaution textarea').prop('disabled', false);
            $('#txtPrecautionSupplier textarea').prop('disabled', false);
        } else if (Array("F").indexOf($('#hidBpStation').val()) != -1) {
            $('#txtCloseCase textarea').prop('disabled', false);
        }

    } else if (val == '2') {
        $("#ddlPreFormInstId select option[value='']").prop('selected', true).addClass('disabled');
        $("#ddlPreFormInstId select").prop('disabled', true);
        $('#divFlowTypeTitle2').addClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text('會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text('第二階段會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().addClass('d-none');


        //-       第一階段受理情況說明區塊
        $('#txtAnomaly textarea').prop('disabled', false);
        //–	“第二階段提出矯正與預防措施區塊”開放填寫
        $('#txtPrecaution textarea').prop('disabled', false);
        $('#txtPrecautionSupplier textarea').prop('disabled', false);
        //第三階段結案確認區塊”設定成唯讀
        $('#txtCloseCase textarea').prop('disabled', true);

        //1.1.7.	F – 發起人_客訴受理時並同取矯正與預防措施之資訊 	填寫“第三階段結案確認區塊”
        if (Array("F").indexOf($('#hidBpStation').val()) != -1) {
            $('#txtCloseCase textarea').prop('disabled', false);
        }
    } else if (val == '3') {
        $("#ddlPreFormInstId select option[value='']").removeClass('disabled');
        $("#ddlPreFormInstId select").prop('disabled', false);
        $('#divFlowTypeTitle2').removeClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text('會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text('第二階段會簽人員');
        $('#divCoSign_ucSelectCoSign2').parent().parent().addClass('d-none');

        //-       第一階段受理情況說明區塊
        $('#txtAnomaly textarea').prop('disabled', false);
        //–	“第二階段提出矯正與預防措施區塊”及“第三階段結案確認區塊”開放填寫
        $('#txtPrecaution textarea').prop('disabled', false);
        $('#txtPrecautionSupplier textarea').prop('disabled', false);

        $('#txtCloseCase textarea').prop('disabled', false);
    }
}

//參考客訴處理紀錄表-下拉選單
function PreFormTypeValueChange(val, e, target) {
    if (val != '') {
        var PreFormType = $(target).parent().find('select option:selected').attr('type');
        $(target).parent().find('#hidPreFormType input').val(PreFormType);
        $(target).find('input').val($(target).parent().find('select option:selected').text());
        var formNo = $("#ddlPreFormInstId select option:selected").val();
        var msg = $('#lblPreFormInstId3Value1 span').text() + '' + formNo + '' + $('#lblPreFormInstId3Value2 span').text();
        $('#txtAnomaly textarea').val(msg);
        $('#txtPrecaution textarea').val(msg);
        $('#txtPrecautionSupplier textarea').val(msg);
        $('#txtCloseCase textarea').val(msg);
    } else {
        $(target).parent().find('#hidPreFormType input').val('');
        $(target).find('input').val('');
        $('#txtAnomaly textarea').val('');
        $('#txtPrecaution textarea').val('');
        $('#txtPrecautionSupplier textarea').val('');
        $('#txtCloseCase textarea').val('');
    }
    return true;
}

//2.3.受理區塊
//受理方式-下拉選單
function ComplainWayValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//銷售方式-下拉選單
function SalesTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//自動完成區塊
function atcCustomerValueChange(e, row, text) {
    var $this = $('#' + e.target.id).closest('#divAtcCustomer');
    if (row != null) {
        //$($this).find('#hidCustomerCode input').val(row.CUNO);//客戶代碼
        //$($this).find('#hidCustomerName input').val(row.ABBV_C);//客戶名稱
        $('#hidCustomerCode input').val(row.CUNO);//客戶代碼
        $('#hidCustomerName input').val(row.ABBV_C);//客戶名稱
    } else {
        $('#hidCustomerCode input').val(row.CUNO);//客戶代碼
        $('#hidCustomerName input').val(row.ABBV_C);//客戶名稱 
    }

}
function atcProductValueChange(e, row, text) {
    var $this = $('#' + e.target.id).closest('#divAtcProduct');
    if (row != null) {
        //$($this).find('#hidProductNo input').val(row.ITEMNO);//料號
        //$($this).find('#lblProductName span').text(row.ITEMDESC1);//品名
        //$($this).parent().parent().parent().find('#txtWhUnit input').val(row.WHUNIT);//單位
        //$($this).parent().parent().parent().find('#lblProductClass span').text(row.PRODUCTCLASS);//品管分類
        //$($this).parent().parent().parent().find('#lblProductClassName span').text(row.PRODUCTCLASSNAME);//品管分類名稱

        $('#hidProductNo input').val(row.ITEMNO);//料號
        $('#lblProductName span').text(row.ITEMDESC1);//品名
        $('#txtWhUnit input').val(row.WHUNIT);//單位
        $('#lblProductClass span').text(row.PRODUCTCLASS);//品管分類
        $('#lblProductClassName span').text(row.PRODUCTCLASSNAME);//品管分類名稱
    } else {
        $('#hidProductNo input').val('');//料號
        $('#lblProductName span').text('');//品名
        $('#txtWhUnit input').val('');//單位
        $('#lblProductClass span').text('');//品管分類
        $('#lblProductClassName span').text('');//品管分類名稱
    }


    //var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    //if (row != null) {
    //    $($this).parent().parent().find('#lblProductName span').text(row.ITEMDESC1);//品名
    //    $('#txtWhUnit input').val(row.WHUNIT);//單位
    //    $('#lblProductClass span').text(row.PRODUCTCLASS);//品管分類
    //    $('#atcB2BName input').val(row.PRODUCTCLASSNAME);//品管分類名稱
    //    //$($this).parent().parent().find('#txtWhUnit input').val(row.WHUNIT);//單位
    //    //$($this).parent().parent().find('#lblProductClass span').text(row.PRODUCTCLASS);//品管分類
    //    //$($this).parent().parent().find('#atcB2BName input').val(row.PRODUCTCLASSNAME);//品管分類名稱
    //} else {
    //    $($this).parent().parent().find('#atcB2BName input').val('');//品名
    //    $($this).parent().parent().find('#atcB2BName input').val('');//單位
    //    $($this).parent().parent().find('#atcB2BName input').val('');//品管分類
    //    $($this).parent().parent().find('#atcB2BName input').val('');//品管分類名稱
    //}
}
function atcSupplierValueChange(e, row, text) {
    var $this = $('#' + e.target.id).closest('#divAtcSupplier');
    if (row != null) {
        //$($this).find('#hidSupplier input').val(row.CUNO);//供應商代碼
        //$($this).find('#hidSupplierName input').val(row.ABBV_C);//供應商名稱
        $('#hidSupplier input').val(row.CUNO);//供應商代碼
        $('#hidSupplierName input').val(row.ABBV_C);//供應商名稱
    } else {
        $('#hidSupplier input').val(row.CUNO);//供應商代碼
        $('#hidSupplierName input').val(row.ABBV_C);//供應商名稱
    }
}


//產品品質-checkBox
function ProductQualityValueChange(val, e, target) {
    var chkText = $('input:checkbox[name^="chkProductQuality"]:checked').map(function () {
        return $(this).siblings().text();
    }).get().toString();
    $(target).find('input').val(chkText);

    if (val.indexOf('4') != -1) {
        var IsChecked = $('input:checkbox[name^="chkProductQuality"][value="4"]').prop('checked');
        if (IsChecked == undefined) IsChecked = false;
        $('#txtProductQualityDesc').prop('disabled', !IsChecked);
    } else {
        $('#txtProductQualityDesc').val('');
        $('#txtProductQualityDesc').prop('disabled', true);
    }
}
//作業品質-checkBox
function WorkQualityValueChange(val, e, target) {
    var chkText = $('input:checkbox[name^="chkWorkQuality"]:checked').map(function () {
        return $(this).siblings().text();
    }).get().toString();
    $(target).find('input').val(chkText);
    if (val.indexOf('4') != -1) {
        var IsChecked = $('input:checkbox[name^="chkWorkQuality"][value="4"]').prop('checked');
        if (IsChecked == undefined) IsChecked = false;
        $('#txtWorkQualityDesc').prop('disabled', !IsChecked);
    } else {
        $('#txtWorkQualityDesc').val('');
        $('#txtWorkQualityDesc').prop('disabled', true);
    }
}
//交期問題-checkBox
function DeliveryIssueValueChange(val, e, target) {

    var chkText = $('input:checkbox[name^="chkDeliveryIssue"]:checked').map(function () {
        return $(this).siblings().text();
    }).get().toString();
    $(target).find('input').val(chkText);
    if (val.indexOf('4') != -1) {
        var IsChecked = $('input:checkbox[name^="chkDeliveryIssue"][value="4"]').prop('checked');
        if (IsChecked == undefined) IsChecked = false;
        $('#txtDeliveryIssueDesc').prop('disabled', !IsChecked);
    } else {
        $('#txtDeliveryIssueDesc').val('');
        $('#txtDeliveryIssueDesc').prop('disabled', true);
    }
}
//服務不良-checkBox
function PoorServiceValueChange(val, e, target) {
    var chkText = $('input:checkbox[name^="chkPoorService"]:checked').map(function () {
        return $(this).siblings().text();
    }).get().toString();
    $(target).find('input').val(chkText);
    if (val.indexOf('4') != -1) {
        var IsChecked = $('input:checkbox[name^="chkPoorService"][value="4"]').prop('checked');
        if (IsChecked == undefined) IsChecked = false;
        $('#txtPoorServiceDesc input').prop('disabled', !IsChecked);
    } else {
        $('#txtPoorServiceDesc').val('');
        $('#txtPoorServiceDesc').prop('disabled', true);
    }
}
//訂單處置-radioButton
//function OrderDisposalValueChange(val, e, target) {
//    var text = $('input:radio[name^="rblOrderDisposal"]:checked').parent().text();
//    $(target).find('input').val(text);
//}

//訂單處置-radioButton_js

function OrderDisposalValueChange(target) {
    var text = $('input:radio[name^="rblOrderDisposal"]:checked').parent().text().trim();
    $('#hidOrderDisposalName').find('input').val(text);
}

////產品處置-radioButton
//function ProductDisposalValueChange(val, e, target) {
//    var text = $('input:radio[name^="rblProductDisposal"]:checked').parent().text();
//    $(target).find('input').val(text);
//}

//產品處置-radioButton_js
function ProductDisposalValueChange(target, setID) {
    var text = $('input:radio[name^="rblProductDisposal"]:checked').parent().text().trim();
    $('#hidProductDisposalName').find('input').val(text);
}


//radioButton
function IsCarValueChange(target) {
    var IsChecked = $("#rblIsCar0").prop('checked');
    $('#txtCarNo input').prop('disabled', IsChecked);
    if (IsChecked) $('#txtCarNo input').val('');
}

//數字與小數點判斷
function checkNumber(val) {
    //var regex = /^\d{1,15}(\.\d{1,2})?$/;// \d{ 1, 15 }: 符合1到15個數字。 (\.\d{1,2})?: 符合一個小數點後接著1到2個數字的可選組合。
    var regex = /^\d+(\.\d+)?$/;//檢查包含整數和小數
    var IsType = false;
    if (regex.test(val)) {
        IsType = true;
    }
    return IsType;
}

//格式化日期字串為yyyy/MM/dd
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
//初始化
function init() {
    var frm027 = agent.FormTablesByName['FRM027'].Rows[0];
    $('#atcCustomer').find('input[id *= _txt_Text]').val(frm027.CustomerName);
    $('#atcProduct').find('input[id *= _txt_Text]').val(frm027.ProductNo);
    $('#atcSupplier').find('input[id *= _txt_Text]').val(frm027.SupplierName);
}


//批次程式
function batchInit() {
    if (agent.FormTablesByName['APP_EFORM_COMMON'].Rows.length > 0) var CoCode = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].Cocode;
    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {

        var TransType = agent.FormTablesByName['FRM027'].Rows[0].TransType;
        var DocType = agent.FormTablesByName['FRM027'].Rows[0].DocType;
        var DocNo = agent.FormTablesByName['FRM027'].Rows[0].DocNo;
        var DocNos = agent.FormTablesByName['FRM027'].Rows[0].DocNos;

        var APIPostData = {
            CoCode: CoCode,
            DocType: DocType,
            TransType: TransType,
            DocNo: DocNo,
            DocNos: DocNos
        };
        var dbData = TOPCO.ajax('../../Handlers/eForm027.ashx?method=GetTransTypeData', APIPostData);
        console.log(dbData);

        if (dbData['BastInfo'].length > 0) {
            var CustomerName = dbData['BastInfo'][0]['CUSTOMERNAME'];
            var ProductNo = dbData['BastInfo'][0]['PRODUCTNO'];
            var PoNo = dbData['BastInfo'][0]['PONO'];
            var Invoice = dbData['BastInfo'][0]['INVOICE'];
            var TscPoNo = dbData['BastInfo'][0]['TSCPONO'];

            $('#hidCustomerName input').val(CustomerName);//客戶名稱
            $('#hidProductNo input').val(ProductNo);//料號
            $('#txtPoNo input').val(PoNo);//客戶PO NO
            $('#txtInvoice input').val(Invoice);//發票號碼
            $('#txtTscPoNo input').val(TscPoNo);//內部PO NO
        }
        if (dbData['MemoData'].length > 0) {
            var msg = '';
            var RtnType = dbData['MemoData'][0]['RTNTYPE'];
            var RtnMemo = dbData['MemoData'][0]['RTNMEMO'];
            if (RtnType == '11') msg = validateMsg['RtnTypeValue1'] + '\n' + RtnMemo;
            if (RtnType == '02') msg = validateMsg['RtnTypeValue2'] + '\n' + RtnMemo;

            $('#lblRtnMemo span').text(msg).addClass('rtnMemo');//原因

        }

    }

}



//初始化CheckBox
function initCheckBox() {
    var disabledType = false;
    //退件鎖定
    if (Array("C", "F").indexOf($('#hidBpStation').val()) != -1) {
        disabledType = false;
    }
    else if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disabledType = true;
    }
    console.log(disabledType)
    //關閉輸入
    $('#txtProductQualityDesc input').prop('disabled', true);
    $('#txtWorkQualityDesc input').prop('disabled', true);
    $('#txtDeliveryIssueDesc input').prop('disabled', true);
    $('#txtPoorServiceDesc input').prop('disabled', true);


    //載入問題分類資料

    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {
        initCheckboxValue(agent.FormTablesByName['FRM027'].Rows[0].ProductQuality, 'chkProductQuality', 'txtProductQualityDesc', disabledType);
        initCheckboxValue(agent.FormTablesByName['FRM027'].Rows[0].WorkQuality, 'chkWorkQuality', 'txtWorkQualityDesc', disabledType);
        initCheckboxValue(agent.FormTablesByName['FRM027'].Rows[0].DeliveryIssue, 'chkDeliveryIssue', 'txtDeliveryIssueDesc', disabledType);
        initCheckboxValue(agent.FormTablesByName['FRM027'].Rows[0].PoorService, 'chkPoorService', 'txtPoorServiceDesc', disabledType);
        //if (agent.FormTablesByName['FRM027'].Rows[0].CaseNo == '' && $('#hidBpStation').val() != 'L') $('#divException').addClass('d-none');
    }

}

//取得同種類的value值
function getCheckBoxValues(name) {
    var checkboxValues = $("input[name=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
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
    if (checkboxTexts.length == 0) checkboxTexts.push('N/A');
    return checkboxTexts.join(',');
}

//問題分類的共用textBox控制
function GetOtherTextBox(targetID, setID) {
    var type = $('#' + targetID).prop('checked');
    $('#' + setID + ' input').prop('disabled', true);
    $('#' + setID + ' input').val('');
    if (type) $('#' + setID + ' input').prop('disabled', false)
}
//問題分類的載入資料並初始化Checkbox、textBox控制
function initCheckboxValue(data, name, txtID, disabledType) {
    if (data != undefined || data == '') {
        if (data.indexOf(',') > 0) data = data.split(',');
        for (var i = 0; i < data.length; i++) {
            $("input:checkbox[name^='" + name + "'][value='" + data[i] + "']").prop('checked', true);//.css('opacity', '1');
            if (data[i] == '4') {//當其他有選取則不鎖定
                $('#' + txtID + ' input').prop('disabled', disabledType);//不鎖定
            }
        }
    }
    $("input:checkbox[name^='" + name + "']").prop('disabled', disabledType);//解決退件時候判斷
}



//initRadioButton
function initRadioButton() {
    var disabledType = false;
    //退件鎖定
    if (Array("C", "F").indexOf($('#hidBpStation').val()) != -1) {
        disabledType = false;
    }
    else if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disabledType = true;
    }
    console.log(disabledType)
    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {
        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].FlowType, 'rblFlowType', disabledType);

        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].IsCar, 'rblIsCar', disabledType);
        //解決暫存載入或C關卡、F關卡
        var IsChecked = $("#rblIsCar0").prop('checked');
        $('#txtCarNo input').prop('disabled', IsChecked);

        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].OrderDisposal, 'rblOrderDisposal', disabledType);
        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].ProductDisposal, 'rblProductDisposal', disabledType);
        //if (agent.FormTablesByName['FRM027'].Rows[0].CaseNo == '' && $('#hidBpStation').val() != 'L') $('#divException').addClass('d-none');

    }
    FlowTypeUI();
}

function initRadioButtonValue(data, name, disabledType) {
    if (data != undefined || data == '') {
        $("input:radio[name^='" + name + "'][value='" + data + "']").prop('checked', true);//.css('opacity', '1');
    }
    $("input:radio[name^='" + name + "']").prop('disabled', disabledType);
}

function GetFormatNumber(val, stre, el) {
    $(el).find('span').append(formatNum(val));
    return false;
}
function formatNum(number) {
    return numeral(number).format('0,0.00');
}



//設定條件控制可退回的指定關卡
//參數:保留的關卡,選取的關卡
function setReturnSteps(allowedValues, selectedValues) {

    //// 動態維護的陣列
    //var allowedValues = ['L', 'C', '开始', 'Start', '退回發起人'];
    //var selectedValues = ['L' ];

    console.log('allowedValues:' + allowedValues);
    console.log('selectedValues:' + selectedValues);
    //方法一
    //$("#divRecedeBack select option").each(function () {
    //    // 獲取選項的文字內容
    //    var optionText = $(this).text();

    //    // 檢查文字內容是否包含在允許的陣列中
    //    if (!allowedValues.some(value => optionText.includes(value))) {
    //        // 如果不在允許的陣列中，則移除該選項
    //        $(this).remove();
    //    }
    //});
    //方法二

    $("#divRecedeBack select option").filter(function () {
        var isAllowed = allowedValues.some(value => $(this).text().includes(value));//移除非必要關卡
        var isSelected = selectedValues.some(value => $(this).text().includes(value));//選取預設選項
        if (!isAllowed) { $(this).remove(); }
        if (isSelected) { $(this).prop('selected', true); }
        return true;
    });

}

//初始化-條件控制可退回的指定關卡
function initReturnSteps() {
    //取得退件人員清單
    var PostData = {
        TaskID: agent.FormTablesByName['FRM027'].Rows[0].TaskID
    }
    var data = TOPCO.ajax('../../Handlers/eForm027.ashx?method=GetTaskData', PostData);
    console.log(data);

    var FlowType = agent.FormTablesByName['FRM027'].Rows[0].FlowType;
    console.log(FlowType);
    //取得多語化 Start的名稱後進行搜尋，
    //var apiUrl = TOPCO.API_URL + '/Lang?ProjName=BPM&PageName=ProcNodeName&Lang=' + YZSoft.LoginUser.Lang + '&OutType=keyByCht';
    //langData = TOPCO.ajax(apiUrl);

    var start = ['退回發起人', '开始', 'Start'];//開始節點

    //H - 品管：
    if (Array("H",).indexOf($('#hidBpStation').val()) != -1) {
        //- C：若“客訴狀況分類”為“一般客訴處理(1)”，設為預設值
        if (FlowType == '1') { setReturnSteps(start.push('C'), ['C']); }
        //-	Start：若“客訴狀況分類”為“客訴受理時並同取具矯正與預防措施之資訊(2)”，設為預設值
        else if (FlowType == '2') { setReturnSteps(start.push('C'), start); }

        //I - 品管階層主管：
    } else if (Array("I",).indexOf($('#hidBpStation').val()) != -1) {
        //  - C：若“客訴狀況分類”為“一般客訴處理(1)”，設為預設值
        if (FlowType == '1') { setReturnSteps(start.push('C'), ['C']); }
        //-	Start：若“客訴狀況分類”為“客訴受理時並同取具矯正與預防措施之資訊(2)”，設為預設值
        else if (FlowType == '2') { setReturnSteps(start.push('C'), start); }

        //J - 品管：
    } else if (Array("J",).indexOf($('#hidBpStation').val()) != -1) {
        // - Start：若“客訴狀況分類”為“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        if (FlowType == '3') { setReturnSteps(start.push('C'), start); }
        // - F：若“客訴狀況分類”非“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        else if (FlowType != '3') { setReturnSteps(start.push('F'), ['F']); }

        //K - 品管階層主管：
    } else if (Array("K",).indexOf($('#hidBpStation').val()) != -1) {
        //-	Start：若“客訴狀況分類”為“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        if (FlowType == '3') { setReturnSteps(start.push('C'), start); }
        // - F：若“客訴狀況分類”非“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        else if (FlowType != '3') { setReturnSteps(start.push('F'), ['F']); }


    }

}



//function initBP() {
//    if ($('#hidBpStation').val() == 'H') {//請選擇客訴狀況分類！
//        var selectTexts = $("#divRecedeBack select option").map(function () {
//            return $(this).text();
//        }).get();
//        var selectValues = $("#divRecedeBack select option").map(function () {
//            return this.value;
//        }).get();
//    }
//}

//function getBP() {
//    var jsonResult = $("#divRecedeBack select option").map(function () {
//        var temp = $(this).text().split('-')[0]
//        temp = temp.split('：')[1];
//        var t = {
//            text: temp,
//            val: this.value,
//            sourceText: $(this).text()
//        }
//        return t;
//    }).get();
//    //取得須刪除的BP
//    var d = ['D', 'C']
//    var removeID = r.filter(function (item) {
//        return d.includes(item.text)
//    })
//    $('#divRecedeBack select option[value="152579"]').remove()

//}

////2024 test ok 但會有切字缺陷
//function getBPNewV1(key) {
//    var d = ['D', 'C'];
//    var option = $("#divRecedeBack select option");
//    var aa = option.filter(function () {
//        var temp = $(this).text().split('-')[0];
//        temp = temp.split('：')[1];
//        console.log('temp:' + temp)
//        console.log('includes:' + d.includes(temp));
//        return d.includes(temp);
//    }).remove();


//}


//function getBPNewV2() {
//    var d = ['D', 'C'];
//    var option = $("#divRecedeBack select option");
//    var aa = option.filter(function () {
//        //return d.includes($(this).text());
//        return $(this).text().includes(d);
//    }).remove();
//}
//function getBPNewV3(aryList, selectedVal) {
//    var d = ['D', 'C'];
//    for (var i = 0; i < key.length; i++) {
//        var option = $("#divRecedeBack select option");

//        var $this = $(option[i]);
//        if ($this.text() == selectedVal) $this.prop('selected', true);


//        var aa = option.filter(function () {
//            var temp = $(this).text().split('-')[0];
//            temp = temp.split('：')[1];
//            console.log('temp:' + temp)
//            console.log('includes:' + d.includes(temp));
//            return d.includes(temp);
//        }).remove();



//        //remove
//        option.filter(function () {
//            if (selectedVal.includes($(this).text())) $(this).prop('selected', true);
//            return key.includes($(this).text());
//            //return $(this).text().includes(H[i]);
//        }).remove();

//    }

//}

//function getBPNewV4(aryKey, selectedVal) {
//    var $select = $("#divRecedeBack select");
//    var $option = $("#divRecedeBack select option");
//    var jsonResult = $option.map(function () {

//        var temp = $(this).text();
//        //處理"開始"
//        temp = temp.split('(')[1];
//        temp = temp.split(')')[0];

//        temp = temp.split('-')[0]
//        temp = temp.split('：')[1];


//        var t = {
//            text: temp,
//            val: this.value,
//            sourceText: $(this).text()
//        }
//        return t;
//    }).get();

//    $($select).empty();
//    for (var i = 0; i < jsonResult.length; i++) {
//        var $opt = $('<option>').text(jsonResult[i].sourceText).val(jsonResult[i].val);
//        if (jsonResult[i].text.includes(selectedVal)) $opt.prop('selected', true);
//        if (aryKey.includes(jsonResult[i].text)) $select.append($opt);
//    }
//}



////退件鎖定
//if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
//    disableType = true;
//}

