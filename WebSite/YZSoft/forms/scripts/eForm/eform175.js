function applyDoTransaction(data) {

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

//退件意見檢核
function RecedValidation(data) {
    debugger;
    var msg = '';
    var bpStation = $("#hidBpStation").val();  
    $("#uceFormComment_divComment div").removeClass('font-red');
    if ($("#uceFormComment_txtComment").val() == "") {
        msg += validateMsg['NoCommentValue'] + '\n';
        $("#uceFormComment_divComment div").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (bpStation == 'I') {//退到H階層主管關卡第一位
        $("#uceFormApply_Custom_RecedeBack_XDropDownList").find('select')[0].selectedIndex = 0;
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
    $("div[id=lblSupplementaryDocTitle]").removeClass('font-red');
    $("label[id=lblEvalResultsTitle]").removeClass('font-red');
    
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
        if (frm175['SupplementaryDoc'] == '' || frm175['SupplementaryDoc'].trim().length == 0) {
            msg += validateMsg['NoSupplementaryDocValue'] + '\n';
            $("label[id=lblSupplementaryDocTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "G") {
        if (frm175['ESGFile'] == '' || frm175['ESGFile'].trim().length == 0) {
            msg += validateMsg['NoFileValue'] + '\n';
            $("label[id=lblEvalResultsTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm175['VerificationFile'] == '' || frm175['VerificationFile'].trim().length == 0) {
            msg += validateMsg['NoFileValue'] + '\n';
            $("label[id=lblEvalResultsTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm175['BusinessType'] == '' || frm175['BusinessType'].trim().length == 0) {
            msg += validateMsg['NoFileValue'] + '\n';
            $("label[id=lblEvalResultsTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }

    return result;
}
function SaveESG(data) {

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

    let ESG_Arr = frm175['ESGIDText'].split(';');
   
    if ((ESG_Arr[0] == '' && ESG_Arr[2] == '' && ESG_Arr[4] == '') || (ESG_Arr[0] != '' && ESG_Arr[1] == '') || (ESG_Arr[2] != '' && ESG_Arr[3] == '')) {
        msg += validateMsg['NoESGValue'] + '\n';
        $("label[id=lblESGTitle1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   
    return result;
}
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
        $("input[name='rdoTradeOnceOptionN']").prop('checked', true);
    }
    else if ($("#hidTradeOnceOption").find('input').val() == "Y") {
        $("input[name='rdoTradeOnceOptionY']").prop('checked', true);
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
    else {
        //預設 階段2唯讀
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
    }
    $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text($('#hidCoSignValue2').val());
    $('#divCoSign_ucSelectCoSign2').find('textarea').attr('disabled', true);

    //補充評估文件 載入勾選
    var DocIDsItem = $("tr[name='DocIDsItem']");
    var DocIDsArray = $("#hidDocIDs").find('input').val().split(';');
    if (DocIDsArray != "") {
        for (var j = 0; j < DocIDsItem.length; j++) {//勾選選取項目
            for (var i = 0; i < DocIDsArray.length; i++) {
                if (DocIDsItem.find('input')[j].value == DocIDsArray[i]) {
                    DocIDsItem.find('input')[j].checked = true;
                    break;
                }
            }
        }
    }
    var EvalOption = $("#hidEvalOption input").val();
    if (EvalOption != "") {
        $("input[name='rdoEvalOption" + EvalOption + "']").prop('checked', true);
    }

    var ESGFile = $("#hidESGFile input").val();
    if (ESGFile != "") {
        $("input[name='rdoESGText" + ESGFile + "']").prop('checked', true);
    }
    var VerificationFile = $("#hidVerificationFile input").val();
    if (VerificationFile != "") {
        $("input[name='rdoVerificationText" + VerificationFile + "']").prop('checked', true);
    }
    var BusinessType = $("#hidBusinessType input").val();
    if (BusinessType != "") {
        $("input[name='rdoBusinessType" + BusinessType + "']").prop('checked', true);
    }
}
function ApproveShowUI() {
    debugger;
    var bpStation = $("#hidBpStation").val();
    if (bpStation == '' || bpStation == 'A' || bpStation == 'C') {
        TOPCO.lockRejectForm();//
    }
    //退回特定關卡,隱藏退件選項
    if (bpStation == 'C' || bpStation == 'D' || bpStation == 'F' || bpStation == 'G' || bpStation == 'I') {
        $("#divRecedeBack").hide();
    }  
   
    //品管中心會簽Title 載入
    $('#divCoSign_ucSelectCoSign2').parent().parent().find('div.Title').text($('#hidCoSignValue2').val());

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
    
}
function ShowStage1(Case) {

    //評鑑類型
    var EvalCate = $("#ddlEvalCate").find('select option:selected').val();
    $("#ddlEvalCate").find('select').attr('disabled', true);
    if (EvalCate == '7') {
        $("#EvalCateFarther").removeClass("d-none");
        $("#EvalCateFarther").find('input').attr('disabled', true);
    }
   
    //產品開放現況
    var ProdDvptStatus = $("#hidProdDvptStatus input").val();
    $("input[name='rdoProdDvptStatus" + ProdDvptStatus +"']").prop('checked', true);
    $("input[name='rdoProdDvptStatus1']").next().removeAttr('for');
    $("input[name='rdoProdDvptStatus1']").next().removeAttr('id');
    $("input[name='rdoProdDvptStatus1']").attr('disabled', true);
    $("input[name='rdoProdDvptStatus2']").next().removeAttr('for');
    $("input[name='rdoProdDvptStatus2']").next().removeAttr('id');
    $("input[name='rdoProdDvptStatus2']").attr('disabled', true);

    //交易模式
    var TradePatternOption = $("#hidTradePatternOption input").val();
    $("input[name='rdoTradePatternOption" + TradePatternOption + "']").prop('checked', true);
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
    if (Case < 'B' && Case!='') {
        $("div[name='Stage2_2']").hide();
    }
    else {//>=B

        if (Case == 'B') {
            $("span[name='Stage2_Star']").each(function () {
                $(this).text($(this).text() + '*');
            });
            $("div[name='Stage2_2']").hide();
            $("div[name='Stage2_1']").find('input').attr('disabled', false);
            $("div[name='Stage2_1']").find('textarea').attr('disabled', false);
        }
        else {// >B
            $("div[name='Stage2_1']").hide();
            $("div[name='Stage2_2']").show();

            $("input[name='chkESGItem']").attr('disabled', true);
            $("label[id='chkESGItem1']").removeAttr('for');
            $("label[id='chkESGItem2']").removeAttr('for');
            $("label[id='chkESGItem3']").removeAttr('for');
            $("#txtESGItem1 input").attr('disabled', true);
            $("#txtESGItem2 input").attr('disabled', true);
        }
        //讀取 ESG永續作業 設定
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
   
}
function ShowStage3(Case) {

    if (Case != 'D') {
        $("#txtEvalMemo").find('textarea').attr('disabled', true);     
        $("input[name='rdoEvalOption0']").next().removeAttr('for');
        $("input[name='rdoEvalOption0']").next().removeAttr('id');
        $("input[name='rdoEvalOption0']").attr('disabled', true);
        $("input[name='rdoEvalOption1']").next().removeAttr('for');
        $("input[name='rdoEvalOption1']").next().removeAttr('id');
        $("input[name='rdoEvalOption1']").attr('disabled', true);
        $('#divCoSign_ucSelectCoSign2').find('textarea').attr('disabled', true);
    }
    //業務單位補充作業 載入勾選
    var EvalOption = $("#hidEvalOption input").val();
    if (EvalOption != "") {
        $("input[name='rdoEvalOption" + EvalOption + "']").prop('checked', true);
    }

    //補充評估文件 載入勾選
    var DocIDsItem = $("tr[name='DocIDsItem']");
    var DocIDsArray = $("#hidDocIDs").find('input').val().split(';');
    if (DocIDsArray != "") {
        for (var j = 0; j < DocIDsItem.length; j++) {//勾選選取項目
            for (var i = 0; i < DocIDsArray.length; i++) {
                if (DocIDsItem.find('input')[j].value == DocIDsArray[i]) {
                    DocIDsItem.find('input')[j].checked = true;
                    break;
                }
            }
        }
    }
    if (Case < 'D' && Case != '') {
        $("div[name='Stage3_2']").hide(); 
    }
    else {// >=D
        if (Case == 'D') {

            $("span[name='Stage3_Star']").each(function () {
                $(this).text($(this).text() + '*');
            });
            $("div[name='Stage3_1']").find('input').attr('disabled', false);
            $("div[name='Stage3_1']").find('textarea').attr('disabled', false);
            $("div[name='Stage3_2']").hide();           
            $("input[name='chkDocIDsItem']").attr('disabled', false);         
        }
        else {//>D
            $("div[name='Stage3_1']").hide();
            $("div[name='Stage3_2']").show();
            
            var DocIDsDelArray = [];
            for (var j = 0; j < DocIDsItem.length; j++) {
                $("div[name='GroupItem']")[j].insertBefore(document.createElement('li'), DocIDsItem.find('label')[j]);//新增小黑點
                if (!DocIDsItem.find('input')[j].checked) {
                    DocIDsDelArray.push(j);//整理非選取項目
                }
            }
            for (var j = 0; j < DocIDsDelArray.length; j++) {//移除非選取項目
                DocIDsItem[DocIDsDelArray[j]].remove();
            }
            $("input[name='chkDocIDsItem']").remove();//移除checkbox

            //無品管會簽,隱藏品管會簽
            if ($("#divCoSign_ucSelectCoSign2")[0].innerText == "") {
                $("#divSelectCoSign").hide();
            }
        }
    }
   
}
function ShowStage4(Case) {
    $("div[name='Stage4_2']").hide();
    $("div[name='Stage4_1']").find('input').attr('disabled', false);
    $("div[name='Stage4_1']").find('textarea').attr('disabled', false);
    if (Case < 'E' && Case != '' && Case != 'FINISH') {
        $("#txtSupplementaryDoc").find('textarea').attr('disabled', true);
    }
    else if (Case == 'E') {
        $("span[name='Stage4_Star']").each(function () {
            $(this).text($(this).text() + '*');
        });
    }
    else {
        $("div[name='Stage4_1']").hide();
        $("div[name='Stage4_2']").show();
    }
}
function ShowStage5(Case) {
    debugger;
    $("#txtVerificationRemark").hide();
    $("#txtBusinessTypeRemark").hide(); 

    $("#txtAdditionalRemark").find('input').attr('disabled', true);

    if ((Case < 'G' || Case == 'K') && Case != '' && Case != 'FINISH') {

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
        if (Case == 'G') {//編輯
            $("span[name='Stage5_Star']").each(function () {
                $(this).text($(this).text() + '*');
            });
            $("#txtAdditionalRemark").find('input').attr('disabled', false);

            var ESGFile = $("#hidESGFile input").val();
            if (ESGFile != "") {
                $("input[name='rdoESGText" + ESGFile + "']").prop('checked', true);
            }
            var VerificationFile = $("#hidVerificationFile input").val();
            if (VerificationFile != "") {
                $("input[name='rdoVerificationText" + VerificationFile + "']").prop('checked', true);
            }
            var BusinessType = $("#hidBusinessType input").val();
            if (BusinessType != "") {
                $("input[name='rdoBusinessType" + BusinessType + "']").prop('checked', true);
            }
        }
        else {
            $("input[name='rdoESGText" + $("#hidESGFile input").val() + "']").prop('checked', true);
            $("input[name='rdoVerificationText" + $("#hidVerificationFile input").val() + "']").prop('checked', true);
            $("input[name='rdoBusinessType" + $("#hidBusinessType input").val() + "']").prop('checked', true);
            for (var i = 1; i <= 5; i++) {
                $("input[name='rdoESGText" + i.toString() + "']").next().removeAttr('for');
                $("input[name='rdoESGText" + i.toString() + "']").next().removeAttr('id');
                $("input[name='rdoESGText" + i.toString() + "']").attr('disabled', true);
            }
            for (var i = 1; i <= 4; i++) {
                $("input[name='rdoVerificationText" + i.toString() + "']").next().removeAttr('for');
                $("input[name='rdoVerificationText" + i.toString() + "']").next().removeAttr('id');
                $("input[name='rdoVerificationText" + i.toString() + "']").attr('disabled', true);
            }
            for (var i = 1; i <= 4; i++) {
                $("input[name='rdoBusinessType" + i.toString() + "']").next().removeAttr('for');
                $("input[name='rdoBusinessType" + i.toString() + "']").next().removeAttr('id');
                $("input[name='rdoBusinessType" + i.toString() + "']").attr('disabled', true);
            }
            if ($("#txtVerificationRemark input").val() != "") {
                $("#txtVerificationRemark").show();

            }
            if ($("#txtBusinessTypeRemark input").val() != "") {
                $("#txtBusinessTypeRemark").show();
            }


            $("#txtVerificationRemark input").attr('disabled', true);
            $("#txtBusinessTypeRemark input").attr('disabled', true);

        }
    }
   
  
}

//區塊1
function EvalCateChange(val, str, el) {
    debugger;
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
    $("#hidTradeOnceOption input").val('');
    $("#TradeOnceText").addClass("d-none");
    $("#TradeOnceFarther").addClass("d-none");
    if (val.indexOf('N') >= 0) {
        $("input[name='rdoTradeOnceOptionY']").prop('checked', false);
        $("#hidTradeOnceOption input").val('N');
        $("#TradeOnceFarther").addClass("d-none");
        $("#txtTradeOnceText input").val('');
    }
    if (val.indexOf('Y') >= 0) {
        $("input[name='rdoTradeOnceOptionN']").prop('checked', false);
        $("#hidTradeOnceOption input").val('Y');
        $("#TradeOnceFarther").removeClass("d-none");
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
//區塊3
function EvalOptionChange(val, str, el) {
    debugger;
    if (val == '') {
        $("#hidEvalOption input").val('');
    }
    for (var i = 0; i < 2; i++) {
        if (val.indexOf(i.toString()) >= 0) { 
            $("input[name='rdoEvalOption" + ((i + 1) % 2).toString() + "']").prop('checked', false);
             $("#hidEvalOption input").val(i.toString());     
        }
    }
}
//區塊5
function ESGTextChange(val, str, el) {
    debugger;
    $("#hidESGFile input").val('');
    
    for (var i = 1; i <= 5; i++) {
        $("input[name='rdoESGText" + i.toString() + "']").prop('checked', false);
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoESGText" + i.toString() + "']").prop('checked', true);
            $("#hidESGFile input").val(i.toString());         
        }
    }
}
function VerificationTextChange(val, str, el) {
    debugger;
    
    if (val == "") {
        $("#txtVerificationRemark").hide();
        $("#hidVerificationFile input").val('');
        return;
    }
    for (var i = 1; i <= 4; i++) {
        $("input[name='rdoVerificationText" + i.toString() + "']").prop('checked', false);
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoVerificationText" + i.toString() + "']").prop('checked', true);
            $("#hidVerificationFile input").val(i.toString());
            if (i != 4) {
                $("#txtVerificationRemark input").val('');
                $("#txtVerificationRemark").hide();
            }
            else {
                $("#txtVerificationRemark").show();
            }
        }
    }
}

function BusinessTypeChange(val, str, el) {
    debugger;
    
    if (val == "") {
        $("#txtBusinessTypeRemark").hide();
       $("#hidBusinessType input").val('');
        return;
    }
    for (var i = 1; i <= 4; i++) {
        $("input[name='rdoBusinessType" + i.toString() + "']").prop('checked', false);
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoBusinessType" + i.toString() + "']").prop('checked', true);
            $("#hidBusinessType input").val(i.toString());
            if (i != 4) {
                $("#txtBusinessTypeRemark input").val('');
                $("#txtBusinessTypeRemark").hide();
            }
            else {
                $("#txtBusinessTypeRemark").show();
            }
        }
    }
}

function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm175.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
   return true;
}


