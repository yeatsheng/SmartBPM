debugger;
var formId = "FRM218";

function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=DoTransaction', data['FormData']);
    var frm218 = data['FormData']['FRM218'];
    var frm218_D1 = data['FormData']['FRM218_D1'];

    var totalValue = $('#lblTotal').text();
    TOPCO.setFormValue('FRM218', 'DestinationUserB', resultData.DestinationUserB);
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

function approveDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;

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

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
    calculateTotal()
}

function delD1RowONCE() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM218_D1');
    var element36 = document.getElementById('ext-element-37');
    if (element36) {
        // 使用 closest 方法找到最接近的包含 span 的父元素
        var parentElement = element36.closest('tr');

        // 確認找到了包含 span 的父元素再取得 span 元素
        if (parentElement) {
            var spanElement = parentElement.querySelector('span');

            // 確認找到了 span 元素再取得其值
            if (spanElement) {
                var no = spanElement.textContent;
                grid.deleteBlocks(no - 1, 1);//刪除該行資料列

            }
        }
    }
}


function validation(data) {

    var bpStation = $("#hfBpStation").val();

   
    

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm218 = data['FormData']['FRM218'];

    debugger;
    if (frm218['YM'] == '') {
        msg += (validateMsg['txtYMValue'] + '\n');
        result = false;
    }
    else {
        // 使用正則表達式檢查是否符合 YYYYMM 格式
        var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;

        if (!regex.test(frm218['YM'])) {
            //msg += ('請輸入有效的YYYYMM格式\n');
            msg += (validateMsg['txtYMERROR'] + '\n');
            result = false;
        }
        //return true;
    }
    if (frm218['SalaryKindId'] == '') {
        msg += (validateMsg['rblSalaryKindIdValue'] + '\n');
        result = false;
    }
 
    if (frm218['SalayrName'] == '') {
        msg += (validateMsg['txtSalayrNameValue'] + '\n');
        result = false;
    }
    else{
        // 使用正則表達式檢查是否包含特殊字元
        var regex = /[\\\/:*?"<>|]/;

        if (regex.test(frm218['SalayrName'])) {
            //msg += ('名稱不可包含下列字元: \\ / : * ? " < > |\n');
            msg += (validateMsg['SalayrNameERROR'] + '\n');

            result = false;
        }
        //return true;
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


    //1207新增下拉選項顯示字樣
    var txtValueElement = document.getElementById("atcRemitDept_txt_Text");//顯示
    if (txtValueElement) {
        txtValueElement.value = row.EMPNAMEC + "-" + row.DEPTABBV;
    }

    //刪除明細空白


}

//atcExcludeDept$txt_Text

function excludeDeptChange() {
    debugger;
    delD1RowONCE();//刪除起始明細第一行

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

    var inputTempAmtValue = $('#ext-element-20').val();
    grid.Blocks[index].Eles[5].setValue(inputTempAmtValue);//塞入金額

    $('#ext-element-20').val('');//金額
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

function checkd1Value() {
    debugger;
    alert('checkd1Value 函數被觸發了！');
}