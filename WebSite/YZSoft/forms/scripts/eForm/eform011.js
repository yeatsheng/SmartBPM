function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm011.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM011', 'DestinationUserA', data.DestinationUserA);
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

function showEng(val, str, el) {
    if (val == '1') {
        $(el).parent().parent().parent().removeClass('d-none');
        return false;
    }
    else {
        $(el).parent().parent().parent().addClass('d-none');
        return true;
    }
}
