$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data) {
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
    debugger;
    var bpStation = $("#hidBpStation").val();
  
    if (bpStation == "D" && data['FormData']['FRM195'].EvalExp == '') {
        data['FormData']['FRM195'].EvalExp = $("#txtEvalExp textarea").val();
    }
    if (bpStation == "E" && data['FormData']['FRM195'].DataSubmitExp=='') {
        data['FormData']['FRM195'].DataSubmitExp=$("#txtDataSubmitExp textarea").val();
    }
    if (bpStation == "G" && data['FormData']['FRM195'].EvalResultExp == '') {
        data['FormData']['FRM195'].EvalResultExp = $("#txtEvalResultExp textarea").val();
    }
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
    debugger;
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

function EvalCateChange(val, str, el) {
    debugger;
    return $("#ddlEvalCate").find('select option:selected').text();
}
function ProductAttributeChange(val, str, el) {
    debugger;
    return $("#ddlProductAttribute").find('select option:selected').text();
}

function ApproveShowUI() {
    debugger;
    var bpStation = $("#hidBpStation").val();


    var StationC = "C";
    var StationD = "D";
    var StationE = "E";
    var StationG = "G";
    if (bpStation == "0") {//歸檔
        bpStation = "Z";
    }
    if (bpStation >= StationC) {
        if (bpStation == StationC) {
            $("#lblAssignEmpName").hide();
        }
        else {
            $("#atcAssignEmpNo").hide();
            $("span[id=caseCstar]").hide();
        }       
    } else {
        $("div[id=CaseC]").hide();
    }
   
    if (bpStation >= StationD) {
        if (bpStation == StationD) {
            $("div[id=uctEvalExp_lblData]").hide();
        }
        else {
            $("#txtEvalExp").hide();
            $("span[id=caseDstar]").hide();
        }
    }
    else {
        $("div[id=CaseD]").hide();
    }

    if (bpStation >= StationE) {
        if (bpStation == StationE) {
            $("div[id=uctDataSubmitExp_lblData]").hide();
        }
        else {
            $("#txtDataSubmitExp").hide();
            $("span[id=caseEstar]").hide();
        }
    }
    else {
        $("div[id=CaseE]").hide();
    }

    if (bpStation >= StationG) {
        if (bpStation == StationG) {
            $("div[id=uctEvalResultExp_lblData]").hide();
        }
        else {
            $("#txtEvalResultExp").hide();
            $("span[id=caseGstar]").hide();
        }
    }
    else {
        $("div[id=CaseG]").hide();
    }
    //let ReplyNO = $("label[name=lblPT_ReplyNOTitle]");
    //let Replytotalcost = $("label[name=lblPT_ReplytotalcostTitle]");
    //let ReplyofficialfeeValue = $("label[name=lblPT_ReplyofficialfeeTitle]");
    //let ReplyagentfeeValue = $("label[name=lblPT_ReplyagentfeeTitle]");
    //let ReplyofficefeeValue = $("label[name=lblPT_ReplyofficefeeTitle]");
    //let ReplyotherfeeValue = $("label[name=lblPT_ReplyotherfeeTitle]");
    //let ReplyotherValue = $("label[name=lblPT_ReplyotherTitle]");
    //let about = $("label[name=about]");
    //let dollar = $("label[name=dollar]");
    //var PT_ReplyOption = agent.FormTablesByName.FRM195.Rows[0].PT_ReplyOption;

    //ReplyNO[0].innerText = validateMsg['ReplyNO1Value'];
    //ReplyNO[1].innerText = validateMsg['ReplyNO2Value'];


    //for (var i = 0; i < Replytotalcost.length; i++) {
    //    Replytotalcost[i].innerText = validateMsg['ReplytotalcostValue'];
    //    ReplyofficialfeeValue[i].innerText = validateMsg['ReplyofficialfeeValue'];
    //    ReplyagentfeeValue[i].innerText = validateMsg['ReplyagentfeeValue'];
    //    ReplyofficefeeValue[i].innerText = validateMsg['ReplyofficefeeValue'];
    //    ReplyotherfeeValue[i].innerText = validateMsg['ReplyotherfeeValue'];
    //    ReplyotherValue[i].innerText = validateMsg['ReplyotherValue'];
    //}

    //for (var i = 0; i < about.length; i++) {
    //    about[i].innerText = validateMsg['AboutValue'];
    //    dollar[i].innerText = validateMsg['DollarValue'];
    //}
    //for (var i = 1; i <= 2; i++) {
    //    if (PT_ReplyOption == i.toString()) {
    //        $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
    //    }
    //}
    //var PT_Replyofficialfee = $("div[name=PT_Replyofficialfee] input");
    //var PT_Replyagentfee = $("div[name=PT_Replyagentfee] input");
    //var PT_Replyofficefee = $("div[name=PT_Replyofficefee] input");
    //var PT_Replyotherfee = $("div[name=PT_Replyotherfee] input");
    //var PT_ReplytotalcostValue = $("div[name=PT_Replytotalcost] input");

    //var Replyofficialfee = $("div[name=Replyofficialfee] input");
    //var Replyagentfee = $("div[name=Replyagentfee] input");
    //var Replyofficefee = $("div[name=Replyofficefee] input");
    //var Replyotherfee = $("div[name=Replyotherfee] input");
    //var ReplytotalcostValue = $("div[name=Replytotalcost] input");
    //var rows = Replyofficialfee.length;
    //for (var i = 0; i < rows; i++) {
    //    ReplytotalcostValue.eq(i).val(Thousands(PT_ReplytotalcostValue.eq(i).val()));
    //    Replyofficialfee.eq(i).val(Thousands(PT_Replyofficialfee.eq(i).val()));
    //    Replyagentfee.eq(i).val(Thousands(PT_Replyagentfee.eq(i).val()));
    //    Replyofficefee.eq(i).val(Thousands(PT_Replyofficefee.eq(i).val()));
    //    Replyotherfee.eq(i).val(Thousands(PT_Replyotherfee.eq(i).val()));
    //}
    //var bpStation = $("#hidBpStation").val();
    //if (bpStation != 'A') {
    //    $("#PT_ROStar").hide();
    //}
}

