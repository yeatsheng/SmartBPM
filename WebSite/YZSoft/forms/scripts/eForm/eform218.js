debugger;
var formId = "FRM218";
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    return true;
}




function addD1Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
   
}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}


function atcToEmp(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    //grid.deleteBlocks(no - 1, 1);//刪除該行資料列
    //明細內自動完成特 寫法
    var $tr = $(target).parent().parent();
    var Stable = $tr.find('div#divAtcSourceData table');
    var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
    var rowd2Num = $tr.find('#gnoD2 span').html();
    var rowNum = rowd1Num + '-' + rowd2Num;
    var realId = TOPCO.resetAutoComplete(Stable, rowNum);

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


function atcToEmpOnChange(e, row, text) {
    debugger;

    
    //var $tr = $(target).parent().parent();
    //var target = e.target; // 設置 target 變數
    var $tr = $(target).parent().parent();
    var Stable = $tr.find('div#divAtcSourceData table');
    var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
    var rowd2Num = $tr.find('#gnoD2 span').html();
    var rowNum = rowd1Num + '-' + rowd2Num;
    var realId = TOPCO.resetAutoComplete(Stable, rowNum);
    // 檢查 div#divAtcSourceData 是否是表格的上層元素
    if ($tr.find('div#divAtcSourceData table').length === 0) {
        console.error('Error: div#divAtcSourceData is not a parent of the table.');
    }
    
    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        //url: '../../Handlers/eForm106.ashx?method=GetSalesmanEmpNo&EmpNo=' + empno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success !== true) {
                TOPCO.showLoading(false);
                return;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}


//function atcToEmpOnChange(e, row, text) {
//    //if (typeof row === 'undefined') {
//    //    // row 为 undefined 的处理逻辑
//    //    valueText["errorSalesmanEmpNoOnChangeValue"];
//    //    return;
//    //}
//    //var ext_no = row.EXT_NO;
//    //var empno = row.EMPNO;

//    //$('#txtSalesmanExtNo input').val(ext_no);

//    var val123 = rowd1Num;
//    var val222 = row;
//    debugger;
//    var $tr = $(target).parent().parent();
//    var Stable = $tr.find('div#divAtcSourceData table');
//    var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
//    var rowd2Num = $tr.find('#gnoD2 span').html();
//    var rowNum = rowd1Num + '-' + rowd2Num;
//    var realId = TOPCO.resetAutoComplete(Stable, rowNum);

//    TOPCO.showLoading();
//    $.ajax({
//        type: 'Get',
//        //url: '../../Handlers/eForm106.ashx?method=GetSalesmanEmpNo&EmpNo=' + empno,
//        success: function (result) {
//            var data = JSON.parse(result);
//            if (data.success != true) {
//                TOPCO.showLoading(false);
//                return;
//            }

//            TOPCO.showLoading(false);
//        },
//        error: function (jqXHR, textStatus, errorThrown) {
//            TOPCO.showLoading(false);
//            alert(queryFormError);
//        }
//    });
//}

//範例
//立案人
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

