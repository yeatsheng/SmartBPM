$(document).ready(function () {
    let distri_tables = document.getElementsByName('distri_table');
    for (let i = 0; i < distri_tables.length; i++) {
        if (i != 0) {
            $('#' + distri_tables[i].id).hide();
        }
    }
    let tabs = document.getElementsByClassName('nav-link');
    for (let i = 0; i < tabs.length; i++) {
        if (i == 0) {
            $('#' + tabs[i].id).toggleClass('active');
        }
    }
    let deptlists = document.getElementsByName('deptlist');
    for (let i = 0; i < deptlists.length; i++) {
        if (i != 0) {
            $('#' + deptlists[i].id).hide();
        }
    }
});
function switchTab(group_id) {

    $('div[name="distri_table"]').hide();
    $('#distri_table_' + group_id).show();

    $('div[name="deptlist"]').hide();
    $('#deptlist_' + group_id).show();

    $('a.nav-link').removeClass('active');
    $('#tab_' + group_id).addClass('active')
}
$(document).on('click', 'img[name="remarkIcon"]', function () {
    $('#leader_remark_' + this.title.replace('icon_', '')).toggleClass('hidden');
    if ($('#leader_remark_' + this.title.replace('icon_', '')).attr('class').indexOf('hidden') > -1) {
        let imgSrc = $('img[title=' + this.title + ']').attr('src');
        $('img[title=' + this.title + ']').attr('src', imgSrc.replace('Collapse', 'Expand'));
    } else {
        let imgSrc = $('img[title=' + this.title + ']').attr('src');
        $('img[title=' + this.title + ']').attr('src', imgSrc.replace('Expand', 'Collapse'));
    }
});
$(document).on('click', '#btnExpand', function () {
    let icons = $('img[name=remarkIcon]');
    for (var i = 0; i < icons.length; i++) {
        let icon = icons[i];
        $("#" + icon.title.replace('icon_', 'leader_remark_')).removeClass('hidden');
    }
});
$(document).on('click', '#btnCollapse', function () {
    let icons = $('img[name=remarkIcon]');
    for (var i = 0; i < icons.length; i++) {
        let icon = icons[i];
        $("#" + icon.title.replace('icon_', 'leader_remark_')).addClass('hidden');
    }
});
function countingDeptAndEmplist() {
    //計算部門評等人數
    var depts = $('div[name="emplist"]');
    for (var i = 0; i < depts.length; i++) {
        var deptno = $('#' + depts[i].id).data('dept');
        var groupid = $('#' + depts[i].id).data('group');
        countingRemarkedInDeptInfo(deptno, groupid);
    }
    //計算分配表上差異人數
    var groups = $('div[name="deptlist"]');
    for (var i = 0; i < groups.length; i++) {
        var groupid = $('#' + groups[i].id).data('group');
        diffDistribu(groupid);
    }
}
$(document).on('change', 'input[title="inputScore"], input[title="inputRemark"]', function () {
    fillD1Table();
    countingDeptAndEmplist();
});

