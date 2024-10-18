function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm123.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM123', key, val);
    }
    return true;
}
function validation(data) {
    
}