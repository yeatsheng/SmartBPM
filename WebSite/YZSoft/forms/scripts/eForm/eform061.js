var formId = "FRM061";
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm061.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM061', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM061', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM061.NewDeptName + '-(' + data.FormData.FRM061.NewEmpNo + ')' + data.FormData.FRM061.NewEmpName + ' : ' + Common['FormTitle']);

    return true;
}
function approveDoTransaction(data, action) {
    var bpStation = $("#hidBpStation").val();
    //直屬主管
    if (bpStation == 'B') {
        SetResult(data);
        SetScoreItems(data);
    }
    //人事主管
    if (bpStation == 'E') {
        SetHRResult(data);
    }

    if (!validation(bpStation, data)) return false;

    TOPCO.tempData = data;

    if (bpStation == 'B' || bpStation == 'D') {
        //action為送件則略過集董簽核
        var resultData = TOPCO.ajax('../../Handlers/eForm061.ashx?method=DoTransaction', data['FormData']);
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = resultData.DestinationUserD;
        if ((action == '送件' || $('#hidIsReportToChairman').val() == 'NO') && destinationuserD.indexOf(groupChairman) >= 0) {
            if (bpStation == 'B') {
                destinationuserD = destinationuserD.replace(groupChairman, '');
            }
            if (bpStation == 'D') {
                destinationuserD = destinationuserD.replace(';' + groupChairman, '');
            }
        }
        TOPCO.setFormValue('FRM061', 'DestinationUserD', destinationuserD);
    }
    if (bpStation == 'FINISH') {
        TOPCO.ajax('../../Handlers/eForm061.ashx?method=DoTransaction', data['FormData']);
    }

    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM061.NewDeptName + '-(' + data.FormData.FRM061.NewEmpNo + ')' + data.FormData.FRM061.NewEmpName + ' : ' + Common['FormTitle']);
    return true;
}
function validation(bpStation, data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    if (bpStation == 'B') {
        for (var i = 0; i < data['FormData']['FRM061_D1'].length; i++) {
            if (data['FormData']['FRM061_D1'][i].Score == '' || data['FormData']['FRM061_D1'][i].Score == undefined) {
                alertMsg += data['FormData']['FRM061_D1'][i].ItemName + validateMsg["txtScore"] + '\r\n';
            }
        }

        if (data['FormData']['FRM061'].Comment == '' || data['FormData']['FRM061'].Comment == undefined) {
            alertMsg += validateMsg["txtLeaderComment"] + '\r\n';
        }

        if (data['FormData']['FRM061'].Result == '' || data['FormData']['FRM061'].Result == undefined) {
            alertMsg += validateMsg["txtLeaderResult"] + '\r\n';
        }
        else if (data['FormData']['FRM061'].Result == '1') {
            if (data['FormData']['FRM061'].ModifySalary == '' || data['FormData']['FRM061'].ModifySalary == undefined) {
                alertMsg += validateMsg["txtModifySalary"] + '\r\n';
            }
        }
        else if (data['FormData']['FRM061'].Result == '3') {
            if (data['FormData']['FRM061'].ExtendDate == '' || data['FormData']['FRM061'].ExtendDate == undefined) {
                alertMsg += validateMsg["txtExtendTrial"] + '\r\n';
            }
        }

        let BScore = numeral(data['FormData']['FRM061'].BScore)._value;
        if (BScore > 100) {
            alertMsg += validateMsg["txtScoreMax"] + '\r\n';
        }
    }
    if (bpStation == 'E') {
        if (data['FormData']['FRM061'].HR_Result == '' || data['FormData']['FRM061'].HR_Result == undefined) {
            alertMsg += validateMsg["txtHRAdminResult"] + '\r\n';
        }
        else if (data['FormData']['FRM061'].HR_Result == '3') {
            if (data['FormData']['FRM061'].HR_ExtendDate == '' || data['FormData']['FRM061'].HR_ExtendDate == undefined) {
                alertMsg += validateMsg["txtExtendDate"] + '\r\n';
            }
        }
        else if (data['FormData']['FRM061'].HR_Result == '4') {
            if (data['FormData']['FRM061'].HR_ExtendComment == '' || data['FormData']['FRM061'].HR_ExtendComment == undefined) {
                alertMsg += validateMsg["txtExtendReason"] + '\r\n';
            }
        }
    }

    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}
