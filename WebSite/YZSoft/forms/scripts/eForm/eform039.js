function applyDoTransaction(data, action) {
    var approvetype = null;
    var frm039 = data['FormData']['FRM039'];
    //console.log($('#hidBpStation').val())

    TOPCO.tempData = data;

    if (!validationD1(data)) return false;
    if (!validation(data)) return false;

    doTransactionresult = false;

    if (frm039['UseAddress'].trim().length == 0) {
        TOPCO.setFormValue('FRM039', 'UseAddress', frm039['OffAreaName']);
    }


    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm039.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {
            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM039', 'DestinationUserH', data.DestinationUserH);
                    TOPCO.setFormValue('FRM039', 'DestinationUserA', data.DestinationUserA);
                }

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
function validation(data) {
    var msg = '';
    var result = true;
    var frm039 = data['FormData']['FRM039'];
    $("div[id=lblOffAreaTitle]").find('span').removeClass('font-red');
    $("div[id=lblRemarkTitle]").find('span').removeClass('font-red');
    $("div[id=lblSupplyTitle]").find('span').removeClass('font-red');

    if (frm039['OffArea'] == '-1') {
        result = false;
        msg += validateMsg['ddlOffAreaValue'] + '\n';
        $("div[id=lblOffAreaTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#ddlOffArea').focus();
        return false;
    }
    if (frm039['Remark'] == '' || frm039['Remark'].trim().length == 0) {
        result = false;
        msg += validateMsg['txtRemarkValue'] + '\n';
        $("div[id=lblRemarkTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtRemark').focus();
        return false;
    }
    if (Array("C", "G").indexOf($('#hidBpStation').val()) != -1 && frm039['Supply'].trim().length == 0) {
        result = false;
        msg += validateMsg['SupplyValue'] + '\n';
        $("div[id=lblSupplyTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtSupply').focus();
        return false;
    }

    if (msg != '') alert(msg);

    return result;
}
function validationD1(data) {
    var result = true;
    var msg = '';
    var hasEmailApply = 0;
    var frm039_D1 = data['FormData']['FRM039_D1'];
    $("div[id=lblItemTitle]").find('span').removeClass('font-red');
    $("div[id=lblAfterAssetNoTitle]").find('span').removeClass('font-red');
    if (frm039_D1.length == 0) {
        result = false;
        msg += validateMsg['ApplyItemNullValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
    }
    for (var i = 0; i < frm039_D1.length; i++) {
        if (frm039_D1[i].ItemType == '-1') {
            result = false;
            msg += validateMsg['ddlItemTypeValue'] + '\n';
            $("div[id=lblItemTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if ($('#hidBpStation').val() == 'F' && frm039_D1[i].AfterAssetNo.trim().length == 0) {
            result = false;
            msg += validateMsg['AfterAssetNoValue'] + '\n';
            $("div[id=lblAfterAssetNoTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm039_D1[i].ItemType == '5') {
            hasEmailApply += 1;
        }
    }
    if (hasEmailApply > 0) {
        TOPCO.setFormValue('FRM039', 'HasEmailApply', "Y");
    } else {
        TOPCO.setFormValue('FRM039', 'HasEmailApply', "N");
    }

    return result;
}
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


//千分位(含小數點)
function GetThousands(val, stre, el) {
    $(el).find('span').append(Thousands(val));
    return false;
}
function Thousands(value) {
    if (value) {
        value += "";
        var arr = value.split(".");
        var re = /(\d{1,3})(?=(\d{3})+$)/g;

        return arr[0].replace(re, "$1,") + (arr.length == 2 ? "." + arr[1] : "");
    } else {
        return ''
    }
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
function getPCList(empno, coCode) {
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm039.ashx?method=getPCList' + '&Empno=' + empno + '&coCode=' + coCode,
        async: true,
        success: function (result) {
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


function UICtl(val, e, target) {
    console.log('UICtl');
    console.log(
        'lblType:' + $(target).closest('#lblType').find('span').val()
    );
    console.log(
        'lblSeq:' + $(target).closest('#lblSeq').find('span').val()
    );
    console.log(val);
    if (val.length == 0) {
        console.log('a');
        $(target).closest('#divStationTypeSeq').removeClass('d-none')
        $(target).closest('#div_StationRentNoAmount').removeClass('d-none')
        //$('#divStationTypeSeq').removeClass('d-none');
    } else {
        console.log('aN');
        $(target).closest('#divStationTypeSeq').addClass('d-none')
        $(target).closest('#div_StationRentNoAmount').addClass('d-none')
        //$('#divStationTypeSeq').addClass('d-none');
    }


    //if ($('#lblType span').val().length > 0 || $('#lblSeq span').val().length > 0) {
    //    console.log('a');
    //    $('#divStationTypeSeq').removeClass('d-none');
    //} else {
    //    console.log('aN');
    //    $('#divStationTypeSeq').addClass('d-none');
    //}
    //if ($('#lblRentNo span').val().length > 0 || $('#lblAmount span').val().length > 0) {
    //    console.log('b');
    //    $('#div_StationRentNoAmount').removeClass('d-none');
    //} else {
    //    console.log('bN');
    //    $('#div_StationRentNoAmount').addClass('d-none');
    //}
}