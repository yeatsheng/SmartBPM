var formId = "FRM061";
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm061.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM061', 'DestinationUserD', resultData.DestinationUserD);

    return true;
}
function approveDoTransaction(data) {

    var bpStation = $("#hidBpStation").val();
    if (bpStation == 'B' || bpStation == 'E') {
        fillMasterFormData(bpStation, data);
        fillD1Table(data);
    }

    if (!validation(bpStation, data)) return false;

    TOPCO.tempData = data;

    return true;
}
function validation(bpStation, data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    if (bpStation == 'B' || bpStation == 'D') {
        for (var i = 0; i < data['FormData']['FRM061_D1'].length; i++) {
            if (data['FormData']['FRM061_D1'][i].Score == '' || data['FormData']['FRM061_D1'][i].Score == undefined) {
                alertMsg += data['FormData']['FRM061_D1'][i].ItemName + '未輸入分數 \r\n';
            }
        }

        if (data['FormData']['FRM061'].Comment == '' || data['FormData']['FRM061'].Comment == undefined) {
            alertMsg += '請輸入單位主管評語 \r\n';
        }
        if (data['FormData']['FRM061'].Result == '' || data['FormData']['FRM061'].Result == undefined) {
            alertMsg += '請選擇單位主管評語考核結果 \r\n';
        }
        else if (data['FormData']['FRM061'].Result == '1') {
            if (data['FormData']['FRM061'].ModifySalary == '' || data['FormData']['FRM061'].ModifySalary == undefined) {
                alertMsg += '請選擇是否調薪 \r\n';
            }
        }
        else if (data['FormData']['FRM061'].Result == '3') {
            if (data['FormData']['FRM061'].ExtendDate == '' || data['FormData']['FRM061'].ExtendDate == undefined) {
                alertMsg += '請輸入延長試用期 \r\n';
            }
        }
    }
    if (bpStation == 'E') {
        if (data['FormData']['FRM061'].HR_Result == '' || data['FormData']['FRM061'].HR_Result == undefined) {
            alertMsg += '請確認最終考核結果 \r\n';
        }
        else if (data['FormData']['FRM061'].Result == '3') {
            if (data['FormData']['FRM061'].HR_ExtendDate == '' || data['FormData']['FRM061'].HR_ExtendDate == undefined) {
                alertMsg += '請輸入延長試用期 \r\n';
            }
        }
        else if (data['FormData']['FRM061'].Result == '4') {
            if (data['FormData']['FRM061'].HR_ExtendComment == '' || data['FormData']['FRM061'].HR_ExtendComment == undefined) {
                alertMsg += '請輸入員工不同意延長之原因 \r\n';
            }
        }
    }

    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}
function fillMasterFormData(bpStation, data) {
    //單位主管核定結果 BPStation = B or D
    let leaderResult;
    let leaderResultInputs = $('input[name=leaderResult]');
    if (bpStation == 'B') {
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

    //人事主管確認核定結果 BPStation = E
    let HRResult;
    let HRResultInputs = $('input[name=HRResult]');
    if (bpStation == 'E') {
        for (var i = 0; i < HRResultInputs.length; i++) {
            if (HRResultInputs[i].checked) {
                HRResult = HRResultInputs[i].value;
            }
        }
        if (HRResult == '3') {
            TOPCO.setFormValue(formId, 'HR_ExtendDate', $('#cpHRExtend').val());
            data['FormData']['FRM061'].HR_ExtendDate = $('#cpHRExtend').val();
        }
        else if (HRResult == '4') {
            TOPCO.setFormValue(formId, 'HR_ExtendComment', $('#').val());
            data['FormData']['FRM061'].HR_ExtendComment = $('#').val();
        }
        TOPCO.setFormValue(formId, 'HR_Result', HRResult);
        data['FormData']['FRM061'].HR_Result = HRResult;
    }
}
function fillD1Table(data) {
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