function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    setD1ToValue(data);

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
function setD1ToValue(data) {
    //取得頁面上明細的資料
    var frm021_d1 = data['FormData']["FRM021_D1"];
    var set = new Set();
    //比對明細資料不重複的部分，出現1筆以上，就表示有兩筆不同的資料
    var result = frm021_d1.filter(item => !set.has(item.IsPersonal) ? set.add(item.IsPersonal) : false);
    //若明細資料筆數大於1筆，DcoType和DocNo都存入空值到主表
    if (frm021_d1.length > 1) {
        TOPCO.setFormValue('FRM021', 'DocType', '');
        TOPCO.setFormValue('FRM021', 'DocNo', '');
        //IsPersonal兩筆此欄位值不同，存入'N'到主表
        if (result.length > 1) {
            TOPCO.setFormValue('FRM021', 'IsPersonal', 'N');
        }
        //IsPersonal都相同，直接撈取第1筆的資料存入主表
        else {
            TOPCO.setFormValue('FRM021', 'IsPersonal', result[0]['IsPersonal']);
        }
    }
    //若明細資料筆數等於1筆，直接撈取第1筆的資料存入主表
    else {
        TOPCO.setFormValue('FRM021', 'DocType', frm021_d1[0]['DocType']);
        TOPCO.setFormValue('FRM021', 'DocNo', frm021_d1[0]['DocNo']);
    }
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
function FormatTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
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