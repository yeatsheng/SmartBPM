var formId = "FRM002";
debugger;
window.onload = function () {
    ////年度可用總金額千分位
    //let txtBox = document.getElementById('<%= txtYearSubsidy.ClientID %>');
    //if (txtBox && txtBox.value) {
    //    txtBox.value = Number(txtBox.value).toLocaleString();
    //}
};

//$(document).ready(function () {
//    // 年度可用總金額千分位
//    var $inputElement = $('#txtTemp1 input[type="text"]');
//    if ($inputElement.length) {
//        var value = $inputElement.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 先移除千分位
//        if (value !== "" && !isNaN(value)) {
//            $inputElement.val(Number(value).toLocaleString());
//        }
//    }

//    //var $inputElement = $('#txtYearSubsidy input[type="text"]');
//    //if ($inputElement.length) {
//    //    var value = $inputElement.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 先移除千分位
//    //    if (value !== "" && !isNaN(value)) {
//    //        $inputElement.val(Number(value).toLocaleString());
//    //    }
//    //}

//    // 累計補助金額
//    var $inputAccumulatedSubsidy = $('#txtTemp2 input[type="text"]');
//    if ($inputAccumulatedSubsidy.length) {
//        var valueA = $inputAccumulatedSubsidy.val().replace(/,/g, "").replace(/[^\d]/g, "");
//        if (valueA !== "" && !isNaN(valueA)) {
//            $inputAccumulatedSubsidy.val(Number(valueA).toLocaleString());
//        }
//    }
    

//    //var $inputAccumulatedSubsidy = $('#txtAccumulatedSubsidy input[type="text"]');
//    //if ($inputAccumulatedSubsidy.length) {
//    //    var valueA = $inputAccumulatedSubsidy.val().replace(/,/g, "").replace(/[^\d]/g, "");
//    //    if (valueA !== "" && !isNaN(valueA)) {
//    //        $inputAccumulatedSubsidy.val(Number(valueA).toLocaleString());
//    //    }
//    //}

//    // 訓練費用、申請補助金額、核定補助金額
//    function formatNumberInput($input) {
//        let value = $input.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 移除逗號 & 非數字
//        if (value !== "" && !isNaN(value)) {
//            $input.val(Number(value).toLocaleString()); // 自動加上千分位
//        }
//    }

//    function restrictInputToNumbers(event) {
//        if (!/[0-9]/.test(event.key)) { // 控制輸入數值
//            event.preventDefault();
//        }
//    }

//    $('#txtClassAmt').hide();
//    $('#txtApplySubsidy').hide();
//    $('#txtApprovedSubsidy').hide();
//    // 監聽多個輸入框
//    let $inputs = $("#txtTempClassAmt input, #txtTempApplySubsidy input, #txtTempApprovedSubsidy input");
//    //let $inputs = $("#txtClassAmt input, #txtApplySubsidy input, #txtApprovedSubsidy input");


//    $inputs.on("input", function () {
//        formatNumberInput($(this));
//    });

//    $inputs.on("keypress", function (event) {
//        restrictInputToNumbers(event);
//    });
//});



