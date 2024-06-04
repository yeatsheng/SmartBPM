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
    var d1other = "0";
    var d1length = agent.FormTablesByName.FRM169_D1.Rows.length;

    var frm169 = data['FormData']['FRM169'];
    if (bpStation == "B") {
        if (agent.FormTablesByName.FRM169.Rows[0].CoCode == "A") {
            for (var i = 0; i < d1length; i++) {
                if (agent.FormTablesByName.FRM169_D1.Rows[i].ClauseName == "其他") {
                    d1other = "1";
                    break;
                }
            }
            $("label[id=lblSHAdminTitle]").removeClass('font-red');
            if (d1other == "1" && (frm169['SHAdmin'] == '' || frm169['SHAdmin'].trim().length == 0)) {
                result = false;
                msg += validateMsg['NoSHAdminValue'] + '\n';
                $("label[id=lblSHAdminTitle]").addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }
    }
    if (bpStation == "C") {
        $("label[id=lblFaultReasonTitle]").removeClass('font-red');
        $("label[id=lblCorrectiveTitle]").removeClass('font-red');
        $("label[id=lblPreventTitle]").removeClass('font-red');
        $("label[id=lblDueDateTitle]").removeClass('font-red');


        if (frm169['FaultReason'] == '' || frm169['FaultReason'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoFaultReasonValue'] + '\n';
            $("label[id=lblFaultReasonTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['Corrective'] == '' || frm169['Corrective'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoCorrectiveValue'] + '\n';
            $("label[id=lblCorrectiveTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['Prevent'] == '' || frm169['Prevent'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoPreventValue'] + '\n';
            $("label[id=lblPreventTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['DueDate'] == '' || frm169['DueDate'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoDueDateValue'] + '\n';
            $("label[id=lblDueDateTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if (bpStation == "E") {
        $("label[id=lblImproveMemoTitle]").removeClass('font-red');
        $("label[id=lblTrackConfirmTitle]").removeClass('font-red');
        $("label[id=lblCloseCaseTitle]").removeClass('font-red');

        if (frm169['ImproveMemo'] == '' || frm169['ImproveMemo'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoImproveMemoValue'] + '\n';
            $("label[id=lblImproveMemoTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['TrackConfirm'] == '' || frm169['TrackConfirmName'] == '' || frm169['TrackConfirm'].trim().length == 0 || frm169['TrackConfirmName'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoTrackConfirmValue'] + '\n';
            $("label[id=lblTrackConfirmTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['CloseCase'] == '' || frm169['CloseCase'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoCloseCaseValue'] + '\n';
            $("label[id=lblCloseCaseTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }

    }
    return result;
}

function EvalCateChange(val, str, el) {
    debugger;
   // $("#hidEvalCateName input").val($("#ddlEvalCate").find('select option:selected').text());
    return $("#ddlEvalCate").find('select option:selected').text();
}
function ProductAttributeChange(val, str, el) {
    debugger;
    //$("#hidProductAttributeName input").val($("#ddlProductAttribute").find('select option:selected').text());
    return $("#ddlProductAttribute").find('select option:selected').text();
}
function ApplyShowUI() {

    var grid = agent.findGridFromTableName('', 'FRM195_D1');//取得BPM明細物件
    if (grid.getBlockCountDom() <= 1) {
        grid.appendBlock(1);//增加2行明細
    }
    let ReplyNO = $("label[name=lblPT_ReplyNOTitle]");
    let Replytotalcost = $("label[name=lblPT_ReplytotalcostTitle]");
    let ReplyofficialfeeValue = $("label[name=lblPT_ReplyofficialfeeTitle]");
    let ReplyagentfeeValue = $("label[name=lblPT_ReplyagentfeeTitle]");
    let ReplyofficefeeValue = $("label[name=lblPT_ReplyofficefeeTitle]");
    let ReplyotherfeeValue = $("label[name=lblPT_ReplyotherfeeTitle]");
    let ReplyotherValue = $("label[name=lblPT_ReplyotherTitle]");
    let about = $("label[name=about]");
    let dollar = $("label[name=dollar]");
    
    ReplyNO[0].innerText = validateMsg['ReplyNO1Value'];
    ReplyNO[1].innerText = validateMsg['ReplyNO2Value'];
    
    for (var i = 0; i < Replytotalcost.length; i++) {
        Replytotalcost[i].innerText = validateMsg['ReplytotalcostValue'];
        ReplyofficialfeeValue[i].innerText = validateMsg['ReplyofficialfeeValue'];
        ReplyagentfeeValue[i].innerText = validateMsg['ReplyagentfeeValue'];
        ReplyofficefeeValue[i].innerText = validateMsg['ReplyofficefeeValue'];
        ReplyotherfeeValue[i].innerText = validateMsg['ReplyotherfeeValue'];
        ReplyotherValue[i].innerText = validateMsg['ReplyotherValue'];
    }
    
    for (var i = 0; i < about.length; i++) {
        about[i].innerText = validateMsg['AboutValue'];
        dollar[i].innerText = validateMsg['DollarValue'];
    }
    $("#uceFormFileUpload_attAttachFiles span").show();
}
function txtcaltotalcost(val, str, el) {
  
    var MaxValue = 99999999.5;
    var Replyofficialfee = $("div[name=PT_Replyofficialfee] input");
    var Replyagentfee = $("div[name=PT_Replyagentfee] input");
    var Replyofficefee = $("div[name=PT_Replyofficefee] input");
    var Replyotherfee = $("div[name=PT_Replyotherfee] input");
    var Totalcost = $("div[name=Replytotalcost] input");
    var Replytotalcost = $("div[name=PT_Replytotalcost] input");
    var rows = Replyofficialfee.length;
    for (var i = 0; i < rows; i++) {
        var Total = numeral(0);
        var ReplyofficialfeeValue = Number(Replyofficialfee.eq(i).val());
        if (isNaN(ReplyofficialfeeValue) != true) {
            Total.add(ReplyofficialfeeValue);
            if (ReplyofficialfeeValue >= MaxValue || Total.value() >= MaxValue) {
                Replyofficialfee.eq(i).val('');
                alert(validateMsg['ReplyofficialfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }      
           
        }
        else {
            Replyofficialfee.eq(i).val('');
            alert(validateMsg['ReplyofficialfeeValue'] +validateMsg['MathValue'] + '\n');
        }
        var ReplyagentfeeValue = Number(Replyagentfee.eq(i).val());
        if (isNaN(ReplyagentfeeValue) != true) {
            Total.add(ReplyagentfeeValue);
            if (ReplyagentfeeValue >= MaxValue || Total.value() >= MaxValue) {
                Replyagentfee.eq(i).val('');
                alert(validateMsg['ReplyagentfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }            
            
        }
        else {
            Replyagentfee.eq(i).val('');
            alert(validateMsg['ReplyagentfeeValue'] + validateMsg['MathValue'] + '\n');
        }
        var ReplyofficefeeValue = Number(Replyofficefee.eq(i).val());
        if (isNaN(ReplyofficefeeValue) != true) {
            Total.add(ReplyofficefeeValue);
            if (ReplyofficefeeValue >= MaxValue || Total.value() >= MaxValue) {
                Replyofficefee.eq(i).val('');
                alert(validateMsg['ReplyofficefeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }                     
        }
        else {
            Replyofficefee.eq(i).val('');
            alert(validateMsg['ReplyofficefeeValue'] + validateMsg['MathValue'] + '\n');
        }
        var ReplyotherfeeValue = Number(Replyotherfee.eq(i).val());
        if (isNaN(ReplyotherfeeValue) != true) {
            Total.add(ReplyotherfeeValue);
            if (ReplyotherfeeValue >= MaxValue || Total.value() >= MaxValue) {
                Replyotherfee.eq(i).val('');
                alert(validateMsg['ReplyotherfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }         
        }
        else {
            Replyotherfee.eq(i).val('');
            alert(validateMsg['ReplyotherfeeValue'] + validateMsg['MathValue'] + '\n');
        }

        
        Replytotalcost.eq(i).val(Total.value());
        Totalcost.eq(i).val(Thousands(Total.value()));

    }
   
    return val;
}
function Thousands(value) { 
        value += "";
        var arr = value.split(".");
        var re = /(\d{1,3})(?=(\d{3})+$)/g;
        return arr[0].replace(re, "$1,") + (arr.length == 2 ? "." + arr[1] : ""); 
}

function ApproveShowUI() {

    let ReplyNO = $("label[name=lblPT_ReplyNOTitle]");
    let Replytotalcost = $("label[name=lblPT_ReplytotalcostTitle]");
    let ReplyofficialfeeValue = $("label[name=lblPT_ReplyofficialfeeTitle]");
    let ReplyagentfeeValue = $("label[name=lblPT_ReplyagentfeeTitle]");
    let ReplyofficefeeValue = $("label[name=lblPT_ReplyofficefeeTitle]");
    let ReplyotherfeeValue = $("label[name=lblPT_ReplyotherfeeTitle]");
    let ReplyotherValue = $("label[name=lblPT_ReplyotherTitle]");
    let about = $("label[name=about]");
    let dollar = $("label[name=dollar]");
    var PT_ReplyOption = agent.FormTablesByName.FRM195.Rows[0].PT_ReplyOption;

    ReplyNO[0].innerText = validateMsg['ReplyNO1Value'];
    ReplyNO[1].innerText = validateMsg['ReplyNO2Value'];


    for (var i = 0; i < Replytotalcost.length; i++) {
        Replytotalcost[i].innerText = validateMsg['ReplytotalcostValue'];
        ReplyofficialfeeValue[i].innerText = validateMsg['ReplyofficialfeeValue'];
        ReplyagentfeeValue[i].innerText = validateMsg['ReplyagentfeeValue'];
        ReplyofficefeeValue[i].innerText = validateMsg['ReplyofficefeeValue'];
        ReplyotherfeeValue[i].innerText = validateMsg['ReplyotherfeeValue'];
        ReplyotherValue[i].innerText = validateMsg['ReplyotherValue'];
    }

    for (var i = 0; i < about.length; i++) {
        about[i].innerText = validateMsg['AboutValue'];
        dollar[i].innerText = validateMsg['DollarValue'];
    }
    for (var i = 1; i <= 2; i++) {
        if (PT_ReplyOption == i.toString()) {
            $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
        }
    }
    var PT_Replyofficialfee = $("div[name=PT_Replyofficialfee] input");
    var PT_Replyagentfee = $("div[name=PT_Replyagentfee] input");
    var PT_Replyofficefee = $("div[name=PT_Replyofficefee] input");
    var PT_Replyotherfee = $("div[name=PT_Replyotherfee] input");
    var PT_ReplytotalcostValue = $("div[name=PT_Replytotalcost] input");

    var Replyofficialfee = $("div[name=Replyofficialfee] input");
    var Replyagentfee = $("div[name=Replyagentfee] input");
    var Replyofficefee = $("div[name=Replyofficefee] input");
    var Replyotherfee = $("div[name=Replyotherfee] input");
    var ReplytotalcostValue = $("div[name=Replytotalcost] input");
    var rows = Replyofficialfee.length;
    for (var i = 0; i < rows; i++) {
        ReplytotalcostValue.eq(i).val(Thousands(PT_ReplytotalcostValue.eq(i).val()));
        Replyofficialfee.eq(i).val(Thousands(PT_Replyofficialfee.eq(i).val()));
        Replyagentfee.eq(i).val(Thousands(PT_Replyagentfee.eq(i).val()));
        Replyofficefee.eq(i).val(Thousands(PT_Replyofficefee.eq(i).val()));
        Replyotherfee.eq(i).val(Thousands(PT_Replyotherfee.eq(i).val()));
    }
    var bpStation = $("#hidBpStation").val();
    if (bpStation != 'A') {
        $("#PT_ROStar").hide();
    }
}
function ReplyOptionChange(val, str, el) {
    for (var i = 1; i <= 2; i++) {
        $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', false);
    }
    $("div[id=hidPT_ReplyOption]").find('input').val('');
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
            $("div[id=hidPT_ReplyOption]").find('input').val(i.toString());
            break;
        }
    }
}
