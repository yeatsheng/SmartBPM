$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
function applyDoTransaction(data,state) {
    debugger;

    if (!validationD1(data)) return false;

    TOPCO.tempData = data;
    if (state == 0) {
        return true;
    }
    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM073', key, val);
        }
    }

    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM073', key, val);
        }
    }

    return true;
}

function validationD1(data) {
    var result = false;
    var msg = '';
    var frm073 = data['FormData']['FRM073'];
    var frm073_D1 = data['FormData']['FRM073_D1'];

    var SalarySupport = $("#lblSalarySupport span");//薪資扣款金額
    $("label[id=lblNumTitle]").removeClass('font-red');
    var Type = ["D0", "D7", "D9"];
    for (let i = 0; i < Type.length; i++) {
        if (Number(SalarySupport.text()) > 0 && $("#ddlData_Type select").val() == Type[i]) {
            alert(validateMsg['NoSalarySupportValue'] + "[" + $("#ddlData_Type").find('select option:selected').text() +"]" + validateMsg['NoSalarySupport2Value']+ '\n');
            return false;
        }
    }

    for (var i = 0; i < frm073_D1.length; i++) {
        if (frm073_D1[i].PurchasetAmount != '' || frm073_D1[i].PurchasetAmount.trim().length > 0) {
            result = true;
            break;
        }
    }
    if (!result) {
        msg += validateMsg['NoPurchasetAmountValue'] + '\n';
        if (msg != '') alert(msg);
        $("label[id=lblNumTitle]").addClass('font-red');
        return false;
    }
    return true;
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
    if ($("#hidEffectDate input").val() == "") {
        $("#hidEffectDate input").val($("#lblEffectDateTemp span")[0].innerText);
    }
    else {
        $("#lblEffectDateTemp span")[0].innerText = $("#hidEffectDate input").val();
    }
    var DeferNote2 = $("#lblDeferNote2")[0].innerText + '〔' + $("#hidNote2Link input").val() + '〕。';
    $("#lblDeferNote2")[0].innerHTML = DeferNote2.replace($("#hidNote2Link input").val(), '<a href=' + $("#hidNote2Url input").val() + '>' + $("#hidNote2Link input").val() + '</a>');
    var DeferNote3 = $("#lblDeferNote3")[0].innerText + '〔' + $("#hidNote3Link input").val() + '〕。';
    $("#lblDeferNote3")[0].innerHTML = DeferNote3.replace($("#hidNote3Link input").val(), '<a href=' + $("#hidNote3Url input").val() + '>' + $("#hidNote3Link input").val() + '</a>');
    var DeferNote4 = $("#lblDeferNote4")[0].innerText + '〔' + $("#hidNote4Link input").val() +'〕。';
    $("#lblDeferNote4")[0].innerHTML = DeferNote4.replace($("#hidNote4Link input").val(), '<a href=' + $("#hidNote4Url input").val() + '>' + $("#hidNote4Link input").val()+ '</a>');

    var DeferNote5 = $("#lblDeferNote5")[0].innerText + '〔' + $("#hidNote5Link input").val() + '〕。';
    $("#lblDeferNote5")[0].innerHTML = DeferNote5.replace($("#hidNote5Link input").val(), '<a href=' + $("#hidNote5Url input").val() + '>' + $("#hidNote5Link input").val() + '</a>');

    InitData_Type();
}

function ApproveShowUI() {
    debugger;
    $("#lblEffectDateTemp span")[0].innerText = $("#hidEffectDate input").val();

    var DeferNote2 = $("#lblDeferNote2")[0].innerText + '〔' + $("#hidNote2Link input").val() + '〕。';
    $("#lblDeferNote2")[0].innerHTML = DeferNote2.replace($("#hidNote2Link input").val(), '<a href=' + $("#hidNote2Url input").val() + '>' + $("#hidNote2Link input").val() + '</a>');
    var DeferNote3 = $("#lblDeferNote3")[0].innerText + '〔' + $("#hidNote3Link input").val() + '〕。';
    $("#lblDeferNote3")[0].innerHTML = DeferNote3.replace($("#hidNote3Link input").val(), '<a href=' + $("#hidNote3Url input").val() + '>' + $("#hidNote3Link input").val() + '</a>');
    var DeferNote4 = $("#lblDeferNote4")[0].innerText + '〔' + $("#hidNote4Link input").val() + '〕。';
    $("#lblDeferNote4")[0].innerHTML = DeferNote4.replace($("#hidNote4Link input").val(), '<a href=' + $("#hidNote4Url input").val() + '>' + $("#hidNote4Link input").val() + '</a>');

    var DeferNote5 = $("#lblDeferNote5")[0].innerText + '〔' + $("#hidNote5Link input").val() + '〕。';
    $("#lblDeferNote5")[0].innerHTML = DeferNote5.replace($("#hidNote5Link input").val(), '<a href=' + $("#hidNote5Url input").val() + '>' + $("#hidNote5Link input").val() + '</a>');
   
}