function SetResult(data) {
    //單位主管核定結果 BPStation = B or D
    let leaderResult;
    let leaderResultInputs = $('input[name=leaderResult]');
    for (var i = 0; i < leaderResultInputs.length; i++) {
        if (leaderResultInputs[i].checked) {
            leaderResult = leaderResultInputs[i].value;
        }
    }
    if (leaderResult == '1') {
        let modifySalary;
        let modifySalaryInputs = $('input[name=modifySalary]');
        for (var i = 0; i < modifySalaryInputs.length; i++) {
            if (modifySalaryInputs[i].checked) {
                modifySalary = modifySalaryInputs[i].value;
            }
        }
        TOPCO.setFormValue(formId, 'ModifySalary', modifySalary);
        data['FormData']['FRM061'].ModifySalary = modifySalary;
    }
    else if (leaderResult == '3') {
        TOPCO.setFormValue(formId, 'ExtendDate', $('#cpExtend').val());
        data['FormData']['FRM061'].ExtendDate = $('#cpExtend').val();
    }
    TOPCO.setFormValue(formId, 'Result', leaderResult);
    data['FormData']['FRM061'].Result = leaderResult;

    let BScore = numeral($('#divBpartTotal').html())._value;
    TOPCO.setFormValue(formId, 'BScore', BScore);
    data['FormData']['FRM061'].BScore = BScore;

    let Total = numeral($('#divTotal').html())._value;
    TOPCO.setFormValue(formId, 'Total', Total);
    data['FormData']['FRM061'].Total = Total;
}
function SetHRResult(data) {
    //人事主管確認核定結果 BPStation = E
    let HRResult;
    let HRResultInputs = $('input[name=HRResult]');
    for (var i = 0; i < HRResultInputs.length; i++) {
        if (HRResultInputs[i].checked) {
            HRResult = HRResultInputs[i].value;
        }
    }
    if (HRResult == '3') {
        TOPCO.setFormValue(formId, 'HR_ExtendDate', $('#cpHRExtend').val());
        data['FormData']['FRM061'].HR_ExtendDate = $('#cpHRExtend').val();
    }
    TOPCO.setFormValue(formId, 'HR_Result', HRResult);
    data['FormData']['FRM061'].HR_Result = HRResult;
}
function SetScoreItems(data) {
    let scoreItems = document.getElementsByName("scoreItem");
    for (let i = 0; i < scoreItems.length; i++) {
        let item = scoreItems[i].querySelector('div:nth-child(1)').title
        let itemname = scoreItems[i].querySelector('div:nth-child(1) span').innerHTML;
        let score = scoreItems[i].querySelector('div:nth-child(3) input').value

        agent.findGridFromTableName('', 'FRM061_D1').Blocks[i].Eles[1].setValue(item);
        agent.findGridFromTableName('', 'FRM061_D1').Blocks[i].Eles[2].setValue(itemname);
        agent.findGridFromTableName('', 'FRM061_D1').Blocks[i].Eles[3].setValue(score);
        agent.findGridFromTableName('', 'FRM061_D1').Blocks[i].Eles[4].setValue(YZSoft.LoginUser.Account);

        data['FormData']['FRM061_D1'][i].Item = item;
        data['FormData']['FRM061_D1'][i].ItemName = itemname;
        data['FormData']['FRM061_D1'][i].Score = score;
        data['FormData']['FRM061_D1'][i].XUser = YZSoft.LoginUser.Account;
    }
}
function GetDatetimeNow() {
    var now = new Date();

    var year = now.getFullYear();
    var month = String(now.getMonth() + 1).padStart(2, '0');
    var day = String(now.getDate()).padStart(2, '0');
    var hours = String(now.getHours()).padStart(2, '0');
    var minutes = String(now.getMinutes()).padStart(2, '0');
    var seconds = String(now.getSeconds()).padStart(2, '0');

    return year + '/' + month + '/' + day + ' ' + hours + ':' + minutes + ':' + seconds;

}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}

function computeScores() {
    let AScore = numeral($('#divApartTotal span').html())._value;
    let BScore = 0;
    let scoreItems = document.getElementsByName("scoreItem");
    for (let i = 0; i < scoreItems.length; i++) {
        let score = scoreItems[i].querySelector('div:nth-child(3) input').value
        let scoreValue = numeral(score)._value;
        BScore += scoreValue;
    }
    BScore = BScore.toFixed(1);
    $('#divBpartTotal').html(BScore);
    $('#divTotal').html(BScore - AScore);
}

function leaderResultChange(trigger) {
    var selectedValue = trigger.value;
    $('input[name=modifySalary]').prop('checked', false);
    if (selectedValue == '1') {
        $('input[name=modifySalary]').prop('disabled', false);
    }
    else {
        $('input[name=modifySalary]').prop('disabled', true);
    }
}
function checkDecimal(trigger) {
    // Define a regular expression pattern for decimal numbers
    var value = trigger.value;

    if (value != null) {
        value = value.replace(/[^\d.]/g, "").replace(/^\./g, "").replace(/\.{2,}/g, ".").replace(".", "$#$").replace(/\./g, "").replace("$#$", ".");
    }

    document.getElementById(trigger.id).value = value;
}