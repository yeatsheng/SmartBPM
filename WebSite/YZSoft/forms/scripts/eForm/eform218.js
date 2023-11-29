var formId = "FRM218";
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    return true;
}



function addD1Row() {
   
    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
   
}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM218_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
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