function Data_TypeValueChange(val, e, target) {
    debugger;
    var PurchaseTotalAmount = $("#lblPurchaseTotalAmount span");//總購買金額
    var SubsidySupport = $("#lblSubsidySupport span");//福利金補助金額
    var SalarySupport = $("#lblSalarySupport span");//薪資扣款金額

    PurchaseTotalAmount.text('0');
    SalarySupport.text('0');
    SubsidySupport.text('0');

    var ProductInfo = {
        cocode:$("#uceFormHeader_hidCoCode input").val(),
        data_type:val,
    };

    var resultData =TOPCO.ajax('../../Handlers/eForm073.ashx?method=GetProduct', ProductInfo);
    var grid = agent.findGridFromTableName('', 'FRM073_D1');//取得BPM明細物件
    grid.clearBlocks();
    for (let i = 0; i < resultData.length; i++) {     
        grid.appendBlock(0);//增加一行明細
        grid.Blocks[i].Eles[1].setValue(resultData[i]['ProductNo']);
        grid.Blocks[i].Eles[2].setValue(resultData[i]['ProductName']);
        grid.Blocks[i].Eles[3].setValue(resultData[i]['ProductPrice']);
        grid.Blocks[i].Eles[6].setValue('0');
    }
    return $(target).parent().find('select option:selected').text();
}
function InitData_Type() {
    debugger;
    if (agent.FormTablesByName['FRM073_D1'].Rows.length <= 0) {
        let ProductInfo = {
            cocode: $("#uceFormHeader_hidCoCode input").val(),
            data_type: $("#ddlData_Type select").val(),
        };
        let resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=GetProduct', ProductInfo);
        let grid = agent.findGridFromTableName('', 'FRM073_D1');//取得BPM明細物件
        grid.clearBlocks();
        for (let i = 0; i < resultData.length; i++) {
            grid.appendBlock(0);//增加一行明細
            grid.Blocks[i].Eles[1].setValue(resultData[i]['ProductNo']);
            grid.Blocks[i].Eles[2].setValue(resultData[i]['ProductName']);
            grid.Blocks[i].Eles[3].setValue(resultData[i]['ProductPrice']);
            grid.Blocks[i].Eles[6].setValue('0');
        }
        $("#hidData_TypeName input").val($("#ddlData_Type option:selected").text());
    }
   
}
function CalItemCost(val, str, el) {
    debugger;
    
    var PurchaseTotalAmount = $("#lblPurchaseTotalAmount span");//總購買金額
    var SubsidySupport = $("#lblSubsidySupport span");//福利金補助金額
    var AmountRemain = $("#lblAmountRemain span");//年度剩餘額度
    var SalarySupport = $("#lblSalarySupport span");//薪資扣款金額
    var ProductPrice = $("div[name=ProductPrice] span");//單價
    var PurchasetAmount = $("div[name=PurchasetAmount] input");//數量
    var PurchasetTotal = $("div[name=PurchasetTotal] span");//金額
    
    var rows = ProductPrice.length;
    var Total = numeral(0);
    var SalarySupportTotal = numeral(0);
     
    for (var i = 0; i < rows; i++) {
       
        if (PurchasetAmount.eq(i).val() == "") {
            PurchasetTotal.eq(i).text('0');
        }
        else {
            let realval = Number(PurchasetAmount.eq(i).val());
            if (isNaN(realval) == true || realval < 0) {
                alert(validateMsg['NoNumPurchasetAmountValue'] + '\n');
                PurchasetAmount.eq(i).val('0');
                return;
            }
        }

        var PurchasetAmountValue = Number(PurchasetAmount.eq(i).val());
        var ProductPriceValue = Number(ProductPrice.eq(i).text());
        PurchasetTotal.eq(i).text((ProductPriceValue * PurchasetAmountValue).toString());
        Total.add(Number(PurchasetTotal.eq(i).text()));
    }
    PurchaseTotalAmount.text(Total.value());
    SubsidySupport.text(Total.value());
    if (Number(AmountRemain.text()) < Number(PurchaseTotalAmount.text())) {
        SubsidySupport.text(AmountRemain.text());
    }
    SalarySupportTotal.add(Number(PurchaseTotalAmount.text()));
    SalarySupportTotal.add(-Number(SubsidySupport.text()));
    SalarySupport.text(SalarySupportTotal.value());
}
function ApplyHandle(tempData,data) {
    debugger;
    tempData['FormData'].APP_EFORM_COMMON.FormInstID = data.SN;
    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=ApplyHandle', tempData['FormData']);
    if (resultData.SetDestination == "") {
        return false;
    }
    return true;
}
function ApproveHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=ApproveHandle', tempData['FormData']);
    if (resultData.UpdateDestination == "") {
        return false;
    }
    return true;
}
