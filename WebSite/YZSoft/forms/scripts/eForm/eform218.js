debugger;
var formId = "FRM218";


function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    debugger;
    //var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=DoTransaction', data['FormData']);
    var frm218 = data['FormData']['FRM218'];
    var frm218_D1 = data['FormData']['FRM218_D1'];

    var totalValue = $('#lblTotal').text();
    //TOPCO.setFormValue('FRM218', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM218', 'Total', totalValue);


    //薪資{ 類型 } -{ 計薪年月 }{ 名稱 } 薪資津貼- 202311全勤獎金
    var title = "薪資";
    var SalaryKind = frm218['SalaryKind'];
    var txtYM = frm218['YM'];
    var txtSalayrName = frm218['SalayrName'];

    var titleFolio = title + "-" + txtYM + txtSalayrName;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    return true;
}

debugger;
// 監聽所有 'div[id="txtAmt"]' 元素的值變動事件
$('div[id="txtAmt"] .yz-xform-field-ele-input').on('change', function () {
    // 執行 calculateTotal 函數
    calculateTotal();
});

// 計算總和的函數
function calculateTotal() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM218_D1');

    // 使用 jQuery 獲取元素的值
    var inputValue = $('#ext-element-50').val();
    var inputValue2 = $('#ext-element-55').val();
    // 現在，inputValue 包含該輸入框的值
    console.log(inputValue);

    var txtAmtValues = $('div[id="txtAmt"]').map(function () {
        // 將值轉換為浮點數
        return parseFloat($(this).find('.yz-xform-field-ele-input').val()) || 0;
    }).get();

    var totalAmt = txtAmtValues.reduce(function (acc, value) {
        return acc + value;
    }, 0);

    // 更新總和欄位的值
    $('#lblTotal').text(totalAmt);
}






function addD1Row() {

    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細

    // 定位到新添加的ddlCategoryId
    var newAtcToId = $('#atcTo_txt_Text').last();
    // 定位到新添加的行中的atcTo欄位
    var newAtcTo = $('#tableD1 tbody tr:last-child td:eq(2) table[id="atcTo"] input[id$="_txt_Text"]');
    //$("#atcTo_txt_Value").val() = "testok";
    //$("#atcTo_txt_Text").val() = "test的TEXT";

    $("#atcTo_txt_Value").val() = newAtcToId;
    //EX
    //var empNo = $("#atcProgramManager_txt_Value").val();
    //var empName = $("#atcProgramManager_txt_Text").val();
    calculateTotal()
}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
    calculateTotal()
}



function test() {

    //明細內自動完成特 寫法
    var $tr = $(target).parent().parent();
    var Stable = $tr.find('div#divAtcSourceData table');
    var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
    var rowd2Num = $tr.find('#gnoD2 span').html();
    var rowNum = rowd1Num + '-' + rowd2Num;
    var realId = TOPCO.resetAutoComplete(Stable, rowNum);
}

function atcSelectEmpnoOnChange(e, row, text) {



    var $table = $('#atcContractCode');
    TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項
    var empno = '';
    var cocode = '';
    //if (cocode == "" && empno == "") return;
    if (row == undefined) empno = YZSoft.LoginUser.Account; //所選的工號沒在立案人預設帶登入者
    else empno = row.EMPNO; //取得立案人工號 若是要取其他欄位就是row.欄位名稱

    if (row == undefined) cocode = YZSoft.LoginUser.CoCode;
    else cocode = row.COCODE;


    if (empno == '') return; //立案人工號為空就不繼續執行
    var cacheName = atcContractCode_txt_Text_parameter.extraParams.cacheName;
    var url = '../../Handlers/eForm106.ashx?method=GetFrom&cacheName=' + cacheName + '&empno=' + empno + '&cocode=' + cocode;
    TOPCO.ajax(url);
    div_atcContractCode.style.display = "block";

}

function validation(data) {

    var bpStation = $("#hfBpStation").val();

   
    

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm218 = data['FormData']['FRM218'];

    if (frm218['MailTypeID'] == '') { //系統種類
        msg += (validateMsg['ddlMailTypeIDValue'] + '\n');
        result = false;
    }

    



    var frm218d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm218D1b = data['FormData']['FRM218_D1'][i];
        if (frm218D1b != undefined) {
            frm218d1row = frm218D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm218d1row; i++) {

        var frm218D1 = data['FormData']['FRM218_D1'][i];



        //if (frm218D1['ToName'] == '') { //收件人
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToNameValue'] + '\n');
        //    result = false;
        //}

        //if (frm218D1['ToAddress'] == '') {//地址
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToAddressValue'] + '\n');
        //    result = false;
        //}
    }

    for (var i = 0; i < frm218d1row; i++) {
        debugger;
        var frm218D1 = data['FormData']['FRM218_D1'][i];

        //if (frm218D1['MailNumber'] == '') {//郵件號碼
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
        //    result = false;
        //}
        //if (frm218D1['SendDate'] == '') {//寄件日期
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
        //    result = false;
        //}
        //if (frm218D1['MailMoney'] != "0") { //金額
        //    if (frm218D1['MailMoney'] == "") {
        //        msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
        //        result = false;
        //    }
            
        //}
    }
    
  


    if (msg != '') alert(msg);

    return msg == '';
}


function tempRemitDept(e, row, val) {
    debugger;
    tempRemitDeptRow = row;
}

//atcExcludeDept$txt_Text

function excludeDeptChange() {
    debugger;
    if (tempRemitDeptRow === undefined) return;

    var deptno = tempRemitDeptRow['DEPTNO'];
    var deptabbv = tempRemitDeptRow['DEPTABBV'];
    var empno = tempRemitDeptRow['EMPNO'];
    var empnamec = tempRemitDeptRow['EMPNAMEC'];
    

    var grid = agent.findGridFromTableName('', 'FRM218_D1');
    var index = grid.Blocks.length - 1;

    grid.appendBlock(0);
    index++;

    grid.Blocks[index].Eles[1].setValue(deptno);
    grid.Blocks[index].Eles[2].setValue(deptabbv);
    grid.Blocks[index].Eles[3].setValue(empno);
    grid.Blocks[index].Eles[4].setValue(empnamec);
    

    $('#atcRemitDept').find('input').val('');
    calculateTotal()
}

function removeD1(obj) {
    debugger;
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    var grid = agent.findGridFromTableName('', 'FRM218_D1');
}
function rblSalaryKindIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}