function applyDoTransaction(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();
    var did = $("#hfDataDid").val();
    //var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    TimeUpdate(data);
    TOPCO.tempData = data;
    

    var $TempClassAmt = $('#txtTempClassAmt input[type="text"]');
    var TempClassAmtVal = $TempClassAmt.val().replace(/,/g, '');
    var $TempApplySubsidy = $('#txtTempApplySubsidy input[type="text"]');
    var TempApplySubsidyVal = $TempApplySubsidy.val().replace(/,/g, '');
    var $TempApprovedSubsidy = $('#txtTempApprovedSubsidy input[type="text"]');
    var TempApprovedSubsidyVal = $TempApprovedSubsidy.val().replace(/,/g, '');

    TOPCO.setFormValue('FRM002', 'ClassAmt', TempClassAmtVal);
    TOPCO.setFormValue('FRM002', 'ApplySubsidy', TempApplySubsidyVal);
    TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', TempApprovedSubsidyVal);

    var $Temp1 = $('#txtTemp1 input[type="text"]');
    var Temp1Val = $Temp1.val().replace(/,/g, '');
    TOPCO.setFormValue('FRM002', 'YearSubsidy', Temp1Val);
    var $Temp2 = $('#txtTemp2 input[type="text"]');
    var Temp2Val = $Temp2.val().replace(/,/g, '');
    TOPCO.setFormValue('FRM002', 'AccumulatedSubsidy', Temp2Val);


    var resultData = TOPCO.ajax('../../Handlers/eForm002.ashx?method=DoTransaction', data['FormData']);
    var frm002 = data['FormData']['FRM002'];
    var Cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    //if (resultData == null) {
    //    return false;
    //}

    //塞資料
    TOPCO.setFormValue('FRM002', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM002', 'DestinationUserG', resultData.DestinationUserG);
    TOPCO.setFormValue('FRM002', 'DestinationUserD', resultData.DestinationUserD);
    /*TOPCO.setFormValue('FRM002', 'DestinationUserH', resultData.DestinationUserH);*/
    TOPCO.setFormValue('FRM002', 'DestinationUserC', resultData.DestinationUserC);

    
    TOPCO.setFormValue('FRM002', 'IsToHRAdmin', "false");  // 預設值
    var accumulatedSubsidy = parseInt(frm002['AccumulatedSubsidy'], 10) || 0;
    var applySubsidy = parseInt(frm002['ApplySubsidy'], 10) || 0;
    var yearSubsidy = parseInt(frm002['YearSubsidy'], 10) || 0;
    //1.表單公司別非T開頭公司、Z開頭公司、G開頭公司、J21(越頂)和US1(美國子公司)
    if (!cocodeval.startsWith("T") && !cocodeval.startsWith("Z") && !cocodeval.startsWith("G") && !["J21", "US1", "J06", "J25", "J29"].includes(cocodeval)) {
        //2.「申請補助金額ApplySubsidy」超過0元
        if (applySubsidy > 0) {
            //3.(「累計補助金額txtAccumulatedSubsidy」+「申請補助金額ApplySubsidy」) 超過 「年度可用總金額txtYearSubsidy」
            if ((accumulatedSubsidy + applySubsidy) > yearSubsidy) {
                //是否至人事階層主管(H)關卡IsToHRAdmin(全符合寫入true)
                TOPCO.setFormValue('FRM002', 'IsToHRAdmin', "true");
                TOPCO.setFormValue('FRM002', 'DestinationUserH', resultData.DestinationUserH);
            }
        }

    }

    debugger;
    var ClassTime1 = $('#txtClassTime').find('input').val();
    var val676 = $('#txtClassTime').val();
    var ClassTime = $('#txtClassTime').text().trim();
    TOPCO.setFormValue('FRM002', 'ClassTime', ClassTime1);
    var titleFolioAll = "";
    var titleFolio = valueText["titleFolioText"];
    var SClassDate = frm002.SClassDate ? frm002.SClassDate.split(' ')[0] : '';
    var EClassDate = frm002.EClassDate ? frm002.EClassDate.split(' ')[0] : '';
    titleFolioAll = titleFolio + SClassDate + '-' + EClassDate;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolioAll);




    //塞完資料再檢查
    if (!validation(data)) return false;
    


    

    ////action為送件則略過集董簽核
    //if ($('#hidIsReportToChairman').val() == 'NO') {
    //    var groupChairman = $('#hidGroupChairman').val();
    //    var destinationuserD = $("#hidDestinationUserD").val();
    //    if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0) {
    //        destinationuserD = destinationuserA.replace(';' + groupChairman, '');
    //        TOPCO.setFormValue('FRM002', 'DestinationUserD', destinationuserD);
    //    }
    //}

    return true;
}
function approveDoTransaction(data, action) {//簽核加上

    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    var loginEmpNo = YZSoft.LoginUser.Account;

    var resultData = TOPCO.ajax('../../Handlers/eForm002.ashx?method=DoTransaction', data['FormData']);
    var frm002 = data['FormData']['FRM002'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocode = APP_EFORM_COMMON.Cocode;
    var formInstID = APP_EFORM_COMMON.FormInstID;
    //var oldSealTakeDate = frm002.OldSealTakeDate;
    var testDate = "20241206";

    //var ApplyScriptVal =  frm002.ApplyScript;
    //var OldSealUsageVal = frm002.OldSealUsage;
    //var OldSealTypeNameVal = frm002.OldSealTypeName;
    //var OldASNOVal = frm002.OldAsno_Ex;
    //var resultValue = TOPCO.ajax('../../Handlers/eForm002.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm002['ApplySealType'] + '&sealname=' + frm002['ApplySealName']);

    //var val66 = frm002.OldSealUsageName;

    //塞資料
    //if (oldSealTakeDate !== "" || oldSealTakeDate !== "undefined") {
    //    var formattedDate = oldSealTakeDate.split(" ")[0].replace(/\//g, "");
    //    TOPCO.setFormValue('FRM002', 'OldSealTakeDate', formattedDate);
    //}


    TOPCO.setFormValue('FRM002', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM002', 'DestinationUserG', resultData.DestinationUserG);
    TOPCO.setFormValue('FRM002', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('FRM002', 'DestinationUserH', resultData.DestinationUserH);
    TOPCO.setFormValue('FRM002', 'DestinationUserC', resultData.DestinationUserC);

    //var ApprovedSubsidyVal = $('#txtApprovedSubsidy input').val().replace(/,/g, '');  // 先移除千分位逗號
    //TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', ApprovedSubsidyVal);



    if (bpStation == 'G') { //G-教育訓練承辦
        //開放填寫訓練類別ClassTypeDesc，必填
        // 解除某個選項的 disabled（jQuery版）
        //TOPCO.setFormValue('FRM002', 'ClassType', resultData.ClassType);

        var QuitScriptVal = $('#txtQuitScript textarea').val();
        TOPCO.setFormValue('FRM002', 'QuitScript', QuitScriptVal);


    }
    if (bpStation == 'H' || bpStation == 'D') { //人事階層主管(H)和教育訓練主管(D)關卡
        //開放填寫核定補助金額ApprovedSubsidy，必填
        //儲存沒有加千分位的值 
        var $TempApprovedSubsidy = $('#txtTempApprovedSubsidy input[type="text"]');
        var TempApprovedSubsidyVal = $TempApprovedSubsidy.val().replace(/,/g, '');
        TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', TempApprovedSubsidyVal);
    }
    if (bpStation == 'D') { //教育訓練主管(D)
        //計算核定補助金額：「核定補助金額」=「申請補助金額」。
        //(「累計補助金額」+「申請補助金額」) 超過 「年度可用總金額」：「核定補助金額」= 「年度可用總金額」-「累計補助金額」


        //var ApprovedSubsidyVal = $('#txtApprovedSubsidy input').val().replace(/,/g, '');  // 先移除千分位逗號
        //TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', ApprovedSubsidyVal);

    }



    //塞完資料再檢查
    if (!ValidationApprove(data)) return false;
    
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserC = $("#hidDestinationUserC").val();
        if (action == '送件' && destinationuserC.indexOf(groupChairman) >= 0)
            destinationuserC = destinationuserC.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM002', 'DestinationUserC', destinationuserC);
    }

}


function validation(data) {
    debugger;
    var msg = '';
    var result = true;
    var frm002 = data['FormData']['FRM002'];
    if (frm002['ApplySubsidy'] == '') {
        msg += (validateMsg['NoApplySubsidyValue'] + '\n');
        result = false;
    } 

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    // 計算數量
    var attachmentCount = attachmentItems.length;
    if (attachmentCount < 1) {//附件數量
        msg += (validateMsg['AttachFilesValue'] + '\n');
        result = false;
    }
    //「課程類別」選擇"系列課程" 且 總時數超過18HR：Confirm「提醒：單項課程最高認列6學分，如欲申報系列課程請選擇系列課程，並上傳上課大綱。」
    if (frm002['ClassCategory'] == "M" && frm002['ClassTime'] > 18) {
        if (confirm(validateMsg['confirm9'])) {

        } else {

            result = false;
        }
    }


    //4. 「申請補助金額」+「累計補助金額」超過(不含)：提示「您的申請金額加上累計補助金額，已超過當年度可用總金額；若有補助額度上問題請通知人資承辦.」，允許送單
    if (frm002['ApplySubsidy'] + frm002['AccumulatedSubsidy'] > frm002['YearSubsidy']) {
        if (confirm(validateMsg['confirm10'])) {

        } else {

            result = false;
        }

    }





    if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) { //退件
        var val66 = "111";
    }
    else if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) { //草稿did
        var val66 = "111";

        

    }
    else
    {
        if (frm002['ClassName'] == '') {
            msg += (validateMsg['NoClassNameValue'] + '\n');
            result = false;
        }
        if (frm002['Unit'] == '') {
            msg += (validateMsg['NoUnitValue'] + '\n');
            result = false;
        }
        if (frm002['Area'] == '') {
            msg += (validateMsg['NoAreaValue'] + '\n');
            result = false;
        }
        if (frm002['ClassCategory'] == '') {
            msg += (validateMsg['NoClassCategoryValue'] + '\n');
            result = false;
        } 

        if (frm002['ClassAmt'] == '') {
            msg += (validateMsg['NoClassTimeValue'] + '\n');
            result = false;
        } 
        if (frm002['ApplySubsidy'] == '') {
            msg += (validateMsg['NoApplySubsidyValue'] + '\n');
            result = false;
        } 
        if (frm002['LearningGoals'] == '') {
            msg += (validateMsg['NoLearningGoalsValue'] + '\n');
            result = false;
        }

        if (frm002['SClassDate'] == '' || frm002['SClassDate'].trim().length == 0 || frm002['EClassDate'] == '' || frm002['EClassDate'].trim().length == 0) {
            msg += validateMsg['NoClassDateValue'] + '\n';
            //ClassDateTitle.addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        var SClassDate = new Date(frm002['SClassDate']);
        var EClassDate = new Date(frm002['EClassDate']);
        SClassDate.setHours(0, 0, 0, 0);
        EClassDate.setHours(0, 0, 0, 0);
        if (Date.parse(frm002['SClassDate']).valueOf() > Date.parse(frm002['EClassDate']).valueOf()) {
            msg += validateMsg['DateLateValue'] + '\n';
            //ClassDateTitle.addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm002['SClassTime'] == '' || frm002['SClassTime'].trim().length == 0 || frm002['EClassTime'] == '' || frm002['EClassTime'].trim().length == 0) {
            msg += validateMsg['NoClassTimeNumberValue'] + '\n';
            //ClassTimeTitle.addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (SClassDate.getTime() == EClassDate.getTime()) {//處理同一天不同時間的大小
            let STimeArr = frm002['SClassTime'].split(':');
            let ETimeArr = frm002['EClassTime'].split(':');
            SClassDate.setHours(STimeArr[0], STimeArr[1], 0, 0);
            EClassDate.setHours(ETimeArr[0], ETimeArr[1], 0, 0);
            if (SClassDate.getTime() >= EClassDate.getTime()) {
                msg += validateMsg['TimeLateValue'] + '\n';
                //ClassTimeTitle.addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }

        
        
    }

    
    if (msg != '') alert(msg);

    return result;

}


function ValidationApprove(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();
    var msg = '';
    var result = true;
    var frm002 = data['FormData']['FRM002'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocode = APP_EFORM_COMMON.Cocode;

    if (bpStation === 'G') {
        //G-教育訓練承辦
         //開放填寫訓練類別ClassTypeDesc，必填
        if (frm002['ClassType'] === '') {
            msg += validateMsg['rblClassTypeValue'] + '\n';
            result = false;
        }

        if (frm002['ClassType'] === '5') {
            if (frm002['ClassTypeOtherDesc'] === '') {
                msg += validateMsg['OtherDescValue'] + '\n';
                result = false;
            }
        }
    }
    //核定補助金額,人事階層主管(H)和教育訓練主管(D)關卡：TextBox，必填
    if (bpStation === 'D' || bpStation === 'H') { //教育訓練主管(D)關卡自己填
        if (frm002['ApprovedSubsidy'] === '' || frm002['ApprovedSubsidy'] === 0 || frm002['ApprovedSubsidy'] === "0") {
            //|| frm002['ApprovedSubsidy'] < 0
            msg += validateMsg['txtApprovedSubsidyValue'] + '\n';
            result = false;
        }
    }

    if (bpStation === 'D') {
        if (frm002['ApprovedSubsidy'] > frm002['ApplySubsidy']) { //核定大於申請
            if (confirm(validateMsg['confirm5'] + frm002['ApprovedSubsidy'] + validateMsg['confirm6'] + frm002['ApplySubsidy'] + validateMsg['confirm7'])) {

            } else {

                result = false;
            }
            //alert(confirm(validateMsg['confirm5'] + frm002['ApprovedSubsidy'] + validateMsg['confirm6'] + frm002['ApplySubsidy'] + validateMsg['confirm7']));

        }
        if (frm002['ApprovedSubsidy'] < frm002['ApplySubsidy']) { //核定小於申請
            if (confirm(validateMsg['confirm5'] + frm002['ApprovedSubsidy'] + validateMsg['confirm8'] + frm002['ApplySubsidy'] + validateMsg['confirm7'])) {

            } else {

                result = false;
            }
        }
    }
    

    if (bpStation === 'C') { // C-階層主管
        var comment = $('#uceFormComment_txtComment').val().trim();
        var ApplyDate = data['FormData']['APP_EFORM_COMMON']['ApplyDate'];
        var ApplyEmpNo = data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'];
        var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
        var loginEmpNo = YZSoft.LoginUser.Account;

        // 取得申請人年資起算日
       // var workingAgeBeginDate = getWorkingAgeBeginDate(ApplyEmpNo);

        //test
        var resultValue = TOPCO.ajax('../../Handlers/eForm002.ashx?method=GetworkingAgeBeginDate&ApplyEmpNo=' + ApplyEmpNo);
        if (resultValue.result != "") {
            var workingAgeBeginDate = resultValue.workDate; //2/9/2015 12:00:00 AM

            //TOPCO.setFormValue('FRM023', 'multiCustodians', resultValue.result);
        }

        //var resultLeadeValue = TOPCO.ajax('../../Handlers/eForm002.ashx?method=GetLeader&ApplyEmpNo=' + ApplyEmpNo + '&cocode=' + cocodeVal + '&loginEmpNo=' + loginEmpNo);
   

        var applySubsidy = parseInt(frm002['ApplySubsidy'], 10) || 0;

        // 條件1：申請人是否未滿1年
        var isNewEmployee = false;
        if (workingAgeBeginDate) {
            isNewEmployee = isLessThanOneYear(workingAgeBeginDate, ApplyDate);
        } else {
            //若查無年資起算日, 就當任職滿1年
            //alert('查無年資起算日，無法判斷是否符合條件。');
            //result = false;
        }

        if (applySubsidy > 0 && isNewEmployee) {  // 條件1：申請人是否未滿1年+條件2：「申請補助金額」超過0元
            // 條件3：目前簽核者為申請人的直屬主管且非集團董事長
            var resultLeaderValue = TOPCO.ajax('../../Handlers/eForm002.ashx?method=GetLeader&ApplyEmpNo=' + ApplyEmpNo + '&cocode=' + cocodeVal + '&loginEmpNo=' + loginEmpNo);
            if (resultLeaderValue && resultLeaderValue.success && resultLeaderValue.IsLeader) {
                if (comment === '') {
                    msg += validateMsg['commentValue'] + '\n';
                    result = false;
                }
            }
        }
        //result = false;
    }
    if (bpStation === 'FINISH' && cocode === "T") {
        //「若屬國外受訓需請受訓者填寫切結書－訓練，完成後才能歸檔，謝謝。」
        alert(validateMsg['confirm1']);
    }
    if (bpStation === 'FINISH' && cocode !== "T") {
        alert(validateMsg['confirm2']);
    }


    //if (bpStation === 'C') { //	C-階層主管，
    //    var comment = $('#uceFormComment_txtComment').val().trim();

    //    var ApplyDate = data['FormData']['APP_EFORM_COMMON']['ApplyDate'];
    //    var ApplyDeptNO = data['FormData']['APP_EFORM_COMMON']['ApplyDeptNO'];
    //    //條件1：根據申請人的年資起算日(WorkingAgeBeginDate)和申請日期，判斷申請人是否非到職(不含)1年。非到職(不含)1年的話，才符合條件。
    //    var applySubsidy = parseInt(frm002['ApplySubsidy'], 10) || 0;
    //    if (applySubsidy > 0) {//條件2：「申請補助金額」超過0元
    //        //條件3：目前簽核者為申請人的直屬主管 且 目前簽核者非集團董事長(簽核角色：GroupChairman)
    //        //三條件皆成立+意見欄位必填，才允許送單
    //        if (comment === '') {
    //            msg += validateMsg['commentValue'] + '\n';
    //            result = false;
    //        }

    //    }
    //    //result = false;
    //}



    //var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    //var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
   
    //// 計算數量
    //var attachmentCount = attachmentItems.length;
    //if (bpStation == 'F') {
    //    if (frm002['ApplyScript'] !== '2') { //申請原因非[註銷申請]需上傳
    //        if (attachmentCount < 1) {//附件數量
    //            msg += (validateMsg['AttachFilesValue'] + '\n');
    //            result = false;
    //        }
    //    }
    //}


    if (msg != '') alert(msg);

    return result;

}

function AreaNameValueChange(val, e, target) {

    // 获取所有的radio元素
    const radioElements = document.querySelectorAll('input[type="radio"][name="rblArea"]');

    // 遍历每个radio元素
    radioElements.forEach(radio => {
        // 判断radio是否被选中
        if (radio.checked) {
            // 获取radio后面的label文本内容
            const label = radio.nextElementSibling;
            if (label && label.tagName === 'LABEL') {
                const labelText = label.textContent;
                //console.log(labelText); // 输出"國內"或"國外"
            }
        }
    });

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ClassTypeDescValueChange(val, e, target) {//訓練類別

    if (val == "5") {

        $('#txtClassTypeOtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtClassTypeOtherDesc input').attr('disabled', true);
        $('#txtClassTypeOtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}


function ShowSealTypeTable() {
    var table = document.getElementById("tbSealType");
    var keeperDiv = document.getElementById("Keeper_div");

    // 顯示 tbSealType 並隱藏 Keeper_div
    if (table.style.display === "none" || table.style.display === "") {
        table.style.display = "table";  // 顯示表格
        keeperDiv.style.display = "none";  // 隱藏 Keeper_div
    } else {
        table.style.display = "none";  // 隱藏表格
    }
}

function ShowKeeperTable() {

    var cocodeval = YZSoft.LoginUser.CoCode;
    if (cocodeval == "T" || cocodeval == "Z") {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("KeeperForZ_div");

        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block"; 
            table.style.display = "none"; 
        } else {
            keeperDiv.style.display = "none"; 
        }


    }
    else if (cocodeval == "M") {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("KeeperForM_div");

        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block";
            table.style.display = "none";
        } else {
            keeperDiv.style.display = "none";
        }

    }
    else {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("Keeper_div");

        // 顯示 Keeper_div 並隱藏 tbSealType
        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block";  // 顯示 Keeper_div
            table.style.display = "none";  // 隱藏 tbSealType
        }
        else
        {
            keeperDiv.style.display = "none";  // 隱藏 Keeper_div
        }
    }


    
}

function addD1Row() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM002_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
    calculateTotal();
}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM002_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列

    calculateTotal()
}
//// 監聽所有 'div[id="txtAmt"]' 元素的值變動事件
//$('div[id="txtSubClassTime"] .yz-xform-field-ele-input').on('change', function () {
//    // 執行 calculateTotal 函數
//    calculateTotal();
//});

// 綁定在父層，支援動態新增行
$(document).on('input', 'div[id="txtSubClassTime"] .yz-xform-field-ele-input', function () {
    calculateTotal(); // 立即重新計算總和
});

// 計算總時數的函數
function calculateTotal() {
    var grid = agent.findGridFromTableName('', 'FRM002_D1');

    var txtAmtValues = $('div[id="txtSubClassTime"]').map(function () {
        return parseFloat($(this).find('.yz-xform-field-ele-input').val()) || 0;
    }).get();

    var totalAmt = txtAmtValues.reduce(function (acc, value) {
        return acc + value;
    }, 0);

    // 更新總和欄位的值到 txtClassTime
    //$('#txtClassTime').text(totalAmt);
    //$('#txtClassTime').val(totalAmt);
    $('#txtClassTime').find('input').val(totalAmt);


}

function genBuisnessTripDate(val, stre, el) {
    
    var sDate = $('#hidSClassDate input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEClassDate input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}
function ApplyShowUI() {
    debugger;
    var now = new Date();
    var Today = formatInputDate(now);

    //if ($("#hidArea input").val() == "1") {
    //    $("#rdoArea1").prop('checked', true);
    //}
    //else if ($("#hidArea input").val() == "2") {
    //    $("#rdoArea2").prop('checked', true);
    //}

    if ($("#dtpSClassDate input").val() == "") {
        $("#dtpSClassDate input").val(Today);
    }
    if ($("#dtpEClassDate input").val() == "") {
        $("#dtpEClassDate input").val(Today);
    }

    var SClassTime = agent.FormTablesByName.FRM002.Rows[0].SClassTime;
    if (typeof (SClassTime) != "undefined") {
        var SClassTimeTemp = SClassTime.split(":");
        var countH = $("#txt2STimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2STimeH select").get(0).options[i].text == SClassTimeTemp[0]) {
                $("#txt2STimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2STimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2STimeM select").get(0).options[i].text == SClassTimeTemp[1]) {
                $("#txt2STimeM select").get(0).options[i].selected = true;
            }
        }
    }
    var EClassTime = agent.FormTablesByName.FRM002.Rows[0].EClassTime;
    if (typeof (EClassTime) != "undefined") {
        var EClassTimeTemp = EClassTime.split(":");
        var countH = $("#txt2ETimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2ETimeH select").get(0).options[i].text == EClassTimeTemp[0]) {
                $("#txt2ETimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2ETimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2ETimeM select").get(0).options[i].text == EClassTimeTemp[1]) {
                $("#txt2ETimeM select").get(0).options[i].selected = true;
            }
        }
    }

    //var $ClassAmt = $('#txtClassAmt input[type="text"]');
    //if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) { //草稿did
    //    var val66 = "111";
    //    var $ClassAmt = $('#txtClassAmt input[type="text"]');

    //}

    //var grid = agent.findGridFromTableName('', 'frm002_D1');
    //var count = grid.Blocks.length;
    //if (count == 1 && grid.Blocks[0].Eles[1].getValue() == '') {
    //    agent.findGridFromTableName('', 'frm002_D1').clearBlocks();
    //    var Aaron = new Person({
    //        cocode: $("#uceFormApplyInfoHR_hidCoCode input").val(),
    //        empno: $("#uceFormApplyInfoHR_hidXUser input").val(),
    //        empname: $("#uceFormApplyInfoHR_hidXUserName input").val(),
    //        deptno: $("#uceFormApplyInfoHR_hidApplyDeptNO input").val(),
    //        deptname: $("#uceFormApplyInfoHR_divSignleDept span")[0].innerText
    //    });
    //    AddD1Data(Aaron);
    //}
    //CalNumberOfPeople();//計算受訓總人數
    //IsShowDeferNote();
    //if (TOPCO.RecedeStep != '') {//針對退件
    //    $("a[name='DelD1Link']").removeAttr('onclick');
    //}
}
function ApproveShowUI() {
    //var bpStation = $("#hidBpStation").val();
    //if ($("#hidArea input").val() == "1") {
    //    $("#rdoArea1").prop('checked', true);
    //}
    //else if ($("#hidArea input").val() == "2") {
    //    $("#rdoArea2").prop('checked', true);
    //}
    var SClassDateTemp = new Date(agent.FormTablesByName.FRM002.Rows[0].SClassDate);
    var SClassDate = formatInputDate(SClassDateTemp);
    $("div[id=lblSClassDate]").find('span')[0].innerText = SClassDate;
    var EClassDateTemp = new Date(agent.FormTablesByName.FRM002.Rows[0].EClassDate);
    var EClassDate = formatInputDate(EClassDateTemp);
    $("div[id=lblEClassDate]").find('span')[0].innerText = EClassDate;
    $("#lblTempTotalEmpno span")[0].innerText = $("#hidTotalEmpno input").val() + " " + validateMsg['NumberOfPeopleValue'];

    //var d1length = agent.FormTablesByName.frm002_D1.Rows.length;
    //for (var i = 0; i < d1length; i++) {
    //    $("div[name='lblTrainAmt']").find('span')[i].innerText = numeral(agent.FormTablesByName.frm002.Rows[0].Subsidy).format('0,0');
    //}
    //$("#lblClassAmt span")[0].innerText = numeral($("#lblClassAmt span")[0].innerText).format('0,0');
    //$("#lblSubsidy span")[0].innerText = numeral($("#lblSubsidy span")[0].innerText).format('0,0');
    //$("input[name='rdoClassAttribute']").removeAttr("disabled");
    //if (bpStation == 'H') {
    //    $("div[name='CaseH_After']").hide();
    //}

    //if ($("#hidClassAttribute input").val() == "0") {
    //    $("#rdoClassAttribute1").prop('checked', true);
    //}
    //else if ($("#hidClassAttribute input").val() == "1") {
    //    $("#rdoClassAttribute2").prop('checked', true);
    //}
    //if (bpStation != 'G') {
    //    $("#lblClassAttributeTitle").prev()[0].innerText = '';//移除*
    //    $("#lblClassTypeTitle").prev()[0].innerText = '';//移除*
    //    $("#lblQuitScriptTitle").prev()[0].innerText = '';//移除*       
    //    $("input[name ='rdoClassAttribute']").attr("disabled", "disabled");
    //    $("div[name ='CaseG']").addClass('d-none');
    //    $("div[name ='CaseOther']").removeClass('d-none');
    //}
    //else {
    //    if ($("#hidClassType input").val() == '5') {
    //        $("#hidClassTypeDesc").removeClass('d-none');
    //    }
    //}
    //IsShowDeferNote();
}
function TimeUpdate(data) {
    var STime = "";
    var ETime = "";
    var txtSTimeH = $("#txt2STimeH").find('select option:selected').text();
    var txtSTimeM = $("#txt2STimeM").find('select option:selected').text();
    if (txtSTimeH != '' && txtSTimeM != '') {
        STime = txtSTimeH + ":" + txtSTimeM;
    }
    var txtETimeH = $("#txt2ETimeH").find('select option:selected').text();
    var txtETimeM = $("#txt2ETimeM").find('select option:selected').text();
    if (txtETimeH != '' && txtETimeM != '') {
        ETime = txtETimeH + ":" + txtETimeM;
    }
    data.FormData.FRM002.SClassTime = STime;
    data.FormData.FRM002.EClassTime = ETime;
}
function clearTableInputs() {
    //清空D1明細資料
    var tableRows = document.querySelectorAll('tbody tr');
    tableRows.forEach(function (row) {
        var inputElements = row.querySelectorAll('input, select, textarea');

        inputElements.forEach(function (input) {
            if (input.type === 'text' || input.tagName === 'TEXTAREA') {
                input.value = '';
            } else if (input.tagName === 'SELECT') {
                input.selectedIndex = 0;
            }

            // 移除包含输入字段的<td>元素

        });
    });
}

function ClassCategoryChange(val, e, target) {//單一課程s、系列 m 
    debugger;
    if (val == "M") {
        document.getElementById("divAddedRevisions").style.display = "block";
        document.getElementById("div_delbtn").style.display = "block";

        //$('#txtClassTime input').val('').prop('readonly', true);
        // 清空並設為唯讀
        //$('#txtClassTime input').val('');


    }
    else {
        document.getElementById("divAddedRevisions").style.display = "none";
        document.getElementById("div_delbtn").style.display = "none";
        clearTableInputs();
        
        // 清空並設為可編輯
        $('#txtClassTime input').val('').prop('readonly', false);
        //$('#txtClassTime').text('');

    }

    return false;
}






function ClassCategoryLoad(val, e, target) {//單一課程s、系列 m 
    debugger;
    if (val == "M") {
        document.getElementById("divAddedRevisions").style.display = "block";
        document.getElementById("div_delbtn").style.display = "block";

        $('#txtClassTime input').prop('readonly', true);
        //$('#txtClassTime').html('<input type="text" class="yz-xform-field-ele" readonly />');
        //$('#txtClassTime').text('').attr('contenteditable', false); // 設為唯讀
        /*$('#txtClassTime input').val('').prop('readonly', true);*/
        // 清空並設為唯讀
        //$('#txtClassTime input').val('');

    }
    else {
        document.getElementById("divAddedRevisions").style.display = "none";
        document.getElementById("div_delbtn").style.display = "none";
        clearTableInputs();


        $('#txtClassTime input').prop('readonly', false);
        //$('#txtClassTime').html('<input type="text" class="yz-xform-field-ele" />');
        //$('#txtClassTime').text('').attr('contenteditable', true); // 設為可編輯
        // 清空並設為可編輯
        //$('#txtClassTime input').val('').prop('readonly', false);
        //$('#txtClassTime').text('');

    }

    return false;
}

function ClassCategoryapprove(val, e, target) {//單一課程、系列

    if (val == "M") {
        document.getElementById("div_delbtn").style.display = "block";

    }
    else {
        document.getElementById("div_delbtn").style.display = "none";

    }

    return false;
}

//離職扣款說明
function setQuitScriptText(applySubsidy) {
    //總費用為0：自動帶入「無申請費用。」 =>假設費用欄位使用[申請補助金額ApplySubsidy]
	//總費用不為0：上課截止日一年內離職，扣回輔助款100 %；三年內離職，扣回輔助款50 %。
    debugger;
    if (applySubsidy > 0) {
        // 取得hidEClassDate的上課截止日
        var classEndDateStr = $('#hidEClassDate input').val();
        if (!classEndDateStr) {
            console.warn('無法取得上課截止日期');
            classEndDateStr = '2025/03/06'; // 預設值，防止空值出錯
        }

        // 解析日期（yyyy/MM/dd格式為主），防止某些情況變成yyyy-MM-dd
        var classEndDate = new Date(classEndDateStr.replace(/-/g, '/'));

        // 計算1年後、3年後
        var oneYearLater = new Date(classEndDate);
        oneYearLater.setFullYear(oneYearLater.getFullYear() + 1);

        var threeYearsLater = new Date(classEndDate);
        threeYearsLater.setFullYear(threeYearsLater.getFullYear() + 3);

        // 格式化日期 (yyyy/MM/dd)
        function formatDate(date) {
            var yyyy = date.getFullYear();
            var mm = ('0' + (date.getMonth() + 1)).slice(-2);
            var dd = ('0' + date.getDate()).slice(-2);
            return yyyy + '/' + mm + '/' + dd;
        }

        // 組合文字
        //var areaVal = formatDate(oneYearLater) + "日內離職，扣回輔助款100 %；" +
        //    formatDate(threeYearsLater) + "日內離職，扣回輔助款50 %。";

        // 分兩行文字
        var areaVal = formatDate(oneYearLater) + "日內離職，扣回輔助款100 %；\n" +
            formatDate(threeYearsLater) + "日內離職，扣回輔助款50 %。";

        // 塞進txtQuitScript的textarea
        $('#txtQuitScript textarea').val(areaVal);

    } else {
        // 無補助款的情況
        $('#txtQuitScript textarea').val("「無申請費用。」");
    }
}

function getWorkingAgeBeginDate(ApplyEmpNo) {
    var workingAgeBeginDate = null;

    console.log("開始呼叫 WebService，applyDeptNO:", ApplyEmpNo);

    $.ajax({
        //url: 'http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx/GetEmployee',
        url: 'http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx?op=GetEmployee',
        type: 'POST',
        dataType: 'xml',
        async: false,  // 同步呼叫，確保拿到結果
        contentType: 'application/x-www-form-urlencoded; charset=utf-8',
        data: {
            pEmployeeCode: ApplyEmpNo
        },
        success: function (response) {
            console.log("WebService 呼叫成功，回傳 response:", response);
            debugger;
            // 檢查回傳的 XML 結構
            var xmlString = new XMLSerializer().serializeToString(response);
            console.log("回傳的XML字串:", xmlString);

            var $xml = $(response);
            var workingAgeBeginDateNode = $xml.find('WorkingAgeBeginDate');

            if (workingAgeBeginDateNode.length > 0) {
                workingAgeBeginDate = workingAgeBeginDateNode.text();
                console.log("找到 WorkingAgeBeginDate:", workingAgeBeginDate);
            } else {
                console.warn("無法找到 WorkingAgeBeginDate 節點");
            }
        },
        error: function (xhr, status, error) {
            console.error('WebService 呼叫失敗:', status, error);
        }
    });

    console.log("最終 workingAgeBeginDate:", workingAgeBeginDate);

    return workingAgeBeginDate;
}
function FinishHandle(tempData) {
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm002.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}

//function getWorkingAgeBeginDate(ApplyEmpNo) {
//    debugger;
//    var workingAgeBeginDate = null;

//    // AJAX同步呼叫 WebService，這裡用「測試區」網址，正式區換網址即可
//    $.ajax({
//        //url: 'http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx/GetEmployee',
//        url: 'http://10.129.1.153/Hrws_Test/TSCIntegrationService.asmx?op=GetEmployee',
//        type: 'POST',
//        dataType: 'xml',
//        async: false,  // 同步，確保拿到結果才往下
//        contentType: 'application/x-www-form-urlencoded; charset=utf-8',
//        data: {
//            pEmployeeCode: ApplyEmpNo
//        },
//        success: function (response) {
//            // 解析 XML 取 <WorkingAgeBeginDate>
//            var dateNode = $(response).find('WorkingAgeBeginDate').text();
//            if (dateNode) {
//                workingAgeBeginDate = dateNode.split('T')[0]; // 只取日期部分
//            }
//        },
//        error: function () {
//            alert('無法取得年資起算日，請聯絡IT人員。');
//        }
//    });

//    return workingAgeBeginDate;
//}


function isLessThanOneYear(workingAgeBeginDate, applyDate) {
    // 解析 workingAgeBeginDate，將其轉換為 Date 物件
    var startDate = new Date(workingAgeBeginDate);

    // 解析 ApplyDate，將其轉換為 Date 物件
    var endDate = new Date(applyDate);

    // 計算兩者之間的時間差，並轉換為年數
    var timeDifference = endDate - startDate;
    var oneYearInMillis = 365 * 24 * 60 * 60 * 1000; // 一年轉換為毫秒

    // 檢查時間差是否小於一年
    return timeDifference < oneYearInMillis;
}
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();
    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}

// 加千分位格式的 function
function addThousandsSeparator(value) {
    debugger;
    // 移除原有逗號，轉成數字再格式化
    var num = parseInt(value.toString().replace(/,/g, ''), 10);
    if (isNaN(num)) return value; // 若非數字，直接回傳原值
    return num.toLocaleString('en-US'); // 加千分位（英文格式）
}
//function isLessThanOneYear(beginDate, applyDate) {
//    var begin = new Date(beginDate);
//    var apply = new Date(applyDate);

//    // 計算相差月份
//    var yearDiff = apply.getFullYear() - begin.getFullYear();
//    var monthDiff = (apply.getMonth() - begin.getMonth()) + (yearDiff * 12);

//    return monthDiff < 12;  // 未滿 12 個月 = 未滿 1 年
//}

