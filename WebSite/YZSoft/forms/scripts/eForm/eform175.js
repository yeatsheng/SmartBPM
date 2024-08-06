function applyDoTransaction(data) {
    debugger;
    SaveESG(data);
    if (!validation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm175.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM175', key, val);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.APP_EFORM_COMMON.CoAbbv + ' '+$('#uceFormHeader_lblFolio')[0].innerHTML);
    return true;
}
function approveDoTransaction(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();
    if (!validationApprove(data, bpStation)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm175.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM175', key, val);
        }
    }

    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm175 = data['FormData']['FRM175'];
    $("label[id=lblEvalCateTitle]").removeClass('font-red');
    $("label[id=lblProdDvptStatusTitle]").removeClass('font-red');
    $("label[id=lblTradePatternOptionTitle]").removeClass('font-red');
    $("label[id=lblTradeOnceOptionTitle]").removeClass('font-red');
    $("label[id=lblSalesTitle]").removeClass('font-red');

    if (frm175['EvalCate'] == '' || frm175['EvalCate'].trim().length == 0 ) {
        msg += validateMsg['NoEvalCateValue'] + '\n';
        $("label[id=lblEvalCateTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm175['ProdDvptStatus'] == '' || frm175['ProdDvptStatus'].trim().length == 0) {
        msg += validateMsg['NoProdDvptStatusValue'] + '\n';
        $("label[id=lblProdDvptStatusTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm175['TradePatternOption'] == '' || frm175['TradePatternOption'].trim().length == 0) {
        msg += validateMsg['NoTradePatternOptionValue'] + '\n';
        $("label[id=lblTradePatternOptionTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm175['TradeOnceOption'] == '' || frm175['TradeOnceOption'].trim().length == 0 || (frm175['TradeOnceOption'] == 'Y' &&(frm175['TradeOnceText'] == '' || frm175['TradeOnceText'].trim().length == 0))) {
        msg += validateMsg['NoTradeOnceOptionValue'] + '\n';
        $("label[id=lblTradeOnceOptionTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['SalesEmpno'] == '' || frm175['SalesEmpno'].trim().length == 0) {
        msg += validateMsg['NoSalesEmpnoValue'] + '\n';
        $("label[id=lblSalesTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    //負責業務同發起人
    if (frm175['SalesEmpno'] == data.FormData.APP_EFORM_COMMON.ApplyEmpNo) {
        if (!validationStage2(data)) {
            return false;
        }

    }
    return result;
}
function validationApprove(data, bpStation) {

    var result = true;
    var msg = '';
    var frm175 = data['FormData']['FRM175'];

    $("label[id=lblEvalMemoTitle]").removeClass('font-red');
    $("label[id=lblDocIDsTitle]").removeClass('font-red');
    $("label[id=lblEvalOptionTitle]").removeClass('font-red');
    if (bpStation == "B") { 
        SaveESG(data);
        if (!validationStage2(data)) {
            return false;
        }    
    }
  
    if (bpStation == "D") {
        SaveDocIDs(data);
        if (frm175['EvalMemo'] == '' || frm175['EvalMemo'].trim().length == 0) {
            msg += validateMsg['NoEvalMemoValue'] + '\n';
            $("label[id=lblEvalMemoTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm175['DocIDs'] == '' || frm175['DocIDs'].trim().length == 0) {
            msg += validateMsg['NoDocIDsValue'] + '\n';
            $("label[id=lblDocIDsTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm175['EvalOption'] == '' || frm175['EvalOption'].trim().length == 0) {
            msg += validateMsg['NoEvalOptionValue'] + '\n';
            $("label[id=lblEvalOptionTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "E") {
        if (frm175['DataSubmitExp'] == '' || frm175['DataSubmitExp'].trim().length == 0) {
            msg += validateMsg['NoDataSubmitExpValue'] + '\n';
            $("div[id=lblDataSubmitExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "G") {
        if (frm175['EvalResultExp'] == '' || frm175['EvalResultExp'].trim().length == 0) {
            msg += validateMsg['NoEvalResultExpValue'] + '\n';
            $("div[id=lblEvalResultExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }

    return result;
}
function SaveESG(data) {
    debugger;
    var frm175 = data['FormData']['FRM175'];
    var arr = ['','','','',''];
    var ESGText = "";
    if ($("#chkESG1")[0].checked) {
        arr[0]= "1";
        arr[1] = $("#txtESGItem1").find('input').val();
    }
    if ($("#chkESG2")[0].checked) {
        arr[2] = "2";
        arr[3] = $("#txtESGItem2").find('input').val();
    }
    if ($("#chkESG3")[0].checked) {
        arr[4] = "3";
    }
    for (var i = 0; i < arr.length; i++) {
        ESGText += arr[i];
        if (i <arr.length-1) {
            ESGText += ";";
        }
       
    }
    frm175['ESGIDText'] = ESGText;
}
function SaveDocIDs(data) {
    debugger;
    var frm175 = data['FormData']['FRM175'];
    var IDSArray = [];
    var chkDocIDsItem = $("input[name='chkDocIDsItem']");
    var DocIDsText = '';
    for (var i = 0; i<chkDocIDsItem.length; i++) {
        if (chkDocIDsItem[i].checked) {
            IDSArray.push(chkDocIDsItem[i].value);
        }
    }
    for (var i = 0; i < IDSArray.length; i++) {
        DocIDsText += IDSArray[i];
        if (i < IDSArray.length - 1) {
            DocIDsText += ";";
        }

    }
    frm175['DocIDs'] = DocIDsText;
}
function validationStage2(data) {
    var result = true;
    var msg = '';
    var frm175 = data['FormData']['FRM175'];
    $("label[id=lblSupplierNameTitle]").removeClass('font-red');
    $("label[id=lblSupplierCountryTitle]").removeClass('font-red');
    $("label[id=lblSupplierCapitalTitle]").removeClass('font-red');
    $("label[id=lblSupplierEmployeeNumberTitle]").removeClass('font-red');
    $("label[id=lblManufacturerName1Title]").removeClass('font-red');

    $("label[id=lblProductNameTitle]").removeClass('font-red');
    $("label[id=lblProductApplicationTitle]").removeClass('font-red');
    $("label[id=lblProductFeatureTitle]").removeClass('font-red');
    $("label[id=lblTargetCustomersTitle]").removeClass('font-red');
    $("label[id=lblTradingPatternTitle]").removeClass('font-red');
    $("label[id=lblESGTitle1]").removeClass('font-red');

    let ESG_Arr = frm175['ESGIDText'].split(';');
    if ((ESG_Arr[0] == '' && ESG_Arr[2] == '' && ESG_Arr[4] == '') || (ESG_Arr[0] != '' && ESG_Arr[1] == '') || (ESG_Arr[2] != '' && ESG_Arr[3] == '')) {
        msg += validateMsg['NoESGValue'] + '\n';
        $("label[id=lblESGTitle1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }

    if (frm175['SupplierName'] == '' || frm175['SupplierName'].trim().length == 0) {
        msg += validateMsg['NoSupplierNameValue'] + '\n';
        $("label[id=lblSupplierNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['SupplierCountry'] == '' || frm175['SupplierCountry'].trim().length == 0) {
        msg += validateMsg['NoSupplierCountryValue'] + '\n';
        $("label[id=lblSupplierCountryTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['SupplierCapital'] == '' || frm175['SupplierCapital'].trim().length == 0) {
        msg += validateMsg['NoSupplierCapitalValue'] + '\n';
        $("label[id=lblSupplierCapitalTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['SupplierEmployeeNumber'] == '' || frm175['SupplierEmployeeNumber'].trim().length == 0) {
        msg += validateMsg['NoSupplierEmployeeNumberValue'] + '\n';
        $("label[id=lblSupplierEmployeeNumberTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['ManufacturerName'] == '' || frm175['ManufacturerName'].trim().length == 0) {
        msg += validateMsg['NoManufacturerNameValue'] + '\n';
        $("label[id=lblManufacturerName1Title]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }

    if (frm175['ProductName'] == '' || frm175['ProductName'].trim().length == 0) {
        msg += validateMsg['NoProductNameValue'] + '\n';
        $("label[id=lblProductNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['ProductApplication'] == '' || frm175['ProductApplication'].trim().length == 0) {
        msg += validateMsg['NoProductApplicationValue'] + '\n';
        $("label[id=lblProductApplicationTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['ProductFeature'] == '' || frm175['ProductFeature'].trim().length == 0) {
        msg += validateMsg['NoProductFeatureValue'] + '\n';
        $("label[id=lblProductFeatureTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['TargetCustomers'] == '' || frm175['TargetCustomers'].trim().length == 0) {
        msg += validateMsg['NoTargetCustomersValue'] + '\n';
        $("label[id=lblTargetCustomersTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm175['TradingPattern'] == '' || frm175['TradingPattern'].trim().length == 0) {
        msg += validateMsg['NoTradingPatternValue'] + '\n';
        $("label[id=lblTradingPatternTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   // let ESG_Arr = frm175['ESGIDText'].split(';');
    if ((ESG_Arr[0] == '' && ESG_Arr[2] == '' && ESG_Arr[4] == '') || (ESG_Arr[0] != '' && ESG_Arr[1] == '') || (ESG_Arr[2] != '' && ESG_Arr[3] == '')) {
        msg += validateMsg['NoESGValue'] + '\n';
        $("label[id=lblESGTitle1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    //if (frm175['ESGIDText'] == '' || frm175['ESGIDText'].trim().length == 0) {
    //    msg += validateMsg['NoESGValue'] + '\n';
    //    $("label[id=lblESGTitle1]").addClass('font-red');
    //    if (msg != '') alert(msg);
    //    return false;
    //}
    return result;
}
function ApproveShowUI() {
    debugger;
    var bpStation = $("#hidBpStation").val();
    if (bpStation == 'A' || bpStation == 'C') {
        TOPCO.lockRejectForm();//全唯讀
    }
    //else {
    //    Lock175UI();//label 不移除for/id
    //}
    //階段1
    ShowStage1(bpStation);
    //階段2
    ShowStage2(bpStation);
    //階段3
    ShowStage3(bpStation);
    //階段4
    ShowStage4(bpStation);
    //階段5
    ShowStage5(bpStation);
    //階段6
    //ShowStage6(bpStation);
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

function ShowStage1(Case) {
    var bpStation = $("#hidBpStation").val();
    //評鑑類型
    var EvalCate = $("#ddlEvalCate").find('select option:selected').val();
    $("#ddlEvalCate").find('select').attr('disabled', true);
    if (EvalCate == '7') {
        $("#EvalCateFarther").removeClass("d-none");
        $("#EvalCateFarther").find('input').attr('disabled', true);
    }
   
    //產品開放現況
    var ProdDvptStatus = $("#hidProdDvptStatus").val();
    if (ProdDvptStatus == '1') {
        $("input[name='rdoProdDvptStatus1']").prop('checked', true);
    }
    else {
        $("input[name='rdoProdDvptStatus2']").prop('checked', true);
    }
    $("input[name='rdoProdDvptStatus1']").next().removeAttr('for');
    $("input[name='rdoProdDvptStatus1']").next().removeAttr('id');
    $("input[name='rdoProdDvptStatus1']").attr('disabled', true);
    $("input[name='rdoProdDvptStatus2']").next().removeAttr('for');
    $("input[name='rdoProdDvptStatus2']").next().removeAttr('id');
    $("input[name='rdoProdDvptStatus2']").attr('disabled', true);

    //交易模式
    $("input[name='rdoTradePatternOption" + $("#hidTradePatternOption input").val() + "']").prop('checked', true);
    $("input[name='rdoTradePatternOption1']").next().removeAttr('for');
    $("input[name='rdoTradePatternOption1']").next().removeAttr('id');
    $("input[name='rdoTradePatternOption1']").attr('disabled', true);
    $("input[name='rdoTradePatternOption2']").next().removeAttr('for');
    $("input[name='rdoTradePatternOption2']").next().removeAttr('id'); 
    $("input[name='rdoTradePatternOption2']").attr('disabled', true);

    //一般性交易
    var TradeOnceOption = $("#hidTradeOnceOption input").val();
    $("input[name='rdoTradeOnceOption" + TradeOnceOption + "']").prop('checked', true);
    $("input[name='rdoTradeOnceOptionN']").next().removeAttr('for');
    $("input[name='rdoTradeOnceOptionN']").next().removeAttr('id');
    $("input[name='rdoTradeOnceOptionN']").attr('disabled', true);
    $("input[name='rdoTradeOnceOptionY']").next().removeAttr('for');
    $("input[name='rdoTradeOnceOptionY']").next().removeAttr('id');
    $("input[name='rdoTradeOnceOptionY']").attr('disabled', true);

    if (TradeOnceOption == 'Y') {
        $("#TradeOnceFarther").removeClass("d-none");
        $("#TradeOnceFarther").find('input').attr('disabled', true);
    }
  
}
function ShowStage2(Case) {
    if (Case < 'B') {
        $("div[name='Stage2_2']").hide();
    }
    if (Case == 'B') {
            $("span[name='Stage2_Star']").each(function () {
                $(this).text($(this).text() + '*');
            });
        $("div[name='Stage2_2']").hide();
        $("div[name='Stage2_1']").find('input').attr('disabled', false);
        $("div[name='Stage2_1']").find('textarea').attr('disabled', false);
        var ESG = $("#hidESGIDText").find('input').val();
        if (ESG != "") {
            var ESGTextArray = ESG.split(';');
            if (ESGTextArray[0] != "") {
                $("#chkESG1")[0].checked = true;
                $("#txtESGItem1").find('input').val(ESGTextArray[1]);
            }
            if (ESGTextArray[2] != "") {
                $("#chkESG2")[0].checked = true;
                $("#txtESGItem2").find('input').val(ESGTextArray[3]);
            }
            if (ESGTextArray[4] != "") {
                $("#chkESG3")[0].checked = true;

            }
        }
    }
    if (Case >= 'C') {
        $("div[name='Stage2_1']").hide();
        $("div[name='Stage2_2']").show();
        var ESG = $("#hidESGIDText").find('input').val();
        if (ESG != "") {
            var ESGTextArray = ESG.split(';');
            if (ESGTextArray[0] != "") {
                $("#chkESG1")[0].checked = true;
                $("#txtESGItem1").find('input').val(ESGTextArray[1]);
            }
            if (ESGTextArray[2] != "") {
                $("#chkESG2")[0].checked = true;
                $("#txtESGItem2").find('input').val(ESGTextArray[3]);
            }
            if (ESGTextArray[4] != "") {
                $("#chkESG3")[0].checked = true;

            }
        }
        if (Case == 'C') {
            $("#divRecedeBack").hide();
        }      
        else {
            $("input[name='chkESGItem']").attr('disabled', true);

            $("label[id='chkESGItem1']").removeAttr('for');
            $("label[id='chkESGItem2']").removeAttr('for');
            $("label[id='chkESGItem3']").removeAttr('for');
            $("#txtESGItem1 input").attr('disabled', true);
            $("#txtESGItem2 input").attr('disabled', true);
        }
       
    }
    ////////////////////if (Case == 'A' || Case == 'B') {
    ////////////////////    if (Case == 'B') {
    ////////////////////        $("span[name='Stage2_Star']").each(function () {
    ////////////////////            $(this).text($(this).text() + '*');
    ////////////////////        });
    ////////////////////    }
    ////////////////////    $("div[name='Stage2_2']").hide();
    ////////////////////    $("div[name='Stage2_1']").find('input').attr('disabled', false);
    ////////////////////    $("div[name='Stage2_1']").find('textarea').attr('disabled', false);




    ////////////////////   // $("#lblSupplierName").addClass("d-none");
    ////////////////////   // $("#lblSupplierCountry").addClass("d-none");
    ////////////////////   // $("#lblSupplierCapital").addClass("d-none");
    ////////////////////    //$("#lblSupplierEmployeeNumber").addClass("d-none");
    ////////////////////    //$("#lblManufacturerName").addClass("d-none");
    ////////////////////    //$("#lblProductName").addClass("d-none");
    ////////////////////    //$("#lblProductApplication").addClass("d-none");
    ////////////////////    //$("#lblProductFeature").addClass("d-none");
    ////////////////////    //$("#lblTargetCustomers").addClass("d-none");
    ////////////////////    //$("#uctTradingPattern_lblData").addClass("d-none");
    ////////////////////    //$("#txtSupplierName input").attr('disabled', false);
    ////////////////////    //$("#txtSupplierCapital input").attr('disabled', false);
    ////////////////////    //$("#txtSupplierEmployeeNumber input").attr('disabled', false);
    ////////////////////    //$("#txtManufacturerName input").attr('disabled', false);
    ////////////////////    //$("#txtProductName input").attr('disabled', false);
    ////////////////////    //$("#txtProductApplication input").attr('disabled', false);
    ////////////////////    //$("#txtProductFeature input").attr('disabled', false);
    ////////////////////    //$("#txtTargetCustomers input").attr('disabled', false);
    ////////////////////    //$("#txtTradingPattern textarea").attr('disabled', false);
    ////////////////////    //$("#txtContractDemandRemark input").attr('disabled', false);
    ////////////////////    //$("#txtSupplierCSRRemark input").attr('disabled', false);
    ////////////////////    $("input[name='rdoContractDemandOption1']").attr('disabled', false);
    ////////////////////    $("input[name='rdoContractDemandOption2']").attr('disabled', false);
    ////////////////////    $("input[name='rdoContractDemandOption3']").attr('disabled', false);
    ////////////////////    $("input[name='rdoSupplierCSR1']").attr('disabled', false);
    ////////////////////    $("input[name='rdoSupplierCSR2']").attr('disabled', false);
    ////////////////////   // $("#atcSupplierCountry").find('input').attr('disabled', false);
    ////////////////////}
    ////////////////////else {
    ////////////////////    $("#txtSupplierName").addClass("d-none");
    ////////////////////    $("#atcSupplierCountry").addClass("d-none");
    ////////////////////    $("#txtSupplierCapital").addClass("d-none");
    ////////////////////    $("#txtSupplierEmployeeNumber").addClass("d-none");
    ////////////////////    $("#txtManufacturerName").addClass("d-none");
    ////////////////////    $("#txtProductName").addClass("d-none");
    ////////////////////    $("#txtProductApplication").addClass("d-none");
    ////////////////////    $("#txtProductFeature").addClass("d-none");
    ////////////////////    $("#txtTargetCustomers").addClass("d-none");
    ////////////////////    $("#txtTradingPattern").addClass("d-none");
    ////////////////////    var ContractDemand = $("#hidContractDemand").val();
    ////////////////////    $("input[name='rdoContractDemandOption'" + ContractDemand + "]").prop('checked', true);
    ////////////////////    if (ContractDemand == '1') {
    ////////////////////        $("#DemandFarther1").removeClass("d-none");
    ////////////////////        $("#lblContractDemandRemark2").hide();
    ////////////////////    }
    ////////////////////    else if (ContractDemand == '2') {
    ////////////////////        $("#DemandFarther1").removeClass("d-none");
    ////////////////////        $("#lblContractDemandRemark2").hide();
    ////////////////////    }
    ////////////////////    else if (ContractDemand == '3') {
    ////////////////////        $("#DemandFarther1").removeClass("d-none");
    ////////////////////        $("#lblContractDemandRemark1").hide();
    ////////////////////    }
    ////////////////////    var SupplierCSR = $("#hidSupplierCSR").val();
    ////////////////////    $("input[name='rdoContractDemandOption'" + ContractDemand + "]").prop('checked', true);
    ////////////////////    if (SupplierCSR == '1') {
    ////////////////////        $("#CSRFarther1").removeClass("d-none");

    ////////////////////    }
    ////////////////////    else if (SupplierCSR == '2') {
    ////////////////////        $("#CSRFarther1").removeClass("d-none");

    ////////////////////    }
    ////////////////////}
}
function ShowStage3(Case) {
    $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text($('#hidCoSignValue2').val());
    $("div[name='Stage3_2']").hide();
    $("div[name='Stage3_1']").find('input').attr('disabled', false);
    $("div[name='Stage3_1']").find('textarea').attr('disabled', false);
    if (Case < 'D') {
        $("#txtEvalMemo").find('textarea').attr('disabled', true);     
        $("input[name='rdoEvalOption1']").next().removeAttr('for');
        $("input[name='rdoEvalOption1']").next().removeAttr('id');
        $("input[name='rdoEvalOption1']").attr('disabled', true);
        $("input[name='rdoEvalOption2']").next().removeAttr('for');
        $("input[name='rdoEvalOption2']").next().removeAttr('id');
        $("input[name='rdoEvalOption2']").attr('disabled', true);
        $('#divCoSign_ucSelectCoSign2').find('textarea').attr('disabled', true);
    }
    else if (Case == 'D') {
        $("span[name='Stage3_Star']").each(function () {
            $(this).text($(this).text() + '*');
        });
        $("input[name='chkDocIDsItem']").attr('disabled', false);
    }
    else {
        $("div[name='Stage3_1']").hide();
        $("div[name='Stage3_2']").show();
        var EvalOption = $("#hidEvalOption input").val();
        $("input[name='rdoEvalOption" + EvalOption + "']").prop('checked', true);
        $("input[name='rdoEvalOption0']").next().removeAttr('for');
        $("input[name='rdoEvalOption0']").next().removeAttr('id');
        $("input[name='rdoEvalOption0']").attr('disabled', true);
        $("input[name='rdoEvalOption1']").next().removeAttr('for');
        $("input[name='rdoEvalOption1']").next().removeAttr('id');
        $("input[name='rdoEvalOption1']").attr('disabled', true);



        var DocIDsArray = $("#hidDocIDs").find('input').val().split(';');//6 8 10
      
        var DocIDsItem = $("tr[name='DocIDsItem']");
        
        ////for (var i = 0; i < DocIDsItem.length;i++) {//6~10
        ////    let state = false;
        ////    for (var j = 0; j < DocIDsArray.length; j++) {
        ////        if (DocIDsItem[i].children[0].children[0].children[0].value == DocIDsArray[j]) {
        ////            state = true;
        ////            break;
        ////        }
        ////    }
        ////    if (!state) {
        ////        DocIDsItem[i].remove();
        ////    }
            
        ////        //if (DocIDsItem[i].find('input') == DocIDsArray[j]) {
        ////        //    DocIDsItem.remove();
        ////        //}
        ////}
        
        //if (DocIDs != "") {
        //    var ESGTextArray = DocIDs.split(';');
        //    if (ESGTextArray[0] != "") {
        //        $("#chkESG1")[0].checked = true;
        //        $("#txtESGItem1").find('input').val(ESGTextArray[1]);
        //    }
        //    if (ESGTextArray[2] != "") {
        //        $("#chkESG2")[0].checked = true;
        //        $("#txtESGItem2").find('input').val(ESGTextArray[3]);
        //    }
        //    if (ESGTextArray[4] != "") {
        //        $("#chkESG3")[0].checked = true;

        //    }
        //}
    }
}
function ShowStage4(Case) {
    $("div[name='Stage4_2']").hide();
    $("div[name='Stage4_1']").find('input').attr('disabled', false);
    $("div[name='Stage4_1']").find('textarea').attr('disabled', false);
    if (Case < 'E') {
        $("#txtSupplementaryDoc").find('textarea').attr('disabled', true);
    }
    else if (Case == 'E') {
        $("span[name='Stage4_Star']").each(function () {
            $(this).text($(this).text() + '*');
        });
    }
    else {

    }
}
function ShowStage5(Case) {
   
    if (Case < 'L') {
        $("input[name='rdoESGText1']").next().removeAttr('for');
        $("input[name='rdoESGText1']").next().removeAttr('id');
        $("input[name='rdoESGText1']").attr('disabled', true);
        $("input[name='rdoESGText2']").next().removeAttr('for');
        $("input[name='rdoESGText2']").next().removeAttr('id');
        $("input[name='rdoESGText2']").attr('disabled', true);
        $("input[name='rdoESGText3']").next().removeAttr('for');
        $("input[name='rdoESGText3']").next().removeAttr('id');
        $("input[name='rdoESGText3']").attr('disabled', true);
        $("input[name='rdoESGText4']").next().removeAttr('for');
        $("input[name='rdoESGText4']").next().removeAttr('id');
        $("input[name='rdoESGText4']").attr('disabled', true);
        $("input[name='rdoESGText5']").next().removeAttr('for');
        $("input[name='rdoESGText5']").next().removeAttr('id');
        $("input[name='rdoESGText5']").attr('disabled', true);

        $("input[name='rdoVerificationText1']").next().removeAttr('for');
        $("input[name='rdoVerificationText1']").next().removeAttr('id');
        $("input[name='rdoVerificationText1']").attr('disabled', true);
        $("input[name='rdoVerificationText2']").next().removeAttr('for');
        $("input[name='rdoVerificationText2']").next().removeAttr('id');
        $("input[name='rdoVerificationText2']").attr('disabled', true);
        $("input[name='rdoVerificationText3']").next().removeAttr('for');
        $("input[name='rdoVerificationText3']").next().removeAttr('id');
        $("input[name='rdoVerificationText3']").attr('disabled', true);
        $("input[name='rdoVerificationText4']").next().removeAttr('for');
        $("input[name='rdoVerificationText4']").next().removeAttr('id');
        $("input[name='rdoVerificationText4']").attr('disabled', true);

        $("input[name='rdoBusinessType1']").next().removeAttr('for');
        $("input[name='rdoBusinessType1']").next().removeAttr('id');
        $("input[name='rdoBusinessType1']").attr('disabled', true);
        $("input[name='rdoBusinessType2']").next().removeAttr('for');
        $("input[name='rdoBusinessType2']").next().removeAttr('id');
        $("input[name='rdoBusinessType2']").attr('disabled', true);
        $("input[name='rdoBusinessType3']").next().removeAttr('for');
        $("input[name='rdoBusinessType3']").next().removeAttr('id');
        $("input[name='rdoBusinessType3']").attr('disabled', true);
        $("input[name='rdoBusinessType4']").next().removeAttr('for');
        $("input[name='rdoBusinessType4']").next().removeAttr('id');
        $("input[name='rdoBusinessType4']").attr('disabled', true);

        $("div[name='Stage5_2']").hide();
        $("div[name='Stage5_1']").find('input').attr('disabled', true);
        $("div[name='Stage5_1']").find('textarea').attr('disabled', true);

        $("div[id='txtVerificationText4Caption']").find('input').attr('disabled', true);
        $("div[id='txtBusinessType4Caption']").find('input').attr('disabled', true);
    }
    else {
        //$("input[name='rdoInfoOption1']").next().removeAttr('for');
        //$("input[name='rdoInfoOption1']").next().removeAttr('id');
        //$("input[name='rdoInfoOption1']").attr('disabled', true);
        //$("input[name='rdoInfoOption2']").next().removeAttr('for');
        //$("input[name='rdoInfoOption2']").next().removeAttr('id');
        //$("input[name='rdoInfoOption2']").attr('disabled', true);
    }
}
function ShowStage6(Case) {
    if (Case == 'L') {

    }
    else {
        $("input[name='rdoAuditNeed1']").next().removeAttr('for');
        $("input[name='rdoAuditNeed1']").next().removeAttr('id');
        $("input[name='rdoAuditNeed2']").next().removeAttr('for');
        $("input[name='rdoAuditNeed2']").next().removeAttr('id');
        $("input[name='rdoAuditMethod1']").next().removeAttr('for');
        $("input[name='rdoAuditMethod1']").next().removeAttr('id');
        $("input[name='rdoAuditMethod2']").next().removeAttr('for');
        $("input[name='rdoAuditMethod2']").next().removeAttr('id');
        $("input[name='rdoAuditInterval1']").next().removeAttr('for');
        $("input[name='rdoAuditInterval1']").next().removeAttr('id');
        $("input[name='rdoAuditInterval2']").next().removeAttr('for');
        $("input[name='rdoAuditInterval2']").next().removeAttr('id');
        $("input[name='rdoAuditInterval3']").next().removeAttr('for');
        $("input[name='rdoAuditInterval3']").next().removeAttr('id');
        $("input[name='rdoAuditInterval4']").next().removeAttr('for');
        $("input[name='rdoAuditInterval4']").next().removeAttr('id');
        }
}
function Lock175UI() {
    $('input').attr('disabled', true);
    $('select').attr('disabled', true);
    $('textarea').attr('disabled', true);
    $('button').attr('disabled', true);
    $('div.yz-xform-field-trigger-date').remove();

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
//區塊1
function EvalCateChange(val, str, el) {
    return $(el).parent().find('select option:selected').text();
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
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoTradeOnceOption2']").prop('checked', false);
                $("#hidTradeOnceOption input").val('N');
                $("#TradeOnceFarther").addClass("d-none");
                $("#txtTradeOnceText input").val('');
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
            $("label[id=lblESGTitle1]").prev().text('*');


            $("#txtSupplierName").find('input').attr('disabled', false);
            $("#txtSupplierCapital").find('input').attr('disabled', false);
            $("#txtSupplierEmployeeNumber").find('input').attr('disabled', false);
            $("#txtManufacturerName").find('input').attr('disabled', false);
            $("#atcSupplierCountry").find('input').attr('disabled', false);
            $("#txtProductName").find('input').attr('disabled', false);
            $("#txtProductApplication").find('input').attr('disabled', false);
            $("#txtProductFeature").find('input').attr('disabled', false);
            $("#txtTargetCustomers").find('input').attr('disabled', false);
            $("#txtTradingPattern").find('textarea').attr('disabled', false);
            $("#chkESG1").attr('disabled', false);
            $("#chkESG2").attr('disabled', false);
            $("#chkESG3").attr('disabled', false);
            $("#txtESGItem1").find('input').attr('disabled', false);
            $("#txtESGItem2").find('input').attr('disabled', false);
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
            $("label[id=lblESGTitle1]").prev().text('');


            //第二區塊唯讀
            $("#txtSupplierName").find('input').attr('disabled', true);
            $("#txtSupplierCapital").find('input').attr('disabled', true);
            $("#txtSupplierEmployeeNumber").find('input').attr('disabled', true);
            $("#txtManufacturerName").find('input').attr('disabled', true);
            $("#atcSupplierCountry").find('input').attr('disabled', true);
            $("#txtProductName").find('input').attr('disabled', true);
            $("#txtProductApplication").find('input').attr('disabled', true);
            $("#txtProductFeature").find('input').attr('disabled', true);
            $("#txtTargetCustomers").find('input').attr('disabled', true);
            $("#txtTradingPattern").find('textarea').attr('disabled', true);
            $("#chkESG1").attr('disabled', true);
            $("#chkESG2").attr('disabled', true);
            $("#chkESG3").attr('disabled', true);
            $("#txtESGItem1").find('input').attr('disabled', true);
            $("#txtESGItem2").find('input').attr('disabled', true);

            $("#txtSupplierName").find('input').val('');
            $("#txtSupplierCapital").find('input').val('');
            $("#txtSupplierEmployeeNumber").find('input').val('');
            $("#txtManufacturerName").find('input').val('');
            $("#atcSupplierCountry").find('input').val('');
            $("#txtProductName").find('input').val('');
            $("#txtProductApplication").find('input').val('');
            $("#txtProductFeature").find('input').val('');
            $("#txtTargetCustomers").find('input').val('');
            $("#txtTradingPattern").find('textarea').val('');
            $("#chkESG1")[0].checked = false;
            $("#chkESG2")[0].checked = false;
            $("#chkESG3")[0].checked = false;
            $("#txtESGItem1").find('input').val('');
            $("#txtESGItem2").find('input').val('');
        }
        $('#hidSalesDeptno input').val(row.DEPTNO);
        $('#hidSalesDeptName input').val(row.DEPTABBV);
    }
}
//區塊2
//function ContractDemandChange(val, str, el) {
//    debugger;
//    $("#DemandFarther1").addClass("d-none");
//    $("#DemandFarther2").addClass("d-none");
//    $("#txtContractDemandRemark input").val('');
//    for (var i = 1; i <= 3; i++) {
//        if (val.indexOf(i.toString()) >= 0) {
//            if (i == 1) {
//                $("input[name='rdoContractDemandOption2']").prop('checked', false);
//                $("input[name='rdoContractDemandOption3']").prop('checked', false);
//                $("#DemandFarther1").removeClass("d-none");
//                $("#lblContractDemandRemark1").removeClass("d-none");
//                $("#lblContractDemandRemark2").addClass("d-none");
//                $("#hidContractDemand input").val('1');
//            }
//            if (i == 2) {
//                $("input[name='rdoContractDemandOption1']").prop('checked', false);
//                $("input[name='rdoContractDemandOption3']").prop('checked', false);
//                $("#DemandFarther1").removeClass("d-none");
//                $("#DemandFarther2").removeClass("d-none");
//                $("#lblContractDemandRemark1").removeClass("d-none");
//                $("#lblContractDemandRemark2").addClass("d-none");
//                $("#hidContractDemand input").val('2');
//            }
//            if (i == 3) {
//                $("input[name='rdoContractDemandOption1']").prop('checked', false);
//                $("input[name='rdoContractDemandOption2']").prop('checked', false);
//                $("#DemandFarther1").removeClass("d-none");
//                $("#lblContractDemandRemark1").addClass("d-none");
//                $("#lblContractDemandRemark2").removeClass("d-none");
//                $("#hidContractDemand input").val('3');
//            }
//            break;
//        }
//    }
//}
//function SupplierCSRChange(val, str, el) {
//    debugger;
//    $("#CSRFarther1").addClass("d-none");
//    $("#CSRFarther2").addClass("d-none");
//    for (var i = 1; i <= 2; i++) {
//        if (val.indexOf(i.toString()) >= 0) {
//            if (i == 1) {
//                $("input[name='rdoSupplierCSR2']").prop('checked', false);
//                $("#CSRFarther1").removeClass("d-none");
//                $("#hidSupplierCSR input").val('1');               
//            }
//            if (i == 2) {
//                $("input[name='rdoSupplierCSR1']").prop('checked', false);
//                $("#CSRFarther2").removeClass("d-none");
//                $("#hidSupplierCSR input").val('2');
//            }
//            break;
//        }
//    }
//}
function ApplyShowUI() {
    debugger;
    if ($("#hidProdDvptStatus").find('input').val() == "1") {
        $("input[name='rdoProdDvptStatus1']").prop('checked', true);
    }
    else if ($("#hidProdDvptStatus").find('input').val() == "2") {
        $("input[name='rdoProdDvptStatus2']").prop('checked', true);
    }
    if ($("#hidTradePatternOption").find('input').val() == "1") {
        $("input[name='rdoTradePatternOption1']").prop('checked', true);
    }
    else if ($("#hidTradePatternOption").find('input').val() == "2") {
        $("input[name='rdoTradePatternOption2']").prop('checked', true);
    }
    if ($("#hidTradeOnceOption").find('input').val() == "N") {
        $("input[name='rdoTradeOnceOption1']").prop('checked', true);
    }
    else if ($("#hidTradeOnceOption").find('input').val() == "Y") {
        $("input[name='rdoTradeOnceOption2']").prop('checked', true);
            $("#TradeOnceFarther").removeClass("d-none");
    }
    var ESG = $("#hidESGIDText").find('input').val();
    if (ESG != "") {
        var ESGTextArray = ESG.split(';');
        if (ESGTextArray[0] != "") {
            $("#chkESG1")[0].checked = true;
            $("#txtESGItem1").find('input').val(ESGTextArray[1]);
        }
        if (ESGTextArray[2] != "") {
            $("#chkESG2")[0].checked = true;
            $("#txtESGItem2").find('input').val(ESGTextArray[3]);
        }
        if (ESGTextArray[4] != "") {
            $("#chkESG3")[0].checked = true;

        }
    }
    if ($("#uceFormApplyInfoHR_lblApplyEmpName span")[0].innerText == $("#hidSalesEmpName input").val()) {        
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
        $("label[id=lblESGTitle1]").prev().text('*');
    }
}

function EvalOptionChange(val, str, el) {
    debugger;
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoEvalOption2']").prop('checked', false);
                $("#hidEvalOption input").val('0');      
            }
            if (i == 2) {
                $("input[name='rdoEvalOption1']").prop('checked', false);
                $("#hidEvalOption input").val('1');
            }
        }
    }
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm195.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
   return true;
}


