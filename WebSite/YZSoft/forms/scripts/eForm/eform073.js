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
            // PurchasetAmount.eq(i).val('');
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
    // $("#lblDeferNote5sign1 input").val()
//    $("label[name='lblDeferNoteEnd']")[0].innerText=" 〕。";
    //var grid = agent.findGridFromTableName('', 'FRM077_D1');//取得BPM明細物件
    //var count = grid.Blocks.length;
    //if (count > 1) {
    //    let title = $("th[id=DelD1ItemTitle]");
    //    title.show();
    //    let item = $("td[name=DelD1Item]");
    //    var rows = item.length;
    //    for (var i = 0; i < rows; i++) {
    //        item.eq(i).show();
    //    }
    //    let additem = $("td[id=AddD1Item]");
    //    additem.attr("colspan", 4)
    //}
    //var now = new Date();
    //var Today = formatInputDate(now);
    //if ($("#dtpSbookingDate input").val() == "") {
    //    $("#dtpSbookingDate input").val(Today);
    //}
    //if ($("#dtpEbookingDate input").val() == "") {
    //    $("#dtpEbookingDate input").val(Today);
    //}
    //var Sbookingtime = agent.FormTablesByName.FRM077.Rows[0].Sbookingtime;
    //if (typeof (Sbookingtime) != "undefined") {
    //    var SbookingtimeTemp = Sbookingtime.split(":");
    //    var countH = $("#txt2SbookingtimeH select")[0].length;
    //    for (var i = 0; i < countH; i++) {
    //        if ($("#txt2SbookingtimeH select").get(0).options[i].text == SbookingtimeTemp[0]) {
    //            $("#txt2SbookingtimeH select").get(0).options[i].selected = true;
    //        }
    //    }
    //    var countM = $("#txt2SbookingtimeM select")[0].length;
    //    for (var i = 0; i < countM; i++) {
    //        if ($("#txt2SbookingtimeM select").get(0).options[i].text == SbookingtimeTemp[1]) {
    //            $("#txt2SbookingtimeM select").get(0).options[i].selected = true;
    //        }
    //    }
        
    //}
    
    //var Ebookingtime = agent.FormTablesByName.FRM077.Rows[0].Ebookingtime;
    //if (typeof (Ebookingtime) != "undefined") {
    //    var EbookingtimeTemp = Ebookingtime.split(":");
    //    var countH = $("#txt2EbookingtimeH select")[0].length;
    //    for (var i = 0; i < countH; i++) {
    //        if ($("#txt2EbookingtimeH select").get(0).options[i].text == EbookingtimeTemp[0]) {
    //            $("#txt2EbookingtimeH select").get(0).options[i].selected = true;
    //        }
    //    }
    //    var countM = $("#txt2EbookingtimeM select")[0].length;
    //    for (var i = 0; i < countM; i++) {
    //        if ($("#txt2EbookingtimeM select").get(0).options[i].text == EbookingtimeTemp[1]) {
    //            $("#txt2EbookingtimeM select").get(0).options[i].selected = true;
    //        }
    //    }

    //}
  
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
    //var SbookingDateTemp = new Date(agent.FormTablesByName.FRM077.Rows[0].SbookingDate);
    //var SbookingDate = formatInputDate(SbookingDateTemp);
    //$("div[id=lblSbookingDate]").find('span')[0].innerText = SbookingDate;
    //var EbookingDateTemp = new Date(agent.FormTablesByName.FRM077.Rows[0].EbookingDate);
    //var EbookingDate = formatInputDate(EbookingDateTemp);
    //$("div[id=lblEbookingDate]").find('span')[0].innerText = EbookingDate;

    //var d1length = agent.FormTablesByName.FRM077_D1.Rows.length;
    //for (var i = 0; i < d1length; i++) {
    //    var ScheduleDateTemp = new Date(agent.FormTablesByName.FRM077_D1.Rows[i].ScheduleDate);
    //    var ScheduleDate = formatInputDate(ScheduleDateTemp);
    //    $("div[id=lblScheduleDate]").eq(i).find('span')[0].innerText = ScheduleDate;
    //}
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
    //////////
    var Total = numeral(0);
    var SalarySupportTotal = numeral(0);
    var grid = agent.findGridFromTableName('', 'FRM073_D1');//取得BPM明細物件
    var count = grid.rows.length;// agent.FormTablesByName['FRM073_D1'].Rows.length;
    for (var i = 0; i < count; i++) {
        if (grid.Blocks[i].Eles[4].getValue() == "") {
            grid.Blocks[i].Eles[6].setValue('0');
        }
        else {
            var realval = Number(grid.Blocks[i].Eles[4].getValue());
            if (isNaN(realval) == true || realval < 0) {
            alert(validateMsg['NoNumPurchasetAmountValue'] + '\n');
                grid.Blocks[i].Eles[4].setValue('0');
            return;
            }
        }
        var PurchasetAmountValue = Number(grid.Blocks[i].Eles[4].getValue());
        var ProductPriceValue = Number(grid.Blocks[i].Eles[3].getValue());

        grid.Blocks[i].Eles[6].setValue((ProductPriceValue * PurchasetAmountValue).toString());

        Total.add(Number(grid.Blocks[i].Eles[6].getValue()));
    }
    PurchaseTotalAmount.text(Total.value());
    SubsidySupport.text(Total.value());
    if (Number(AmountRemain.text()) < Number(PurchaseTotalAmount.text())) {
        SubsidySupport.text(AmountRemain.text());
    }
    SalarySupportTotal.add(Number(PurchaseTotalAmount.text()));
    SalarySupportTotal.add(-Number(SubsidySupport.text()));
    SalarySupport.text(SalarySupportTotal.value());



    //////////
    ////var ProductPrice = $("div[name=ProductPrice] span");
    ////var PurchasetAmount = $("div[name=PurchasetAmount] input");
    ////var PurchasetTotal = $("div[name=PurchasetTotal] span");

    ////var rows = PurchasetAmount.length;
    ////var Total = numeral(0);
    ////var SalarySupportTotal = numeral(0);
    ////for (var i = 0; i < rows; i++) {
    ////    if (!PurchasetAmount.eq(i).val()) {
    ////        PurchasetTotal.eq(i).text('0');
    ////        continue;
    ////    }
    ////    else {
    ////        var realval = Number(PurchasetAmount.eq(i).val());
    ////    if (isNaN(realval) == true || realval < 0) {
    ////        alert(validateMsg['NanPurchasetAmountValue'] + '\n');
    ////        PurchasetAmount.eq(i).val('');
    ////        return;
    ////    }
    ////    }
    ////    var PurchasetAmountValue = Number(PurchasetAmount.eq(i).val());
    ////    var ProductPriceValue = Number(ProductPrice.eq(i).text());
        
    ////    PurchasetTotal.eq(i).text(ProductPriceValue * PurchasetAmountValue);
    ////    Total.add(Number(PurchasetTotal.eq(i).text()));
       
    ////}
    ////PurchaseTotalAmount.text(Total.value());
    ////SubsidySupport.text(Total.value());
    ////if (Number(AmountRemain.text()) < Number(PurchaseTotalAmount.text())) {
    ////    SubsidySupport.text(AmountRemain.text());
    ////}
    ////SalarySupportTotal.add(Number(PurchaseTotalAmount.text()));
    ////SalarySupportTotal.add(-Number(SubsidySupport.text()));

   
    
    ////SalarySupport.text(SalarySupportTotal.value());
}
function ApplyHandle(tempData) {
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
