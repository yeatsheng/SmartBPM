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
function fixedNumber(value) {
    if (value.trim() === '') {
        return value;
    }

    if (!/^\d+[.]?[0-9]?$/.test(value)) {
        value = /\d+[.]?[0-9]?/.exec(value);
    }

    if (value > 100) {
        value = '100';
    }

    return value;
}
function checkScore(trigger) {
    var value = fixedNumber(trigger.querySelector('input').value);
    trigger.querySelector('input').value = value;
}
//檢查評分項分數
function checkItemScore() {
    var inputItems = $('input[title=inputItemScore]')
    for (var i = 0; i < inputItems.length; i++) {
        var inputItem = inputItems[i];
        var score = fixedNumber($('#' + inputItem.id).val());
        $('#' + inputItem.id).val(score);
    }
}
//評分項分數變更
function changeItemScore() {
    var gridD2 = agent.findGridFromTableName('', 'FRM057_D2');
    var d2Count = gridD2.getBlockCountDom();

    var inputItems = $('input[title=inputItemScore]')
    for (var i = 0; i < inputItems.length; i++) {
        var inputItem = inputItems[i];
        var thisSignuser = inputItem.parentElement.getAttribute('name');
        var thisItemNo = inputItem.parentElement.parentElement.parentElement.getAttribute('name').split('_')[1];
        var score = numeral($('#' + inputItem.id).val())._value;
        var weight = numeral(inputItem.parentElement.parentElement.parentElement.querySelectorAll('div')[2].innerHTML.replace('%', ''))._value;
        var iScore = numeral(score * (weight / 100)).format('0.0');
        inputItem.parentElement.parentElement.parentElement.querySelector('span[name=itemScoreFinal]').innerHTML = iScore;

        //各項評分寫入FRM057_D2
        for (var j = 0; j < d2Count; j++) {
            var supervisor = gridD2.Blocks[j].Eles[2].getValue();
            var item_no = gridD2.Blocks[j].Eles[3].getValue();
            if (supervisor == thisSignuser && item_no == thisItemNo) {
                gridD2.Blocks[j].Eles[4].setValue(score);
            }
        }
    }        

    //顯示總分與評等
    var itemScores = $('span[name=itemScoreFinal]');
    var totalItemScore = 0;
    for (var i = 0; i < itemScores.length; i++) {
        var itemScore = numeral(itemScores.eq(i).html())._value;
        totalItemScore += itemScore;
    }

    totalItemScore = numeral(totalItemScore).format('0.0');
    $('#itemScoreTotal').html(totalItemScore);
    $('#itemScoreGrade').html("(" + GetGradeByScore(totalItemScore) + ")");

    //總分寫入FRM057_D1
    var gridD1 = agent.findGridFromTableName('', 'FRM057_D1');
    var d1Count = gridD1.getBlockCountDom();
    for (var i = 0; i < d1Count; i++) {
        var supervisor = gridD1.Blocks[i].Eles[1].getValue();
        if (supervisor == thisSignuser) {
            gridD1.Blocks[i].Eles[5].setValue(totalItemScore);
        }
    }
}
function changeComment(trigger) {
    var comment = $('#' + trigger.id).val();
    var thisSignuser = trigger.parentElement.getAttribute('name');
    var gridD1 = agent.findGridFromTableName('', 'FRM057_D1');
    var d1Count = gridD1.getBlockCountDom();
    for (var i = 0; i < d1Count; i++) {
        var supervisor = gridD1.Blocks[i].Eles[1].getValue();
        if (supervisor == thisSignuser) {
            gridD1.Blocks[i].Eles[6].setValue(comment);
        }
    }
}
function getGradeApprove(score, trigger) {
    trigger.dom.querySelector('span').innerHTML = GetGradeByScore(score);
}