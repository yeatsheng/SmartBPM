var formId = "FRM002";
window.onload = function () {
    ////年度可用總金額千分位
    //let txtBox = document.getElementById('<%= txtYearSubsidy.ClientID %>');
    //if (txtBox && txtBox.value) {
    //    txtBox.value = Number(txtBox.value).toLocaleString();
    //}
};

$(document).ready(function () {

    //年度可用總金額千分位
    var $inputElement = $('#txtYearSubsidy input[type="text"]');
    if ($inputElement.length) {
        var value = $inputElement.val();
        // 使用 jQuery 格式化數字為千分位
        $inputElement.val(Number(value).toLocaleString());
    } 

    //累計補助金額 txtAccumulatedSubsidy
    var $inputAccumulatedSubsidy = $('#txtAccumulatedSubsidy input[type="text"]');
    if ($inputAccumulatedSubsidy.length) {
        var valueA = $inputAccumulatedSubsidy.val();
        // 使用 jQuery 格式化數字為千分位
        $inputAccumulatedSubsidy.val(Number(valueA).toLocaleString());
    } 

    //訓練費用[輸入框]txtClassAmt、申請補助金額[輸入框] txtApplySubsidy、核定補助金額[輸入框]txtApprovedSubsidy
    function formatNumberInput($input) {
        let value = $input.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 移除逗號 & 非數字、移除千分位逗號

        if (value !== "") {
            $input.val(Number(value).toLocaleString()); //自動加上千分位
        } else {
            $input.val("");
        }
    }

    function restrictInputToNumbers(event) {
        if (!/[0-9]/.test(event.key)) { //控制輸入數值
            event.preventDefault();
        }
    }
    // 監聽多個輸入框
    let $inputs = $("#txtClassAmt input, #txtApplySubsidy input, #txtApprovedSubsidy input");

    $inputs.on("input", function () {
        formatNumberInput($(this));
    });

    $inputs.on("keypress", function (event) {
        restrictInputToNumbers(event);
    });


});
function applyDoTransaction(data) {
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    /*if (!validation(data)) return false;*/

    var resultData = TOPCO.ajax('../../Handlers/eForm002.ashx?method=DoTransaction', data['FormData']);
    var frm002 = data['FormData']['FRM002'];
    var Cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    if (resultData == null) {
        return false;
    }
    //塞資料
    //TOPCO.setFormValue('FRM002', 'DestinationUserC', resultData.DestinationUserC);
    //TOPCO.setFormValue('FRM002', 'DestinationUserD', resultData.DestinationUserD);



    //塞完資料再檢查
    if (!validation(data)) return false;

    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0) {
            destinationuserD = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM002', 'DestinationUserD', destinationuserD);
        }
    }

    return true;
}
function approveDoTransaction(data) {//簽核加上
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    

    var resultData = TOPCO.ajax('../../Handlers/eForm002.ashx?method=DoTransaction', data['FormData']);
    var frm002 = data['FormData']['FRM002'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocode = APP_EFORM_COMMON.Cocode;
    var formInstID = APP_EFORM_COMMON.FormInstID;
    var oldSealTakeDate = frm002.OldSealTakeDate;
    var testDate = "20241206";

    var ApplyScriptVal =  frm002.ApplyScript;
    var OldSealUsageVal = frm002.OldSealUsage;
    var OldSealTypeNameVal = frm002.OldSealTypeName;
    var OldASNOVal = frm002.OldAsno_Ex;
    //var resultValue = TOPCO.ajax('../../Handlers/eForm002.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm002['ApplySealType'] + '&sealname=' + frm002['ApplySealName']);

    //var val66 = frm002.OldSealUsageName;

    //塞資料
    if (oldSealTakeDate !== "" ) {
        var formattedDate = oldSealTakeDate.split(" ")[0].replace(/\//g, "");
        TOPCO.setFormValue('FRM002', 'OldSealTakeDate', formattedDate);
    }

    TOPCO.setFormValue('FRM002', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM002', 'DestinationUserD', resultData.DestinationUserD);
    
    
    if (bpStation == 'J') {
        //資產管理人員關卡按同意送出且申請原因為重製或註銷申請且舊印章處理方式為「保留」時(OldSealUsage保留=1)，需將將舊印章印鑑類別(asdesc)依照申請人所選擇的保留管制印鑑類別更新
        if (frm002.ApplyScript == "1" || frm002.ApplyScript == "2") {
            if (OldSealUsageVal == "1") {//舊印章處理方式為「保留」時(OldSealUsage保留=1)
                //將舊印章印鑑類別(asdesc)依照申請人所選擇的保留管制印鑑類別更新
                var resultUpdate = TOPCO.ajax('../../Handlers/eForm002.ashx?method=Updatedfx075&OldSealTypeName=' + OldSealTypeNameVal + '&OldASNO=' + OldASNOVal + '&cocode=' + cocode);

            }
            if (OldSealUsageVal == "0") {//舊印章處理方式為「註銷」時(OldSealUsage註銷=0)
                if (oldSealTakeDate !== "") {
                    var formattedDate = oldSealTakeDate.split(" ")[0].replace(/\//g, "");
                    //將舊印章資產狀態註記為註銷(asstatus='1')，表單編號寫到註銷單號(take_no)、註銷日期(takedate)
                    var resultUpdate = TOPCO.ajax('../../Handlers/eForm002.ashx?method=Updatedfx075Asstatus&FormInstID=' + formInstID + '&OldSealTakeDate=' + formattedDate + '&cocode=' + cocode + '&OldASNO=' + OldASNOVal);

                }
                

            }
        }
    }
    //debugger;
    //if (OldSealUsageVal == "0") {//舊印章處理方式為「註銷」時(OldSealUsage註銷=0)
    //    //將舊印章資產狀態註記為註銷(asstatus='1')，表單編號寫到註銷單號(take_no)、註銷日期(takedate)
    //    var resultUpdate = TOPCO.ajax('../../Handlers/eForm002.ashx?method=Updatedfx075Asstatus&FormInstID=' + formInstID + '&OldSealTakeDate=' + testDate + '&cocode=' + cocode + '&OldASNO=' + OldASNOVal);


    //}

    //塞完資料再檢查
    if (!ValidationApprove(data)) return false;
    
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM002', 'DestinationUserD', destinationuserD);
    }

}


function validation(data) {
    var msg = '';
    var result = true;
    var frm002 = data['FormData']['FRM002'];

    if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) { //退件
        //var val66 = "111";
    }
    else
    {
        if (frm002['ApplySealType'] == '') {
            msg += (validateMsg['ddlApplySealTypeValue'] + '\n');
            result = false;
        }
        if (frm002['ApplyScript'] == '') {
            msg += (validateMsg['ddlApplyScriptValue'] + '\n');
            result = false;
        }
        if (frm002['ApplyScript'] == "1" || frm002['ApplyScript'] == "2") {
            if (frm002['OldErpEmpno'] == '') { //此欄位提供[原保管人]無值可選時控卡
                msg += (validateMsg['atcOldKeeperValue'] + '\n');
                result = false;
            }
        }

        var txtK01 = $('#txtK01 input').val();//原保管人資產編號顯示欄位
        //申請原因為重製或註銷申請時需選擇原保管人
        if (frm002['ApplyScript'] == "1" || frm002['ApplyScript'] == "2") {
            if (frm002['ApplySealType'] == 'Control') {
                if (txtK01 == '') { //txtK01此欄位在有資料可選時會有值
                    msg += (validateMsg['atcOldKeeperValue'] + '\n'); 
                    result = false;

                }
            }

        }

        if (frm002['Keeper'] == '' && frm002['KeeperName'] == '') {
            msg += (validateMsg['atcKeeperValue'] + '\n');
            result = false;
        }
        if (frm002['SealDepartmentName'] == '') {
            msg += (validateMsg['ddlSealDepartmentNameValue'] + '\n');
            result = false;
        }
        if (frm002['ApplyReason'] == '') {
            msg += (validateMsg['txtApplyReasonValue'] + '\n');
            result = false;
        }
        if (frm002['SealContent'] == '') {
            msg += (validateMsg['txtSealContentValue'] + '\n');
            result = false;
        }
        if (frm002['Description'] == '') {
            msg += (validateMsg['txtDescriptionValue'] + '\n');
            result = false;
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
    if (bpStation === 'J') {
        //申請原因為重製或註銷申請時資產處分日期必填；新增條件舊印處理方式=註銷rblAsstatus_1
        if ((frm002['ApplyScript'] === "1" || frm002['ApplyScript'] === "2") &&
            frm002['Asstatus'] === '2' &&
            frm002['OldSealTakeDate'] === '') {
            msg += validateMsg['dtpOldSealTakeDateValue'] + '\n';
            result = false;
        }

        //if (frm002['ApplyScript'] == "1" || frm002['ApplyScript'] == "2") {
        //    if (frm002['Asstatus'] == '2') {
        //        if (frm002['OldSealTakeDate'] == '') {
        //            msg += (validateMsg['dtpOldSealTakeDateValue'] + '\n');
        //            result = false;
        //        }
        //    }
        //}

        //印鑑類別是管制章且申請原因是原始申請或重置或原始申請－新設公司或原始申請－新設門市時
        if (frm002['ApplyScript'] !== '2') {
            if (frm002['ApplySealType'] == 'Control') {
                if (frm002['NewASNO'] == '') {
                    msg += (validateMsg['NewASNOValue'] + '\n');
                    result = false;

                }
                //else {
                //    if (frm002['NewASNO'].length <= 9) {
                //        msg += (validateMsg['NewASNOValuelength'] + '\n');
                //        result = false;
                //    }
                //}
            }
        }
        
    }

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
   
    // 計算數量
    var attachmentCount = attachmentItems.length;
    if (bpStation == 'F') {
        if (frm002['ApplyScript'] !== '2') { //申請原因非[註銷申請]需上傳
            if (attachmentCount < 1) {//附件數量
                msg += (validateMsg['AttachFilesValue'] + '\n');
                result = false;
            }
        }
    }


    if (msg != '') alert(msg);

    return result;

}

function AreaNameValueChange(val, e, target) {
    debugger;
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

    var grid = agent.findGridFromTableName('', 'FRM002_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細

}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM002_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}