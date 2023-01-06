function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm031.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM031', 'DestinationUserH', data.DestinationUserH);
                    TOPCO.setFormValue('FRM031', 'DestinationUserB', data.DestinationUserB);
                    TOPCO.setFormValue('FRM031', 'DestinationUserF', data.DestinationUserF);
                    TOPCO.setFormValue('FRM031', 'MisAdminBpRoleId', data.MisAdminBpRoleId);
                }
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
    $("div[id=lblFrequencyTitle]").find('span').removeClass('font-red');
    $("div[id=lblGistTitle]").find('span').removeClass('font-red');
    $("div[id=lblRequireListTitle]").find('span').removeClass('font-red');
    $("div[id=lblBenefitTitle]").find('span').removeClass('font-red');
    if ($('#hidBpStation').val() == '') {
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
            $("div[id=lblFrequencyTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['Gist'] == '' || frm031['Gist'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtGistValue'] + '\n');
            result = false;
            $("div[id=lblGistTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['RequireList'] == '' || frm031['RequireList'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtRequireListValue'] + '\n');
            result = false;
            $("div[id=lblRequireListTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm031['Benefit'] == '' || frm031['Benefit'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtBenefitValue'] + '\n');
            result = false;
            $("div[id=lblBenefitTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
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

