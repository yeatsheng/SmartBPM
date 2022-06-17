function atcSelectCocodeOnChange(e, row, text) {
    var cocode = row.COCODE;
    var $hfCacheName = $('#hfAcSelectCocodeCacheName');

    if (cocode == "") return;

    showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?method=GetAcEmp&CoCode=' + cocode,
        success: function (result) {

            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcSelectCocode = $('#divAtcSelectCocode');
                    $divAtcSelectCocode.html(TOPCO.ConvertToHTML(result));
                    showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            showLoading(false);
            alert(queryFormError);
        }
    });
}