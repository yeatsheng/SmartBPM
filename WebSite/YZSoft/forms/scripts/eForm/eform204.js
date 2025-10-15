var formId = "FRM204";
debugger;
function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    //var msg = '';
    //var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    //var CoAbbvVal = $("#hfLoginUserCoAbbv").val();


    //if (msg != '') {
    //    alert(msg);
    //    return false;
    //}

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm204.ashx?method=DoTransaction', data['FormData']);
    var frm204 = data['FormData']['FRM204'];
    var ApplyEmpNameVal = data['FormData']['APP_EFORM_COMMON']['ApplyEmpName'];

    var SpecialLeaveIsDeferralVal = frm204['SpecialLeaveIsDeferral']; // 0=結清、1=遞延
    if (!Confirm(data)) return false;

    TOPCO.setFormValue('FRM204', 'DestinationUserA', resultData.DestinationUserA);
    //EX. 特休結清確認書 連偉伶的特休處理方式：遞延
    var title = "特休結清確認書";
    if (SpecialLeaveIsDeferralVal == "0") {
        var titleFolio = title + " " + ApplyEmpNameVal + "的特休處理方式：" + "結清";
    }
    else{
        var titleFolio = title + " " + ApplyEmpNameVal + "的特休處理方式：" + "遞延";
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    return true;
}
function Confirm(data) {
    var resultData = TOPCO.ajax('../../Handlers/eForm204.ashx?method=DoTransaction', data['FormData']);
    var frm204 = data['FormData']['FRM204'];
    var SpecialLeaveIsDeferralVal = frm204['SpecialLeaveIsDeferral']; // 0=結清、1=遞延

    if (SpecialLeaveIsDeferralVal == "0") {
        var CocodeReminder = validateMsg['alert1'] + "\n" + validateMsg['alert2'];

    } else {
        var CocodeReminder = validateMsg['alert3'] + "\n" + validateMsg['alert4'];

    }
    var isConfirm = confirm(CocodeReminder);
    if (!isConfirm) return false;

    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    //if (!validation(data)) return false;
    var msg = '';
    var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    var CoAbbvVal = $("#hfLoginUserCoAbbv").val();


    if (msg != '') {
        alert(msg);
        return false;
    }

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm204.ashx?method=DoTransaction', data['FormData']);
    var frm204 = data['FormData']['FRM204'];

    TOPCO.setFormValue('FRM204', 'DestinationUserA', resultData.DestinationUserA);



    return true;
}

function check20dayAlert() {
    debugger;
    // 取得 span 中的文字，例如 "2025/07/21"
    var dateText = $('#uceFormApplyInfoHR_lblApplyDate span.yz-xform-field-label').text().trim();
    // 將文字轉為日期物件（yyyy/MM/dd 格式）
    var applyDate = new Date(dateText.replace(/-/g, '/'));
    // 取得今天的日期
    var today = new Date();
    // 計算天數差異
    var diffTime = today - applyDate;
    var diffDays = diffTime / (1000 * 60 * 60 * 24);

    // 判斷是否超過20天並隱藏送出按鈕
    if (diffDays > 20) {
        alert("已超過公司規定的填單期限，稍後系統會回收表單");
        $('div.Btns').hide();
    }

}



function validation(data) {
    var msg = '';
    var result = true;
    var frm204 = data['FormData']['FRM204'];
    var valalert = frm204['SpecialLeaveIsDeferral']; //0=結清、1=遞延

    if (frm204['SpecialLeaveIsDeferral'] == '') {
        msg += (validateMsg['txtSpecialLeaveIs'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return result;
}

function loadSpecialLeaveInfo() {
    debugger;

    var empNo = $('#hfLoginUserID').val() || '';
    if (!empNo) return;

    // 使用 jQuery 取消 disabled 屬性，讓使用者可選擇
    $('#rblSpecialLeaveIsDeferral_0, #rblSpecialLeaveIsDeferral_1').prop('disabled', false);
    // 設定 value="1"（遞延）為選取
    $('#rblSpecialLeaveIsDeferral_0').prop('checked', true);


    var resultData = TOPCO.ajax('../../Handlers/eForm204.ashx?method=GetSpecialLeaveInfo' + '&pApplyEmpNo=' + encodeURIComponent(empNo));

    $('#tempSpecialLeaveD input').val(resultData.data.BeginDate + "至" + resultData.data.EndDate);
    $('#hidSpecialLeaveStartDate input').val(resultData.data.BeginDate);
    $('#hidSpecialLeaveEndDate input').val(resultData.data.EndDate);

    // 只留下整數位              
    var hours = resultData.data.RemainAmount;        // "0.00" 原先抓ActualAmount，但跟批次取得WS值不同應該改成RemainAmount
    var intVal = parseInt(hours, 10);                // 會得到 0
    if (isNaN(intVal)) intVal = 0;                  // 防錯：萬一 parse 失敗
    $('#txtSpecialLeaveHour input').val(intVal);    // 顯示 0



    //var resultData = TOPCO.ajax('../../Handlers/eForm204.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM204', 'SpecialLeaveStartDate', resultData.data.BeginDate);
    TOPCO.setFormValue('FRM204', 'SpecialLeaveEndDate', resultData.data.EndDate);




}

function GetEffectDate(val, stre, el) {
    debugger;
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;

}
function saveSpecialLeaveParam(data) {
    debugger;
    TOPCO.tempData = data;

    var frm204 = data['FormData']['FRM204'];
    var ApplyEmpNo = data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'];
    var ActionFlag = frm204.SpecialLeaveIsDeferral;
    var FormInstID = data['FormData']['APP_EFORM_COMMON']['FormInstID'];

    // ✅ 呼叫 HRM 寫入結果
    var resultValue = TOPCO.ajax('../../Handlers/eForm204.ashx?method=WriteHRMLeaveParam&ApplyEmpNo=' + ApplyEmpNo + '&Action=' + ActionFlag + '&FormInstID=' + FormInstID);

    //if (resultValue.success) {
    //    console.log("HRM 寫入成功");
    //    return true; // ✅ 可以繼續送出
    //}
    //else {
    //    alert("HRM 寫入失敗：" + resultValue.message);
    //    return false; // ✅ 阻止送出
    //}

}

