function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm021.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM021', 'DestinationUserP', data.DestinationUserP);
                TOPCO.setFormValue('FRM021', 'DestinationUserH', data.DestinationUserH);
                TOPCO.setFormValue('FRM021', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM021', 'AccountingLeader', data.AccountingLeader);
                setValue();
            } catch (e) {
                return false;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });

    return true;
}
function validation(data) {
    var msg = '';
    var frm021 = data['FormData']['FRM021'];
    var frm021_d1 = data['FormData']['FRM021_D1'];
    if (frm021['ApproveType'] == '') {
        msg += (validateMsg['uctApproveTypeValue'] + '\n');
        result = false;
    }
    for (var i = 0; i < frm021_d1.length; i++) {
        if (frm021_d1[i]['DocNo'] == '') {
            msg += (validateMsg['ddlDocNoValue'] + '\n');
            result = false;
        }
    }


    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {

}

function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM021_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
}
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM021_D1');
    grid.deleteBlocks(index - 1, 1);
}

function showdelBtn() {
    $('#tableD1 tr:eq(2) div button').addClass('d-none');
}

function showReturnDate(val,docno, str, el) {   
    if (val == '0' && docno != '28') {
        $(el).parent().closest('.col-2').addClass('bg-gray');
        return false;
    }
    else {
        $(el).parent().closest('.col-2').removeClass('bg-gray');
        $(el).parent().closest('.col-4').find('input').val('');//清空原先輸入資料
        return true;
    }
}

function showQty(val, str, el) {
    if (val != '0') {
        $(el).parent().closest('.col-4').find('input').val('');//清空原先輸入資料
        return false;
    }
    else {
        $(el).parent().closest('.col-4').find('input').val('1');
        return true;
    }
}

function DocNoValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function DocTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').attr('doctype'));
    return true;
}
function IsPersonalValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').attr('ispersonal'));
    return true;
}

//JS Filter並組成下拉選項的作法(先保留)
//function showDoc(val, doc, str, el) {
//    var options = "<option value=''></option>";
//    var data = JSON.parse(doc);
//    var docno = data.filter(function (obj) {
//        return obj.DocClass === val;
//    }).map(obj => { return obj.DocNo });
//    var docname = data.filter(function (obj) {
//        return obj.DocClass === val;
//    }).map(obj => { return obj.DocName });
//    for (var i = 0; i < docno.length; i++) {
//        options += "<option value='" + docno[i] + "'>" + docname[i] + "</option>";
//    }
//    $(el).find('select').html(options);
//    return false;
//}