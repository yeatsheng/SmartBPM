$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data) {

    if (!validation(data)) return false;
    if (!validationD1(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm164.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM164', key, val);
        }
    }
    
    return true;
}
function approveDoTransaction(data) {

    if (!approvevalidation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm164.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM164', key, val);
        }
    }

    return true;
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm164.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm164 = data['FormData']['FRM164'];

    $("label[id=lblApplyEmpnoTitle]").removeClass('font-red');
    $("label[id=lblOfficalDocNameTitle]").removeClass('font-red');
    $("label[id=lblAdminMemoTitle]").removeClass('font-red');
    $("label[id=lblROCurrencyTitle]").removeClass('font-red');

    if (frm164['TM_ApplyEmpno'] == '' || frm164['TM_ApplyEmpno'].trim().length == 0) {
        msg += validateMsg['NoApplyEmpnoValue'] + '\n';
        $("label[id=lblApplyEmpnoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm164['TM_OfficalDocName'] == '' || frm164['TM_OfficalDocName'].trim().length == 0) {
        msg += validateMsg['NoOfficalDocNameValue'] + '\n';
        $("label[id=lblOfficalDocNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm164['TM_AdminMemo'] == '' || frm164['TM_AdminMemo'].trim().length == 0) {
        msg += validateMsg['NoAdminMemoValue'] + '\n';
        $("label[id=lblAdminMemoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm164['TM_ROCurrencyID'] == '') {
        msg += validateMsg['NoROCurrencyIDValue'] + '\n';
        $("label[id=lblROCurrencyTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    return result;
}
function approvevalidation(data) {
    var result = true;
    var msg = '';
    var frm164 = data['FormData']['FRM164'];
    $("label[id=lblTM_ROTitle]").removeClass('font-red');
    if (frm164['TM_ReplyOption'] == '') {
        msg += validateMsg['NoSelectValue'] + '\n';
        $("label[id=lblTM_ROTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        result = false;
        return false;
    }
  

    return result;
}
function validationD1(data) {
    var result = true;
    var msg = '';
    var frm164_D1 = data['FormData']['FRM164_D1'];

    $("label[name=lblTM_ROofficialfeeTitle]").removeClass('font-red');
    $("label[name=lblTM_ROagentfeeTitle]").removeClass('font-red');
    $("label[name=lblTM_ROofficefeeTitle]").removeClass('font-red');
    $("label[name=lblTM_ROotherfeeTitle]").removeClass('font-red');
    $("label[name=lblTM_ROotherTitle]").removeClass('font-red');
   
    for (var i = 0; i < frm164_D1.length; i++) {
        if (frm164_D1[i].TM_ROofficialfee == '' || frm164_D1[i].TM_ROofficialfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROofficialfeeValue'] + '\n';
            $("label[name=lblTM_ROofficialfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm164_D1[i].TM_ROagentfee == '' || frm164_D1[i].TM_ROagentfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROagentfeeValue'] + '\n';
            $("label[name=lblTM_ROagentfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm164_D1[i].TM_ROofficefee == '' || frm164_D1[i].TM_ROofficefee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROofficefeeValue'] + '\n';
            $("label[name=lblTM_ROofficefeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
       
        if (frm164_D1[i].TM_ROotherfee == '' || frm164_D1[i].TM_ROotherfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROotherfeeValue'] + '\n';
            $("label[name=lblTM_ROotherfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm164_D1[i].TM_ROother == '' || frm164_D1[i].TM_ROother.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROotherValue'] + '\n';
            $("label[name=lblTM_ROotherTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }


    return result;
}

function TM_ROCurrencyChange(val, str, el) {
    return $(el).parent().find('select option:selected').text();
}
function ApplyShowUI() {
    var grid = agent.findGridFromTableName('', 'frm164_D1');//取得BPM明細物件
    if (grid.getBlockCountDom() <= 1) {
        grid.appendBlock(2);//增加2行明細
    }
    let RONO = $("label[name=lblTM_RONOTitle]");
    let ROtotalcost = $("label[name=lblTM_ROtotalcostTitle]");
    let ROofficialfeeValue = $("label[name=lblTM_ROofficialfeeTitle]");
    let ROagentfeeValue = $("label[name=lblTM_ROagentfeeTitle]");
    let ROofficefeeValue = $("label[name=lblTM_ROofficefeeTitle]");
    let ROotherfeeValue = $("label[name=lblTM_ROotherfeeTitle]");
    let ROotherValue = $("label[name=lblTM_ROotherTitle]");
    let about = $("label[name=about]");
    let dollar = $("label[name=dollar]");
    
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
    $("#uceFormFileUpload_attAttachFiles span").show();
   
    $("#lblLogo").attr('href', "/eForm/Common/getUploadFile.aspx?cocode=" + $("#hidAttachFRM163CoCode input").val() + "&Category=TM&IPR_ID=" + $("#hidIPR_ID input").val() + "&FileType=TM_Logo");
    $("#lblLogo").attr('download', $("#hidLogoFileName input").val());
    $("#lblLogo").text($("#hidLogoFileName input").val());
}
function txtcaltotalcost(val, str, el) {

    var MaxValue = 99999999.5;
    var ROofficialfee = $("div[name=TM_ROofficialfee] input");
    var ROagentfee = $("div[name=TM_ROagentfee] input");
    var ROofficefee = $("div[name=TM_ROofficefee] input");
    var ROotherfee = $("div[name=TM_ROotherfee] input");
    var Totalcost = $("div[name=ROtotalcost] input");
    var ROtotalcost = $("div[name=TM_ROtotalcost] input");
    var rows = ROofficialfee.length;
    for (var i = 0; i < rows; i++) {
        var Total = numeral(0);
        var ROofficialfeeValue = Number(ROofficialfee.eq(i).val());
        if (isNaN(ROofficialfeeValue) != true) {
            Total.add(ROofficialfeeValue);
            if (ROofficialfeeValue >= MaxValue || Total.value() >= MaxValue) {
                ROofficialfee.eq(i).val('');
                alert(validateMsg['ROofficialfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }      
           
        }
        else {
            ROofficialfee.eq(i).val('');
            alert(validateMsg['ROofficialfeeValue'] +validateMsg['MathValue'] + '\n');
        }
        var ROagentfeeValue = Number(ROagentfee.eq(i).val());
        if (isNaN(ROagentfeeValue) != true) {
            Total.add(ROagentfeeValue);
            if (ROagentfeeValue >= MaxValue || Total.value() >= MaxValue) {
                ROagentfee.eq(i).val('');
                alert(validateMsg['ROagentfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }            
            
        }
        else {
            ROagentfee.eq(i).val('');
            alert(validateMsg['ROagentfeeValue'] + validateMsg['MathValue'] + '\n');
        }
        var ROofficefeeValue = Number(ROofficefee.eq(i).val());
        if (isNaN(ROofficefeeValue) != true) {
            Total.add(ROofficefeeValue);
            if (ROofficefeeValue >= MaxValue || Total.value() >= MaxValue) {
                ROofficefee.eq(i).val('');
                alert(validateMsg['ROofficefeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }                     
        }
        else {
            ROofficefee.eq(i).val('');
            alert(validateMsg['ROofficefeeValue'] + validateMsg['MathValue'] + '\n');
        }
        var ROotherfeeValue = Number(ROotherfee.eq(i).val());
        if (isNaN(ROotherfeeValue) != true) {
            Total.add(ROotherfeeValue);
            if (ROotherfeeValue >= MaxValue || Total.value() >= MaxValue) {
                ROotherfee.eq(i).val('');
                alert(validateMsg['ROotherfeeValue'] + validateMsg['OverFlowValue'] + '\n');
                return false;
            }         
        }
        else {
            ROotherfee.eq(i).val('');
            alert(validateMsg['ROotherfeeValue'] + validateMsg['MathValue'] + '\n');
        }

        ROtotalcost.eq(i).val(Total.value());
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
    let RONO = $("label[name=lblTM_RONOTitle]");
    let ROtotalcost = $("label[name=lblTM_ROtotalcostTitle]");
    let ROofficialfeeValue = $("label[name=lblTM_ROofficialfeeTitle]");
    let ROagentfeeValue = $("label[name=lblTM_ROagentfeeTitle]");
    let ROofficefeeValue = $("label[name=lblTM_ROofficefeeTitle]");
    let ROotherfeeValue = $("label[name=lblTM_ROotherfeeTitle]");
    let ROotherValue = $("label[name=lblTM_ROotherTitle]");
    let about = $("label[name=about]");
    let dollar = $("label[name=dollar]");
    var PT_ReplyOption = agent.FormTablesByName.FRM164.Rows[0].TM_ReplyOption;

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

    var TM_ROofficialfee = $("div[name=TM_ROofficialfee] input");
    var TM_ROagentfee = $("div[name=TM_ROagentfee] input");
    var TM_ROofficefee = $("div[name=TM_ROofficefee] input");
    var TM_ROotherfee = $("div[name=TM_ROotherfee] input");
    var TM_ROtotalcostValue = $("div[name=TM_ROtotalcost] input");

    var ROofficialfee = $("div[name=ROofficialfee] input");
    var ROagentfee = $("div[name=ROagentfee] input");
    var ROofficefee = $("div[name=ROofficefee] input");
    var ROotherfee = $("div[name=ROotherfee] input");
    var ROtotalcostValue = $("div[name=ROtotalcost] input");
    var rows = ROofficialfee.length;
    for (var i = 0; i < rows; i++) {
        ROtotalcostValue.eq(i).val(Thousands(TM_ROtotalcostValue.eq(i).val()));
        ROofficialfee.eq(i).val(Thousands(TM_ROofficialfee.eq(i).val()));
        ROagentfee.eq(i).val(Thousands(TM_ROagentfee.eq(i).val()));
        ROofficefee.eq(i).val(Thousands(TM_ROofficefee.eq(i).val()));
        ROotherfee.eq(i).val(Thousands(TM_ROotherfee.eq(i).val()));
    }
    var bpStation = $("#hidBpStation").val();
    if (bpStation!='A') {
        $("#PT_ROStar").hide();
    }
    $("#lblLogo").attr('href', "/eForm/Common/getUploadFile.aspx?cocode=" + $("#hidAttachFRM163CoCode input").val() + "&Category=TM&IPR_ID=" + $("#hidIPR_ID input").val() + "&FileType=TM_Logo");
    $("#lblLogo").attr('download', $("#hidLogoFileName input").val());
    $("#lblLogo").text($("#hidLogoFileName input").val());
}
function ReplyOptionChange(val, str, el) {
    for (var i = 1; i <= 3; i++) {
        $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', false);
    }
    $("div[id=hidTM_ReplyOption]").find('input').val('');
    for (var i = 1; i <= 3; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            $("input[name='rdoReplyOption" + i.toString() + "']").prop('checked', true);
            $("div[id=hidTM_ReplyOption]").find('input').val(i.toString());
            break;
        }
    }
}
function FileUpdateShowId(val, str, el) {
    if (val != "") {
        $('#FileMain').show();
        $('#FileMain').attr('fileid', val);
        $('#FileLink').attr('href', "../../../../YZSoft.Services.REST/Attachment/Download.ashx?method=Download&fileid=" + val);
    }
   
    return val;
}
function FileUpdateShowName(val, str, el) {
    $('#FileLink')[0].innerText = val;
    return val;
}
function TMProducts(text, e, target) {
    if (text != "") {
        text = text.toString();
        $(target).html(TOPCO.toHtmlText(text));
    }
}

function FormUrlShow(val, str, el) {
    $("#lblAttach").attr("href", $("#hidFormUrl input").val());
    $("#lblAttach").text($("#hidFormName input").val());
}
function updateFileDisplay() {
    var form_data = new FormData();
    var Newfile = $('#fileUpload')[0].files[0];
    if (Newfile == undefined) {
        return;
    }
    form_data.append("file", Newfile);
    var fileName = Newfile.name;
    $.ajax({
        type: 'POST',
        url: "../../../../YZSoft.Services.REST/Attachment/Upload.ashx",
        data: form_data,
        cache: false,
        processData: false,
        contentType: false,
    }).done(function (data) {//上傳成功
        var DataTemp = data.replace(/\r\n|\s/g, '');
        var Dataprocess = DataTemp.substring(0, DataTemp.indexOf("LastUpdate") - 2) + "}}";
        var jsonData = JSON.parse(Dataprocess);
        //$('#fileID').eq(0).val(jsonData.fileid);
        $('#hidTM_OfficalDocFileID input').val(jsonData.fileid);
        $('#hidTM_OfficalDocName input').val(fileName);
        $('#FileMain').attr('fileid', jsonData.fileid);
        $('#FileLink').attr('href', "../../../../YZSoft.Services.REST/Attachment/Download.ashx?method=Download&fileid=" + jsonData.fileid);
        $('#FileLink')[0].innerText = fileName;
        $('#FileMain').show();
       
    }).fail(function () {
        return;
    });
}
