function applyDoTransaction(data) {
    debugger;
    return false;
    if (!validation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm195.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM195', key, val);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ':' + data.FormData.FRM195.SupplierName + ' ' + data.FormData.FRM195.ProductBrandName);
    return true;
}
function approveDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    if (!validationApprove(data, bpStation)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm195.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM195', key, val);
        }
    }

    return true;
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm195.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
   return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm195 = data['FormData']['FRM195'];
    $("div[id=lblEvalCateTitle]").removeClass('font-red');
    $("div[id=lblSupplierNameTitle]").removeClass('font-red');
    $("div[id=lblProductBrandNameTitle]").removeClass('font-red');
    $("div[id=lblProductAttributeTitle]").removeClass('font-red');

    if (frm195['EvalCate'] == '' || frm195['EvalCate'].trim().length == 0) {
        msg += validateMsg['NoEvalCateValue'] + '\n';
        $("div[id=lblEvalCateTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm195['SupplierName'] == '' || frm195['SupplierName'].trim().length == 0) {
        msg += validateMsg['NoSupplierNameValue'] + '\n';
        $("div[id=lblSupplierNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm195['ProductBrandName'] == '' || frm195['ProductBrandName'].trim().length == 0) {
        msg += validateMsg['NoProductBrandNameValue'] + '\n';
        $("div[id=lblProductBrandNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm195['ProductAttribute'] == '' || frm195['ProductAttribute'].trim().length == 0) {
        msg += validateMsg['NoProductAttributeValue'] + '\n';
        $("div[id=lblProductAttributeTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   
    return result;
}
function validationApprove(data, bpStation) {

    var result = true;
    var msg = '';
    var frm195 = data['FormData']['FRM195'];
    $("div[id=lblAssignEmpNoTitle]").removeClass('font-red');
    $("div[id=lblEvalExpTitle]").removeClass('font-red');
    $("div[id=lblDataSubmitExpTitle]").removeClass('font-red');
    $("div[id=lblEvalResultExpTitle]").removeClass('font-red');

    if (bpStation == "C") {
        if (frm195['AssignEmpNo'] == '' || frm195['AssignEmpNo'].trim().length == 0) {
            msg += validateMsg['NoAssignEmpNoValue'] + '\n';
            $("div[id=lblAssignEmpNoTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "D") {
        if (frm195['EvalExp'] == '' || frm195['EvalExp'].trim().length == 0) {
            msg += validateMsg['NoEvalExpValue'] + '\n';
            $("div[id=lblEvalExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "E") {
        if (frm195['DataSubmitExp'] == '' || frm195['DataSubmitExp'].trim().length == 0) {
            msg += validateMsg['NoDataSubmitExpValue'] + '\n';
            $("div[id=lblDataSubmitExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "G") {
        if (frm195['EvalResultExp'] == '' || frm195['EvalResultExp'].trim().length == 0) {
            msg += validateMsg['NoEvalResultExpValue'] + '\n';
            $("div[id=lblEvalResultExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }

    return result;
}

function ProductAttributeChange(val, str, el) {
    return $("#ddlProductAttribute").find('select option:selected').text();
}
function ApplyShowUI() {
    var Station = ['C', 'D', 'E', 'G'];
    if (!(agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined && TOPCO.RecedeStep != '')) {
        for (var i = 0; i < Station.length; i++) {
            $("div[id=Case" + Station[i] + "]").hide();
        }
    }
}
function ApproveShowUI() {
    debugger;
    Lock175Data();

    //階段1
    var bpStation = $("#hidBpStation").val();
    var EvalCate = $("#ddlEvalCate").find('select option:selected').val();
    if (EvalCate == '7') {
        $("#EvalCateFarther").removeClass("d-none");       
    }
    var ProdDvptStatus = $("#hidProdDvptStatus").val();
    if (ProdDvptStatus == '1') {
        $("input[name='rdoProdDvptStatus1']").prop('checked', true);
    }
    else {
        $("input[name='rdoProdDvptStatus2']").prop('checked', true);
    }

    $("input[name='rdoTradePatternOption'" + $("#hidTradePatternOption").val() + "]").prop('checked', true);
    var TradeOnceOption = $("#hidTradeOnceOption").val();
    $("input[name='rdoTradePatternOption'" + TradeOnceOption + "]").prop('checked', true);
    if (TradeOnceOption == 'Y') {
        $("#TradeOnceFarther").removeClass("d-none");
    }
    //階段2
    $("#txtSupplierName").addClass("d-none");
    $("#atcSupplierCountry").addClass("d-none");
    $("#txtSupplierCapital").addClass("d-none");
    $("#txtSupplierEmployeeNumber").addClass("d-none");
    $("#txtManufacturerName").addClass("d-none");
    $("#txtProductName").addClass("d-none");
    $("#txtProductApplication").addClass("d-none");
    $("#txtProductFeature").addClass("d-none");
    $("#txtTargetCustomers").addClass("d-none");
    $("#txtTradingPattern").addClass("d-none");
    var ContractDemand = $("#hidContractDemand").val();
    $("input[name='rdoContractDemandOption'" + ContractDemand + "]").prop('checked', true);
    if (ContractDemand == '1') {
        $("#DemandFarther1").removeClass("d-none");
        $("#lblContractDemandRemark2").hide();
    }
    else if (ContractDemand == '2') {
        $("#DemandFarther1").removeClass("d-none");
        $("#lblContractDemandRemark2").hide();
    }
    else if (ContractDemand == '3') {
        $("#DemandFarther1").removeClass("d-none");
        $("#lblContractDemandRemark1").hide();
    }
    var SupplierCSR = $("#hidSupplierCSR").val();
    $("input[name='rdoContractDemandOption'" + ContractDemand + "]").prop('checked', true);
    if (SupplierCSR == '1') {
        $("#CSRFarther1").removeClass("d-none");

    }
    else if (SupplierCSR == '2') {
        $("#CSRFarther1").removeClass("d-none");

    }
    if (bpStation == 'B') {
        $("#lblSupplierName").addClass("d-none");
        $("#lblSupplierCountry").addClass("d-none");
        $("#lblSupplierCapital").addClass("d-none");
        $("#lblSupplierEmployeeNumber").addClass("d-none");
        $("#lblManufacturerName").addClass("d-none");
        $("#lblProductName").addClass("d-none");
        $("#lblProductApplication").addClass("d-none");
        $("#lblProductFeature").addClass("d-none");
        $("#lblTargetCustomers").addClass("d-none");
        $("#uctTradingPattern_lblData").addClass("d-none");
    }
    if (bpStation == 'C') {

    }
    if (bpStation == 'D') {
        $("#lblEvalMemoTitle").prev()[0].innerText = '*'
        $("#lblDocIDsTitle").prev()[0].innerText = "*";
        $("#lblEvalOptionTitle").prev()[0].innerText = "*";
        
        
    }
    //var bpStation = $("#hidBpStation").val();
    //var Station = ['C', 'D', 'E', 'G'];
    //var StationC = "C";
    //var StationD = "D";
    //var StationE = "E";
    //var StationG = "G";
    //var ReturnState = "";
    //if (agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined && TOPCO.RecedeStep != '') {
    //    ReturnState = TOPCO.RecedeStep;//退件狀態(RecedeStep呈現關卡名稱)
    //}

    //if (bpStation == "0" || bpStation == "FINISH") {//歸檔//FINISH
    //    bpStation = "Z";
    //}
    
    //if (bpStation != StationC) {        
    //    $("span[id=caseCstar]").hide();
    //    if (ReturnState == '') {
    //        $("#atcAssignEmpNo").hide();
    //        if (bpStation < StationC) {//非退件及小於C關卡不顯示C關卡欄位
    //            $("div[id=CaseC]").hide();
    //        }
    //    }
    //    else {
    //        $("#lblAssignEmpName").hide();//不管退件或非退件~C關卡都是呈現編輯狀態
    //        $('#atcAssignEmpNo input').attr('disabled', true);
    //    }
    //}
    //else {      
    //        $("#lblAssignEmpName").hide();//不管退件或非退件~C關卡都是呈現編輯狀態   
    //}

    //if (bpStation != StationD) {       
    //    $("span[id=caseDstar]").hide();
    //    if (ReturnState == '') {
    //        $("#txtEvalExp").hide();
    //        if (bpStation < StationD) {//非退件及小於D關卡不顯示D關卡欄位
    //            $("div[id=CaseD]").hide();
    //        }
    //    }
    //    else {
    //        $("div[id=uctEvalExp_lblData]").hide();//不管退件或非退件~D關卡都是呈現編輯狀態
    //        $('#txtEvalExp textarea').attr('disabled', true);
    //    }
    //}
    //else {
    //    $("div[id=uctEvalExp_lblData]").hide();//不管退件或非退件~D關卡都是呈現編輯狀態
    //}

    //if (bpStation != StationE) {      
    //    $("span[id=caseEstar]").hide();
    //    if (ReturnState == '') {
    //        $("#txtDataSubmitExp").hide();
    //        if (bpStation < StationE) {//非退件及小於E關卡不顯示E關卡欄位
    //            $("div[id=CaseE]").hide();
    //        }
    //    }
    //    else {
    //        $("div[id=uctDataSubmitExp_lblData]").hide();//不管退件或非退件~E關卡都是呈現編輯狀態
    //        $('#txtDataSubmitExp textarea').attr('disabled', true);
    //    }
    //}
    //else {
    //    $("div[id=uctDataSubmitExp_lblData]").hide();//不管退件或非退件~E關卡都是呈現編輯狀態
    //}

    //if (bpStation != StationG) {       
    //    $("span[id=caseGstar]").hide();
    //    if (ReturnState == '') {
    //        $("#txtEvalResultExp").hide();
    //        if (bpStation < StationG) {//非退件及小於G關卡不顯示G關卡欄位
    //            $("div[id=CaseG]").hide();
    //        }
    //    }
    //    else {
    //        $("div[id=uctEvalResultExp_lblData]").hide();//不管退件或非退件~G關卡都是呈現編輯狀態
    //        $('#txtEvalResultExp textarea').attr('disabled', true);
    //    }
    //}
    //else {
    //    $("div[id=uctEvalResultExp_lblData]").hide();//不管退件或非退件~G關卡都是呈現編輯狀態
    //}
}

function SupplierCSRChange(val, str, el) {
    debugger;
    $("#CSRFarther1").addClass("d-none");
    $("#CSRFarther2").addClass("d-none");
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoSupplierCSR2']").prop('checked', false);
                $("#CSRFarther1").removeClass("d-none");
            }
            if (i == 2) {
                $("input[name='rdoSupplierCSR1']").prop('checked', false);
                $("#CSRFarther2").removeClass("d-none");
            }
            break;
        }
    }      
}







//區塊1
function EvalCateChange(val, str, el) {
    debugger;
    var selectval = $(el).parent().find('select option:selected').val();
    var selecttext = $(el).parent().find('select option:selected').text();

    if (selectval == '7') {
        $("#EvalCateFarther").removeClass("d-none");
    }
    else {
        $("#EvalCateFarther").addClass("d-none");
        $("#txtEvalCateFormId input").val('');
    }
    /*return $("#ddlEvalCate").find('select option:selected').text();*/
    return selecttext;
}
function ProdDvptStatusChange(val, str, el) {
    debugger;
    $("#hidProdDvptStatus input").val('');
    $("#hidProdDvptStatusName input").val('');
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoProdDvptStatus2']").prop('checked', false);
                $("#hidProdDvptStatus input").val('1');
                $("#hidProdDvptStatusName input").val($("input[name='rdoProdDvptStatus1']").next()[0].innerText);
            }
            if (i == 2) {
                $("input[name='rdoProdDvptStatus1']").prop('checked', false);
                $("#hidProdDvptStatus input").val('2');
                $("#hidProdDvptStatusName input").val($("input[name='rdoProdDvptStatus2']").next()[0].innerText);
            }
        }
    }
   
}
function TradePatternOptionChange(val, str, el) {
    debugger;
    $("#hidTradePatternOption input").val('');
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoTradePatternOption2']").prop('checked', false);
                $("#hidTradePatternOption input").val('1');
            }
            if (i == 2) {
                $("input[name='rdoTradePatternOption1']").prop('checked', false);
                $("#hidTradePatternOption input").val('2');

            }
        }
    }

}
function TradeOnceOptionChange(val, str, el) {
    debugger;
    $("#TradeOnceText").addClass("d-none");
    $("#txtTradeOnceText input").val('');
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoTradeOnceOption2']").prop('checked', false);
                $("#hidTradeOnceOption input").val('N');
                $("#TradeOnceFarther").addClass("d-none");          
            }
            if (i == 2) {
                $("input[name='rdoTradeOnceOption1']").prop('checked', false);
                $("#hidTradeOnceOption input").val('Y');
                $("#TradeOnceFarther").removeClass("d-none");
            }
        }
    }
}
function atcSalesValueChange(e, row, text) {
    debugger;
    if (row != null) {
        if (row.EMPNO == $("#uceFormApplyInfoHR_lblApplyEmpNo span").text()) {
            //第二區塊可編輯
            $("label[id=lblSupplierNameTitle]").prev().text('*');
            $("label[id=lblSupplierCountryTitle]").prev().text('*');
            $("label[id=lblSupplierCapitalTitle]").prev().text('*');
            $("label[id=lblSupplierEmployeeNumberTitle]").prev().text('*');
            $("label[id=lblProductNameTitle]").prev().text('*');
            $("label[id=lblProductApplicationTitle]").prev().text('*');
            $("label[id=lblProductFeatureTitle]").prev().text('*');
            $("label[id=lblManufacturerName1Title]").parent().prev().text('*');
            $("label[id=lblTargetCustomersTitle]").prev().text('*');
            $("label[id=lblTradingPatternTitle]").prev().text('*');
            $("label[id=lblContractDemandTitle]").prev().text('*');
            $("label[id=lblSupplierCSRTitle]").prev().text('*');
        }
        else {
            $("label[id=lblSupplierNameTitle]").prev().text('');
            $("label[id=lblSupplierCountryTitle]").prev().text('');
            $("label[id=lblSupplierCapitalTitle]").prev().text('');
            $("label[id=lblSupplierEmployeeNumberTitle]").prev().text('');
            $("label[id=lblProductNameTitle]").prev().text('');
            $("label[id=lblProductApplicationTitle]").prev().text('');
            $("label[id=lblProductFeatureTitle]").prev().text('');
            $("label[id=lblManufacturerName1Title]").parent().prev().text('');
            $("label[id=lblTargetCustomersTitle]").prev().text('');
            $("label[id=lblTradingPatternTitle]").prev().text('');
            $("label[id=lblContractDemandTitle]").prev().text('');
            $("label[id=lblSupplierCSRTitle]").prev().text('');

            //第二區塊唯讀
        }
        $('#hidSalesDeptno input').val(row.DEPTNO);
        $('#hidSalesDeptName input').val(row.DEPTABBV);
    }
}
//區塊2
function ContractDemandChange(val, str, el) {
    debugger;
    $("#DemandFarther1").addClass("d-none");
    $("#DemandFarther2").addClass("d-none");
    $("#txtContractDemandRemark input").val('');
    for (var i = 1; i <= 3; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoContractDemandOption2']").prop('checked', false);
                $("input[name='rdoContractDemandOption3']").prop('checked', false);
                $("#DemandFarther1").removeClass("d-none");
                $("#lblContractDemandRemark1").removeClass("d-none");
                $("#lblContractDemandRemark2").addClass("d-none");
                $("#hidContractDemand input").val('1');
            }
            if (i == 2) {
                $("input[name='rdoContractDemandOption1']").prop('checked', false);
                $("input[name='rdoContractDemandOption3']").prop('checked', false);
                $("#DemandFarther1").removeClass("d-none");
                $("#DemandFarther2").removeClass("d-none");
                $("#lblContractDemandRemark1").removeClass("d-none");
                $("#lblContractDemandRemark2").addClass("d-none");
                $("#hidContractDemand input").val('2');
            }
            if (i == 3) {
                $("input[name='rdoContractDemandOption1']").prop('checked', false);
                $("input[name='rdoContractDemandOption2']").prop('checked', false);
                $("#DemandFarther1").removeClass("d-none");
                $("#lblContractDemandRemark1").addClass("d-none");
                $("#lblContractDemandRemark2").removeClass("d-none");
                $("#hidContractDemand input").val('3');
            }
            break;
        }
    }
} 

function Lock175Data() {
    $('input').attr('disabled', true);
    $('select').attr('disabled', true);
    $('textarea').attr('disabled', true);
    $('button').attr('disabled', true);
    $('div.yz-xform-field-trigger-date').remove();

    //$('label').removeAttr('for');
    //$('label').removeAttr('id');

    var $extraButtons = $('div.Btns');
    $extraButtons.find('input').removeAttr('disabled');
    $extraButtons.find('select').removeAttr('disabled');
    $extraButtons.find('button').removeAttr('disabled');
    var $actionButtons = $('div.action-buttons');
    $actionButtons.find('input').removeAttr('disabled');
    $actionButtons.find('select').removeAttr('disabled');
    $actionButtons.find('button').removeAttr('disabled');
    $('div[id*="_divComment"]').find('textarea').removeAttr('disabled');
    $('div[id*="divRecedeBack"]').find('select').removeAttr('disabled');
    $('div[id*="divRemind"]').find('input').removeAttr('disabled');

    $('div.FBtn button').removeAttr('disabled');
}