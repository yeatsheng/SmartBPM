var formId = "FRM216";
$(document).ready(function () { 

});

function DoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    //var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm216.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM216', 'DestinationUserD', resultData.DestinationUserD);
    

    //if (bpStation === "") {
    //    TOPCO.setFormValue('FRM216', 'DestinationUserB', resultData.cosignusers);
    //}


    return true;
}


function validation(data) {
    debugger;
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm216 = data['FormData']['FRM216'];

    //if (frm216['AttachList'] == '') {
    //    msg += (validateMsg['AttachListValue'] + '\n');
    //    result = false;
    //}



    //if (frm216['SBuisnessTripDate'] == '') {
    //    msg += (validateMsg['dptSBuisnessTripDateValue'] + '\n');
    //    result = false;
    //}

    
  

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}


//function formatTripDate(dateValue) {
//    var date = new Date(dateValue);
//    var year = date.getFullYear();
//    var month = String(date.getMonth() + 1).padStart(2, '0');
//    var day = String(date.getDate()).padStart(2, '0');
//    return year + '/' + month + '/' + day;
//}

////格式化日期字串為yyyy-MM-dd
//function formatInputDate(date) {
//    var year = date.getFullYear();
//    var mon = date.getMonth() + 1;
//    var day = date.getDate();

//    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
//}
//function GetFormatDate(val, stre, el) {
//    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
//    return false;
//}
////ex
//function SystemValueChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    return true;
//}

function ProdCompanyIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ProdDeptIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function MatSourceIDValueChange(val, e, target) {
    debugger;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function AquaProdCASReqIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PriceUnitIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PrepFoodCASReqIDValueChange(val, e, target) {
    //先去取得代工or加工

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustMatIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ProdTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustLabelIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function EightNutriValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SalesTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function InnerBagMatValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function TrayValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function LabelTypeIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function QtyOrPackIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ForeignPackMatIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ForeignLabelIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ReqPriceUnitIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RawTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CustTempZoneIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//測試chhk傳值AquaProd
function AquaProdValueChange(val, e, target) {//水產
    debugger;
    const chkOEM = document.getElementById("ext-26");//代工
    const chkprocessing = document.getElementById("ext-27");//加工
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    //水產不可有調理
    if (val == "1" && chkPrepFood.checked) {
        var checkboxalert = valueText["checkboxalert"];
        chkAquaProd.checked = false;
        alert(checkboxalert);
        return false;
    }

    if (chkOEM.checked && val == "1") {//水產 代工
        //沒有需要開啟的div
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";

    }
    else if (chkprocessing.checked && val == "1") {//水產 加工
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function PrepFoodValueChange(val, e, target) {//調理
    debugger;
    const chkOEM = document.getElementById("ext-26");//代工
    const chkprocessing = document.getElementById("ext-27");//加工
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    //選調理品檢查不可有水產品
    if (val == "1" && chkAquaProd.checked) {
        var checkboxalert = valueText["checkboxalert"];
        chkPrepFood.checked = false;
        alert(checkboxalert);
        
        return false;
    }

    if (chkOEM.checked && val == "1") {//調理 代工
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
    }
    else if (chkprocessing.checked && val == "1") {//調理 加工
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";

    } else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function OEMValueChange(val, e, target) {//代工
    debugger;
    // 取得需求類別框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkOEM = document.getElementById("ext-26");//代工
    const chkprocessing = document.getElementById("ext-27");//加工

    if (chkAquaProd.checked && val == "1" && chkprocessing.checked) {//水產 代工 加工
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (chkPrepFood.checked && val == "1" && chkprocessing.checked) {//調理 代工 加工
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
    }
    else if (chkAquaProd.checked && val == "1") {//水產 代工
        //沒有需要開啟的div
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        /*$("#div_change1,#div_change2,#div_change3,#div_change21,#div_change31,#div_change32,#div_change33").hide();*/
    }
    else if (chkPrepFood.checked && val == "1") {//調理 代工
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";

    }
    else { 
    }

    if (chkPrepFood.checked && val == "" && chkprocessing.checked) {//調理 + 代工val=空 檢查加工=1
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (chkprocessing.checked == false && val == "") {//加工=空 代工=空
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else {
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function processingValueChange(val, e, target) {//加工
    debugger;
    // 获取复选框元素
    const chkAquaProd = document.getElementById("ext-24");//水產
    const chkPrepFood = document.getElementById("ext-25");//調理
    const chkOEM = document.getElementById("ext-26");//代工
    const chkprocessing = document.getElementById("ext-27");//加工

    if (chkPrepFood.checked && val == "1" && chkOEM.checked) {//調理 加工 代工
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
    }
    else if (chkAquaProd.checked && val == "1") {//水產 加工
        document.getElementById("div_change1").style.display = "block";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (chkPrepFood.checked && val == "1") {//調理 加工
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "block";
        document.getElementById("div_change21").style.display = "block";

    }
    else {

    }

    if (chkPrepFood.checked && val == "" && chkOEM.checked) {//調理 + 加工val=空 檢查代工=1
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "block";
        document.getElementById("div_change31").style.display = "block";
        document.getElementById("div_change32").style.display = "block";
        document.getElementById("div_change33").style.display = "block";
    }
    else if (chkAquaProd.checked && val == "" && chkOEM.checked) {//水產 加工val=空 檢查代工=1
        //全部隱藏 水產+代工 沒東西
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else if (val == "" && chkOEM.checked == false) {//加工=空 代工=空
        debugger;
        document.getElementById("div_change1").style.display = "none";
        document.getElementById("div_change2").style.display = "none";
        document.getElementById("div_change21").style.display = "none";
        document.getElementById("div_change3").style.display = "none";
        document.getElementById("div_change31").style.display = "none";
        document.getElementById("div_change32").style.display = "none";
        document.getElementById("div_change33").style.display = "none";
    }
    else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function addD1Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

function addD2Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D2');
    grid.appendBlock(0);
}

function delD2Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D2');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD3Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D3');
    grid.appendBlock(0);
}

function delD3Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D3');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD4Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D4');
    grid.appendBlock(0);
}

function delD4Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D4');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}
function addD5Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D5');
    grid.appendBlock(0);
}

function delD5Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM216_D5');
    var $btn = $(obj);
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());
    grid.deleteBlocks(no - 1, 1);
}