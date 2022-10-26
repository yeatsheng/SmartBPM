$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm006.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM006', 'DestinationUserB', data.DestinationUserB);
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
    var frm006 = data['FormData']['FRM006'];
    if (frm006['Topic'] == '') {
        msg += (validateMsg['txtTopicValue'] + '\n');
        result = false;
    }
    if (frm006['DescContent'] == '') {
        msg += (validateMsg['txtDescContentValue'] + '\n');
        result = false;
    }
    if ($('#divCoSign textarea').val() == '') {
        msg += (validateMsg['CosignUserValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {
    TOPCO.setFormValue('FRM006', 'Topic', $('#txtTopic input').val());
    TOPCO.setFormValue('FRM006', 'DescContent', $('#txtDescContent textarea').val());
}


