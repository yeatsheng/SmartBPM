$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }
    //送件前事件
    TOPCO.FnBeforeSubmit = function (data) {
        
        var bpStation = $("#hfBpStation").val();
        if (bpStation === "E") {
            var lastStationE = data.FormData.FRM049.DestinationUserE;
            var loginUser = $("#hfloginUser").val();
            var lastStationEArray = lastStationE.split(';'); // 將 lastStationE 轉成陣列
            var lastStationEUser = lastStationEArray[lastStationEArray.length - 1]; // 取得人事階層最後一個員工
            if (lastStationEUser === loginUser) {//關卡E人員簽核完再執行MAIL
                sendHR();
            }
                
        }
        

        return applyDoTransaction(data);
    }

    TOPCO.FnAfterPost = function (info) {
        if (info.success == true) {

            //var bpStation = $("#hfBpStation").val();
            //if (bpStation === "E") {
            //    sendHR();
            //}
        }
    }

});



TOPCO.FnsReady.push(function () {
    var options = '';
    options += "<option value='0'></option>";
    for (var i = 0; i <= 14; i++) {
        if (i < 10)
            i = padLeft(i, 2);
        options += "<option value='" + i + "'>" + TOPCO.getDClassNamec(i); + "</option>";
    }
    $('#ddlNewDClass select').html(options);
    $('#ddlNewDClass select').val($('#hidNewDClass input').val());

    var intoutclass = $('#hidOutDClass input').val();
    var textoutclass = TOPCO.getDClassNamec(intoutclass);
    $('#lblOutDClass').text(textoutclass);

    var intnewclass = $('#hidNewDClass input').val();
    var textnewclass = TOPCO.getDClassNamec(intnewclass);
    $('#lblNewDClass').text(textnewclass);
});
function applyDoTransaction(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    var frm049 = data['FormData']['FRM049'];
    frm049['NewLeaderEmpno'] = $('#divAtcInCocode1 div[id *= "atcNewLeaderEmpno_xtxt_Value"] input').val();

    frm049['ChangeEmpno'] = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Value"] input').val();
    //var ChangeEmpNameVal = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Text"] input').val();
    frm049['OutCocode'] = $('#atcOutCocode_xtxt_Value input').val();
    var OutCocodeNameVal = $('#atcOutCocode_xtxt_Text input').val();
    /*var ChangeEmpCocodeVal = $('#atcChangeEmpCocode_xtxt_Text input').val(); */
    TOPCO.tempData = data;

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
                TOPCO.setFormValue('FRM049', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM049', 'DestinationUserB', data.DestinationUserB);
                TOPCO.setFormValue('FRM049', 'DestinationUserC', data.DestinationUserC);
                TOPCO.setFormValue('FRM049', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM049', 'DestinationUserE', data.DestinationUserE);
                TOPCO.setFormValue('FRM049', 'IsGoToGPChairman', data.IsGoToGPChairman);
                TOPCO.setFormValue('FRM049', 'ReportToPreSigner', data.ReportToPreSigner);
                TOPCO.setFormValue('FRM049', 'HasReportToBtn', data.HasReportToBtn);

                if (bpStation == "" || bpStation == undefined) {
                    var titleFolioAll = "";
                    var titleFolio = valueText["titleFolioText"];
                    var ChangeEmpNameVal = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Text"] input').val();
                    var ChangeEmpCocodeVal = $('#atcChangeEmpCocode_xtxt_Text input').val(); 
                    titleFolioAll = titleFolio + ChangeEmpCocodeVal + ChangeEmpNameVal;
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolioAll);
                }
                else {
                    var titleFolioAll = "";
                    var titleFolio = valueText["titleFolioText"];
                    var ChangeEmpNameVal = frm049['ChangeEmpName'];
                    var OutCocodeNameVal = frm049['OutCocodeName'];
                    titleFolioAll = titleFolio + OutCocodeNameVal + ChangeEmpNameVal;
                    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolioAll);
                }
                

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
    var frm049 = data['FormData']['FRM049'];
    frm049['ChangeEmpno'] = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Value"] input').val();
    frm049['OutCocode'] = $('#atcOutCocode_xtxt_Value input').val();
    frm049['OutDeptName'] = $('#atcOutDeptno_txt_Text').val();
    frm049['NewDeptName'] = $('#divAtcInCocode .ac_input').val();
    frm049['NewLeaderEmpName'] = $('#divAtcInCocode1 .ac_input').val();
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
    if (frm049['IsPayrollChanged'] == '') {
        msg += (validateMsg['rblIsPayrollChangedValue'] + '\n');
        result = false;
    } 
    if (frm049['IsLongTermOversea'] == '') {
        msg += (validateMsg['rblIsLongTermOverseaValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {
    var changeempno = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Value"] input').val();
    var changeempname = $('#divAtcSelectCocode .ac_input').val();
    var newdeptno = $('#divAtcInCocode div[id *= "atcNewDeptno_xtxt_Value"] input').val();
    var newdeptname = $('#divAtcInCocode .ac_input').val();
    var newleaderempno = $('#divAtcInCocode1 div[id *= "atcNewLeaderEmpno_xtxt_Value"] input').val();
    var newleaderempname = $('#divAtcInCocode1 .ac_input').val();
    
    TOPCO.setFormValue('FRM049', 'ChangeEmpCocode', $('#atcChangeEmpCocode_xtxt_Value input').val());
    TOPCO.setFormValue('FRM049', 'ChangeEmpno', changeempno);
    TOPCO.setFormValue('FRM049', 'ChangeEmpName', changeempname);
    TOPCO.setFormValue('FRM049', 'ChangeReason', $('#txtChangeReason textarea').val());
    TOPCO.setFormValue('FRM049', 'EffectDate', $('#dtpEffectDate input').val());
    TOPCO.setFormValue('FRM049', 'OutCocode', $('#atcOutCocode_xtxt_Value input').val());
    TOPCO.setFormValue('FRM049', 'OutCocodeName', $('#atcOutCocode_txt_Text').val());
    TOPCO.setFormValue('FRM049', 'OutDeptno', $('#atcOutDeptno_xtxt_Value input').val());
    TOPCO.setFormValue('FRM049', 'OutDeptName', $('#atcOutDeptno_txt_Text').val());
    TOPCO.setFormValue('FRM049', 'OutLeaderEmpno', $('#hidOutLeaderEmpno input').val());
    TOPCO.setFormValue('FRM049', 'OutLeaderEmpName', $('#lblOutLeaderEmpName').text().trim());
    TOPCO.setFormValue('FRM049', 'OutDutyScript', $('#lblOutDutyScript').text().trim());
    TOPCO.setFormValue('FRM049', 'OutDClass', $('#hidOutDClass input').val());
    TOPCO.setFormValue('FRM049', 'OutJobType', $('#hidOutJobType input').val());
    TOPCO.setFormValue('FRM049', 'OutJobTypeName', $('#lblOutJobTypeName').text().trim());
    TOPCO.setFormValue('FRM049', 'NewCocode', $('#atcNewCocode_xtxt_Value input').val());
    TOPCO.setFormValue('FRM049', 'NewCocodeName', $('#atcNewCocode_txt_Text').val());
    TOPCO.setFormValue('FRM049', 'NewDeptno', newdeptno);
    TOPCO.setFormValue('FRM049', 'NewDeptName', newdeptname);
    TOPCO.setFormValue('FRM049', 'NewLeaderEmpno', newleaderempno);
    TOPCO.setFormValue('FRM049', 'NewLeaderEmpName', newleaderempname);
    TOPCO.setFormValue('FRM049', 'NewDutyScript', $('#ddlNewDutyScript select').val().trim());
    TOPCO.setFormValue('FRM049', 'NewDClass', $('#hidNewDClass input').val());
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
            $('#atcOutCocode_xtxt_Value input').val(data.cocode);
            $('#atcOutCocode_txt_Text').val(data.coabbv);
            $('#atcOutDeptno_xtxt_Value input').val(data.deptno);
            $('#atcOutDeptno_txt_Text').val(data.deptabbv);
            $('#lblOutDutyScript').text(data.duty);
            $('#lblOutDClass').text(TOPCO.getDClassNamec(data.dclass));
            $('#hidOutLeaderEmpno input').val(data.leader);
            $('#lblOutLeaderEmpName').text(data.leadername);
            $('#lblOutJobTypeName').text(data.jobtypename);
            $('#hidOutDClass input').val(data.dclass);
            $('#hidNewDClass input').val(data.dclass);
            $('#ddlNewDClass select').val(data.dclass);
            $('#hidOutJobType input').val(data.jobtype);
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
            $('#atcNewLeaderEmpno_xtxt_Value input').val(data.leader);
            $('#atcNewLeaderEmpno_txt_Text').val(data.leadername);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
function GetEffectDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

function padLeft(str, lenght) {
    if (str.length >= lenght)
        return str;
    else
        return padLeft("0" + str, lenght);
}

function sendHR() {
    var tid = $("#hfDataTid").val();

    if (tid != "" && tid != undefined) {
        var pid = $("#hfDataPid").val();
        param = "&pid=" + pid + "&tid=" + tid;

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm049.ashx?method=SendRemindEmail' + param,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);

                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
}
