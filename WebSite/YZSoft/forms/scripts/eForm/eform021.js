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
    var index = parseInt($(obj).parent().parent().parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM021_D1');
    grid.deleteBlocks(index - 1, 1);
}

function showdelBtn() {
    var grid = agent.findGridFromTableName('', 'FRM021_D1');
    var index = parseInt(grid.Blocks.length - 1);
    if (index == 0) {
        $('#tableD1 div button').hide();
    }
}

function showReturnDate(val, str, el) {
    if (val != '0') {
        $(el).parent().closest('.col-2').removeClass('bg-gray');
        $(el).parent().closest('.col-4').find('input').val('');//清空原先輸入資料
        return true;
    }
    else {
        $(el).parent().closest('.col-2').addClass('bg-gray');
        return false;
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

function showDoc(val, str, el) {
    if (val == "") return;
    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm021.ashx?DateFormat=text&method=GetDoc&docclass=' + val,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }
            var str = data.text;
            var strs = str.split(';');
            var options = '';
            options += "<option value=''></option>";
            for (var i = 0; i < strs.length; i++) {
                var item = strs[i].split('_');
                if (item[1] != undefined)
                    options += "<option value='" + item[0] + "'>" + item[1] + "</option>";
            }
            $(el).find('select').html(options);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function DocNoValueChange(val, e, target) {
    $(target).find('input').val($('#ddlDocNo select option:selected').text());
    return true;
}