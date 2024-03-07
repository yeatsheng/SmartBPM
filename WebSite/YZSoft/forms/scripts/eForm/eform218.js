var formId = "FRM218";

function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    var msg = '';
    var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];

    var result = true; // 請確保在使用 result 前先進行定義

    var frm218_D1 = data['FormData']['FRM218_D1'];
    for (var i = 0; i < frm218_D1.length; i++) {
        var remitEmpName = frm218_D1[i]['RemitEmpName'];
        var remitEmpNo = frm218_D1[i]['RemitEmpNo'];
        var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + remitEmpNo + '&cocode=' + cocodeVal);
        var empName = resultData.EmpName;

        if (remitEmpName !== empName) {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check1error'] + '\n');
            result = false;
        }

        var remitDeptNo = frm218_D1[i]['RemitDeptNo'];
        var remitDept = frm218_D1[i]['RemitDept'];
        var resultData1 = TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetDeptName&newcocode=' + remitDeptNo + '&cocode=' + cocodeVal);
        var deptName = resultData1.DeptName;
        if (deptName == "") {//新增檢查登入公司別與匯入d1明細的部門是否符合
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check3error'] + '\n');
            result = false;
        }
        else if (remitDept !== deptName) {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check2error'] + '\n');
            result = false;
        }
        else {

        }
    }
    

    if (msg != '') {
        alert(msg);
        return false;
    }

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=DoTransaction', data['FormData']);
    var frm218 = data['FormData']['FRM218'];
    var frm218_D1 = data['FormData']['FRM218_D1'];

    
    var totalValue = $('#lblTotal').text();
    TOPCO.setFormValue('FRM218', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM218', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM218', 'Total', totalValue);


    //薪資{ 類型 } -{ 計薪年月 }{ 名稱 } 薪資津貼- 202311全勤獎金
    var title = "薪資";
    var SalaryKind = frm218['SalaryKind'];
    var txtYM = frm218['YM'];
    var txtSalayrName = frm218['SalayrName'];

    var titleFolio = title + SalaryKind + "-" + txtYM + txtSalayrName;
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


    //var txtAmtValues = $('div[id="txtAmt"]').map(function () {
    //    // 獲取值
    //    var value = $(this).find('.yz-xform-field-ele-input').val();

    //    // 檢查是否是有效的整數
    //    if (/^\d+$/.test(value)) {
    //        // 轉換為浮點數
    //        return parseFloat(value);
    //    } else {
    //        // 非有效整數，可能需要進行其他處理，這裡暫時設為0
    //        return 0;
    //    }
    //}).get();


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



//function validation(data, validateMsg) {

//    var bpStation = $("#hfBpStation").val();
//    var result = true; // 宣告 result 變數
   
//    if (validateMsg === undefined) return true;

//    var msg = '';
//    var frm218 = data['FormData']['FRM218'];

//    debugger;
//    if (frm218['YM'] == '') {
//        msg += (validateMsg['txtYMValue'] + '\n');
//        result = false;
//    }
//    else {
//        // 使用正則表達式檢查是否符合 YYYYMM 格式
//        var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;

//        if (!regex.test(frm218['YM'])) {
//            //msg += ('請輸入有效的YYYYMM格式\n');
//            msg += (validateMsg['txtYMERROR'] + '\n');
//            result = false;
//        }
//        //return true;
//    }
//    if (frm218['SalaryKindId'] == '') {
//        msg += (validateMsg['rblSalaryKindIdValue'] + '\n');
//        result = false;
//    }
 
//    if (frm218['SalayrName'] == '') {
//        msg += (validateMsg['txtSalayrNameValue'] + '\n');
//        result = false;
//    }
//    else{
//        // 使用正則表達式檢查是否包含特殊字元
//        var regex = /[\\\/:*?"<>|]/;

//        if (regex.test(frm218['SalayrName'])) {
//            //msg += ('名稱不可包含下列字元: \\ / : * ? " < > |\n');
//            msg += (validateMsg['SalayrNameERROR'] + '\n');

//            result = false;
//        }
//        //return true;
//    }


//    var frm218 = data['FormData']['FRM218'];

//    var frm218d1row = '';
//    for (var i = 0; i < 1000; i++) {
//        var frm218D1b = data['FormData']['FRM218_D1'][i];
//        if (frm218D1b != undefined) {
//            frm218d1row = frm218D1b['RelationRowGuid'];
//        }
//    }

//    for (var i = 0; i < frm218d1row; i++) {
//        var frm218D1 = data['FormData']['FRM218_D1'][i];

//        if (frm218D1['RemitDeptNo'] == '') {
//            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptNoValue'] + '\n');
//            result = false;
//        }

//        if (frm218D1['RemitDept'] == '') {
//            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptValue'] + '\n');
//            result = false;
//        }
//        if (frm218D1['RemitEmpNo'] == '') {
//            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNoValue'] + '\n');
//            result = false;
//        }
//        if (frm218D1['RemitEmpName'] == '') {
//            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNameValue'] + '\n');
//            result = false;
//        }
//        if (frm218D1['Amt'] == '') {
//            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtAmtValue'] + '\n');
//            result = false;
//        }
//    }

//    if (msg != '') alert(msg);

//    return result; // 回傳 result 變數

//}

function validation(data, validateMsg) {
    var result = true;
    var msg = '';
    var frm218d1row = data['FormData']['FRM218_D1'].length;

    for (var i = 0; i < frm218d1row; i++) {
        var frm218D1 = data['FormData']['FRM218_D1'][i];
        var serialNumber = parseInt(i + 1);

        if (frm218D1['RemitDeptNo'] == '') {
            msg += formatErrorMessage(serialNumber, validateMsg['txtRemitDeptNoValue']);
            result = false;
        }

        if (frm218D1['RemitDept'] == '') {
            msg += formatErrorMessage(serialNumber, validateMsg['txtRemitDeptValue']);
            result = false;
        }

        if (frm218D1['RemitEmpNo'] == '') {
            msg += formatErrorMessage(serialNumber, validateMsg['txtRemitEmpNoValue']);
            result = false;
        }

        if (frm218D1['RemitEmpName'] == '') {
            msg += formatErrorMessage(serialNumber, validateMsg['txtRemitEmpNameValue']);
            result = false;
        }

        if (frm218D1['Amt'] == '') {
            msg += formatErrorMessage(serialNumber, validateMsg['txtAmtValue']);
            result = false;
        }
    }

    if (msg != '') {
        displayErrorMessages(msg);
        return false;
    }

    return result;
}

function formatErrorMessage(serialNumber, msg) {
    return '序號:' + serialNumber + ' ' + msg + '\n';
}

function displayErrorMessages(msg) {
    // 在這裡，你可以根據你的需求顯示錯誤訊息，這僅是一個簡單的範例
    alert(msg);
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

    calculateTotal();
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

function ADDExcelChoose() {
    debugger;

    // 使用类名选择元素
    var excelDataImportButtons = document.getElementsByClassName('yz-xform-field-excelimportbutton');

    // 检查是否有匹配的元素
    if (excelDataImportButtons.length > 0) {
        // 假设您想要选择第一个匹配的元素
        var excelDataImportButton = excelDataImportButtons[0];

        // 调用 click 方法
        //excelDataImportButton.click();

        // 监听 ExcelDataImportButton 的 click 事件
        excelDataImportButton.addEventListener('click', function () {
            // 在 click 事件触发后执行额外的检查明细欄位的函数
            //checkDetails();
        });

        // 调用 click 方法
        excelDataImportButton.click();

    } else {
        alert("找不到 ExcelDataImportButton 物件");
    }
}


