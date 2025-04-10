var formId = "FRM101";

function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    //if (!validation(data)) return false;
    var msg = '';
    var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];

    var result = true; // 請確保在使用 result 前先進行定義

    var frm101_D1 = data['FormData']['FRM101_D1'];
    for (var i = 0; i < frm101_D1.length; i++) {
        var remitEmpName = frm101_D1[i]['RemitEmpName'];
        var remitEmpNo = frm101_D1[i]['RemitEmpNo'];
        var resultData = TOPCO.ajax('../../Handlers/eForm101.ashx?method=GetEmpName&newcocode=' + remitEmpNo + '&cocode=' + cocodeVal);
        var empName = resultData.EmpName;

        if (remitEmpName !== empName) {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check1error'] + '\n');
            result = false;
        }

        //var remitDeptNo = frm101_D1[i]['RemitDeptNo'];
        //var remitDept = frm101_D1[i]['RemitDept'];
        //var resultData1 = TOPCO.ajax('../../Handlers/eForm101.ashx?method=GetDeptName&newcocode=' + remitDeptNo + '&cocode=' + cocodeVal);
        //var deptName = resultData1.DeptName;
        //if (deptName == "") {//新增檢查登入公司別與匯入d1明細的部門是否符合
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check3error'] + '\n');
        //    result = false;
        //}
        //else if (remitDept !== deptName) {
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['check2error'] + '\n');
        //    result = false;
        //}
        //else {

        //}
    }
    

    if (msg != '') {
        alert(msg);
        return false;
    }

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm101.ashx?method=DoTransaction', data['FormData']);
    var frm101 = data['FormData']['FRM101'];
    var frm101_D1 = data['FormData']['FRM101_D1'];

    
    var totalValue = $('#lblTotal').text();
    TOPCO.setFormValue('FRM101', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM101', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM101', 'Total', totalValue);


    //薪資{ 類型 } -{ 計薪年月 }{ 名稱 } 薪資津貼- 202311全勤獎金
    var title = "薪資";
    var SalaryKind = frm101['SalaryKind'];
    var txtYM = frm101['YM'];
    var txtSalayrName = frm101['SalayrName'];

    var titleFolio = title + SalaryKind + "-" + txtYM + txtSalayrName;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    return true;
}

function approveDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

   // if (!validation(data)) return false;

    return true;
}


