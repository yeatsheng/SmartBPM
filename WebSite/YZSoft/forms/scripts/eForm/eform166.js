$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data) {
    if (!validationD1(data)) return false;
    TOPCO.tempData = data;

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

function validationD1(data) {
    var result = true;
    var msg = '';
    var frm007_D1 = data['FormData']['FRM007_D1'];

    $("div[id=lblDescName]").find('span').removeClass('font-red');
    $("div[id=lblType]").find('span').removeClass('font-red');
    $("div[id=lblUnit]").find('span').removeClass('font-red');
    $("div[id=lblQty]").find('span').removeClass('font-red');
    $("div[id=lblAmount]").find('span').removeClass('font-red');
    if (frm007_D1.length == 0) {
        result = false;
        msg += validateMsg['ApplyItemNullValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
    }
    for (var i = 0; i < frm007_D1.length; i++) {
        if (frm007_D1[i].DescName == '' || frm007_D1[i].DescName.trim().length == 0) {
            result = false;
            msg += validateMsg['NoDescNameValue'] + '\n';
            $("div[id=lblDescName]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblDescName').focus();
            return false;
        }
        if (frm007_D1[i].Type == '' || frm007_D1[i].Type.trim().length == 0) {
            result = false;
            msg += validateMsg['NoTypeValue'] + '\n';
            $("div[id=lblType]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblType').focus();
            return false;
        }
        if (frm007_D1[i].Unit == '' || frm007_D1[i].Unit.trim().length == 0) {
            result = false;
            msg += validateMsg['NoUnitValue'] + '\n';
            $("div[id=lblUnit]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblUnit').focus();
            return false;
        }
        if (frm007_D1[i].Qty == '' || frm007_D1[i].Qty.trim().length == 0) {
            result = false;
            msg += validateMsg['NoQtyValue'] + '\n';
            $("div[id=lblQty]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblQty').focus();
            return false;
        }
        if (frm007_D1[i].Amount == '' || frm007_D1[i].Amount.trim().length == 0) {
            result = false;
            msg += validateMsg['NoAmountValue'] + '\n';
            $("div[id=lblAmount]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblAmount').focus();
            return false;
        }
        if (frm007_D1[i]['Qty'] < 1) {
            msg += (validateMsg['ApplyLessZeroValue'] + '\n');
            result = false;
            $("div[id=lblQty]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblQty').focus();
            return false;
        }
        if (frm007_D1[i]['Amount'] <= 0) {
            msg += (validateMsg['ApplyLessZeroValue'] + '\n');
            result = false;
            $("div[id=lblAmount]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#lblAmount').focus();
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
    
}
function txtcaltotalcost(val, str, el) {
    debugger;
    var realval = Number($(el).find('input').val());
    //var caseidx = Number($("#hidStation input").val()) - 1;

    //var realval = Number(val);
    //if (val != '') {
    //    if (isNaN(realval) == true) {
    //        val = "";
    //        $("div[id=txtGObj_score]").eq(caseidx).find('input').val(val);
    //        return val;
    //    }
    //}

    //var finishscore = Math.round(Number(val) * 100) / 100;
    //if (finishscore > 100) {
    //    finishscore = 100;
    //    val = 100;
    //    $("div[id=txtGObj_score]").eq(caseidx).find('input').val(finishscore);
    //}

    //$("div[id=lblObj_class]").eq(caseidx).find('span')[0].innerText = CalClass(finishscore);
    return val;
}
