function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm031.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM031', 'DestinationUserH', data.DestinationUserH);
                TOPCO.setFormValue('FRM031', 'DestinationUserB', data.DestinationUserB);
                TOPCO.setFormValue('FRM031', 'DestinationUserF', data.DestinationUserF);
                TOPCO.setFormValue('FRM031', 'MisAdminBpRoleId', data.MisAdminBpRoleId);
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
    var frm031 = data['FormData']['FRM031'];

    $("div[id=lblSystemTitle]").find('span').removeClass('font-red');
    if (frm031['SystemId'] == '') {
        msg += (validateMsg['ddlSystemValue'] + '\n');
        result = false;
        $("div[id=lblSystemTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm031['FrequencyType'] == '') {
        msg += (validateMsg['ddlFrequencyValue'] + '\n');
        result = false;
    }
    if (frm031['Gist'] == '') {
        msg += (validateMsg['txtGistValue'] + '\n');
        result = false;
    }
    if (frm031['RequireList'] == '') {
        msg += (validateMsg['txtRequireListValue'] + '\n');
        result = false;
    }
    if (frm031['Benefit'] == '') {
        msg += (validateMsg['txtBenefitValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}

function isHidetxtFrequency(val) {
    var $div = $('div.txtFrequency');//抓取需要顯示或隱藏的物件
    if (val == '5') {
        $div.removeClass('d-none');//移除隱藏樣式
        return false;
    }
    $div.addClass('d-none');//設定隱藏樣式
    $('#txtFrequency input').val('');//清空原先輸入資料
    return true;
}

function SystemValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RequireClassValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function FrequencyTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

