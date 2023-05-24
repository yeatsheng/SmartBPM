function applyDoTransaction(data, action) {
    var approvetype = null;
    var frm039 = data['FormData']['FRM039'];

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    doTransactionresult = false;

    //setD1ToValue(data);//比對明細資料是否重複

    //if (frm039['UseAddress'].trim().length == 0) {
    //    //TOPCO.setFormValue('FRM039', 'UseAddress', $('#ddlOffArea select').val());
    //    TOPCO.setFormValue('FRM039', 'UseAddress', frm039['OffAreaName']);
    //}


    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm039.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {
            console.log(result);
            try {
                var data = JSON.parse(result);
                console.log(data.BpStation);
                alert(data.BpStation);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM039', 'DestinationUserH', data.DestinationUserH);
                    TOPCO.setFormValue('FRM039', 'DestinationUserA', data.DestinationUserA);
                }
                //action為送件則略過集董簽核
                //if ($('#hidIsReportToChairman').val() == 'NO') {
                //    var groupChairman = $('#hidGroupChairman').val();
                //    var destinationuserA = $("#hidDestinationUserA").val();
                //    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
                //        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
                //    TOPCO.setFormValue('FRM021', 'DestinationUserA', destinationuserA);
                //}
                //doTransactionresult = false;//測試模式yic

            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}
//檢核功能
function validation(data) {
    var msg = '';
    var result = true;
    var frm039 = data['FormData']['FRM039'];

    if (frm039['OffArea'] == '-1') {
        result = false;
        msg += validateMsg['ddlOffAreaValue'] + '\n';
        $('#ddlOffArea').focus();
    }
    if (frm039['Remark'] == '' || frm039['Remark'].trim().length == 0) {
        result = false;
        msg += validateMsg['txtRemarkValue'] + '\n';
        $('#txtRemark').focus();
    }
    var D1msg = validationD1(data);
    if (D1msg != '') {
        result = false;
        msg += D1msg;
    }

    if (msg != '') alert(msg);

    return result;
}
//檢核功能D1
function validationD1(data) {
    var msg = '';
    var frm039_D1 = data['FormData']['FRM039_D1'];
    if (frm039_D1.length == 0) {
        msg += validateMsg['ApplyItemNullValue'] + '\n';
    }
    for (var i = 0; i < frm039_D1.length; i++) {
        if (frm039_D1[i].ItemType == '-1') {
            msg += validateMsg['ddlItemTypeValue'] + '\n';
        }

        if (frm039_D1[i].ddlItemType == '5') {
            TOPCO.setFormValue('FRM039', 'HasEmailApply', "Y");
        } else {
            TOPCO.setFormValue('FRM039', 'HasEmailApply', "N");
        }

    }
    return msg;
}
//申請內容
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM039_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM039_D1');
    grid.deleteBlocks(index - 1, 1);
}
function ItemTypeValueChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function OffAreaValueChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//格式化日期字串為yyyy/MM/dd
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
//取得目前使用中的電腦相關設備清單
function getPCList(empno, coCode) {
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm039.ashx?method=getPCList' + '&Empno=' + empno + '&coCode=' + coCode,
        async: false,
        success: function (result) {
            //if (result.indexOf('errorMessage') != -1) {
            //    TOPCO.showLoading(false);
            //    alert(data.errorMessage);
            //    return null;
            //}
            var data = JSON.parse(result);
            var target = $('#tbPCList tbody');
            $(target).empty();//清除暫存
            if (data.length == 0) {
                var tr = $('<tr></tr>');
                tr.append($('<td></td>').attr('colspan', '3').text(validateMsg['NoDataValue']));
                $(target).append(tr);
            } else {
                for (var i = 0; i < data.length; i++) {
                    var tr = $('<tr></tr>');
                    tr.append($('<td></td>').text(data[i].ASNO));
                    tr.append($('<td></td>').text(data[i].ASDESC));
                    tr.append($('<td></td>').text(data[i].GETDATE));
                    $(target).append(tr);
                }
            }
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });

}
