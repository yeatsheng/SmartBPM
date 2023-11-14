$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data) {
    debugger;
    if (!validation(data)) return false;
    if (!validationD1(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm167.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM167', key, val);
        }
    }
    
    return true;
}
function approveDoTransaction(data) {

    if (!approvevalidation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm167.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM167', key, val);
        }
    }

    return true;
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm167.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm167 = data['FormData']['FRM167'];

    $("label[id=lblApplyEmpnoTitle]").removeClass('font-red');
    $("label[id=lblApplyCaseNoTitle]").removeClass('font-red');
    $("label[id=lblOfficalDocNameTitle]").removeClass('font-red');
    $("label[id=lblMemoTitle]").removeClass('font-red');
    $("label[id=lblReplyCurrencyTitle]").removeClass('font-red');

    if (frm167['PT_ApplyEmpno'] == '' || frm167['PT_ApplyEmpno'].trim().length == 0) {
        msg += validateMsg['NoApplyEmpnoValue'] + '\n';
        $("label[id=lblApplyEmpnoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm167['PT_ApplyCaseNo'] == '' || frm167['PT_ApplyCaseNo'].trim().length == 0) {
        msg += validateMsg['NoApplyCaseNoValue'] + '\n';
        $("label[id=lblApplyCaseNoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }  
   
    if (frm167['PT_ReplyCurrencyID'] == '') {
        msg += validateMsg['NoReplyCurrencyIDValue'] + '\n';
        $("label[id=lblReplyCurrencyTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    //if (frm167['PT_Memo'] == '' || frm167['PT_Memo'].trim().length == 0) {
    //    msg += validateMsg['NoAdminMemoValue'] + '\n';
    //    $("label[id=lblMemoTitle]").addClass('font-red');
    //    if (msg != '') alert(msg);

    //    return false;
    //}
    return result;
}
function approvevalidation(data) {
    var result = true;
    var msg = '';
    var frm167 = data['FormData']['FRM167'];

    if (frm167['PT_ReplyOption'] == '') {
        msg += validateMsg['NoSelectValue'] + '\n';
        if (msg != '') alert(msg);
        result = false;
        return false;
    }
  

    return result;
}
function validationD1(data) {
    var result = true;
    var msg = '';
    var frm167_D1 = data['FormData']['FRM167_D1'];

    $("label[name=lblPT_ReplyofficialfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ReplyagentfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ReplyofficefeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ReplyotherfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ReplyotherTitle]").removeClass('font-red');
   
    for (var i = 0; i < frm167_D1.length; i++) {
        if (frm167_D1[i].PT_Replyofficialfee == '' || frm167_D1[i].PT_Replyofficialfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReplyofficialfeeValue'] + '\n';
            $("label[name=lblPT_ReplyofficialfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm167_D1[i].PT_Replyagentfee == '' || frm167_D1[i].PT_Replyagentfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReplyagentfeeValue'] + '\n';
            $("label[name=lblPT_ReplyagentfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm167_D1[i].PT_Replyofficefee == '' || frm167_D1[i].PT_Replyofficefee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReplyofficefeeValue'] + '\n';
            $("label[name=lblPT_ReplyofficefeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
       
        if (frm167_D1[i].PT_Replyotherfee == '' || frm167_D1[i].PT_Replyotherfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReplyotherfeeValue'] + '\n';
            $("label[name=lblPT_ReplyotherfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm167_D1[i].PT_Replyother == '' || frm167_D1[i].PT_Replyother.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReplyotherValue'] + '\n';
            $("label[name=lblPT_ReplyotherTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }


    return result;
}

function PT_ReplyCurrencyChange(val, str, el) {
    return $(el).parent().find('select option:selected').text();
}
function ApplyShowUI() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM167_D1');//取得BPM明細物件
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
                votherfee.eq(i).val('');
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
   
    let RONO = $("label[name=lblPT_RONOTitle]");
    let ROtotalcost = $("label[name=lblPT_ROtotalcostTitle]");
    let ROofficialfeeValue = $("label[name=lblPT_ROofficialfeeTitle]");
    let ROagentfeeValue = $("label[name=lblPT_ROagentfeeTitle]");
    let ROofficefeeValue = $("label[name=lblPT_ROofficefeeTitle]");
    let ROotherfeeValue = $("label[name=lblPT_ROotherfeeTitle]");
    let ROotherValue = $("label[name=lblPT_ROotherTitle]");
    let about = $("label[name=about]");
    let dollar = $("label[name=dollar]");
    var PT_ReplyOption = agent.FormTablesByName.FRM167.Rows[0].PT_ReplyOption;

    RONO[0].innerText = validateMsg['RONO1Value'];
    RONO[1].innerText = validateMsg['RONO2Value'];
    RONO[2].innerText = validateMsg['RONO3Value'];

    for (var i = 0; i < ROtotalcost.length; i++) {
        ROtotalcost[i].innerText = validateMsg['ROtotalcostValue'];
        ROofficialfeeValue[i].innerText = validateMsg['ROofficialfeeValue'];
        ROagentfeeValue[i].innerText = validateMsg['ROagentfeeValue'];
        ROofficefeeValue[i].innerText = validateMsg['ROofficefeeValue'];
        ROotherfeeValue[i].innerText = validateMsg['ROotherfeeValue'];
        ROotherValue[i].innerText = validateMsg['ROotherValue'];
    }

    for (var i = 0; i < about.length; i++) {
        about[i].innerText = validateMsg['AboutValue'];
        dollar[i].innerText = validateMsg['DollarValue'];
    }
    for (var i = 1; i <= 3; i++) {
        if (PT_ReplyOption == i.toString()) {
            $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
        }
    }
    var PT_ROofficialfee = $("div[name=PT_ROofficialfee] input");
    var PT_ROagentfee = $("div[name=PT_ROagentfee] input");
    var PT_ROofficefee = $("div[name=PT_ROofficefee] input");
    var PT_ROotherfee = $("div[name=PT_ROotherfee] input");
    var PT_ROtotalcostValue = $("div[name=PT_ROtotalcost] input");

    var ROofficialfee = $("div[name=ROofficialfee] input");
    var ROagentfee = $("div[name=ROagentfee] input");
    var ROofficefee = $("div[name=ROofficefee] input");
    var ROotherfee = $("div[name=ROotherfee] input");
    var ROtotalcostValue = $("div[name=ROtotalcost] input");
    var rows = ROofficialfee.length;
    for (var i = 0; i < rows; i++) {
        ROtotalcostValue.eq(i).val(Thousands(PT_ROtotalcostValue.eq(i).val()));
        ROofficialfee.eq(i).val(Thousands(PT_ROofficialfee.eq(i).val()));
        ROagentfee.eq(i).val(Thousands(PT_ROagentfee.eq(i).val()));
        ROofficefee.eq(i).val(Thousands(PT_ROofficefee.eq(i).val()));
        ROotherfee.eq(i).val(Thousands(PT_ROotherfee.eq(i).val()));
    }

}
function ReplyOptionChange(val, str, el) {
    for (var i = 1; i <= 3; i++) {
        $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', false);
    }
    $("div[id=hidPT_ReplyOption]").find('input').val('');
    for (var i = 1; i <= 3; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
            $("div[id=hidPT_ReplyOption]").find('input').val(i.toString());
            break;
        }
    }
}
