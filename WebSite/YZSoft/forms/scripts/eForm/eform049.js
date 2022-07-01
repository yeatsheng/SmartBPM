$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {

        TOPCO.tempData = data;//將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

        TOPCO.showLoading();
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm049.ashx?method=DoTransaction',
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {

                try {
                    var data = JSON.parse(result);

                    //將要寫入的資料補充進去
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

    TOPCO.FnBeforeSubmit = function (data) {
        TOPCO.tempData = data;//將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

        if (!validation(data)) return false;

        TOPCO.showLoading();
        $.ajax({
            type: 'Post',
            url: '../../Handlers/eForm049.ashx?method=DoTransaction',
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {

                try {
                    var data = JSON.parse(result);

                    //將要寫入的資料補充進去
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'BPstation', data.BPstation);
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'DestinationUser', data.DestinationUser);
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
});
function validation(data) {

    var msg = '';
    var frm049 = data['FormData']['FRM049'];
    frm049['ChangeEmpno'] = $('#atcChangeEmpno input[type=hidden]').val();
    frm049['OutCocode'] = $('#ext-element-18').val();
    frm049['OutDeptName'] = $('#atcOutDeptno input[type=text]').val();
    frm049['NewDeptName'] = $('#atcNewDeptno input[type=text]').val();
    frm049['NewLeaderEmpName'] = $('#atcNewLeaderEmpno input[type=text]').val();
    frm049['NewJobType'] = $('#ddlNewJobType select').val();
    if (frm049['ChangeEmpCocode'] == '') {
        msg += (validateMsg['atcSelectCocodeValue'] + '\n');
        result = false;
    }
    if (frm049['ChangeEmpno'] == '') {
        msg += (validateMsg['atcSelectEmpValue'] + '\n');
        result = false;
    }
    if (frm049['ChangeReason'] == '') {
        msg += (validateMsg['txtChangeReasonValue'] + '\n');
        result = false;
    }
    if (frm049['EffectDate'] == '') {
        msg += (validateMsg['dtpEffectDateValue'] + '\n');
        result = false;
    }
    if (frm049['OutCocode'] == '') {
        msg += (validateMsg['atcOutCocodeValue'] + '\n');
        result = false;
    }
    if (frm049['OutDeptName'] == '') {
        msg += (validateMsg['atcOutDeptnoValue'] + '\n');
        result = false;
    }
    if (frm049['NewCocode'] == '') {
        msg += (validateMsg['atcNewCocodeValue'] + '\n');
        result = false;
    }
    if (frm049['NewDeptName'] == '') {
        msg += (validateMsg['atcNewDeptnoValue'] + '\n');
        result = false;
    }
    if (frm049['NewLeaderEmpName'] == '') {
        msg += (validateMsg['atcNewLeaderValue'] + '\n');
        result = false;
    }
    if (frm049['NewJobType'] == '') {
        msg += (validateMsg['ddlNewJobTypeValue'] + '\n');
        result = false;
    }
    if (frm049['IsReportToChairman'] == '') {
        msg += (validateMsg['rblIsReportToChairmanValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {
    TOPCO.setFormValue('FRM049', 'ChangeEmpCocode', $('#atcChangeEmpCocode input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'ChangeEmpno', $('#atcChangeEmpno input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'ChangeEmpName', $('#atcChangeEmpno input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'ChangeReason', $('#txtChangeReason textarea').val());
    TOPCO.setFormValue('FRM049', 'EffectDate', $('#dtpEffectDate input').val());
    TOPCO.setFormValue('FRM049', 'OutCocode', $('#atcOutCocode input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'OutCocodeName', $('#atcOutCocode input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'OutDeptno', $('#atcOutDeptno input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'OutDeptName', $('#atcOutDeptno input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'OutLeaderEmpno', $('#hidOutLeaderEmpno').val());
    TOPCO.setFormValue('FRM049', 'OutLeaderEmpName', $('#lblOutLeaderEmpno').text());
    TOPCO.setFormValue('FRM049', 'OutDutyScript', $('#lblOutDutyScript').text());
    TOPCO.setFormValue('FRM049', 'OutDClass', $('#hidOutDClass').val());
    TOPCO.setFormValue('FRM049', 'OutJobType', $('#hidOutJobType').val());
    TOPCO.setFormValue('FRM049', 'OutJobTypeName', $('#lblOutJobType').text());
    TOPCO.setFormValue('FRM049', 'NewCocode', $('#atcNewCocode input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'NewCocodeName', $('#atcNewCocode input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'NewDeptno', $('#atcNewDeptno input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'NewDeptName', $('#atcNewDeptno input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'NewLeaderEmpno', $('#atcNewLeaderEmpno input[type=hidden]').val());
    TOPCO.setFormValue('FRM049', 'NewLeaderEmpName', $('#atcNewLeaderEmpno input[type=text]').val());
    TOPCO.setFormValue('FRM049', 'NewDutyScript', $('#ddlNewDutyScript select').val());
    TOPCO.setFormValue('FRM049', 'NewDClass', $('#ddlNewDClass select').val());
    TOPCO.setFormValue('FRM049', 'NewJobType', $('#ddlNewJobType select').val());
    TOPCO.setFormValue('FRM049', 'NewJobTypeName', $('#ddlNewJobType select :selected').text());
    TOPCO.setFormValue('FRM049', 'IsPayrollChanged', $("input:radio[name='rblIsPayrollChanged']:checked").val());
    TOPCO.setFormValue('FRM049', 'IsLongTermOversea', $("input:radio[name='rblIsLongTermOversea']:checked").val());
    TOPCO.setFormValue('FRM049', 'IsReportToChairman', $("input:radio[name='rblIsReportToChairman']:checked").val());
}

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
            $('#ext-element-18').val(data.cocode);
            $('#atcOutCocode_txt_Text').val(data.coabbv);
            $('#ext-element-22').val(data.deptno);
            $('#atcOutDeptno_txt_Text').val(data.deptabbv);
            $('#lblOutDutyScript').text(data.duty);
            $('#lblOutDClass').text(data.dclassname);
            $('#hidOutLeaderEmpno').val(data.leader);
            $('#lblOutLeaderEmpno').text(data.leadername);
            $('#lblOutJobType').text(data.jobtypename);
            $('#hidOutDClass').val(data.dclass);
            $('#ddlNewDClass select').val(data.dclass);
            $('#hidOutJobType').val(data.jobtype);
            $('#ddlNewJobType select').val(data.jobtype);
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
            $('#atcNewLeaderEmpno input[type=hidden]').val(data.leader);
            $('#atcNewLeaderEmpno input[type=text]').val(data.leadername);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
function GetDClassNamec(val, event, el) {
    var arr = ["零", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四"]
    if (val != '')
        $(el).find('span').append(arr[parseInt(val)] + "職等");
    return false;
}
function GetEffectDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

