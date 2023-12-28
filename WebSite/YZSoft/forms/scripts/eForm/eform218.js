debugger;
var formId = "FRM218";

function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    //if (!d1Check(data)) return false; // 如果 d1Check 返回 false，直接跳出

    //if (!d1Check(data)) {
    //    return false; // 如果 d1Check 返回 false，直接跳出
    //}

    //if (!d1CheckTest(data)) return false; // 如果 d1Check 返回 false，直接跳出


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

        if (frm218D1['RemitDeptNo'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptNoValue'] + '\n');
            result = false;
        }

        if (frm218D1['RemitDept'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptValue'] + '\n');
            result = false;
        }
        if (frm218D1['RemitEmpNo'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNoValue'] + '\n');
            result = false;
        }
        if (frm218D1['RemitEmpName'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNameValue'] + '\n');
            result = false;
        }
        if (frm218D1['Amt'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtAmtValue'] + '\n');
            result = false;
        }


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

setInterval(function () {
    calculateTotal();
}, 1000);






//fetchData(function (data) {
//    debugger;
//    // 異步操作完成後的回調
//    // 處理數據...
//    location.reload(); // 重整畫面
//});

//calculateTotal(function (data) {
//    debugger;
//    // 異步操作完成後的回調
//    // 處理數據...
//    location.reload(); // 重整畫面
//});



function checkDetails() {
    debugger;

    // 獲取包含所有行的父容器
    var gridContainer = document.querySelector('.x-grid-item-container');

    // 獲取所有行
    var rows = gridContainer.querySelectorAll('.x-grid-row');

    // 遍歷每一行
    for (var i = 0; i < rows.length; i++) {
        var row = rows[i];

        // 獲取行中的每一個單元格
        var cells = row.querySelectorAll('.x-grid-cell-inner');

        // 遍歷每一個單元格
        for (var j = 0; j < cells.length; j++) {
            var cell = cells[j];

            // 檢查單元格內容是否為空
            if (cell.textContent.trim() === '') {
                alert('第 ' + (i + 1) + ' 行的第 ' + (j + 1) + ' 列有空值');
                // 在這裡可以進行進一步的處理
            }
        }
    }
}

function check() {
    debugger;
    // 獲取確定按鈕元素
    var confirmButton = document.getElementById('button-1043');

    // 添加點擊事件監聽器
    confirmButton.addEventListener('click', function () {
        debugger;
        // 在點擊確定按鈕後執行 checkDetails 函數
        checkDetails();
    });
}


//async function d1Check(data) {
//    debugger;

//    if (validateMsg === undefined) return true;

//    var msg = '';
//    var frm218 = data['FormData']['FRM218'];
//    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
//    var frm218d1row = '';
//    for (var i = 0; i < 1000; i++) {
//        var frm218D1b = data['FormData']['FRM218_D1'][i];
//        if (frm218D1b != undefined) {
//            frm218d1row = frm218D1b['RelationRowGuid'];
//        }
//    }

//    for (var i = 0; i < frm218d1row; i++) {

//        var frm218D1 = data['FormData']['FRM218_D1'][i];

//        // 1219新增-工號撈取姓名 比較系統姓名與excel
//        if (frm218D1['RemitEmpNo'] != '') {
//            let resultdata = await TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + frm218D1['RemitEmpNo']);
//            var remitEmpName = resultdata.EmpName;//系統性名

//            if (frm218D1['RemitEmpName'] != remitEmpName) {
//                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check1error'] + '\n');
//            }
//        }
//        debugger;
//        // 1219新增-比較系統部門與excel
//        if (frm218D1['RemitDeptNo'] != '') {
//            //var cocode222 = "";
//            //cocode222 = APP_EFOR_COMMON.CoCode;

//            // url: '../../Handlers/eForm049.ashx?method=GetEmpData&CoCode=' + cocode + '&EmpNo=' + empno,

//            /*let resultdata = await TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetDeptName&newcocode=' + frm218D1['RemitDeptNo']);*/
//            let DeptNameresultdata = await TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetDeptName&RemitDeptNo=' + frm218D1['RemitDeptNo'] + '&cocode=' + APP_EFORM_COMMON['Cocode']);
//            var RemitDept = DeptNameresultdata.DeptName;

//            if (frm218D1['RemitDept'] != RemitDept) {
//                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check2error'] + '\n');
//            }
//        }
//    }

//    //if (msg != '') alert(msg);

//    //return false;
//    debugger;
//    if (msg != '') {
//        alert(msg);
//        return false;
//    }
//    else {
//        return true; // 如果 msg 為空，返回 true
//    }


//}

function d1CheckTest(data) {
    //var cocode = row.COCODE;
    //var empno = row.EMPNO;
    debugger;
    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=DoTransaction', data['FormData']);
    var frm218 = data['FormData']['FRM218'];
    var frm218_D1 = data['FormData']['FRM218_D1'];


    var frm218d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm218D1b = data['FormData']['FRM218_D1'][i];
        if (frm218D1b != undefined) {
            frm218d1row = frm218D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm218d1row; i++) {

        var frm218D1 = data['FormData']['FRM218_D1'][i];

        if (frm218D1['RemitDeptNo'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptNoValue'] + '\n');
            result = false;
        }

        if (frm218D1['RemitDept'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitDeptValue'] + '\n');
            result = false;
        }
        if (frm218D1['RemitEmpNo'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNoValue'] + '\n');
            result = false;
        }
        if (frm218D1['RemitEmpName'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRemitEmpNameValue'] + '\n');
            result = false;
        }



    }

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        //url: '../../Handlers/eForm049.ashx?method=GetEmpData&CoCode=' + cocode + '&EmpNo=' + empno,
        url: '../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + frm218_D1['RemitEmpNo'],


        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }

            var nameVal = data.EmpName;
            if (nameVal != frm218_D1['RemitEmpNo']) {
                alert("123");
            }

            //$('#atcOutCocode_xtxt_Value input').val(data.EmpName);
            //$('#atcOutCocode_txt_Text').val(data.coabbv);
            //$('#atcOutDeptno_xtxt_Value input').val(data.deptno);
            //$('#atcOutDeptno_txt_Text').val(data.deptabbv);
            //$('#lblOutDutyScript').text(data.duty);
            //$('#lblOutDClass').text(TOPCO.getDClassNamec(data.dclass));
            //$('#hidOutLeaderEmpno input').val(data.leader);
            //$('#lblOutLeaderEmpName').text(data.leadername);
            //$('#lblOutJobTypeName').text(data.jobtypename);
            //$('#hidOutDClass input').val(data.dclass);
            //$('#hidNewDClass input').val(data.dclass);
            //$('#ddlNewDClass select').val(data.dclass);
            //$('#hidOutJobType input').val(data.jobtype);
            //$('#ddlNewJobType select').val(data.jobtype);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });



}

function d1Check(data) {
    debugger;

    if (validateMsg === undefined) {
        return true;
    }

    var msg = '';
    var frm218d1row = getFrm218D1RowCount(data);

    for (var i = 0; i < frm218d1row; i++) {
        var frm218D1 = data['FormData']['FRM218_D1'][i];
        checkRemitEmpNo(frm218D1, i, msg);
        checkRemitDeptNo(frm218D1, i, msg);
    }

    debugger;

    if (msg !== '') {
        // 使用 window.confirm 顯示提示，只有確認按鈕
        var confirmation = window.confirm(msg + '\n\n確定要繼續嗎？');
        return !confirmation; // 如果用戶按了確認按鈕，返回 false；否則返回 true
    } else {
        return true;
    }
}



//function d1Check(data) {
//    debugger;
//    return new Promise((resolve, reject) => {
//        debugger;

//        if (validateMsg === undefined) {
//            resolve(true);
//            return;
//        }

//        var msg = '';
//        var frm218d1row = getFrm218D1RowCount(data);
//        var promises = [];

//        for (var i = 0; i < frm218d1row; i++) {
//            var frm218D1 = data['FormData']['FRM218_D1'][i];
//            promises.push(checkRemitEmpNo(frm218D1, i, msg));
//            promises.push(checkRemitDeptNo(frm218D1, i, msg));
//        }

//        Promise.all(promises).then(() => {
//            debugger;

//            if (msg !== '') {
//                alert(msg);
//                resolve(false);
//            } else {
//                resolve(true);
//            }
//        });
//    });
//}

// 其他輔助函數保持不變...

// 等待檢查 RemitEmpNo 的 Promise
function checkRemitEmpNo(frm218D1, index, msg) {
    debugger;
    return new Promise((resolve, reject) => {
        if (frm218D1['RemitEmpNo'] !== '') {
            fetch('../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + frm218D1['RemitEmpNo'])
                .then(response => response.json()) // 將伺服器的回應解析為 JSON
                .then(resultdata => {
                    var remitEmpName = resultdata.EmpName;

                    if (frm218D1['RemitEmpName'] !== remitEmpName) {
                        msg += ('序號:' + parseInt(index + 1) + '' + validateMsg['check1error'] + '\n');
                    }

                    resolve();
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                    reject(error);
                });
        } else {
            resolve();
        }
    });
}



// 等待檢查 RemitDeptNo 的 Promise
function checkRemitDeptNo(frm218D1, index, msg) {
    debugger;
    return new Promise((resolve, reject) => {
        if (frm218D1['RemitDeptNo'] !== '') {
            TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetDeptName&RemitDeptNo=' + frm218D1['RemitDeptNo'] + '&cocode=' + APP_EFORM_COMMON['Cocode']).then(DeptNameresultdata => {
                var RemitDept = DeptNameresultdata.DeptName;

                if (frm218D1['RemitDept'] !== RemitDept) {
                    msg += ('序號:' + parseInt(index + 1) + '' + validateMsg['check2error'] + '\n');
                }

                resolve();
            });
        } else {
            resolve();
        }
    });
}

// Helper function to get the count of rows in FRM218_D1
function getFrm218D1RowCount(data) {
    var frm218d1row = 0;
    for (var i = 0; i < 1000; i++) {
        var frm218D1b = data['FormData']['FRM218_D1'][i];
        if (frm218D1b !== undefined) {
            frm218d1row = frm218D1b['RelationRowGuid'];
        }
    }
    return frm218d1row;
}


