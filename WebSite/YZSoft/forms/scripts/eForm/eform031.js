$(document).ready(function () {


});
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
    var frm031 = data['FormData']['FRM031'];
    if (frm031['SystemId'] == '') {
        msg += (validateMsg['ddlSystemValue'] + '\n');
        result = false;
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
function setValue() {
    TOPCO.setFormValue('FRM031', 'SystemId', $('#ddlSystemId select').val().trim());
    TOPCO.setFormValue('FRM031', 'SystemName', $('#ddlSystemId select :selected').text());
    TOPCO.setFormValue('FRM031', 'RequireClass', $("input:radio[name='rblRequireClass']:checked").val());
    TOPCO.setFormValue('FRM031', 'RequireClassName', $("input:radio[name='rblRequireClass']:checked").next('label:first').html());
    TOPCO.setFormValue('FRM031', 'FrequencyType', $('#ddlFrequencyType select').val().trim());
    if ($('#ddlFrequencyType select').val().trim() == "5") {
        TOPCO.setFormValue('FRM031', 'Frequency', $('#txtFrequency input').val());
    }
    else {
        TOPCO.setFormValue('FRM031', 'Frequency', $('#ddlFrequencyType select :selected').text());
    }
    TOPCO.setFormValue('FRM031', 'FinishDate', $('#dtpFinishDate input').val());
    TOPCO.setFormValue('FRM031', 'Gist', $('#txtGist input').val());
    TOPCO.setFormValue('FRM031', 'RequireList', $('#txtRequireList textarea').val());
    TOPCO.setFormValue('FRM031', 'Benefit', $('#txtBenefit textarea').val());
}


