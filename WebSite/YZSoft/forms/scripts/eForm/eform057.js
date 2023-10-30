function doTransaction(data) {
    TOPCO.tempData = data;

    for (var i = 0; i < data.FormData.FRM057_D1.length; i++) {
        data.FormData.FRM057_D1[i].Grade = GetGradeByScore(data.FormData.FRM057_D1[i].Score);
    }
    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm057.ashx?method=DoTransaction', data['FormData']);

    if (resultData != null) {
        if (resultData.updateDMB005Result == false) {
            alert(resultMsg["DMB005Failed"]);
            return false;
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.APP_EFORM_COMMON.ApplyEmpName + ' : ' + Common['FormTitle']);
    return true;
}
function validation(data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    alertMsg = '';

    var frm057_d1 = data['FormData']['FRM057_D1'];
    var loginUser = $('#hfLoginUser').val();
    var commentExistBefore = false;
    for (var i = 0; i < frm057_d1.length; i++) {
        if (frm057_d1[i]["Comment"].length > 0) {
            commentExistBefore = true;
        }
        if (frm057_d1[i]["Signuser"] == loginUser) {
            if (frm057_d1[i]["Score"].length == 0) {
                alertMsg = validateMsg["txtScoreValue"];
            }
            if (frm057_d1[i]["Score"] >= 85 && frm057_d1[i]["Comment"].length == 0 && !commentExistBefore) {
                alertMsg = validateMsg["CommentRequired"];
            }
            break;
        }
    }

    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}
function doTemporarySave(data) {
    TOPCO.tempData = data;

    for (var i = 0; i < data.FormData.FRM057_D1.length; i++) {
        data.FormData.FRM057_D1[i].Grade = GetGradeByScore(data.FormData.FRM057_D1[i].Score);
    }
    var resultData = TOPCO.ajax('../../Handlers/eForm057.ashx?method=DoTemporarySave', data['FormData']);

    if (resultData != null) {
        //暫存更新DMB005成功後須顯示完成字樣
        if (resultData.updateDMB005Result == true) {
            alert(resultMsg["DMB005Success"]);
        }
        else {
            alert(resultMsg["DMB005Failed"]);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.APP_EFORM_COMMON.ApplyEmpName + ' : ' + Common['FormTitle']);
    return true;
}
function checkDecimal(trigger) {
    // Define a regular expression pattern for decimal numbers
    var value = trigger.value;

    if (value != null) {
        value = value.replace(/[^\d.]/g, "").replace(/^\./g, "").replace(/\.{2,}/g, ".").replace(".", "$#$").replace(/\./g, "").replace("$#$", ".");
    }

    document.getElementById(trigger.id).value = value;
}
function ChangeGradeByScore(trigger) {
    var score = trigger.parentElement.parentElement.querySelector('input').value
    trigger.parentElement.parentElement.parentElement.querySelector('#lblGrade').innerHTML = GetGradeByScore(score);
}
function GetGradeByScore(score) {
    if (score == '' || score == undefined) return '-----';
    let score_value = numeral(score).value();
    let grade = '-----';
    if (score_value >= 95) {
        grade = grade_langs["grade_A_double_plus"];
    }
    else if (score_value >= 90 && score_value < 95) {
        grade = grade_langs["grade_A_plus"];
    }
    else if (score_value >= 85 && score_value < 90) {
        grade = grade_langs["grade_A"];
    }
    else if (score_value >= 80 && score_value < 85) {
        grade = grade_langs["grade_A_minus"];
    }
    else if (score_value >= 76 && score_value < 80) {
        grade = grade_langs["grade_B_plus"];
    }
    else if (score_value >= 72 && score_value < 76) {
        grade = grade_langs["grade_B"];
    }
    else if (score_value >= 68 && score_value < 72) {
        grade = grade_langs["grade_B_minus"];
    }
    else if (score_value >= 60 && score_value < 68) {
        grade = grade_langs["grade_C"];
    }
    else if (score_value < 60) {
        grade = grade_langs["grade_D"];
    }
    return grade;
}
function checkScore(trigger) {
    var value = trigger.querySelector('input').value
    if (!/^\d+[.]?[1-9]?$/.test(value)) {
        trigger.querySelector('input').value = /\d+[.]?[1-9]?/.exec(value);
    }
    if (value > 100) {
        trigger.querySelector('input').value = '100';
    }
}
function getGradeApprove(score, trigger) {
    trigger.dom.querySelector('span').innerHTML = GetGradeByScore(score);
}