function fillD1Table() {
    let employees = document.getElementsByName("empscore");
    for (let i = 0; i < employees.length; i++) {
        let deptno = employees[i].querySelectorAll('div[name="deptinfo"]')[0].title;
        let deptname = employees[i].querySelectorAll('div[name="deptinfo"]')[0].innerHTML;
        let empno = employees[i].querySelectorAll('div[name="empinfo"]')[0].title;
        let empname = employees[i].querySelectorAll('div[name="empinfo"] a')[0].innerHTML;
        let score = employees[i].querySelectorAll('input[title="inputScore"]')[0].value;
        let remark = employees[i].querySelectorAll('input[title="inputRemark"]')[0].value;
        let surank = employees[i].querySelectorAll('span[title="hdSurank"]')[0].innerHTML;

        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[1].setValue(deptno);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[2].setValue(deptname);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[3].setValue(empno);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[4].setValue(empname);

        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[5].setValue(score);//評分
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[6].setValue(GetGradeByScore(score));//評等
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[7].setValue(remark);//調整說明
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[8].setValue(surank);//主管在該頁籤之層級

        countingRemarkedInDeptInfo(deptno);
    }
}
function diffDistribu(group) {
    //分group取得分配人數
    let count_total = numeral($('#distri_count_total_' + group).html());
    let count_s = numeral($('#distri_count_s_' + group).html());
    let count_a = numeral($('#distri_count_a_' + group).html());
    let count_b = numeral($('#distri_count_b_' + group).html());
    let count_c = numeral($('#distri_count_c_' + group).html());
    let count_d = numeral($('#distri_count_d_' + group).html());

    //計算網頁上受評員工的評等人數(實際人數)
    let marked_count_total = 0;
    let marked_count_s = 0;
    let marked_count_a = 0;
    let marked_count_b = 0;
    let marked_count_c = 0;
    let marked_count_d = 0;
    let depts = $('#deptlist_' + group + ' div[name="emplist"]');
    for (var i = 0; i < depts.length; i++) {
        let deptno = depts[i].id.replace('emplist_', '');
        marked_count_s += numeral($('#deptcount_s_' + deptno + '_' + group).html())._value;
        marked_count_a += numeral($('#deptcount_a_' + deptno + '_' + group).html())._value;
        marked_count_b += numeral($('#deptcount_b_' + deptno + '_' + group).html())._value;
        marked_count_c += numeral($('#deptcount_c_' + deptno + '_' + group).html())._value;
        marked_count_d += numeral($('#deptcount_d_' + deptno + '_' + group).html())._value;
        marked_count_total += numeral($('#deptcount_total_' + deptno + '_' + group).html())._value;
    }

    //計算完後寫入表格
    $('#marked_count_total_' + group).html(marked_count_total);
    $('#marked_count_s_' + group).html(marked_count_s);
    $('#marked_count_a_' + group).html(marked_count_a);
    $('#marked_count_b_' + group).html(marked_count_b);
    $('#marked_count_c_' + group).html(marked_count_c);
    $('#marked_count_d_' + group).html(marked_count_d);

    //計算分配人數與實際人數差值
    let diff_count_total = marked_count_total - count_total._value;
    let diff_count_s = marked_count_s - count_s._value;
    let diff_count_a = marked_count_a - count_a._value;
    let diff_count_b = marked_count_b - count_b._value;
    let diff_count_c = marked_count_c - count_c._value;
    let diff_count_d = marked_count_d - count_d._value;
    //計算完後寫入表格
    $('#diff_count_total_' + group).html(diff_count_total);
    $('#diff_count_s_' + group).html(diff_count_s);
    $('#diff_count_a_' + group).html(diff_count_a);
    $('#diff_count_b_' + group).html(diff_count_b);
    $('#diff_count_c_' + group).html(diff_count_c);
    $('#diff_count_d_' + group).html(diff_count_d);
}
function countingRemarkedInDeptInfo(deptno, group) {
    let count_s = 0;
    let count_a = 0;
    let count_b = 0;
    let count_c = 0;
    let count_d = 0;
    let count_total = 0;
    let empscores = $('#emplist_' + deptno + '_' + group + ' div[name="empscore"]');
    for (var i = 0; i < empscores.length; i++) {
        let empno = $('#' + empscores[i].id).data("empno");
        let score = empscores[i].querySelectorAll("input")[0].value;
        let grade = GetGradeByScore(score);
        if (grade == grade_langs["grade_A_double_plus"]) {
            count_s++;
            count_total++;
        }
        else if (grade.indexOf(grade_langs["grade_A"]) > -1) {
            count_a++;
            count_total++
        }
        else if (grade.indexOf(grade_langs["grade_B"]) > -1) {
            count_b++;
            count_total++
        }
        else if (grade.indexOf(grade_langs["grade_C"]) > -1) {
            count_c++;
            count_total++;
        }
        else if (grade.indexOf(grade_langs["grade_D"]) > -1) {
            count_d++;
            count_total++;
        }
        $('#grade_' + empno).html(grade);
    }
    $('#deptcount_s_' + deptno + '_' + group).html(count_s);
    $('#deptcount_a_' + deptno + '_' + group).html(count_a);
    $('#deptcount_b_' + deptno + '_' + group).html(count_b);
    $('#deptcount_c_' + deptno + '_' + group).html(count_c);
    $('#deptcount_d_' + deptno + '_' + group).html(count_d);
    $('#deptcount_total_' + deptno + '_' + group).html(count_total);

    //抓該主管代表的分數 & 格子 計算grade

}
function GetGradeByScore(score) {
    if (score == '' || score == undefined) return '';
    let score_value = numeral(score).value();
    let grade = '';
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
function CheckScoreAndRemark() {
    let msg = ''
    let employees = $('div[name=empscore]');
    for (var i = 0; i < employees.length; i++) {
        let deptno = employees[i].querySelectorAll('div[name="deptinfo"]')[0].title;
        let deptname = employees[i].querySelectorAll('div[name="deptinfo"]')[0].innerHTML;
        let empno = employees[i].querySelectorAll('div[name="empinfo"]')[0].title;
        let empname = employees[i].querySelectorAll('div[name="empinfo"]')[0].innerHTML;
        let score = employees[i].querySelectorAll('input[title="inputScore"]')[0].value;
        let remark = employees[i].querySelectorAll('input[title="inputRemark"]')[0].value;
        let remarkSpans = employees[i].querySelectorAll('span[title="showRemark"]');
        let hasOtherRemark = false;
        for (var j = 0; j < remarkSpans.length; j++) {
            if (remarkSpans[j].innerHTML.length > 0) {
                hasOtherRemark = true;
                break;
            }
        }
        if (score >= 85 && remark.length == 0 && !hasOtherRemark) {
            msg += empno + empname + resultMsg["RemarkRequired"] + '\r\n';
        }
        if (score.length == 0) {
            msg += empno + empname + resultMsg["ScoreEmpty"] + '\r\n';
        }
    }
    return msg;
}


function doTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm055.ashx?method=DoTransaction', data['FormData']);

    if (resultData != null) {
        if (resultData.updateDMB005Result == false) {
            alert(resultMsg["DMB005Failed"]);
            return false;
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM055.LeaderName + ' : ' + Common['FormTitle']);
    return true;
}
function validation(data) {
    let alertMsg = '';

    TOPCO.tempData = data;

    alertMsg = CheckScoreAndRemark();

    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}
function doTemporarySave(data) {
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm055.ashx?method=DoTemporarySave', data['FormData']);

    if (resultData != null) {
        //暫存更新DMB005成功後須顯示完成字樣
        if (resultData.updateDMB005Result == true) {
            alert(resultMsg["DMB005Success"]);
        }
        else {
            alert(resultMsg["DMB005Failed"]);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM055.LeaderName + ' : ' + Common['FormTitle']);
    return false;
}
function checkDecimal(trigger) {
    // Define a regular expression pattern for decimal numbers
    var value = trigger.value;

    if (value != null) {
        value = value.replace(/[^\d.]/g, "").replace(/^\./g, "").replace(/\.{2,}/g, ".").replace(".", "$#$").replace(/\./g, "").replace("$#$", ".");
    }

    document.getElementById(trigger.id).value = value;
}