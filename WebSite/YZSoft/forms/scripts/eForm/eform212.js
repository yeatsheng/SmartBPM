function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm212.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM212', key, val);
    }
    if ($('#hidBpStation').val() === '' || $('#hidBpStation').val() === 'A') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio').text() + '(' + data['FormData']['FRM212']['Emp'] + ')');
    }

    return true;
}
function validation(data) {
    var msg = '';
    var frm212 = data['FormData']['FRM212'];

    

    if (msg != '') alert(msg);

    return msg == '';
}
function atcEmpOnChange(e, row, text) {

}