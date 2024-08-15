var formId = "FRM014";

$(document).ready(function () {


});


function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    return true;
}

function JobTypeChange(val, e, target) { //職務類別
    debugger;
    let JobTypeChangeVal = val;
    if (JobTypeChangeVal == '') return;


    

    ////使用需求值(1、2)重新撈取案件類別  GetCategoryIDR1DTValueCache
    let options = TOPCO.ajax('../../Handlers/eForm014.ashx?method=ddlJobTypeChange&newcocode=' + JobTypeChangeVal);
    //$('#ddlCategoryId select').empty();
    ////ddlCategoryId.append($('<option>').val('').text(''));
    //// 在ddlCategoryId的select元素中插入一個空的選項
    //$('#ddlCategoryId select').append($('<option>').val('').text(''));
    ////$('#ddlCategoryId select').empty().append($('<option>').val('').text(''));


    //const englishToChineseMapping = {
    //    'A': '實體輔銷',
    //    'B': '數位輔銷',
    //    'C': '商品包裝',
    //    'D': '其他',
    //    'E': '拍攝/錄影',
    //    'F': '後製'
    //};

    //for (var i = 0; i < options.length; i++) {
    //    const chineseText = englishToChineseMapping[options[i].Category] || options[i].Category;
    //    $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(chineseText));
    //}



    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return false;
}

function Item1IdChange(val, e, target) {
    if (val == "2") {
        $('#txtLeaveEmpName input').attr('disabled', false);
        document.getElementById("txtLeaveEmpName").style.display = "block";

    }
    else {
        $('#txtLeaveEmpName input').attr('disabled', true);
        document.getElementById("txtLeaveEmpName").style.display = "none";
        $('#txtLeaveEmpName input').val('');
    }
} 
function EmpTypeIDChange(val, e, target) {
    if (val == "2") {
        $('#dtpCT_SDate input').attr('disabled', false);
        document.getElementById("dtpCT_SDate").style.display = "block";
        $('#dtpCT_EDate input').attr('disabled', false);
        document.getElementById("dtpCT_EDate").style.display = "block";
        document.getElementById("lblDatesymbol").style.display = "block";
        
    }
    else {
        $('#dtpCT_SDate input').attr('disabled', true);
        document.getElementById("dtpCT_SDate").style.display = "none";
        $('#dtpCT_SDate input').val('');
        $('#dtpCT_EDate input').attr('disabled', true);
        document.getElementById("dtpCT_EDate").style.display = "none";
        $('#dtpCT_EDate input').val('');
        document.getElementById("lblDatesymbol").style.display = "none";
    }


    return true;
}

function Item2Change(val, e, target) {
    if (val == "2") {
        $('#txtExperience input').attr('disabled', false);
        document.getElementById("txtExperience").style.display = "block";
        document.getElementById("XLabel1").style.display = "block";
        document.getElementById("txtExperienceNotes").style.display = "block";
        document.getElementById("txtExperience").style.display = "block";
        document.getElementById("XLabel9").style.display = "block";

        document.getElementById("txtSeniority").style.display = "block";
        document.getElementById("XLabel8").style.display = "block";
        document.querySelector('[xdatabind="BPMFORMDBConnString:FRM014.SupervisorExpYears"]').style.display = "block";

    }
    else {
        $('#txtExperience input').attr('disabled', true);
        document.getElementById("txtExperience").style.display = "none";
        document.getElementById("XLabel1").style.display = "none";
        document.getElementById("txtExperienceNotes").style.display = "none";
        document.getElementById("txtExperience").style.display = "none";
        document.getElementById("XLabel9").style.display = "none";
        $('#txtExperience input').val('');
        $('#txtExperienceNotes input').val('');
        document.getElementById("txtSeniority").style.display = "none";
        $('#txtSeniority input').val('');
        document.getElementById("XLabel8").style.display = "none";
        // 隱藏 SupervisorExpYears checkbox span 元素
        document.querySelector('[xdatabind="BPMFORMDBConnString:FRM014.SupervisorExpYears"]').style.display = "none";
    }
}
function Item3Change(val, e, target) {
    if (val == "2") {
        document.querySelectorAll('[xdatabind^="BPMFORMDBConnString:FRM014.DefectiveItem"] input').forEach(function (checkbox) {
            checkbox.disabled = true;
            checkbox.checked = false;
        });
    }
    else {
        document.querySelectorAll('[xdatabind^="BPMFORMDBConnString:FRM014.DefectiveItem"] input').forEach(function (checkbox) {
            checkbox.disabled = false;
        });
    }
}
function ddlDutyNoChange(obj) {

    //var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    //var $btn = $(obj);//取得所點選的物件
    //var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號

    //// 獲取點選行的 ddlCategoryID 的值
    //var ddlCategoryId = $btn.parent().parent().find('[id$="ddlCategoryId"] select').val();

    //// 做一些處理，例如根據 ddlCategoryId 重新撈取 ddlRequiredType 的資料
    //if (ddlCategoryId) {
    //    // 使用 AJAX 或其他方式重新撈取 ddlRequiredType 的資料
    //    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryId);

    //    // 更新 ddlRequiredType 的選項
    //    var ddlRequiredTypeId = $btn.parent().parent().find('[id$="ddlRequiredTypeId"] select');
    //    ddlRequiredTypeId.empty();
    //    ddlRequiredTypeId.append($('<option>').val('').text(''));
    //    for (var i = 0; i < options.length; i++) {
    //        ddlRequiredTypeId.append($('<option>').val(options[i].RequiredTypeId).text(options[i].RequiredName));
    //    }
    //}
}



function validation(data) { //必填欄位控卡
    var msg = '';
    var frm014 = data['FormData']['FRM014'];

    if (frm014['DutyDate'] == '') { 
        msg += (validateMsg['dtpDutyDateValue'] + '\n');
        result = false;
    }
    if (frm014['DutyArea'] == '0') { //value是0 ，未選區域
        msg += (validateMsg['ddlDutyAreaValue'] + '\n');
        result = false;
    }
    if (frm014['ODEmpNo'] == '') { //值星主管
        msg += (validateMsg['atcODValue'] + '\n');
        result = false;
    }
    

    if (msg != '') alert(msg);

    return msg == '';

   
}

function setValue() {//寫入db

    
}