// 計算總和的函數
function calculateTotal() {

    var grid = agent.findGridFromTableName('', 'FRM101_D1');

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

    var grid = agent.findGridFromTableName('', 'FRM101_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
    calculateTotal()
}

function delD1RowONCE() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM101_D1');
    var element37 = document.getElementById('ext-element-37');
    if (element37) {
        // 使用 closest 方法找到最接近的包含 span 的父元素
        var parentElement = element37.closest('tr');
        if (element37) {
            var value = element37.value;
            if (value == "") {//空值表示起使畫面時的第一行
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

        
    }
}

function validation(data) {
    var result = true;
    var msg = '';
    var frm101 = data['FormData']['FRM101'];
    var frm101d1row = data['FormData']['FRM101_D1'].length;
    if (frm101['YM'] == '') {
        msg += (validateMsg['txtYMValue'] + '\n');
        result = false;
    }
    else {
        // 使用正則表達式檢查是否符合 YYYYMM 格式
        var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;

        if (!regex.test(frm101['YM'])) {
            //msg += ('請輸入有效的YYYYMM格式\n');
            msg += (validateMsg['txtYMERROR'] + '\n');
            result = false;
        }
        //return true;
    }
    if (frm101['SalaryKindId'] == '') {
        msg += (validateMsg['rblSalaryKindIdValue'] + '\n');
        result = false;
    }

    if (frm101['SalayrName'] == '') {
        msg += (validateMsg['txtSalayrNameValue'] + '\n');
        result = false;
    }
    else {
        // 使用正則表達式檢查是否包含特殊字元
        var regex = /[\\\/:*?"<>|]/;

        if (regex.test(frm101['SalayrName'])) {
            //msg += ('名稱不可包含下列字元: \\ / : * ? " < > |\n');
            msg += (validateMsg['SalayrNameERROR'] + '\n');

            result = false;
        }
        //return true;
    }
    
    for (var i = 0; i < frm101d1row; i++) {
        var frm101D1 = data['FormData']['FRM101_D1'][i];
        var serialNumber = parseInt(i + 1);

        //if (frm101D1['RemitDeptNo'] == '') {
        //    msg += formatErrorMessage(serialNumber, validateMsg['txtRemitDeptNoValue']);
        //    result = false;
        //}

        
    }

    if (msg != '') {
        displayErrorMessages(msg);
        return false;
    }

    return result;
}

function formatErrorMessage(serialNumber, msg) {
    debugger;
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
    /*var ym = $("#txtYm input").val();*/
    var ym = "202401"
    var LoginUserCocode = $("#hfLoginUserCocode").val();
    //刪除第一行
    //document.querySelector('#xgdDocSeq').closest('tr').remove();

    if (!ym) {
        return false;
    }


    //var ym = document.getElementById('txtYm').value;
    //var cocode = document.getElementById('txtCoCode').value;

    var resultData1 = TOPCO.ajax('../../Handlers/eForm101.ashx?method=GetDetailVal&ym=' + ym + '&pCocode=' + LoginUserCocode);

    //if(resultData1 && resultData1.success) {
    //    // 將資料塞入對應欄位
    //    $("#txtDeptno input").val(resultData1.deptno);
    //    $("#txtDeptNamec input").val(resultData1.deptabbv);
    //    $("#txtEmpno input").val(resultData1.empno);
    //    $("#txtEmpNamec input").val(resultData1.empnamec);
    //    $("#txtLessCnts input").val(resultData1.less_cnts);
    //    $("#txtLackList input").val(resultData1.lacklist);
    //    $("#txtReport_Type input").val(resultData1.report_type);
    //} else {
    //    alert("取得資料失敗！");
    //}

    //多筆
    if (resultData1 && resultData1.success && Array.isArray(resultData1.data)) {
        var $tbody = $("#tableD1 tbody");
        //$tbody.empty(); // 清空原本的內容

        resultData1.data.forEach(function (item, index) {
            var $tr = $("<tr>").addClass("bg-white").append(
                $("<td>").html(index + 1), // 序號
                $("<td>").append($("<input>").val(item.deptno).prop("disabled", true).addClass("form-control")),
                $("<td>").append($("<input>").val(item.deptabbv).prop("disabled", true).addClass("form-control")),
                $("<td>").append($("<input>").val(item.empno).prop("disabled", true).addClass("form-control")),
                $("<td>").append($("<input>").val(item.empnamec).prop("disabled", true).addClass("form-control")),
                $("<td>").append($("<input>").val(item.less_cnts).prop("disabled", true).addClass("form-control text-end")),
                $("<td>").append($("<input>").val(item.lacklist).prop("disabled", true).addClass("form-control text-end").css("width", "250px")),
                $("<td>").append($("<input>").val(item.report_type).prop("disabled", true).addClass("form-control text-end"))
            );

            $tbody.append($tr);
        });

        //jquery
        $('#tableD1 tbody tr:gt(0)').each(function () {
            if ($(this).find('#xgdDocSeq').length) {
                $(this).remove();
                return false; // break the loop
            }
        });

        ////js
        //// 取得 table 中 tbody 的所有列（tr）
        //var table = document.getElementById("tableD1");
        //var rows = table.getElementsByTagName("tbody")[0].getElementsByTagName("tr");

        //// 從第2個 tr 開始檢查
        //for (var i = 1; i < rows.length; i++) {
        //    if (rows[i].querySelector('#xgdDocSeq')) {
        //        rows[i].remove(); // 移除該 tr
        //        break; // 找到第一個就跳出
        //    }
        //}


    } else {
        alert("取得資料失敗！");
    }

    
}



//function excludeDeptChange() {
//    debugger;
//    var ym = document.getElementById('txtYm').value; // 假設你有輸入年月的欄位
//    var cocode = document.getElementById('txtCoCode').value; // 假設你有輸入公司別的欄位

//    var resultData1 = TOPCO.ajax('../../Handlers/eForm101.ashx?method=GetDetailVal&newcocode=' + ym + '&cocode=' + cocode);
//    // 成功後取回資料（同步呼叫）
//    if (resultData1 && resultData1.success) {
//        // 將結果放入欄位，例如 txtDeptNamec
//        document.getElementById('txtDeptNamec').value = resultData1.DeptName;
//    } else {
//        alert("取得資料失敗！");
//    }


//    //$.ajax({
//    //    type: "POST",
//    //    url: "/handlers/MyReportHandler.ashx",
//    //    data: {
//    //        action: "GetReportList",
//    //        pYM: ym,
//    //        pCocode: cocode
//    //    },
//    //    success: function (res) {
//    //        var data = JSON.parse(res);
//    //        if (data && data.length > 0) {
//    //            var row = data[0]; // 你可以迴圈處理多筆

//    //            $('#<%= txtDeptno.ClientID %>').val(row.deptno);
//    //            $('#<%= txtDeptNamec.ClientID %>').val(row.deptabbv);
//    //            $('#<%= txtEmpno.ClientID %>').val(row.empno);
//    //            $('#<%= txtEmpNamec.ClientID %>').val(row.empnamec);
//    //            $('#<%= txtLessCnts.ClientID %>').val(row.less_cnts);
//    //            $('#<%= txtLackList.ClientID %>').val(row.lacklist);
//    //            $('#<%= txtReport_Type.ClientID %>').val(row.report_type);
//    //        } else {
//    //            alert("查無資料！");
//    //        }
//    //    },
//    //    error: function (err) {
//    //        console.log(err);
//    //        alert("查詢失敗！");
//    //    }
//    //});

//}




function removeD1(obj) {
    debugger;
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    var grid = agent.findGridFromTableName('', 'FRM101_D1');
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


