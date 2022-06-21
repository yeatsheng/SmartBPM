function atcSelectCocodeOnChange(e, row, text) {
    var cocode = row.COCODE;
    var $hfCacheName = $('#hfAcSelectCocodeCacheName');

    if (cocode == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + cocode,
        success: function (result) {
            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcSelectCocode = $('#divAtcSelectCocode');
                    $divAtcSelectCocode.html(TOPCO.convertToHTML(result));
                    TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function atcSelectEmpOnChange(e, row, text) {
    var cocode = row.COCODE;
    var empno = row.EMPNO;

    if (cocode == "" && empno == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?method=GetLeader&CoCode=' + cocode + '&EmpNo=' + empno,
        success: function (result) {

            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcSelectEmp = $('#divAtcSelectEmp');
                    $divAtcSelectEmp.html(TOPCO.convertToHTML(result));
                    TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}