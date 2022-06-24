$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {

        TOPCO.tempData = data;//將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm049.ashx?method=DoTransaction',
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {

                try {
                    var data = JSON.parse(result);

                    //將要寫入的資料補充進去
                    TOPCO.tempData['FormData']['APP_EFORM_COMMON'].DestinationUser = data.DestinationUser;
                    TOPCO.tempData['FormData']['APP_EFORM_COMMON'].BPstation = data.BPstation;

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

    TOPCO.FnBeforeSubmit = function (data) {
        if (!validation(data)) return false;

        return true;
    }

    function validation(data) {

        var msg = '';
        var frm049 = data['FormData']['FRM049'];
        if (frm049['ChangeEmpCocode'] == '') {
            msg += (validateMsg['atcSelectCocodeValue'] + '\n');
            result = false;
        }

        if (frm049['ChangeEmpno'] == '') {
            msg += (validateMsg['atcSelectEmpValue'] + '\n');
            result = false;
        }

        if (msg != '') alert(msg);

        return msg == '';
    }
});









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

function atcInCocodeOnChange(e, row, text) {
    var cocode = row.COCODE;

    if (cocode == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?DateFormat=text&method=GetAcInDept&CoCode=' + cocode,
        success: function (result) {

            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcInCocode = $('#divAtcInCocode');
                    $divAtcInCocode.html(TOPCO.convertToHTML(result));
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
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?DateFormat=text&method=GetAcInLeader&CoCode=' + cocode,
        success: function (result) {

            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcInCocode = $('#divAtcInCocode1');
                    $divAtcInCocode.html(TOPCO.convertToHTML(result));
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
        url: '../../Handlers/eForm049.ashx?method=GetEmpData&CoCode=' + cocode + '&EmpNo=' + empno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }
            $('#atcOutCocode input').val(data.coabbv);
            $('#atcOutDeptno input').val(data.deptabbv);
            $('#lblOriDuty').text(data.duty);
            $('#lblOriDClass').text(data.dclassname);
            $('#hidOriLeader').val(data.leader);
            $('#lblOriLeader').text(data.leadername);
            $('#lblOriJobType').text(data.jobtypename);
            $('#hidOriDClss').val(data.dclass);
            $('#ddlDClass select').val(data.dclass);
            $('#hidOriJobType').val(data.jobtype);
            $('#ddlJobType select').val(data.jobtype);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

function atcInDeptnoOnChange(e, row, text) {
    var cocode = row.COCODE;
    var deptno = row.DEPTNO;

    if (cocode == "" && deptno == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?method=GetLeader&CoCode=' + cocode + '&DeptNo=' + deptno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }
            $('#atcNewLeader input').val(data.leadername);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}