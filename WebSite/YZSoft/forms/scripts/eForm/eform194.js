function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    return true;
}

function approveDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validationApprove(data)) return false;

    return true;
}

$(document).ready(function () {

});

function addD1Row() {
   
    var grid = agent.findGridFromTableName('', 'FRM194_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
   
}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM194_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}




function validation(data) {

    var bpStation = $("#hfBpStation").val();

    //先創建一個Date實體
    var time = new Date();

    //獲取當前時間(取得的值為一個毫秒数值)
    var theTime = time.getTime(); //1558492972644

    var timeDetails = {
        year: time.getFullYear(),
        month: time.getMonth() + 1,
        date: time.getDate(),
        hour: time.getHours(),
        minute: time.getMinutes(),
        second: time.getSeconds(),
    };
    

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm194 = data['FormData']['FRM194'];

    if (frm194['MailTypeID'] == '') { //系統種類
        msg += (validateMsg['ddlMailTypeIDValue'] + '\n');
        result = false;
    }

    if (frm194['AcceptDate'] == '') { //登錄日期
        msg += (validateMsg['dtpAcceptDateValue'] + '\n');
        result = false;
    }

    if (frm194['FromName'] == '') {//費用分攤部門
        msg += (validateMsg['atcFromNameValue'] + '\n');
        result = false;
    }

    debugger;
    var Today = new Date();
    var year = time.getFullYear();
    var mon = time.getMonth() + 1;
    var date = time.getDate();
    var gettoday = year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (date < 10 ? ('0' + date) : date) + " 00:00:00";

    if (time.getHours() >= 15)
    {//改成超過三點控卡不能發起今天日期
        if (frm194['AcceptDate'] == gettoday) {
            msg += (validateMsg['overTimeMsg'] + '\n');
            result = false;
        }

    }
    //if (time.getHours() >= 15) {//改成超過三點控卡不能發起今天日期
    //    msg += (validateMsg['overTimeMsg'] + '\n');
    //    result = false;

    //}

    var frm194d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm194D1b = data['FormData']['FRM194_D1'][i];
        if (frm194D1b != undefined) {
            frm194d1row = frm194D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm194d1row; i++) {

        var frm194D1 = data['FormData']['FRM194_D1'][i];



        if (frm194D1['ToName'] == '') { //收件人
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToNameValue'] + '\n');
            result = false;
        }

        if (frm194D1['ToAddress'] == '') {//地址
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToAddressValue'] + '\n');
            result = false;
        }
    }

    for (var i = 0; i < frm194d1row; i++) {
        debugger;
        var frm194D1 = data['FormData']['FRM194_D1'][i];

        if (frm194D1['MailNumber'] == '') {//郵件號碼
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
            result = false;
        }
        if (frm194D1['SendDate'] == '') {//寄件日期
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
            result = false;
        }
        if (frm194D1['MailMoney'] != "0") { //金額
            if (frm194D1['MailMoney'] == "") {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
                result = false;
            }
            
        }
    }
    
  


    if (msg != '') alert(msg);

    return msg == '';
}


function validationApprove(data) {

    var bpStation = $("#hfBpStation").val();

    //先創建一個Date實體
    var time = new Date();

    //獲取當前時間(取得的值為一個毫秒数值)
    var theTime = time.getTime(); //1558492972644

    var timeDetails = {
        year: time.getFullYear(),
        month: time.getMonth() + 1,
        date: time.getDate(),
        hour: time.getHours(),
        minute: time.getMinutes(),
        second: time.getSeconds(),
    };


    if (validateMsg === undefined) return true;

    var msg = '';
    var frm194 = data['FormData']['FRM194'];

    if (frm194['MailTypeID'] == '') { //系統種類
        msg += (validateMsg['ddlMailTypeIDValue'] + '\n');
        result = false;
    }

    if (frm194['AcceptDate'] == '') { //登錄日期
        msg += (validateMsg['dtpAcceptDateValue'] + '\n');
        result = false;
    }

    if (frm194['FromName'] == '') {//費用分攤部門
        msg += (validateMsg['atcFromNameValue'] + '\n');
        result = false;
    }

    debugger;
    var Today = new Date();
    var year = time.getFullYear();
    var mon = time.getMonth() + 1;
    var date = time.getDate();
    var gettoday = year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (date < 10 ? ('0' + date) : date) + " 00:00:00";



    var frm194d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm194D1b = data['FormData']['FRM194_D1'][i];
        if (frm194D1b != undefined) {
            frm194d1row = frm194D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm194d1row; i++) {

        var frm194D1 = data['FormData']['FRM194_D1'][i];



        if (frm194D1['ToName'] == '') { //收件人
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToNameValue'] + '\n');
            result = false;
        }

        if (frm194D1['ToAddress'] == '') {//地址
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtToAddressValue'] + '\n');
            result = false;
        }
    }

    for (var i = 0; i < frm194d1row; i++) {
        debugger;
        var frm194D1 = data['FormData']['FRM194_D1'][i];

        if (frm194D1['MailNumber'] == '') {//郵件號碼
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
            result = false;
        }
        if (frm194D1['SendDate'] == '') {//寄件日期
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
            result = false;
        }
        debugger;
        if (frm194D1['MailMoney'] != "0") { //金額
            if (frm194D1['MailMoney'] == "") {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
                result = false;
            }

        }
    }




    if (msg != '') alert(msg);

    return msg == '';
}

function MailTypeValueChange(val, e, target) {
    debugger;
    $(target).find('input').val($('#ddlMailTypeID select option:selected').text());

}
//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}


