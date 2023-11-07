$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data) {
    debugger;
    if (!validation(data)) return false;
    if (!validationD1(data)) return false;
    TOPCO.tempData = data;
    return false;
    var resultData = TOPCO.ajax('../../Handlers/eForm007.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM007', key, val);
        }
    }
    
    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm166 = data['FormData']['FRM166'];

    $("label[id=lblApplyEmpnoTitle]").removeClass('font-red');
    $("label[id=lblApplyCaseNoTitle]").removeClass('font-red');
    $("label[id=lblOfficalDocNameTitle]").removeClass('font-red');
    $("label[id=lblAdminMemoTitle]").removeClass('font-red');
    $("label[id=lblROCurrencyTitle]").removeClass('font-red');

    if (frm166['PT_ApplyEmpno'] == '' || frm166['PT_ApplyEmpno'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoApplyEmpnoValue'] + '\n';
        $("label[id=lblApplyEmpnoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm166['PT_ApplyCaseNo'] == '' || frm166['PT_ApplyCaseNo'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoApplyCaseNoValue'] + '\n';
        $("label[id=lblApplyCaseNoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm166['PT_OfficalDocName'] == '' || frm166['PT_OfficalDocName'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoOfficalDocNameValue'] + '\n';
        $("label[id=lblOfficalDocNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm166['PT_AdminMemo'] == '' || frm166['PT_AdminMemo'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoAdminMemoValue'] + '\n';
        $("label[id=lblAdminMemoTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm166['PT_ROCurrencyID'] == '') {
        result = false;
        msg += validateMsg['NoROCurrencyIDValue'] + '\n';
        $("label[id=lblROCurrencyTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   
    //if (frm166['NoticeImportant'] == '1' ) {
    //    var ApplyFileCount = $('#uceFormFileUpload_attAttachFiles').find('small').length;
    //    if (ApplyFileCount <= 0) {
    //        result = false;
    //        msg += validateMsg['NanFile'] + '\n';

    //        if (msg != '') alert(msg);

    //        return false;

    //    }
    //}
    return result;
}
function validationD1(data) {
    var result = true;
    var msg = '';
    var frm166_D1 = data['FormData']['FRM166_D1'];

    $("label[name=lblPT_ROofficialfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ROagentfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ROofficefeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ROotherfeeTitle]").removeClass('font-red');
    $("label[name=lblPT_ROotherTitle]").removeClass('font-red');
   
    for (var i = 0; i < frm166_D1.length; i++) {
        if (frm166_D1[i].PT_ROofficialfee == '' || frm166_D1[i].PT_ROofficialfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROofficialfeeValue'] + '\n';
            $("label[name=lblPT_ROofficialfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm166_D1[i].PT_ROagentfee == '' || frm166_D1[i].PT_ROagentfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROagentfeeValue'] + '\n';
            $("label[name=lblPT_ROagentfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm166_D1[i].PT_ROofficefee == '' || frm166_D1[i].PT_ROofficefee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROofficefeeValue'] + '\n';
            $("label[name=lblPT_ROofficefeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
       
        if (frm166_D1[i].PT_ROotherfee == '' || frm166_D1[i].PT_ROotherfee.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROotherfeeValue'] + '\n';
            $("label[name=lblPT_ROotherfeeTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm166_D1[i].PT_ROother == '' || frm166_D1[i].PT_ROother.trim().length == 0) {
            result = false;
            msg += validateMsg['NoROotherValue'] + '\n';
            $("label[name=lblPT_ROotherTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }


    return result;
}
function Thousands(value) {
    if (value) {
        value += "";
        var arr = value.split(".");
        var re = /(\d{1,3})(?=(\d{3})+$)/g;

        return arr[0].replace(re, "$1,") + (arr.length == 2 ? "." + arr[1] : "");
    } else {
        return ''
    }
}

function showMoney() {
    var d1length = agent.FormTablesByName.FRM007_D1.Rows.length;
    var Total = numeral(0);

    for (var i = 0; i < d1length; i++) {
        var Qty = agent.FormTablesByName.FRM007_D1.Rows[i].Qty;
        var Amount = agent.FormTablesByName.FRM007_D1.Rows[i].Amount;
        var money = Math.round((Qty * Amount + Number.EPSILON) * 10) / 10;
        
        Total = Total.add(money);
        $("div[id=lblQty]").eq(i).find('span')[0].innerText = Thousands(Qty);
        $("div[id=lblAmount]").eq(i).find('span')[0].innerText = Thousands(Amount);
        $("div[id=lblMoney]").eq(i).find('span')[0].innerText = Thousands(money);

        $("div[id=lblType]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
        $("div[id=lblUnit]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
        $("div[id=lblQty]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
        $("div[id=lblAmount]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
        $("div[id=lblMoney]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
        $("div[id=lblTotal]").eq(i).find('span').attr('style', 'margin-left:0rem !important;text-align:center !important');
    }
    Total = Total.add(0.5);
    $("#lblTotal").find("span")[0].innerText = Thousands(parseInt(Total.value()));
   
 
}
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM007_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}
function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM007_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    
    grid.deleteBlocks(index - 1, 1);
}


//判斷txtQty是否為數字
function txtQtyIsNaN(val, str, el) {

    if ($(el).find('input').val() != '') {
        var realval = Number($(el).find('input').val());
        if (isNaN(realval) == true || Number.isInteger(realval) == false) {
            alert(validateMsg['QtyIntValue'] + '\n');
            $(el).find('input').val('');
        }
        else {
            if ($(el).find('input').val().length > 9) {
                alert(validateMsg['QtyInt9Value'] + '\n');
                $(el).find('input').val('');
            }
        }
    }
    
    return false;
}
//判斷txtAmount是否為數字
function txtAmountIsNaN(val, str, el) {


    var realval = Number($(el).find('input').val());
    if ($(el).find('input').val() != '') {
        if (isNaN(realval) == true) {
            alert(validateMsg['NanAmountValue'] + '\n');
            $(el).find('input').val('');
        }
        else {//只有數值
            var valArray = $(el).find('input').val().split(".");//分割整數及小數
            if (valArray.length == 1) {
                //只有整數
                if (valArray[0].length > 5) {
                    alert(validateMsg['AmountInt5Value'] + '\n');
                    $(el).find('input').val('');                 
                }
            }
            else {//整數+小數
                var valreal = "";
                if (valArray[0].length > 5) {
                    alert(validateMsg['AmountInt5Value'] + '\n');
                    $(el).find('input').val('');
                }             
            }           
        }
    }
    return false;
}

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
function ApplyShowUI() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM166_D1');//取得BPM明細物件
    if (grid.getBlockCountDom() <= 1) {
        grid.appendBlock(2);//增加2行明細
    }
    let RONO = $("label[name=lblPT_RONOTitle]");
    let ROtotalcost = $("label[name=lblPT_ROtotalcostTitle]");
    let ROofficialfeeValue = $("label[name=lblPT_ROofficialfeeTitle]");
    let ROagentfeeValue = $("label[name=lblPT_ROagentfeeTitle]");
    let ROofficefeeValue = $("label[name=lblPT_ROofficefeeTitle]");
    let ROotherfeeValue = $("label[name=lblPT_ROotherfeeTitle]");
    let ROotherValue = $("label[name=lblPT_ROotherTitle]");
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
   ////////////////////////////////////////////////////
    //let test = $("label[id=lbltest]");
    //var atcApplyEmpno = $("div[id=atcApplyEmpno] input");
    //atcApplyEmpno.val(test.innerText);
    $("#atcApplyEmpno input[id=atcApplyEmpno_txt_Text]").val('陳冠麟');
}
function txtcaltotalcost(val, str, el) {
    debugger;
  
    var MaxValue = 99999999.5;
    var ROofficialfee = $("div[name=PT_ROofficialfee] input");
    var ROagentfee = $("div[name=PT_ROagentfee] input");
    var ROofficefee = $("div[name=PT_ROofficefee] input");
    var ROotherfee = $("div[name=PT_ROotherfee] input");
    var ROtotalcost = $("div[name=PT_ROtotalcost] input");
    var rows = ROofficialfee.length;
    for (var i = 0; i < rows; i++) {
        var Total = numeral(0);
        var ROofficialfeeValue = Number(ROofficialfee.eq(i).val());
        if (isNaN(ROofficialfeeValue) != true) {
            Total.add(ROofficialfeeValue);
            if (ROofficialfeeValue > MaxValue || Total.value() > MaxValue) {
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
            if (ROagentfeeValue > MaxValue || Total.value() > MaxValue) {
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
            if (ROofficefeeValue > MaxValue || Total.value() > MaxValue) {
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
            if (ROotherfeeValue > MaxValue || Total.value() > MaxValue) {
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
        
    }
   
    return val;
}
