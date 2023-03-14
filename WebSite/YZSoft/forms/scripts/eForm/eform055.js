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
    $('#leader_remark_' + this.id.replace('icon_', '')).toggleClass('hidden');
});
function fillD1Table() {
    let employees = document.getElementsByName("empscore");
    for (let i = 0; i < employees.length; i++) {
        let deptno = employees[i].querySelectorAll('div[name="deptinfo"]')[0].title;
        let deptname = employees[i].querySelectorAll('div[name="deptinfo"]')[0].innerHTML;
        let empno = employees[i].querySelectorAll('div[name="empinfo"]')[0].title;
        let empname = employees[i].querySelectorAll('div[name="empinfo"]')[0].innerHTML;

        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[1].setValue(deptno);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[2].setValue(deptname);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[3].setValue(empno);
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[4].setValue(empname);

        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[5].setValue('');//評分
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[6].setValue('');//評等
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[7].setValue('');//調整說明
        agent.findGridFromTableName('', 'FRM055_D1').Blocks[i].Eles[8].setValue('');//主管層級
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
    let marked_count_total = numeral(0);
    let marked_count_s = numeral(0);
    let marked_count_a = numeral(0);
    let marked_count_b = numeral(0);
    let marked_count_c = numeral(0);
    let marked_count_d = numeral(0);
    //計算完後寫入表格
    $('marked_count_total_' + group).val(marked_count_total);
    $('marked_count_s_' + group).val(marked_count_s);
    $('marked_count_a_' + group).val(marked_count_a);
    $('marked_count_b_' + group).val(marked_count_b);
    $('marked_count_c_' + group).val(marked_count_c);
    $('marked_count_d_' + group).val(marked_count_d);

    //計算分配人數與實際人數差值
    let diff_count_total = count_total.difference(marked_count_total);
    let diff_count_s = count_s.difference(marked_count_s);
    let diff_count_a = count_a.difference(marked_count_a);
    let diff_count_b = count_b.difference(marked_count_b);
    let diff_count_c = count_c.difference(marked_count_c);
    let diff_count_d = count_d.difference(marked_count_d);
    //計算完後寫入表格
    $('diff_count_total_' + group).val(diff_count_s);
    $('diff_count_s_' + group).val(diff_count_s);
    $('diff_count_a_' + group).val(diff_count_a);
    $('diff_count_b_' + group).val(diff_count_b);
    $('diff_count_c_' + group).val(diff_count_c);
    $('diff_count_d_' + group).val(diff_count_d);
}
function countingRemarkedInDeptInfo(deptno) {
    let count_s = 0;
    let count_a = 0;
    let count_b = 0;
    let count_c = 0;
    let count_d = 0;
    var deptinfos = $('div[name="deptinfo"][title="' + deptno + '"]');
    for (let i = 0; i < deptinfos.length; i++) {
        let deptinfo = deptinfos[i];
        //抓該主管代表的分數 & 格子 計算grade
    }
}
function GetGradeByScore(score) {
    let score_value = numeral(score).value();
    let grade = '';
    if (score_value >= 95) {
        grade = "優";
    }
    else if (score_value >= 90 && score_value < 95) {
        grade = "甲上";
    }
    else if (score_value >= 85 && score_value < 90) {
        grade = "甲";
    }
    else if (score_value >= 80 && score_value < 85) {
        grade = "甲下";
    }
    else if (score_value >= 76 && score_value < 80) {
        grade = "乙上";
    }
    else if (score_value >= 72 && score_value < 76) {
        grade = "乙";
    }
    else if (score_value >= 68 && score_value < 72) {
        grade = "乙下";
    }
    else if (score_value >= 60 && score_value < 68) {
        grade = "丙";
    }
    else if (score_value < 60) {
        grade = "丁";
    }
    return grade;
}



function doTransaction(data) {

    return true;
}
function validation(data) {
    let alertMsg = 'test';

    TOPCO.tempData = data;

    if (alertMsg.length > 0) {
        alert(alertMsg);
        return false;
    }
    return true;
}