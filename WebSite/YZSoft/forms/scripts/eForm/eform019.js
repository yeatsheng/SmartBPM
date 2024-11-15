function applyDoTransaction(data,index) {
    if (!validation(data)) return false;

    TOPCO.tempData = data;   
    var resultData = TOPCO.ajax('../../Handlers/eForm019.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM019', key, val);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM019.Topic);
    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    return true;
}

function validation(data) {
    var msg = '';
    var frm019 = data['FormData']['FRM019'];

    $("label[id=lblTopicTitle]").removeClass('font-red');
    $("label[id=lblContextTitle]").removeClass('font-red');

    if (frm019['Topic'] == '' || frm019['Topic'].trim().length == 0) {
        msg += validateMsg['NoTopicValue'] + '\n';
        $("label[id=lblTopicTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm019['Context'] == '' || frm019['Context'].trim().length == 0) {
        msg += validateMsg['NoContextValue'] + '\n';
        $("label[id=lblContextTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (data['FormData']['APP_EFORM_COSIGN'].length>3) {
        msg += validateMsg['ExceedLimitValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
    }
    return true;
}