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
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                    TOPCO.setFormValue('FRM006', 'DestinationUserB', data.DestinationUserB);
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
    var frm006 = data['FormData']['FRM006'];
    var cosign = data['FormData']['APP_EFORM_COSIGN'];

    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblDescContentTitle]").find('span').removeClass('font-red');
    if ($('#hidBpStation').val() == '') {
        if (frm006['Topic'] == '' || frm006['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtTopicValue'] + '\n');
            result = false;
            $("div[id=lblTopicTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm006['DescContent'] == '' || frm006['DescContent'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtDescContentValue'] + '\n');
            result = false;
            $("div[id=lblDescContentTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (cosign.length < 1) {
            msg += (validateMsg['CosignUserValue'] + '\n');
            result = false;
        }
    }   

    if (msg != '') alert(msg);

    return msg == '';
}