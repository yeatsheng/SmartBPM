function applyDoTransaction(data, action) {
    var startTime = performance.now();
    var frm027 = data['FormData']['FRM027'];

    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })


    //將要寫入的資料補充進去
    if (Array("", "C", "F").indexOf($('#hidBpStation').val()) != -1) {
        //TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.APP_EFORM_COMMON.CoAbbv + ' ' + $('#hidFormName').val());

        //取得radioButton 客訴狀況分類(請3擇1)
        TOPCO.setFormValue('FRM027', 'FlowType', getCheckBoxValues('rblFlowType'));

        //解決自動完成在送出後會唯讀的情況
        if (frm027 != null) {
            frm027['ProductName'] = $('#lblProductName span').text();
            frm027['ProductClass'] = $('#lblProductClass span').text();
            frm027['ProductClassName'] = $('#lblProductClassName span').text();

            frm027['RtnMemo'] = $('#lblRtnMemo span').text();
        }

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

        //取得radioButton 客戶是否有開出矯正措施要求單(CAR)
        TOPCO.setFormValue('FRM027', 'IsCar', getCheckBoxValues('rblIsCar'));
        //取得radioButton 訂單處置
        TOPCO.setFormValue('FRM027', 'OrderDisposal', getCheckBoxValues('rblOrderDisposal'));
        //取得radioButton 產品處置
        TOPCO.setFormValue('FRM027', 'ProductDisposal', getCheckBoxValues('rblProductDisposal'));

        //批次來源類別為FC特殊規則，類別為FC但選取FA，紀錄資料庫為FC。
        if (agent.FormTablesByName['FRM027'].Rows.length > 0 && $('#hidIsBatchApply').val() == 'true') {
            if (agent.FormTablesByName['FRM027'].Rows[0].TransType == 'FC') frm027['TransType'] = 'FC';
        }
    }

    if (!validation(data)) return false
    //當料號與來源基本資料查詢相同時('銷貨折讓（單據）無料號')則記錄''
    if (agent.FormTablesByName['FRM027'].Rows.length > 0 && $('#hidIsBatchApply').val() == 'true' && agent.FormTablesByName['FRM027'].Rows[0].TransType == 'FA') {
        var BatchProductNo = $('#hidBatchProductNo').val();
        if (BatchProductNo.trim().length > 0 && BatchProductNo == frm027['ProductNo']) frm027['ProductNo'] = '';
    }
    var loadTime = performance.now() - startTime;
    console.log('網頁載入時間：', loadTime / 1000, '毫秒');

    var startTime1 = performance.now();

    var resultData = TOPCO.ajax('../../Handlers/eForm027.ashx?method=DoTransaction', data['FormData']);
    var loadTime = performance.now() - startTime1;
    console.log('網頁載入時間：', loadTime / 1000, '秒');
    TOPCO.log(TOPCO.LogLevel.Information, 'eForm027_handler載入時間:' + loadTime / 1000 + '秒');

    var startTime2 = performance.now();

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
    var loadTime = performance.now() - startTime2;
    console.log('網頁載入時間：', loadTime / 1000, '毫秒');
    return true;
}
////2023.09.01 追加FINISH抄寫功能
function UpdataHandle(d, topcoData) {
    var data = false;
    if (['CA', 'W5'].some(value => topcoData['FormData'].FRM027.TransType == value)) {
        data = TOPCO.ajax('../../Handlers/eForm027.ashx?method=UpdateCAW5', topcoData['FormData']);
    } else if (['FA', 'FC'].some(value => topcoData['FormData'].FRM027.TransType == value)) {
        data = TOPCO.ajax('../../Handlers/eForm027.ashx?method=UpdateFAFC', topcoData['FormData']);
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

    $("div[id=lblComplaintTitle]").find('span').removeClass('font-red');
    $("#chkProductQualityValue4Title").removeClass('font-red');
    $("#chkWorkQualityValue4Title").removeClass('font-red');
    $("#chkDeliveryIssueValue4Title").removeClass('font-red');
    $("#chkPoorServiceValue4Title").removeClass('font-red');

    $("div[id=lblIsCarTitle]").find('span').removeClass('font-red');
    $("div[id=lblCarNoTitle]").find('span').removeClass('font-red');

    $("div[id=lblStage1Title]").find('span').removeClass('font-red');
    $("div[id=lblOrderDisposalTitle]").find('span').removeClass('font-red');
    $("div[id=lblProductDisposalTitle]").find('span').removeClass('font-red');

    $("div[id=lblPrecautionTitle]").find('span').removeClass('font-red');
    $("div[id=lblPrecautionSupplierTitle]").find('span').removeClass('font-red');

    $("div[id=lblQtyDescTitle]").find('span').removeClass('font-red');
    $("div[id=lblQtyTitle]").find('span').removeClass('font-red');
    $("#lblStage3Title2").removeClass('font-red');


    if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['FlowType'] == '') {//請選擇客訴狀況分類！
        msg += (validateMsg['rblFlowTypeValue'] + '\n');
        result = false;
        $("div[id=lblFlowTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['FlowType'] == '3' && frm027['PreFormInstId'] == '') {//請選擇客訴處理記錄表！
        msg += (validateMsg['ddlPreFormInstIdValue'] + '\n');
        result = false;
        $("div[id=lblPreFormTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //受理區塊
        //受理日期為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['ComplainDate'] == '') {
        msg += (validateMsg['dtpComplainDateValue'] + '\n');
        result = false;
        $("div[id=lblComplainDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //受理方式為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['ComplainWay'] == '') {
        msg += (validateMsg['ddlComplainWayValue'] + '\n');
        result = false;
        $("div[id=lblComplainWayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //客戶名稱為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['CustomerCode'] == '') {
        msg += (validateMsg['atcCustomerTitleValue'] + '\n');
        result = false;
        $("div[id=lblCustomerTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //客戶 PO NO為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['PoNo'] == '') {
        msg += (validateMsg['txtPoNoValue'] + '\n');
        result = false;
        $("div[id=lblPoNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //料號為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && $('#hidIsBatchApply').val() == 'false' && frm027['ProductNo'] == '') {
        msg += (validateMsg['lblProductNoValue'] + '\n');
        result = false;
        $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //料號為必填！(批次)如果料號有變更則使用一般檢查邏輯
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && $('#hidIsBatchApply').val() == 'true' && $('#hidBatchProductNo').val() != frm027['ProductNo'] && frm027['ProductNo'] == '') {
        msg += (validateMsg['lblProductNoValue'] + '\n');
        result = false;
        $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //請選擇正確料號！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['TransType'] != 'FA' && frm027['ProductClass'] == '' && $('#hidProductClassType').val() == 'Show') {//請選擇正確料號！ 
        msg += (validateMsg['lblProductClassValue'] + '\n');
        result = false;
        //$("div[id=lblProductClassTitle]").find('span').addClass('font-red');
        $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //請選擇正確料號！(FA批次如果沒選取則不檢查，如果料號有變更則使用一般檢查邏輯)
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && $('#hidIsBatchApply').val() == 'true' && frm027['TransType'] == 'FA' && $('#hidBatchProductNo').val() != frm027['ProductNo'] && frm027['ProductClass'] == '' && $('#hidProductClassType').val() == 'Show') {//請選擇正確料號！ 
        msg += (validateMsg['lblProductClassValue'] + '\n');
        result = false;
        //$("div[id=lblProductClassTitle]").find('span').addClass('font-red');
        $("div[id=lblProductNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //發票號碼為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Invoice'] == '') {
        msg += (validateMsg['txtInvoiceValue'] + '\n');
        result = false;
        $("div[id=lblInvoiceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //銷售方式為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['SalesType'] == '') {
        msg += (validateMsg['ddlSalesTypeValue'] + '\n');
        result = false;
        $("div[id=lblSalesTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //內部PO NO為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['TscPoNo'] == '') {
        msg += (validateMsg['txtTscPoNoValue'] + '\n');
        result = false;
        $("div[id=lblTscPoNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //供應商為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Supplier'] == '') {
        msg += (validateMsg['atcSupplierValue'] + '\n');
        result = false;
        $("div[id=lblSupplierTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['ProductQuality'] == '' && frm027['WorkQuality'] == '' && frm027['DeliveryIssue'] == '' && frm027['PoorService'] == '') { //[客訴原因] 請至少點選一個！
        msg += (validateMsg['lblComplaintTitleValue1'] + '\n');
        result = false;
        $("div[id=lblComplaintTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && ['4'].some(value => frm027['ProductQuality'].includes(value)) && frm027['ProductQualityDesc'] == '') { //產品品質//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblProductQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("#chkProductQualityValue4Title").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && ['4'].some(value => frm027['WorkQuality'].includes(value)) && frm027['WorkQualityDesc'] == '') { //作業品質//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblWorkQualityTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("#chkWorkQualityValue4Title").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && ['4'].some(value => frm027['DeliveryIssue'].includes(value)) && frm027['DeliveryIssueDesc'] == '') { //交期問題//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblDeliveryIssueTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("#chkDeliveryIssueValue4Title").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && ['4'].some(value => frm027['PoorService'].includes(value)) && frm027['PoorServiceDesc'] == '') { //服務不良//[{欄位名稱}] 請填寫其他原因！
        msg += ($('#lblPoorServiceTitle span').text() + ' ' + validateMsg['lblComplaintTitleValue2'] + '\n');
        result = false;
        $("#chkPoorServiceValue4Title").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //矯正措施要求單為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['IsCar'] == '') {
        msg += (validateMsg['rblIsCarValue'] + '\n');
        result = false;
        $("div[id=lblIsCarTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //請輸入矯正措施要求單(CAR)單號！
    else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['IsCar'] == '1' && frm027['CarNo'] == '') { //請輸入矯正措施要求單(CAR)單號！
        msg += (validateMsg['lblIsCarTitleValue'] + '\n');
        result = false;
        $("div[id=lblCarNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //受理區塊End
    //2.4.	第一階段受理情況說明區塊
    //受理情況說明為必填！
    else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Anomaly'] == '') {
        msg += (validateMsg['txtAnomalyValue'] + '\n');
        result = false;
        $("div[id=lblStage1Title]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //訂單處置為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['OrderDisposal'] == '') {
        msg += (validateMsg['rblOrderDisposalValue'] + '\n');
        result = false;
        $("div[id=lblOrderDisposalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //產品處置為必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['ProductDisposal'] == '') {
        msg += (validateMsg['rblProductDisposalValue'] + '\n');
        result = false;
        $("div[id=lblProductDisposalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //數量需為整數或小數！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Qty'] == '') { //數量需為整數或小數！
        msg += (validateMsg['lblQtyTitleValue1'] + '\n');
        result = false;
        $("div[id=lblQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //數量需為整數或小數！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Qty'] > 0 && !checkNumber(frm027['Qty'])) { //數量需為整數或小數！
        msg += (validateMsg['lblQtyTitleValue1'] + '\n');
        result = false;
        $("div[id=lblQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //整數只支援15位數！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Qty'].length > 15) { //整數只支援15位數！
        msg += (validateMsg['lblQtyTitleValue2'] + '\n');
        result = false;
        $("div[id=lblQtyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //當數量為0時，說明原因必填！
    } else if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value) && frm027['Qty'] == '0' && frm027['QtyDesc'] == '') { //當數量為0時，說明原因必填！
        msg += (validateMsg['lblQtyDescTitleValue'] + '\n');
        result = false;
        $("div[id=lblQtyDescTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //第一階段受理情況說明區塊End
    //2.5.	第二階段提出矯正與預防措施區塊
    //公司為必填！ 一般客訴處理
    else if (['C', 'F'].some(value => $('#hidBpStation').val() == value) && ['1'].some(value => frm027['FlowType'] == value) && frm027['Precaution'] == '') {
        msg += (validateMsg['txtPrecautionValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //公司為必填！ 客訴受理時並同取矯正與預防措施之資訊、本客訴事件已發送
    } else if (['F', ''].some(value => $('#hidBpStation').val() == value) && ['2', '3'].some(value => frm027['FlowType'] == value) && frm027['Precaution'] == '') {
        msg += (validateMsg['txtPrecautionValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //供應商為必填！ 一般客訴處理
    } else if (['C', 'F'].some(value => $('#hidBpStation').val() == value) && ['1'].some(value => frm027['FlowType'] == value) && frm027['PrecautionSupplier'] == '') {
        msg += (validateMsg['txtPrecautionSupplierValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionSupplierTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //供應商為必填！客訴受理時並同取矯正與預防措施之資訊、本客訴事件已發送
    } else if (['F', ''].some(value => $('#hidBpStation').val() == value) && ['2', '3'].some(value => frm027['FlowType'] == value) && frm027['PrecautionSupplier'] == '') {
        msg += (validateMsg['txtPrecautionSupplierValue'] + '\n');
        result = false;
        $("div[id=lblPrecautionSupplierTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //2.6.	第三階段結案確認區塊
        //第二階段提出矯正與預防措施區塊End
        //結案確認為必填！ 一般客訴處理、客訴受理時並同取矯正與預防措施之資訊
    } else if (['F'].some(value => $('#hidBpStation').val() == value) && ['1', '2'].some(value => frm027['FlowType'] == value) && frm027['CloseCase'] == '') {
        msg += (validateMsg['txtCloseCaseValue'] + '\n');
        result = false;
        $("#lblStage3Title2").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //結案確認為必填！ 本客訴事件已發送
    } else if ([''].some(value => $('#hidBpStation').val() == value) && ['3'].some(value => frm027['FlowType'] == value) && frm027['CloseCase'] == '') {
        msg += (validateMsg['txtCloseCaseValue'] + '\n');
        result = false;
        $("#lblStage3Title2").addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//2.1.客訴狀況分類區塊 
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
    var cosign = $('#hidCoSignValue').val();
    var cosign1 = $('#hidCoSignValue1').val();
    var cosign2 = $('#hidCoSignValue2').val();

    if (val == '1') {
        $("#ddlPreFormInstId select option[value='']").prop('selected', true);
        $("#ddlPreFormInstId select").prop('disabled', true);//唯讀
        $('#divFlowTypeTitle2').addClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text(cosign1);
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text(cosign2);
        $('#divCoSign_ucSelectCoSign2').parent().parent().removeClass('d-none');

        //-       第一階段受理情況說明區塊
        $('#txtAnomaly textarea').prop('disabled', false);
        //–	“第二階段提出矯正與預防措施區塊”及“第三階段結案確認區塊”設定成唯讀
        $('#txtPrecaution textarea').prop('disabled', true);
        $('#txtPrecautionSupplier textarea').prop('disabled', true);
        $('#txtCloseCase textarea').prop('disabled', true);

        //1.1.5.C – 發起人_一般客訴處理“第二階段提出矯正與預防措施區塊”
        if ($('#hidBpStation').val() == 'C') {
            $('#txtPrecaution textarea').prop('disabled', false);
            $('#txtPrecautionSupplier textarea').prop('disabled', false);
        } else if ($('#hidBpStation').val() == 'F') {
            if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined && TOPCO.RecedeStep != '') {//退件
                $('#txtPrecaution textarea').prop('disabled', false);
                $('#txtPrecautionSupplier textarea').prop('disabled', false);
            }
            $('#txtCloseCase textarea').prop('disabled', false);
        }

    } else if (val == '2') {
        $("#ddlPreFormInstId select option[value='']").prop('selected', true).addClass('disabled');
        $("#ddlPreFormInstId select").prop('disabled', true);
        $('#divFlowTypeTitle2').addClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text(cosign);
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text(cosign2);
        $('#divCoSign_ucSelectCoSign2').parent().parent().addClass('d-none');


        //-       第一階段受理情況說明區塊
        $('#txtAnomaly textarea').prop('disabled', false);
        //–	“第二階段提出矯正與預防措施區塊”開放填寫
        $('#txtPrecaution textarea').prop('disabled', false);
        $('#txtPrecautionSupplier textarea').prop('disabled', false);
        //第三階段結案確認區塊”設定成唯讀
        $('#txtCloseCase textarea').prop('disabled', true);

        //1.1.7.	F – 發起人_客訴受理時並同取矯正與預防措施之資訊 	填寫“第三階段結案確認區塊”
        if ($('#hidBpStation').val() == 'F') {
            $('#txtCloseCase textarea').prop('disabled', false);
        }
    } else if (val == '3') {
        $("#ddlPreFormInstId select option[value='']").removeClass('disabled');
        $("#ddlPreFormInstId select").prop('disabled', false);
        $('#divFlowTypeTitle2').removeClass('d-none');

        //會簽人員控制
        $('#divCoSign_ucSelectCoSign').parent().parent().find('div.Title').text(cosign);
        $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text(cosign2);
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
        $('#hidCustomerCode input').val(row.CUNO);//客戶代碼
        $('#hidCustomerName input').val(row.ABBV_C);//客戶名稱
    } else {
        $('#hidCustomerCode input').val('');//客戶代碼
        $('#hidCustomerName input').val('');//客戶名稱 
    }

}
function atcProductValueChange(e, row, text) {
    var $this = $('#' + e.target.id).closest('#divAtcProduct');
    if (row != null) {
        $('#hidProductNo input').val(row.ITEMNO);//料號
        $('#txtWhUnit input').val(row.WHUNIT);//單位

        $('#lblProductName span').text(row.ITEMDESC1);//品名
        $('#lblProductClass span').text(row.PRODUCTCLASS);//品管分類
        $('#lblProductClassName span').text(row.PRODUCTCLASSNAME);//品管分類名稱
    } else {
        $('#hidProductNo input').val('');//料號
        $('#lblProductName span').text('');//品名
        $('#txtWhUnit input').val('');//單位
        $('#lblProductClass span').text('');//品管分類
        $('#lblProductClassName span').text('');//品管分類名稱
    }
}
function atcSupplierValueChange(e, row, text) {
    var $this = $('#' + e.target.id).closest('#divAtcSupplier');
    if (row != null) {
        $('#hidSupplier input').val(row.CUNO);//供應商代碼
        $('#hidSupplierName input').val(row.ABBV_C);//供應商名稱
    } else {
        $('#hidSupplier input').val('');//供應商代碼
        $('#hidSupplierName input').val('');//供應商名稱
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
function OrderDisposalValueChange(target) {
    var text = $('input:radio[name^="rblOrderDisposal"]:checked').parent().text().trim();
    $('#hidOrderDisposalName').find('input').val(text);
}



//產品處置-radioButton
function ProductDisposalValueChange(target, setID) {
    var text = $('input:radio[name^="rblProductDisposal"]:checked').parent().text().trim();
    $('#hidProductDisposalName').find('input').val(text);
}


//客戶是否有開出矯正措施要求單(CAR)-radioButton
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

//格式化千分位與小數
function GetFormatNumber(val, stre, el) {
    $(el).find('span').append(formatNum(val));
    return false;
}
function formatNum(number) {
    return numeral(number).format('0,0.00');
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

//檢核Qty欄位資料
function checkQtyData() {
    $('#divQtyDesc').addClass('d-none');
    $('#txtQtyDesc').addClass('d-none');

    var $Qty = $('#txtQty input').val();
    if ($Qty == undefined) return;

    if ($Qty.length > 0 && checkNumber($Qty) == false) {
        alert(validateMsg['lblQtyTitleValue1'] + '\n')
    } else if ($Qty.length > 0 && $Qty == '0') {
        $('#divQtyDesc').removeClass('d-none');
        $('#txtQtyDesc').removeClass('d-none');
    } else if ($Qty.length > 15) {
        alert(validateMsg['lblQtyTitleValue2'] + '\n')
    } else if ($Qty.length > 0 && $Qty != '0') {
        $('#txtQtyDesc input').val('');
    }
}

function init(Type) {
    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {
        if (agent.FormTablesByName['FRM027'].Rows[0].Qty != null && agent.FormTablesByName['FRM027'].Rows[0].Qty == '0') {
            $('#divQtyDesc').removeClass('d-none');
            $('#txtQtyDesc').removeClass('d-none');
        }
        //讀寫控制 
        var rejectType = false;
        if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined && TOPCO.RecedeStep != '') {//退件
            rejectType = true;
        }


        //受理區塊
        var aryLabel = ['lblComplainDate', 'lblComplainWayName', 'lblCustomerName', 'lblPoNo', 'lblProductNo', 'lblInvoice', 'lblSalesTypeName', 'lblTscPoNo', 'lblSupplierName'
            , 'lblCarNo', 'lblQty', 'lblWhUnit', 'lblQtyDesc'];
        var aryTextBox = ['dtpComplainDate', 'ddlComplainWay', 'atcCustomer', 'txtPoNo', 'atcProduct', 'txtInvoice', 'ddlSalesType', 'txtTscPoNo', 'atcSupplier'
            , 'txtCarNo', 'txtQty', 'txtWhUnit', 'txtQtyDesc'];
        //第一階段 
        var aryStage1Lable = ['uctAnomaly'];
        var aryStage1TextBox = ['txtAnomaly'];
        //第二階段
        var aryStage2Lable = ['uctPrecaution', 'uctPrecautionSupplier'];
        var aryStage2TextBox = ['txtPrecaution', 'txtPrecautionSupplier'];
        //第三階段
        var aryStage3Lable = ['uctCloseCase'];
        var aryStage3TextBox = ['txtCloseCase'];
        if (Type == 'apply') {
            if (agent.FormTablesByName['FRM027'].Rows[0].FlowType == '1') {
                objShow(aryStage2Lable);
                objHide(aryStage2TextBox);
                objShow(aryStage3Lable);
                objHide(aryStage3TextBox);
            } else if (agent.FormTablesByName['FRM027'].Rows[0].FlowType == '2') {
                objShow(aryStage2TextBox);
                objHide(aryStage2Lable);
                objShow(aryStage3Lable);
                objHide(aryStage3TextBox);
            } else if (agent.FormTablesByName['FRM027'].Rows[0].FlowType == '3') {
                objShow(aryStage2TextBox);
                objHide(aryStage2Lable);
                objShow(aryStage3TextBox);
                objHide(aryStage3Lable);
            } else {//起單、暫存
                idShow(aryTextBox);
                idHide(aryLabel);
                objShow(aryStage2TextBox);
                objHide(aryStage2Lable);
                objShow(aryStage3TextBox);
                objHide(aryStage3Lable);
            }

        } else if (Type == 'approve') {
            ////預設第二階段都是關閉填寫
            $('div[id^="uctPrecaution"]').removeClass('d-none');
            $('div[id^="uctPrecautionSupplier"]').removeClass('d-none');
            $('div[id^="txtPrecaution"]').addClass('d-none');
            $('div[id^="txtPrecautionSupplier"]').addClass('d-none');
            ////預設第三階段都是關閉填寫
            $('div[id^="uctCloseCase"]').removeClass('d-none');
            $('div[id^="txtCloseCase"]').addClass('d-none');

            //受理區塊-讀
            idShow(aryLabel);
            idHide(aryTextBox);
            ////第一階段-讀
            objShow(aryStage1Lable);
            objHide(aryStage1TextBox);
            if (rejectType && ['C', 'F'].some(value => $('#hidBpStation').val() == value)) {
                //受理區塊-寫
                idShow(aryTextBox);
                idHide(aryLabel);
            }
            if (['C'].some(value => $('#hidBpStation').val() == value) && agent.FormTablesByName['FRM027'].Rows[0].FlowType == '1') {
                //C – 發起人_一般客訴處理
                ////第二階段-寫
                objShow(aryStage2TextBox);
                objHide(aryStage2Lable);
                ////第三階段-讀
                objShow(aryStage3Lable);
                objHide(aryStage3TextBox);
                if (rejectType) {
                    ////第一階段-寫
                    objShow(aryStage1TextBox);
                    objHide(aryStage1Lable);
                    ////第二階段-寫
                    objShow(aryStage2TextBox);
                    objHide(aryStage2Lable);
                    ////第三階段-讀
                    objShow(aryStage3Lable);
                    objHide(aryStage3TextBox);
                }
            }
            else if (['F'].some(value => $('#hidBpStation').val() == value) && agent.FormTablesByName['FRM027'].Rows[0].FlowType == '1') {
                ////第二階段-讀
                objShow(aryStage2Lable);
                objHide(aryStage2TextBox);
                ////第三階段-讀
                objShow(aryStage3TextBox);
                objHide(aryStage3Lable);
                if (rejectType) {
                    ////第一階段-寫
                    objShow(aryStage1TextBox);
                    objHide(aryStage1Lable);
                    ////第二階段-寫
                    objShow(aryStage2TextBox);
                    objHide(aryStage2Lable);
                    ////第三階段-寫
                    objShow(aryStage3TextBox);
                    objHide(aryStage3Lable);
                }
            }
            //1.1.7.	F – 發起人_客訴受理時並同取矯正與預防措施之資訊
            else if (['F'].some(value => $('#hidBpStation').val() == value) && agent.FormTablesByName['FRM027'].Rows[0].FlowType == '2') {
                ////第二階段-讀
                objShow(aryStage2Lable);
                objHide(aryStage2TextBox);
                ////第三階段-寫
                objShow(aryStage3TextBox);
                objHide(aryStage3Lable);
                if (rejectType) {
                    ////第一階段-寫
                    objShow(aryStage1TextBox);
                    objHide(aryStage1Lable);
                    ////第二階段-寫
                    objShow(aryStage2TextBox);
                    objHide(aryStage2Lable);
                    ////第三階段-寫
                    objShow(aryStage3TextBox);
                    objHide(aryStage3Lable);
                }
            }

        }




    }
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
function objHide(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('div[id^="' + ary[i] + '"]').addClass('d-none');
    }
}
function objShow(ary) {
    for (var i = 0; i < ary.length; i++) {
        $('div[id^="' + ary[i] + '"]').removeClass('d-none');
    }
}

//初始化-批次程式
function batchInit(type) {
    if (agent.FormTablesByName['APP_EFORM_COMMON'].Rows.length > 0) {
        var CoCode = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].Cocode;
        var IsBatchApply = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].IsBatchApply
        var IsBatchHandler = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].IsBatchHandler
        if (IsBatchApply == '' || IsBatchApply == null) IsBatchApply = false;
        $('#hidIsBatchApply').val(IsBatchApply);

        if (agent.FormTablesByName['FRM027'].Rows.length > 0 && IsBatchApply) {//判斷是否為批次

            initRadioButtonValue('1', 'rblFlowType', true);
            var text = $('input:radio[name^="rblFlowType"]:checked').parent().text().trim();
            $('#hidFlowTypeName').find('input').val(text);

            var TransType = agent.FormTablesByName['FRM027'].Rows[0].TransType;
            var DocType = agent.FormTablesByName['FRM027'].Rows[0].DocType;
            var DocNo = agent.FormTablesByName['FRM027'].Rows[0].DocNo;
            var DocNos = agent.FormTablesByName['FRM027'].Rows[0].DocNos;
            $('#divDataSource').removeClass('d-none');
            if (TransType == 'FC') $('input:radio[name^="rblTransType"][value="FA"]').prop('checked', true)

            if (type == 'apply' && IsBatchHandler) {//僅批次發單初始頁時，載入預填資料，發起人關卡簽核過後IsBatchHandler會被改成false
                var APIPostData = {
                    CoCode: CoCode,
                    DocType: DocType,
                    TransType: TransType,
                    DocNo: DocNo,
                    DocNos: DocNos
                };
                var dbData = TOPCO.ajax('../../Handlers/eForm027.ashx?method=GetTransTypeData', APIPostData);

                if (dbData['BastInfo'].length > 0) {
                    var CustomerCode = dbData['BastInfo'][0]['CUSTOMERCODE'];
                    var CustomerName = dbData['BastInfo'][0]['CUSTOMERNAME'];
                    var ProductNo = dbData['BastInfo'][0]['PRODUCTNO'];
                    var PoNo = dbData['BastInfo'][0]['PONO'];
                    var Invoice = dbData['BastInfo'][0]['INVOICE'];
                    var TscPoNo = dbData['BastInfo'][0]['TSCPONO'];

                    TOPCO.setAutoComplete('atcCustomer', CustomerName, CustomerCode);
                    TOPCO.setAutoComplete('atcProduct', ProductNo, ProductNo);


                    $('#hidBatchProductNo').val(ProductNo);//料號(檢核使用)
                    $('#txtPoNo input').val(PoNo);//客戶PO NO
                    $('#txtInvoice input').val(Invoice);//發票號碼
                    $('#txtTscPoNo input').val(TscPoNo);//內部PO NO
                }

                if (dbData['ProductInfo'].length > 0) {
                    var WhUnit = dbData['ProductInfo'][0]['WHUNIT'];
                    var ProductName = dbData['ProductInfo'][0]['ITEMDESC1'];
                    var ProductClass = dbData['ProductInfo'][0]['PRODUCTCLASS'];
                    var ProductClassName = dbData['ProductInfo'][0]['PRODUCTCLASSNAME'];
                    $('#txtWhUnit input').val(WhUnit);//單位
                    $('#lblProductName span').text(ProductName);//品名
                    $('#lblProductClass span').text(ProductClass);//品管分類
                    $('#lblProductClassName span').text(ProductClassName);//品管分類名稱
                }

                if (dbData['MemoData'].length > 0) {
                    var msg = '';
                    var RtnType = dbData['MemoData'][0]['RTNTYPE'];
                    var RtnMemo = dbData['MemoData'][0]['RTNMEMO'];
                    $('#hidRtnType input').val(RtnType);
                    if (RtnType == '11') msg = validateMsg['RtnTypeValue1'] + '\n' + RtnMemo;
                    if (RtnType == '02') msg = validateMsg['RtnTypeValue2'] + '\n' + RtnMemo;

                    $('#lblRtnMemo span').text(msg).addClass('rtnMemo');//原因

                }
            }

        }
    }

}


//初始化CheckBox
function initCheckBox() {
    var disabledType = true;//預設全鎖定
    //退件鎖定
    //if (['C', 'F', ''].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖
    //    disabledType = false;
    //} else
    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
    } else if (['C', 'F'].some(value => $('#hidBpStation').val() == value) && TOPCO.RecedeStep != '') {//特殊關卡解鎖
        disabledType = false;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//退回開始關卡
        disabledType = false;
    }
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

//取得CheckBox的共用value值
function getCheckBoxValues(name) {
    var checkboxValues = $("input[name=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
    return checkboxValues.join(',');
}

//取得CheckBox的共用text值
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

//取得CheckBox的共用textBox控制
function GetOtherTextBox(targetID, setID) {
    var type = $('#' + targetID).prop('checked');
    $('#' + setID + ' input').prop('disabled', true);
    $('#' + setID + ' input').val('');
    if (type) $('#' + setID + ' input').prop('disabled', false)
}

//載入資料(暫存、簽核)並初始化Checkbox、textBox控制
function initCheckboxValue(data, name, txtID, disabledType) {
    if (data != undefined || data == '') {
        if (data.indexOf(',') > 0) data = data.split(',');
        for (var i = 0; i < data.length; i++) {
            $("input:checkbox[name^='" + name + "'][value='" + data[i] + "']").prop('checked', true).css('opacity', '1');
            if (data[i] == '4') {//當其他有選取則不鎖定
                $('#' + txtID + ' input').prop('disabled', disabledType);//不鎖定
            }
        }
    }
    $("input:checkbox[name^='" + name + "']").prop('disabled', disabledType);//解決退件時候判斷
}



//初始化RadioButton
function initRadioButton() {
    var disabledType = true;//預設全鎖定
    var flowTypeDisabled = true;
    //退件鎖定
    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
        flowTypeDisabled = false;
    } else if (['C', 'F'].some(value => $('#hidBpStation').val() == value) && TOPCO.RecedeStep != '') {//特殊關卡解鎖
        disabledType = false;
        flowTypeDisabled = true;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//退回開始關卡
        disabledType = false;
        flowTypeDisabled = true;
    }
    $('input:radio[name^="rblTransType"]').prop('disabled', true);
    $('#txtCarNo input').prop('disabled', true);
    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {
        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].FlowType, 'rblFlowType', flowTypeDisabled);

        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].IsCar, 'rblIsCar', disabledType);
        if (agent.FormTablesByName['FRM027'].Rows[0].IsCar != null && agent.FormTablesByName['FRM027'].Rows[0].IsCar != '') {
            //解決暫存載入或C關卡、F關卡
            var IsChecked = $("#rblIsCar0").prop('checked');
            $('#txtCarNo input').prop('disabled', IsChecked);
        }

        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].OrderDisposal, 'rblOrderDisposal', disabledType);
        initRadioButtonValue(agent.FormTablesByName['FRM027'].Rows[0].ProductDisposal, 'rblProductDisposal', disabledType);

    }

    FlowTypeUI();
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
    var FlowType = '';
    if (agent.FormTablesByName['FRM027'].Rows.length > 0) {
        if (agent.FormTablesByName['FRM027'].Rows[0].FlowType != null) FlowType = agent.FormTablesByName['FRM027'].Rows[0].FlowType;
    }

    var start = ['退回發起人', '开始', 'Start'];//開始節點

    //E-會簽人員：設為C、D-階層主管：設為C
    if (['E', 'D'].some(value => $('#hidBpStation').val() == value)) {
        setReturnSteps(['C'], ['C']);

        //H - 品管：
    } else if (['H'].some(value => $('#hidBpStation').val() == value)) {
        //- C：若“客訴狀況分類”為“一般客訴處理(1)”，設為預設值
        if (FlowType == '1') { setReturnSteps(start.concat('C'), ['C']); }
        //-	Start：若“客訴狀況分類”為“客訴受理時並同取具矯正與預防措施之資訊(2)”，設為預設值
        else if (FlowType == '2') { setReturnSteps(start.concat('C'), start); }

        //I - 品管階層主管：
    } else if (['I'].some(value => $('#hidBpStation').val() == value)) {
        //  - C：若“客訴狀況分類”為“一般客訴處理(1)”，設為預設值
        if (FlowType == '1') { setReturnSteps(start.concat('C'), ['C']); }
        //-	Start：若“客訴狀況分類”為“客訴受理時並同取具矯正與預防措施之資訊(2)”，設為預設值
        else if (FlowType == '2') { setReturnSteps(start.concat('C'), start); }

        //G - 階層主管：設為F
    } else if (['G'].some(value => $('#hidBpStation').val() == value)) {
        setReturnSteps(['F'], ['F']);

        //J - 品管：
    } else if (['J'].some(value => $('#hidBpStation').val() == value)) {
        // - Start：若“客訴狀況分類”為“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        if (FlowType == '3') { setReturnSteps(start.concat('C'), start); }
        // - F：若“客訴狀況分類”非“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        else if (FlowType != '3') { setReturnSteps(start.concat('F'), ['F']); }

        //K - 品管階層主管：
    } else if (['K'].some(value => $('#hidBpStation').val() == value)) {
        //-	Start：若“客訴狀況分類”為“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        if (FlowType == '3') { setReturnSteps(start.concat('C'), start); }
        // - F：若“客訴狀況分類”非“本客訴事件已發送【客訴處理記錄表】(3)”，設為預設值
        else if (FlowType != '3') { setReturnSteps(start.concat('F'), ['F']); }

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




//呼叫API取得資料並變更autoComplete資料來源 2024 test 測試區塊
function initAtcAsNoSource() {
    //initAutocomplete();
    try {
        //var checkTTDB = $('#hidTTType').val();
        var Proj_Name = 'FRM027'
        var atcAsNoCacheName = atcProduct_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
        var AtcPostData = {
            CoCode: YZSoft.LoginUser.CoCode,
            cacheName: atcAsNoCacheName,
            CurrentPage: "1",
            PageSize: 15,
            AsNoData: null
        };
        TOPCO.ajax('../../Handlers/eForm027.ashx?method=initAtcProduct', AtcPostData);//更換autoComplete data 
    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcAsNoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

}

//提供給autocompletepage.js共用控件的自動完成分頁版function
//支援表單多組自動完成(分頁版)
function PageDataSource(source) { 
    if (source != null && source.InputID == 'atcProductPage') {//料號AutoComplete
        try {
            var Proj_Name = 'FRM027'
            var atcAsNoCacheName = atcProduct_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,//SQL查詢參數
                //cacheName: atcAsNoCacheName,//Session名稱
                CurrentPage: source.start,//撈取的起始頁
                PageSize: source.limit,//撈取得頁面Size
                q: source.q,//Autocomplete共用控件使用者輸入的值
                searchFields: source.searchFields //模糊搜尋時需搜尋的欄位
            };
            var startTime = performance.now();
            var result = TOPCO.ajax('../../Handlers/eForm027.ashx?method=initAtcProduct0429', AtcPostData);//更換autoComplete data
            var loadTime = performance.now() - startTime;
            console.log('atcProduct(分頁版)呼叫Service載入時間：', loadTime / 1000, '毫秒');
            return result;
        } catch (e) {
            var msg = Proj_Name + ':' + 'initAtcAsNoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
            TOPCO.log(TOPCO.LogLevel.Information, msg);
        }
    } else if (source != null && source.InputID == 'atcCustomer') {//客戶名稱AutoComplete
        try {
            var Proj_Name = 'FRM027'
            var atcAsNoCacheName = atcProduct_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,//SQL查詢參數
                //cacheName: atcAsNoCacheName,//Session名稱
                CurrentPage: source.start,//撈取的起始頁
                PageSize: source.limit,//撈取得頁面Size
                q: source.q,//Autocomplete共用控件使用者輸入的值
                searchFields: source.searchFields //模糊搜尋時需搜尋的欄位
            };
            var startTime = performance.now();
            var result = TOPCO.ajax('../../Handlers/eForm027.ashx?method=initAtcCustomer0429', AtcPostData);//更換autoComplete data 
            var loadTime = performance.now() - startTime;
            console.log('atcCustomer(分頁版)網頁載入時間：', loadTime / 1000, '毫秒');
            return result;
        } catch (e) {
            var msg = Proj_Name + ':' + 'initAtcPostData' + ':' + e.ErrorMessage + '\r\n' + e.stack;
            TOPCO.log(TOPCO.LogLevel.Information, msg);
        }

    } else if (source != null && source.InputID == 'atcSupplier') {//供應商AutoComplete
        try {
            var Proj_Name = 'FRM027'
            var atcAsNoCacheName = atcProduct_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,//SQL查詢參數
                //cacheName: atcAsNoCacheName,//Session名稱
                CurrentPage: source.start,//撈取的起始頁
                PageSize: source.limit,//撈取得頁面Size
                q: source.q,//Autocomplete共用控件使用者輸入的值
                searchFields: source.searchFields //模糊搜尋時需搜尋的欄位
            };
            var startTime = performance.now();
            var result = TOPCO.ajax('../../Handlers/eForm027.ashx?method=initAtcSupplier0429', AtcPostData);//更換autoComplete data 
            var loadTime = performance.now() - startTime;
            console.log('atcSupplier(分頁版)網頁載入時間：', loadTime / 1000, '毫秒');
            return result;
        } catch (e) {
            var msg = Proj_Name + ':' + 'initAtcPostData' + ':' + e.ErrorMessage + '\r\n' + e.stack;
            TOPCO.log(TOPCO.LogLevel.Information, msg);
        }
    }

}