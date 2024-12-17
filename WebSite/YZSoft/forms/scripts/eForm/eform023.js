var formId = "FRM023";

$(document).ready(function () {
    

});
function applyDoTransaction(data) {
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    if (!validation(data)) return false;

    //TOPCO.showLoading();
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm023.ashx?method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);

    //            //將要寫入的資料補充進去
    //            TOPCO.setFormValue('FRM023', 'DestinationUserC', data.DestinationUserC);
    //            //TOPCO.setFormValue('FRM147', 'DestinationUserE', data.DestinationUserE);
    //            //setValue();
    //            setD1Value();
    //        } catch (e) {
    //            return false;
    //        }
    //        finally {
    //            TOPCO.showLoading(false);
    //        }

    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        return false;
    //    }
    //});

    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=DoTransaction', data['FormData']);
    var frm023 = data['FormData']['FRM023'];
    var Cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    if (resultData == null) {
        return false;
    }
    //塞資料
    TOPCO.setFormValue('FRM023', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM023', 'DestinationUserD', resultData.DestinationUserD);

    var val33 = document.getElementById('atcKeeper_txt_Value').value;
    var keeperuser = document.getElementById('atcKeeper_txt_Text').value;
    var keeperNo = document.getElementById('atcKeeper_txt_Value').value;
    TOPCO.setFormValue('FRM023', 'KeeperName', keeperuser);
    TOPCO.setFormValue('FRM023', 'Keeper', keeperNo);

    if (frm023['ApplyScript'] == "0") {
        TOPCO.setFormValue('FRM023', 'ApplyScriptName', "原始申請");
    }

    //因為ddlApplySeal改了DataValueField="SealNo"所已另外塞資料
    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (value)
    TOPCO.setFormValue('FRM023', 'ApplySealType', sealType);

    //如SealType=Control則將isControl寫入Y,SealType!=Control寫入N ApplySealType
    if (frm023['ApplySeal'] == "Control" || frm023['ApplySealType'] == "Control") {
        TOPCO.setFormValue('FRM023', 'isControl', "Y");
    }
    else {
        TOPCO.setFormValue('FRM023', 'isControl', "N");
    }
    //判斷該印鑑是否多保管人，如有資料請將multiCustodians寫入Y，若查無資料multiCustodians寫入N
    var resultValue = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm023['ApplySealType'] + '&sealname=' + frm023['ApplySealName'] );
    TOPCO.setFormValue('FRM023', 'ApplySeal', resultValue.sealNo);//前端DDL儲存ApplySealType，所以在這裏塞入印鑑類別代號
    if (resultValue.result != "") {
        TOPCO.setFormValue('FRM023', 'multiCustodians', resultValue.result);
    }
    else {
        TOPCO.setFormValue('FRM023', 'multiCustodians', 'N');
    }
    if (frm023['ApplyScript'] != '0') {
        //當舊印章處理方式(OldSealUsage=1(保留))為保留時，原印鑑註銷請帶入尚未註銷，當舊印章處理方式為註銷時，原印鑑註銷請帶入已註銷
        if (frm023['OldSealUsage'] == "1") {
            TOPCO.setFormValue('FRM023', 'Asstatus', "1");
        }
        else { //OldSealUsageVal=0註銷
            TOPCO.setFormValue('FRM023', 'Asstatus', "2");
        }
    }

    if (Cocode == "Z" || Cocode == "T" || Cocode == "M") { //R2表沒有蘇州崇岳敏盛負責人
       
    }
    else {
        //寫入承辦刻印單位的負責人從r2表由部門取得工號(流程使用)    
        var InChargePersonNoVal = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetInChargePersonNo&DepartmentID=' + frm023['SealDepartment']);
        if (InChargePersonNoVal.InChargePersonNo != "") {
            TOPCO.setFormValue('FRM023', 'inchargepersonno', InChargePersonNoVal.InChargePersonNo);
        }
    }
    
    //撈取財務長角色(MemberEmpNo)寫入主表CFO欄位(CFO工號/CFO_Keeper姓名)
    var resultCFOEMP = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetMemberEmpNo&cocode=' + cocodeval);
    var CFO = resultCFOEMP.CFO;
    var CFO_Keeper = resultCFOEMP.CFO_Keeper;
    TOPCO.setFormValue('FRM023', 'CFO', CFO);
    TOPCO.setFormValue('FRM023', 'CFOKeeper', CFO_Keeper);


    //申請原因若選擇[重製]、[註銷申請]原保管人可提供選擇並塞入欄位顯示，需在送單塞入db欄位(txtK01=>OldAsno_Ex)
    var txtK01 = $('#txtK01 input').val();
    var txtK02 = $('#txtK02 input').val();
    var txtK03 = $('#txtK03 input').val();
    var txtK04 = $('#txtK04 input').val();
    var txtK05 = $('#txtK05 input').val();
    var lblOldAsno_Ex = $('#lblOldAsno_Ex').text();
    var lblOldAsDesc_Ex = $('#lblOldAsDesc_Ex').text();
    var lblOldMemo_Ex = $('#lblOldMemo_Ex').text();
    var lblOldKeepUser_Ex = $('#lblOldKeepUser_Ex').text();
    var lblOldErpEmpno_Ex = $('#lblOldErpEmpno_Ex').text();
    var hidOldKeeper = $('#hidOldKeeper').text();
    var hidOldErpEmpno = $('#hidOldErpEmpno').text();

    if (txtK01 == "") {
        TOPCO.setFormValue('FRM023', 'OldAsno_Ex', lblOldAsno_Ex);
        TOPCO.setFormValue('FRM023', 'OldAsDesc_Ex', lblOldAsDesc_Ex);
        TOPCO.setFormValue('FRM023', 'OldMemo_Ex', lblOldMemo_Ex);
        TOPCO.setFormValue('FRM023', 'OldKeepUser_Ex', lblOldKeepUser_Ex);
        TOPCO.setFormValue('FRM023', 'OldErpEmpno_Ex', lblOldErpEmpno_Ex);
        TOPCO.setFormValue('FRM023', 'OldKeeper', hidOldKeeper);
        TOPCO.setFormValue('FRM023', 'OldErpEmpno', hidOldErpEmpno);
    } else {
        TOPCO.setFormValue('FRM023', 'OldAsno_Ex', txtK01);
        TOPCO.setFormValue('FRM023', 'OldAsDesc_Ex', txtK02);
        TOPCO.setFormValue('FRM023', 'OldMemo_Ex', txtK03);
        TOPCO.setFormValue('FRM023', 'OldKeepUser_Ex', txtK04);
        TOPCO.setFormValue('FRM023', 'OldErpEmpno_Ex', txtK05);
    }

    //原保管人若為空，送單變更申請原因為[原始申請]，ApplyScript=0，ApplyScriptName=原始申請
    var OldAsno_ExValue = frm023['OldAsno_Ex'];
    if (OldAsno_ExValue == "") {
        TOPCO.setFormValue('FRM023', 'ApplyScript', "0");
        TOPCO.setFormValue('FRM023', 'ApplyScriptName', "原始申請");
    }


    //參考
    //// 用陣列收集 txtK 和 lblOld 值的 ID
    //var txtFields = ['#txtK01 input', '#txtK02 input', '#txtK03 input', '#txtK04 input', '#txtK05 input'];
    //var lblFields = ['#lblOldAsno_Ex', '#lblOldAsDesc_Ex', '#lblOldMemo_Ex', '#lblOldKeepUser_Ex', '#lblOldErpEmpno_Ex'];
    //var formFields = ['OldAsno_Ex', 'OldAsDesc_Ex', 'OldMemo_Ex', 'OldKeepUser_Ex', 'OldErpEmpno_Ex'];

    //// 檢查 txtK01 是否為空
    //var isTxtEmpty = $(txtFields[0]).val() === "";

    //// 使用循環設置值
    //txtFields.forEach(function (selector, index) {
    //    var value = isTxtEmpty ? $(lblFields[index]).text() : $(selector).val();
    //    TOPCO.setFormValue('FRM023', formFields[index], value);
    //});




    var titleText = valueText["titleText"];

    //TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);



    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0) {
            destinationuserD = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
        }
    }

    return true;
}
function approveDoTransaction(data) {//簽核加上
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();
    var cocodeval = YZSoft.LoginUser.CoCode;
    if (!ValidationApprove(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=DoTransaction', data['FormData']);
    var frm023 = data['FormData']['FRM023'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocode = APP_EFORM_COMMON.Cocode;
    var formInstID = APP_EFORM_COMMON.FormInstID;
    var oldSealTakeDate = frm023.OldSealTakeDate;
    var testDate = "20241206";

    var ApplyScriptVal =  frm023.ApplyScript;
    var OldSealUsageVal = frm023.OldSealUsage;
    var OldSealTypeNameVal = frm023.OldSealTypeName;
    var OldASNOVal = frm023.OldAsno_Ex;
    //var resultValue = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm023['ApplySealType'] + '&sealname=' + frm023['ApplySealName']);

    //var val66 = frm023.OldSealUsageName;

    //塞資料
    if (oldSealTakeDate !== "" ) {
        var formattedDate = oldSealTakeDate.split(" ")[0].replace(/\//g, "");
        TOPCO.setFormValue('FRM023', 'OldSealTakeDate', formattedDate);
    }

    TOPCO.setFormValue('FRM023', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM023', 'DestinationUserD', resultData.DestinationUserD);
    
    
    if (bpStation == 'J') {
        //資產管理人員關卡按同意送出且申請原因為重製或註銷申請且舊印章處理方式為「保留」時(OldSealUsage保留=1)，需將將舊印章印鑑類別(asdesc)依照申請人所選擇的保留管制印鑑類別更新
        if (frm023.ApplyScript == "1" || frm023.ApplyScript == "2") {
            if (OldSealUsageVal == "1") {//舊印章處理方式為「保留」時(OldSealUsage保留=1)
                //將舊印章印鑑類別(asdesc)依照申請人所選擇的保留管制印鑑類別更新
                var resultUpdate = TOPCO.ajax('../../Handlers/eForm023.ashx?method=Updatedfx075&OldSealTypeName=' + OldSealTypeNameVal + '&OldASNO=' + OldASNOVal + '&cocode=' + cocode);

            }
            if (OldSealUsageVal == "0") {//舊印章處理方式為「註銷」時(OldSealUsage註銷=0)
                if (oldSealTakeDate !== "") {
                    var formattedDate = oldSealTakeDate.split(" ")[0].replace(/\//g, "");
                    //將舊印章資產狀態註記為註銷(asstatus='1')，表單編號寫到註銷單號(take_no)、註銷日期(takedate)
                    var resultUpdate = TOPCO.ajax('../../Handlers/eForm023.ashx?method=Updatedfx075Asstatus&FormInstID=' + formInstID + '&OldSealTakeDate=' + formattedDate + '&cocode=' + cocode + '&OldASNO=' + OldASNOVal);

                }
                

            }
        }
    }
    //debugger;
    //if (OldSealUsageVal == "0") {//舊印章處理方式為「註銷」時(OldSealUsage註銷=0)
    //    //將舊印章資產狀態註記為註銷(asstatus='1')，表單編號寫到註銷單號(take_no)、註銷日期(takedate)
    //    var resultUpdate = TOPCO.ajax('../../Handlers/eForm023.ashx?method=Updatedfx075Asstatus&FormInstID=' + formInstID + '&OldSealTakeDate=' + testDate + '&cocode=' + cocode + '&OldASNO=' + OldASNOVal);


    //}

    
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
    }

    //TOPCO.tempData = data;

    //if (!approveValidation(data)) return false;

    //doTransactionresult = false;

    //TOPCO.showLoading();
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm023.ashx' + window.location.search + '&method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);
    //            //將要寫入的資料補充進去
    //            if (data.BpStation == "") {
    //                TOPCO.setFormValue('FRM023', 'DestinationUserA', data.DestinationUserA);
    //            }

    //            //action為送件則略過集董簽核
    //            if ($('#hidIsReportToChairman').val() == 'NO') {
    //                var groupChairman = $('#hidGroupChairman').val();
    //                var destinationuserD = $("#hidDestinationUserD").val();
    //                if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
    //                    destinationuserD = destinationuserD.replace(';' + groupChairman, '');
    //                TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
    //            }


    //        } catch (e) {
    //            doTransactionresult = false;
    //            return;
    //        }

    //        TOPCO.showLoading(false);
    //        doTransactionresult = true;
    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        doTransactionresult = false;
    //        return;
    //    }
    //});

    //return doTransactionresult;
}


function validation(data) {
    var msg = '';
    var result = true;
    var frm023 = data['FormData']['FRM023'];

    if (frm023['ApplySealType'] == '') {
        msg += (validateMsg['ddlApplySealTypeValue'] + '\n');
        result = false;
    }
    if (frm023['ApplyScript'] == '') {
        msg += (validateMsg['ddlApplyScriptValue'] + '\n');
        result = false;
    }
    if (frm023['Keeper'] == '') {
        msg += (validateMsg['atcKeeperValue'] + '\n');
        result = false;
    }
    if (frm023['SealDepartmentName'] == '') {
        msg += (validateMsg['ddlSealDepartmentNameValue'] + '\n');
        result = false;
    }
    if (frm023['ApplyReason'] == '') {
        msg += (validateMsg['txtApplyReasonValue'] + '\n');
        result = false;
    }
    if (frm023['SealContent'] == '') {
        msg += (validateMsg['txtSealContentValue'] + '\n');
        result = false;
    }
    if (frm023['Description'] == '') {
        msg += (validateMsg['txtDescriptionValue'] + '\n');
        result = false;
    }


    
    if (msg != '') alert(msg);

    return result;

}


function ValidationApprove(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();
    var msg = '';
    var result = true;
    var frm023 = data['FormData']['FRM023'];
    if (bpStation === 'J') {
        //申請原因為重製或註銷申請時資產處分日期必填
        if (frm023['ApplyScript'] == "1" || frm023['ApplyScript'] == "2") {
            if (frm023['OldSealTakeDate'] == '') {
                msg += (validateMsg['dtpOldSealTakeDateValue'] + '\n');
                result = false;

            }
        }
        //印鑑類別是管制章且申請原因是原始申請或重置或原始申請－新設公司或原始申請－新設門市時
        if (frm023['ApplyScript'] !== '2') {
            if (frm023['ApplySealType'] == 'Control') {
                if (frm023['NewASNO'] == '') {
                    msg += (validateMsg['NewASNOValue'] + '\n');
                    result = false;

                }
                else {
                    if (frm023['NewASNO'].length <= 9) {
                        msg += (validateMsg['NewASNOValuelength'] + '\n');
                        result = false;
                    }
                }
            }
        }
        
    }

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
   
    // 計算數量
    var attachmentCount = attachmentItems.length;
    if (bpStation == 'F') {
        if (frm023['ApplyScript'] !== '2') { //申請原因非[註銷申請]需上傳
            if (attachmentCount < 1) {//附件數量
                msg += (validateMsg['AttachFilesValue'] + '\n');
                result = false;
            }
        }
    }


    if (msg != '') alert(msg);

    return result;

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
        } else {
            keeperDiv.style.display = "none";  // 隱藏 Keeper_div
        }
    }

    
}
function hidApplyScriptValueChange(val, e, target) {//申請原因approve

    if (val == "0") {
        debugger;
        //隱藏 原保管人、舊印章處理方式
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

        $("#DuplicateSeal_div").show();
        //塞資料顯示底下紅字明細
        var lblOldAsno_ExVal = $("#lblOldAsno_Ex").text();
        var lblOldAsDesc_ExVal = $("#lblOldAsDesc_Ex").text();
        var lblOldMemo_ExVal = $("#lblOldMemo_Ex").text();
        var lblOldKeepUser_ExVal = $("#lblOldKeepUser_Ex").text();
        var lblOldErpEmpno_ExVal = $("#lblOldErpEmpno_Ex").text();
        //var lblApplySealName = $("#lblApplySealName").text();
        //var lblApplyScriptName = $("#lblApplyScriptName").text();
        // 同时去除首尾空白并规范中间空白
        var lblApplySealName = $("#lblApplySealName").text().trim().replace(/\s+/g, " ");
        var lblApplyScriptName = $("#lblApplyScriptName").text().trim().replace(/\s+/g, " ");


        $("#lblRedOldAsno_Ex .yz-xform-field-label").text(lblOldAsno_ExVal);
        $("#lblRedOldAsDesc_Ex .yz-xform-field-label").text(lblOldAsDesc_ExVal);
        $("#lblRedOldMemo_Ex .yz-xform-field-label").text(lblOldMemo_ExVal);
        $("#lblRedOldKeepUser_Ex .yz-xform-field-label").text(lblOldKeepUser_ExVal);
        $("#lblRedOldErpEmpno_Ex .yz-xform-field-label").text(lblOldErpEmpno_ExVal);
        updateDuplicateInformationlbl(lblApplySealName, lblApplyScriptName); //取得重複印鑑資訊lbl紅字

    }
    else {
        $("#OldKeeper_div").show();
        $("#OldSealUsage_div").show();

        $("#DuplicateSeal_div").hide();
        

    }
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    //return true;
}


function ApplyScriptValueChange(val, e, target) {//申請原因
    //變更申請原因時，由所選擇的印鑑類別在frm023_r1 資料表Keeper欄位得到保管人角色=>去變更保管人列表
    //申請原因選擇重製或註銷申請，請顯示原保管人、舊印章處理方式欄位=>舊印章處理方式自動選擇註銷
    //取得印鑑類別選擇
    debugger;
    var cocodeVal = YZSoft.LoginUser.CoCode;



    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)

    if (!sealType) { return; }//避免選擇後抓不到印鑑類別跳錯
    document.getElementById('atcKeeper_txt_Text').value = '';
    document.getElementById('atcKeeper_txt_Value').value = '';

    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            var selectElement = document.getElementById('ext-element-21');// 設置 select 的值為選項的 value          
            selectElement.value = '1'; // '1' 對應於 "行政（台北）"
            document.getElementById('ext-element-22').value = '行政（台北）';// 更新對應的 input 值
            //document.getElementById('ext-element-22').disabled = true;
            selectElement.disabled = true;

            //// 找到下拉選單 (select 元素) 並設置值
            //var SealDepartmentElement = document.getElementById('ext-element-21');
            //SealDepartmentElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            //document.getElementById('ext-element-21').disabled = true;
            //// 找到隱藏的輸入框 (input 元素) 並設置值
            //var inputSealDepartmentElement = document.getElementById('ext-element-22');
            //inputSealDepartmentElement.value = '1';



            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';

            //document.getElementById('ddlSealDepartmentName').value = "行政（台北）";//無效
            //var selectElement21 = document.getElementById('ext-element-21');
            //selectElement21.value = "註銷";
            //document.getElementById('ext-element-30').value = "註銷";

            //document.getElementById('ddlOldSealUsage').value = "註銷";//無效
            //var ddlOldSealUsage = $('#<%= ddlOldSealUsage.ClientID %>');


            $('#ddlSealDepartment input').attr('disabled', true);


            // 讓 select 保持 disabled（不可選擇）
            document.getElementById("ddlSealDepartment").disabled = true;
            
            
        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();
            //document.getElementById('ext-element-22').disabled = false;
            document.getElementById('ext-element-21').disabled = false;
        }


        debugger;
        ////根據所選印鑑先去r1取回值
        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
        // 確保 resultData.data 是一個數組
        if (resultData && resultData.Data && resultData.Data.length > 0) {
            var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
            var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

        } else {
            keeperVal = 'NULL'; // 使用預設值
        }
        //申請原因選擇[重製][註銷申請]隱藏[重複印鑑資訊]明細(DuplicateSeal_div)，並開放原保管人可供選擇
        $("#DuplicateSeal_div").hide();
        //var $table = $('#atcContractCode');
        //TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項


        var cocodeVal = cocodeVal;
        var sealType = sealType;
        var sealNo = sealNo;
        var sealName = selectedText;
        var keeperVal = keeperVal;

        if (keeperVal != "") {
            var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
            var sealExclude = resultDataNew.SealExclude;
            if (sealExclude == "Y") {//是唯一屬性請顯示重複印鑑資訊

                //// 去撈取 dfx075 的 SQL 將值取回塞入(原保管人下拉atc選單)
                //var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);

                //var autoCompleteElement = document.getElementById('atcOldKeeper_txt_Text'); // 假設這是 AutoComplete 對應的 HTML 元素 ID
                //autoCompleteElement.value = ''; // 清空輸入框的值

                //// 如果需要清空下拉選單中的選項（假設有選項）
                //autoCompleteElement.innerHTML = ''; // 清空下拉選項

                //// 同樣地，也清空隱藏的 Value 部分（假設這是控制項對應的隱藏欄位）
                //var hiddenValueElement = document.getElementById('atcOldKeeper_txt_Value');
                //hiddenValueElement.value = ''; // 清空隱藏的值

            }
        }
       

    }
    else if (val == "0") {
        //清空原保管人明細
        $('#txtK01 input').val('');
        $('#txtK02 input').val('');
        $('#txtK03 input').val('');
        $('#txtK04 input').val('');
        $('#txtK05 input').val('');

        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        //document.getElementById('ext-element-22').disabled = true;
        document.getElementById('ext-element-21').disabled = true;
        //checkDuplicateSeal();//觸發重複印鑑明細撈取

        //申請原因選擇[原始申請]開啟[重複印鑑資訊]明細(DuplicateSeal_div)
        $("#DuplicateSeal_div").show();
        //開啟就給原始申請
        updateDuplicateInformationlbl(selectedText, "原始申請")
        getKeepUser();
        checkDuplicateSeal();
    }
    else {
        //document.getElementById('ext-element-22').disabled = true;
        document.getElementById('ext-element-21').disabled = true;
    }


    //當申請原因等於原始申請、重製、註銷申請(申請原因=0、1、2) 且舊印章處理方式 = 保留(ddlOldSealUsage=1)=>去呼叫handler執行sql，取得r1表的SealExclude 如果是Y，去撈取 dfx075的SQL將值取回塞入
    if (val == "0" || val == "1" || val == "2") {

        if (sealType == "") return;
        getKeepUser();

        //取得申請原因
        var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
        var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

        // 舊印章
        var selectSealUsage = document.getElementById('ext-element-30');
        var ddlOldSealUsageValue = selectSealUsage.value;
        if (ddlOldSealUsageValue === "1") { //舊印章是保留
            //當申請原因等於原始申請 、 重製、註銷申請 且舊印章處理方式 = 保留時需再檢查印鑑是否唯一屬性則將ERP保管人設定中的印鑑類別標題、資產編號、印鑑類別、印鑑內容、原保管人、原盤點人，帶入重複印鑑資訊表中，並寫入所對應欄位
            //移除原因，申請原因重新撈取時，就印處理方式自動變更為註銷
            //checkDuplicateSeal();
           
        }

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function populateOldKeeperOptions(resultdfxData) {
    // 確保 resultdfxData 正常取值
    if (resultdfxData && resultdfxData.data && resultdfxData.data.length > 0) {
        //var data = resultdfxData.data;
        var $input = $('#atcOldKeeper_txt_Text');  // 取得目標 input 元素
        //var ASNO = resultdfxData.Data[0].ASNO; 

        var asno = resultdfxData.data[0].ASON;


        var val33 = atcOldKeeper_txt_Text_parameter;
        $('#atcOldKeeper$txt_Value').val(ASNO);

        //// 清除舊的 autocomplete 資料
        //$input.autocomplete({
        //    source: []
        //});
        //$(".ui-autocomplete").empty();  // 清空 autocomplete 的 DOM 選項列表

        // 提取新資料

        var autoCompleteData = data.map(function (item) {
            return {
                label: item.showtext,  // 顯示給使用者看的內容
                value: item.ASNO       // 真正儲存的值
            };
        });

        // 設定新的 autocomplete 資料源
        $input.autocomplete({
            source: autoCompleteData,
            select: function (event, ui) {
                // 當選擇某項時，將 asno 值填入隱藏欄位
                $('#atcOldKeeper$txt_Value').val(ui.item.value);

            }
        });

    } else {
        console.error("No data available to populate autocomplete.");
    }
}


function ApplyScriptFORTZValueChange(val, e, target) {//申請原因

    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    document.getElementById("ddlSealDepartment").disabled = true;
    if (!sealType) { return; }//避免選擇後抓不到印鑑類別跳錯
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式
            //// 找到下拉選單 (select 元素) 並設置值
            //var SealDepartmentElement = document.getElementById('ext-element-21');
            //SealDepartmentElement.value = '上海、蘇州'; // 這裡設置為其中一個選項，你可以根據需求更改
            //document.getElementById('ext-element-21').disabled = true;
            //// 找到隱藏的輸入框 (input 元素) 並設置值
            //var inputSealDepartmentElement = document.getElementById('ext-element-22');
            //inputSealDepartmentElement.value = '5';



            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';

        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();
        }
    }
    else if (val == "0") {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }
    else {

    }
    //document.getElementById('ext-element-22').disabled = true;
    document.getElementById('ext-element-21').disabled = true;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ApplyScriptFORMValueChange(val, e, target) {//申請原因
    debugger;
    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    document.getElementById("ddlSealDepartment").disabled = true;
    if (!sealType) { return; }//避免選擇後抓不到印鑑類別跳錯
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';


        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();

        }
    }
    else if (val == "0") {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
    }
    else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ApplySealValueChange(val, e, target) {//印鑑類別

    debugger;   
    //// 找到選中的 option
    //var selectedOption = $('#ext-element-15 option:selected');

    //// 取得 sealtype 屬性
    //var sealType = selectedOption.attr('sealtype');

    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (sealTypevalue)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)

    //if (!selectedOption || selectedOption.length === 0) {
    //    console.error("Selected option not found.");
    //    return;
    //}

    //const selectedText = selectedOption.text();
    //console.log("Selected text:", selectedText);

    //$(target).find('input').val(selectedText);



    //if (val != '' && $(target).parent().parent().find('select option:selected').attr('ApplySealType') != '') {
    //    //$('#divExp').removeClass('d-none');
    //}
    //else {
    //    //$('#divExp').addClass('d-none');
    //}
    //$(target).find('span').text($(target).parent().parent().find('select option:selected').attr('ApplySealType'));
    //return false;

    //印鑑類別選擇需重新撈取原保管人
    //印鑑類別是管制章(SealType=Control)時，承辦刻印單位顯示行政（台北）選項，並設定唯讀else關閉唯獨

    //印鑑類別非管制章(SealType!=Control)時，隱藏原保管人、舊印章處理方式欄位
    //印鑑類別空白，清空保管人，承辦刻印單位可供選擇

    //checkDuplicateSeal();//觸發重複印鑑明細撈取

    var cocodeVal = YZSoft.LoginUser.CoCode;
    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //公司別是(J10)申請原因請顯示原始申請－新設門市選項供選擇
    

    val = sealType;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        $("#DuplicateSeal_div").show();
        //到R1表檢查印鑑資料是否是原始申請-新創公司，以NewCompanyUse欄位判斷，NewCompanyUse=Y則為新創公司
        var selApplySealName = document.getElementById("ext-element-15").value;
        var ApplySealName = document.getElementById("ext-element-15");
        var ApplySealNameText = ApplySealName.options[ApplySealName.selectedIndex].text;

        var resultNewCompanyUse = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetR1NewCompany&cocode=' + cocodeVal + '&sealtype=' + val + '&sealname=' + ApplySealNameText);
        if (resultNewCompanyUse.NewCompanyUse === 'Y') {

            //是新創公司(Y)是A、A01不管是否(管制)發票章選項加上3原始申請－新設公司
            if (cocodeVal === 'A' || cocodeVal === 'A01')
            { //不判斷發票章
                var ddlApplyScriptElement = document.getElementById("ext-element-17");
                // 清空目前的選項（如果需要）
                ddlApplyScriptElement.innerHTML = "";
                // 新增選項的資料
                const ApplyScriptMapping = {
                    '0': '原始申請',
                    '1': '重製',
                    '2': '註銷申請',
                    '3': '原始申請－新設公司',
                };

                // 使用 ApplyScriptMapping 來動態新增選項
                for (const value in ApplyScriptMapping) {
                    var option = document.createElement("option");
                    option.value = value;  // 選項的值
                    option.text = ApplyScriptMapping[value];  // 選項的顯示文字
                    ddlApplyScriptElement.appendChild(option);  // 將選項新增到 select 元素中
                }
            }
            else if (cocodeVal === 'J10')//是新創公司(Y)是J10是(管制)發票加上4
            {
                if (ApplySealNameText === '(管制)發票章')
                {
                    debugger;
                    var ddlApplyScriptElement = document.getElementById("ext-element-17");
                    // 清空目前的選項（如果需要）
                    ddlApplyScriptElement.innerHTML = "";
                    // 新增選項的資料
                    const ApplyScriptMapping = {
                        '0': '原始申請',
                        '1': '重製',
                        '2': '註銷申請',
                        '4': '原始申請－新設門市',
                    };

                    // 使用 ApplyScriptMapping 來動態新增選項
                    for (const value in ApplyScriptMapping) {
                        var option = document.createElement("option");
                        option.value = value;  // 選項的值
                        option.text = ApplyScriptMapping[value];  // 選項的顯示文字
                        ddlApplyScriptElement.appendChild(option);  // 將選項新增到 select 元素中
                    }
                }
                else
                { //是新創公司(Y)是J10非(管制)發票章選項加上3
                    var ddlApplyScriptElement = document.getElementById("ext-element-17");
                    // 清空目前的選項（如果需要）
                    ddlApplyScriptElement.innerHTML = "";
                    // 新增選項的資料
                    const ApplyScriptMapping = {
                        '0': '原始申請',
                        '1': '重製',
                        '2': '註銷申請',
                        '3': '原始申請－新設公司',
                    };

                    // 使用 ApplyScriptMapping 來動態新增選項
                    for (const value in ApplyScriptMapping) {
                        var option = document.createElement("option");
                        option.value = value;  // 選項的值
                        option.text = ApplyScriptMapping[value];  // 選項的顯示文字
                        ddlApplyScriptElement.appendChild(option);  // 將選項新增到 select 元素中
                    }
                }

                //是新創公司(Y)是J10不管是否(管制)發票章選項加上3、4
                    
            }
            else
            { //A、A01以外的公司
                //排除[(管制)發票章]再加入選項3
                if (ApplySealNameText != '(管制)發票章')
                {
                    var ddlApplyScriptElement = document.getElementById("ext-element-17");
                    // 清空目前的選項（如果需要）
                    ddlApplyScriptElement.innerHTML = "";
                    // 新增選項的資料
                    const ApplyScriptMapping = {
                        '0': '原始申請',
                        '1': '重製',
                        '2': '註銷申請',
                        '3': '原始申請－新設公司',
                    };

                    // 使用 ApplyScriptMapping 來動態新增選項
                    for (const value in ApplyScriptMapping) {
                        var option = document.createElement("option");
                        option.value = value;  // 選項的值
                        option.text = ApplyScriptMapping[value];  // 選項的顯示文字
                        ddlApplyScriptElement.appendChild(option);  // 將選項新增到 select 元素中
                    }
                }

            }

            

            
        }


        if (selectedValue == "1" || selectedValue == "2") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式
            
            //$('#ddlSealDepartmentName input').attr('disabled', true);
            //$('#ddlSealDepartmentName select').val("行政（台北）");

            //// 設定選項顯示為"行政（台北）"
            ////document.getElementById("ddlSealDepartmentName").value = "行政（台北）";//無效
            //var selectElement = document.getElementById('ext-element-21');
            //selectElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            //document.getElementById('ext-element-22').value = '1';

            var selectElement = document.getElementById('ext-element-21');// 設置 select 的值為選項的 value          
            selectElement.value = '1'; // '1' 對應於 "行政（台北）"
            document.getElementById('ext-element-22').value = '行政（台北）';// 更新對應的 input 值



            //管制章[舊印處理方式]自動選註銷
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';
            $("#ddlOldSealType_div").hide();
            

        }
        else {
            var selectElement = document.getElementById('ext-element-21');// 設置 select 的值為選項的 value          
            selectElement.value = '1'; // '1' 對應於 "行政（台北）"
            document.getElementById('ext-element-22').value = '行政（台北）';// 更新對應的 input 值
            //document.getElementById('ext-element-22').disabled = true;
            selectElement.disabled = true;

            //document.getElementById('ext-element-21').value = '行政（台北）';
            //document.getElementById('ext-element-21').disabled = true;
            //document.getElementById('ext-element-22').value = '1';
            /*checkDuplicateSeal();//觸發重複印鑑明細撈取 不管申請原因選擇甚麼都需要更新明細*/

            
        }
        checkDuplicateSeal();//觸發重複印鑑明細撈取
        getKeepUser();
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        $("#DuplicateSeal_div").show();
        //document.getElementById('ext-element-22').disabled = false;//承辦刻印單位
        // 使用 ddlSealDepartment 找到內部的 select 元素
        var selectElement = document.querySelector('#ddlSealDepartment select');
        if (selectElement) {
            selectElement.disabled = true; // 禁用 select
        }


        getKeepUser();
    } else if (val === '') {

        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        //document.getElementById('ext-element-22').disabled = false;//承辦刻印單位
        // 使用 ddlSealDepartment 找到內部的 select 元素
        var selectElement = document.querySelector('#ddlSealDepartment select');
        if (selectElement) {
            selectElement.disabled = true; // 禁用 select
        }

        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        $("#DuplicateSeal_div").hide();
    }


    //帶入重複印鑑資訊表：當申請原因是原始申請 or 重製
    //且舊印章處理方式 = 保留
    //或申請原因 = 註銷申請 or 舊印章處理方式是保留
    //符合以上條件時，需再檢查印鑑的唯一屬性是Y時則將ERP保管人設定中的印鑑類別標題、資產編號、印鑑類別、印鑑內容、原保管人、原盤點人，帶入重複印鑑資訊表中，並寫入所對應欄位，如不符合以上條件則不需顯示
    //方法可以是寫在另一個function，符合條件return true，在執行下一個檢查印鑑的唯一 的function最後是y，顯示重複印鑑資訊表



    //底下邏輯應觸發在[舊印章處理方式]、[申請原因]
    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-30');
    var ddlOldSealUsageValue = selectSealUsage.value;
    //selectSealUsage.value = '0'; // '0' 代表註銷
    //當申請原因等於原始申請、重製、註銷申請(申請原因=0、1、2) 且舊印章處理方式 = 保留(ddlOldSealUsage=1)=>去呼叫handler執行sql，取得r1表的SealExclude 如果是Y，去撈取 dfx075的SQL將值取回塞入
    //if (ddlOldSealUsageValue === "1") {
    //    if (selectedValue == "0" || selectedValue == "1" || selectedValue == "2") {

    //        //var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + remitEmpNo + '&cocode=' + cocodeVal);
    //        //var empName = resultData.EmpName;
    //        debugger;
    //        var cocodeVal = "H";
    //        var sealType = "NotControl";
    //        var sealNo = "12";
    //        var sealName = "(非管制)其他";
    //        var keeperVal = "NULL";

    //        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
    //        var sealExclude = resultData.SealExclude;




    //    }

    //}


    //ApplySealNameText = (管制)財務印鑑(小)
    //selectedText = 原始申請
    updateDuplicateInformationlbl(ApplySealNameText, selectedText);

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplySealFORTZValueChange(val, e, target) {//印鑑類別

    

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {//重製、註銷申請
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

        }
        else {//原始申請
            getKeepUser();
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartmentName input').attr('disabled', true);
        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        //document.getElementById('ext-element-22').disabled = false;//承辦刻印單位
        // 使用 ddlSealDepartment 找到內部的 select 元素
        var selectElement = document.querySelector('#ddlSealDepartment select');
        if (selectElement) {
            selectElement.disabled = false; // 禁用 select
        }

        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplySealFORMValueChange(val, e, target) {//印鑑類別

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

        }
        else {//原始申請
            getKeepUser();
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
        
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartmentName input').attr('disabled', true);

        //印鑑類別為空時清空保管人承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        //document.getElementById('ext-element-22').disabled = false;//承辦刻印單位
        // 使用 ddlSealDepartment 找到內部的 select 元素
        var selectElement = document.querySelector('#ddlSealDepartment select');
        if (selectElement) {
            selectElement.disabled = false;
        }

        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//觸發重複印鑑明細撈取
function checkDuplicateSeal() {
    debugger;
    var cocodeVal = YZSoft.LoginUser.CoCode;

    //取得印鑑類別選擇
    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlApplyScriptValue == "0" || ddlApplyScriptValue == "1" || ddlApplyScriptValue == "2") {

        debugger;
        ////根據所選印鑑先去r1取回值
        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
        // 確保 resultData.data 是一個數組
        if (resultData && resultData.Data && resultData.Data.length > 0) {
            var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
            var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

        } else {
            keeperVal = 'NULL'; // 使用預設值
        }


        var cocodeVal = cocodeVal;
        var sealType = sealType;
        var sealNo = sealNo;
        var sealName = selectedText;
        var keeperVal = keeperVal;

        //if (keeperVal != "")
        if (keeperVal && keeperVal.trim() !== "" && keeperVal !== "undefined" && keeperVal !== "NULL") {
            var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
            //debugger;
            ////1206新增取得保管人，先不明細
            //var resultdfxDataT = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);




            var sealExclude = resultDataNew.SealExclude;
            if (sealExclude == "Y") {//是唯一屬性請顯示重複印鑑資訊

                //去撈取 dfx075的SQL將值取回塞入
                var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
                //var asnoVal = resultdfxData.data.asno;
                //document.getElementById("lblOldAsno_Ex").innerHTML = asnoVal;

                if (resultdfxData.success && Array.isArray(resultdfxData.data) && resultdfxData.data.length > 0) {
                    // 取得第一筆資料
                    var dataItem = resultdfxData.data[0];
                    $("#OldSealUsageF_div").show();
                    // 將各欄位的值設置到對應的 HTML 元素
                    document.getElementById("lblOldAsno_Ex").innerHTML = dataItem.asno;
                    document.getElementById("lblOldAsDesc_Ex").innerHTML = dataItem.asdesc;
                    document.getElementById("lblOldMemo_Ex").innerHTML = dataItem.memo;
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.empnamec_keepuser;//resultdfxData.data[1].keepuser
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empnamec_empno; //empno
                    document.getElementById("hidOldKeeper").innerHTML = dataItem.keepuser;
                    document.getElementById("hidOldErpEmpno").innerHTML = dataItem.empno;
                } else {
                    $("#OldSealUsageF_div").hide();
                    document.getElementById("lblOldAsno_Ex").innerHTML = "";
                    document.getElementById("lblOldAsDesc_Ex").innerHTML = "";
                    document.getElementById("lblOldMemo_Ex").innerHTML = "";
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = "";
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = "";


                }

            }
        }


    }


    if (ddlApplyScriptValue == "0") {
        //只要申請原因不是重製、註銷申請就要隱藏舊印DIV一併讓下拉選項設置為空
        $("#OldSealUsage_div").hide();//舊印章處理方式
    }
    else {

    }

}

function getKeepUser() {
    debugger;
    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-30');
    var ddlOldSealUsageValue = selectSealUsage.value;
    var cocodeVal = YZSoft.LoginUser.CoCode;
    //取得印鑑類別選擇
    var selectedOption = $('#ddlApplySeal select option:selected');
    var sealType = selectedOption.attr('sealtype'); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlOldSealUsageValue === "1") { //舊印章是保留



    }
    debugger;
    //取得r1表保管人腳色名稱
    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
    if (resultData && resultData.Data && resultData.Data.length > 0) {
        var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
        var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

    } else {
        keeperVal = 'NULL'; // 使用預設值
    }

    var cocodeVal = cocodeVal;
    var sealType = sealType;
    var sealNo = sealNo;
    var sealName = selectedText;
    var keeperVal = keeperVal;//腳色名
    debugger;
    //if (keeperVal != "")
    if (keeperVal && keeperVal.trim() !== "" && keeperVal !== "undefined" && keeperVal !== "NULL") {
        //使用腳色名稱取得保管人工號
        var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeperNo&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
        var keeperuser = resultdfxData.keeperUserName;
        var keeperVal = resultdfxData.keeperVal;
        //塞到畫面欄位atcKeeper
        document.getElementById('atcKeeper_txt_Text').value = keeperuser;
        document.getElementById('atcKeeper_txt_Value').value = keeperVal;

        // 去撈取 dfx075 的 SQL 將值取回塞入(原保管人下拉atc選單)改寫到明細getKeepUser
        //var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperuser);
        //var autoCompleteElement = document.getElementById('atcOldKeeper_txt_Text'); // 假設這是 AutoComplete 對應的 HTML 元素 ID

        updateAtcOldKeeper(cocodeVal, sealName, keeperVal)
    }
    else {
        //保管人欄位為空使用印鑑類別取得dfx075保管人撈取相關原保管人資訊提供下拉選項選擇
        var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPdfx075Keepuser&cocode=' + cocodeVal + '&queryDesc=' + sealName);
        var keeperVal = resultdfxData.keeperVal;
        updateAtcOldKeeper(cocodeVal, sealName, keeperVal)

    }

}

//更新原保管人下拉選項列表
//function updateAtcOldKeeper(cocodeVal, sealName, keeperVal) {
//    // 清空輸入框與隱藏欄位
//    $('input[id*=atcOldKeeper_txt_Text]').val('');
//    $('input[id*=atcOldKeeper_txt_Value]').val('');

//    // 清空舊的選項
//    $('#atcOldKeeper_xtxt_Text .yz-xform-field-content-wrap2').empty();

//    // 動態新增選項
//    resultData.forEach(function (item) {
//        $('#atcOldKeeper_xtxt_Text .yz-xform-field-content-wrap2').append(
//            `<li data-value="${item.asno}">${item.memo}</li>`
//        );
//    });

//    // 綁定點擊事件
//    $(document).on('click', '#atcOldKeeper_xtxt_Text li', function () {
//        var value = $(this).data('value');
//        var text = $(this).text();

//        $('input[id*=atcOldKeeper_txt_Text]').val(text);
//        $('input[id*=atcOldKeeper_txt_Value]').val(value);
//    });
//}

//// 測試資料
//var resultData = [
//    { asno: "001", memo: "第一筆資料" },
//    { asno: "002", memo: "第二筆資料" },
//    { asno: "003", memo: "第三筆資料" }
//];

//// 更新控件
//updateAtcOldKeeper(resultData);


//function updateAtcOldKeeper(cocodeVal, sealName, keeperVal) {
//    // 使用 AJAX 獲取新的資料
//    var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);

//    // 清空舊的選項
//    //$('#atcOldKeeper_xtxt_Text .yz-xform-field-content-wrap2').empty();

//    // 確認是否成功返回數據
//    if (resultdfxData && resultdfxData.data && Array.isArray(resultdfxData.data)) {
//        // 動態新增選項
//        resultdfxData.data.forEach(function (item) {
//            $('#atcOldKeeper_xtxt_Text .yz-xform-field-content-wrap2').append(
//                `<li data-value="${item.asno}">${item.memo}</li>`
//            );
//        });


//        //// 取第一筆資料作為範例 (根據需求可以修改)
//        //var firstData = resultdfxData.data[0];

//        //if (firstData) {
//        //    // 更新 `txt_Value` 和 `txt_Text` 的值
//        //    $('input[id*=atcOldKeeper_txt_Value]').val(firstData.asno); // 資產編號
//        //    $('input[id*=atcOldKeeper_txt_Text]').val(firstData.memo);  // 資產內容
//        //} else {
//        //    console.warn("No data found in result.");
//        //    // 如果沒有找到數據，可以清空現有值
//        //    $('input[id*=atcOldKeeper_txt_Value]').val('');
//        //    $('input[id*=atcOldKeeper_txt_Text]').val('');
//        //}
//    } else {
//        console.error("Failed to load data for atcOldKeeper.");
//    }
//}


function updateAtcOldKeeper(cocodeVal, sealName, keeperVal) {

    var $table = $('#atcOldKeeper');
    TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項

    // 使用 AJAX 獲取新的資料
    //var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeperTest&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);

    var cacheName = atcOldKeeper_txt_Text_parameter.extraParams.cacheName;
    var url = '../../Handlers/eForm023.ashx?method=GetOldKeeperTest&cacheName=' + cacheName + '&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal;
    TOPCO.ajax(url);

    //// 使用 AJAX 獲取資料
    //TOPCO.ajax(url, function (result) {
    //    // 在此處檢查返回的結果
    //    if (!result || result.length === 0) {
    //        console.log('沒有返回資料，DataTable 為空');
    //        alert('查無相關資料，請重新檢查條件。');
    //        return;
    //    }

    //    // 如果有資料，執行處理邏輯
    //    console.log('有返回資料', result);
    //    // 例如：更新 autocomplete 選項
    //    //TOPCO.populateAutoComplete($table, result);
    //});

}





function SealDepartmentValueChange(val, e, target) {//承辦刻印單位
    

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function OldSealUsageValueChange(val, e, target) {//舊印章處理方式
    debugger;
    //選擇保留=>顯示管制類別
    if (val == "1") {
        $("#ddlOldSealType_div").show();

        var cocodeVal = YZSoft.LoginUser.CoCode;
        //取得印鑑類別選擇
        var sealType = document.getElementById("ext-element-15").value;
        var selectElement = document.getElementById("ext-element-15");
        var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
        //取得申請原因
        var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
        var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

        if (ddlApplyScriptValue == "0" || ddlApplyScriptValue == "1" || ddlApplyScriptValue == "2") {

            debugger;
            ////根據所選印鑑先去r1取回值
            var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
            // 確保 resultData.data 是一個數組
            if (resultData && resultData.Data && resultData.Data.length > 0) {
                var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
                var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

            } else {
                keeperVal = 'NULL'; // 使用預設值
            }


            var cocodeVal = cocodeVal;
            var sealType = sealType;
            var sealNo = sealNo;
            var sealName = selectedText;
            var keeperVal = keeperVal;

            if (keeperVal != "") {
                var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
                var sealExclude = resultDataNew.SealExclude;
                if (sealExclude == "Y") {
                    //去撈取 dfx075的SQL將值取回塞入
                    var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
                    //var asnoVal = resultdfxData.data.asno;
                    //document.getElementById("lblOldAsno_Ex").innerHTML = asnoVal;

                    if (resultdfxData.success && Array.isArray(resultdfxData.data) && resultdfxData.data.length > 0) {
                        // 取得第一筆資料
                        var dataItem = resultdfxData.data[0];

                        // 將各欄位的值設置到對應的 HTML 元素
                        document.getElementById("lblOldAsno_Ex").innerHTML = dataItem.asno;
                        document.getElementById("lblOldAsDesc_Ex").innerHTML = dataItem.asdesc;
                        document.getElementById("lblOldMemo_Ex").innerHTML = dataItem.memo;
                        document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.keepuser;
                        document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empno;
                        document.getElementById("hidOldKeeper").innerHTML = dataItem.keepuser;
                        document.getElementById("hidOldErpEmpno").innerHTML = dataItem.empno;
                    } else {
                        //console.error("取得的資料無效或為空");
                        $("#OldSealUsageF_div").hide();
                        document.getElementById("lblOldAsno_Ex").innerHTML = "";
                        document.getElementById("lblOldAsDesc_Ex").innerHTML = "";
                        document.getElementById("lblOldMemo_Ex").innerHTML = "";
                        document.getElementById("lblOldKeepUser_Ex").innerHTML = "";
                        document.getElementById("lblOldErpEmpno_Ex").innerHTML = "";
                    }

                }
            }
            

        }


    }
    else {
        $("#ddlOldSealType_div").hide();
    }



    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function atcOldKeeperOnChange(e, row, text) { //原保管人

    if (!row) { return; } //// 如果 row 為空，則跳出函式
    //這裡需要將所選資料值塞入底下顯示
    var ASNO = row.ASNO;
    var ASDESC = row.ASDESC;
    var MEMO = row.MEMO;
    var EMPNO = row.EMPNO;
    var KEEPUSER = row.KEEPUSER;
    var SHOWTEXT = row.SHOWTEXT;
    var COCODE = row.EIP_COCODE;

    var resulData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetUserNames&cocode=' + COCODE + '&empno=' + EMPNO + '&keepuser=' + KEEPUSER);
    var EMPNAME = resulData.EmpName;
    var KEEPUSERNAME = resulData.KeepUserName;

    $("#OldSealUsageF_div").show();
    $('#txtK01 input').val(ASNO);
    $('#txtK02 input').val(ASDESC);
    $('#txtK03 input').val(MEMO);
    $('#txtK04 input').val(KEEPUSERNAME);//KEEPUSERNAME
    $('#txtK05 input').val(EMPNAME);

    //選擇先存工號，後續其他變更會自行更新hidOldKeeper
    $('#hidOldKeeper input').val(KEEPUSER);
    $('#hidOldErpEmpno input').val(EMPNO);

}


function ddlOldSealTypeValueChange(val, e, target) {//舊印=>管制類別

    //取得舊印章處理方式ddlOldSealUsage
    var selectedOption = $('#ddlOldSealUsage select option:selected');
    var OldSealUsage = selectedOption.val(); // 取得選中的值 (value)
    var OldSealUsageText = selectedOption.text(); // 取得選中的顯示文字 (text)
    if (OldSealUsage == "1") {//保留
        
        var cocodeVal = YZSoft.LoginUser.CoCode;
        //這裡使用舊印=>管制類別所選值
        var OldSealTypeOption = $('#ddlOldSealType select option:selected');
        var OldSealType = OldSealTypeOption.val(); // 取得選中的值 (value)
        var OldSealTypeText = OldSealTypeOption.text(); // 取得選中的顯示文字 (text)

        //取得申請原因ddlApplyScript
        var ApplyScriptOption = $('#ddlApplyScript select option:selected');
        var ApplyScript = ApplyScriptOption.val(); // 取得選中的值 (value)
        var ApplyScriptText = ApplyScriptOption.text(); // 取得選中的顯示文字 (text)


        //當申請原因等於原始申請、重製、註銷申請 且舊印章處理方式 = 保留再檢查管制類別印鑑的唯一屬性是Y
        if (ApplyScript == "0" || ApplyScript == "1" || ApplyScript == "2") {


            //////根據所選印鑑先去r1取回值
            //var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + 'Control' + '&sealname=' + OldSealTypeText);
            //// 確保 resultData.data 是一個數組
            //if (resultData && resultData.Data && resultData.Data.length > 0) {
            //    var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
            //    //var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

            //    //// 檢查 Keeper 是否為 null 或空字串，並設置對應的值
            //    //var keeperVal = (resultData.Data[0].Keeper !== null && resultData.Data[0].Keeper.trim() !== "")
            //    //    ? resultData.Data[0].Keeper
            //    //    : 'NULL';

            //} else {
            //    //keeperVal = 'NULL'; // 使用預設值
            //}


            var cocodeVal = cocodeVal;
            var sealType = 'Control';
            var sealNo = OldSealType;//sealNo;
            var sealName = OldSealTypeText;
            //var keeperVal = keeperVal;

            //檢查舊印處理-管制類別所選印鑑的唯一
            var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldSealTypeUseSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo);
            var sealExclude = resultDataNew.SealExclude;
            if (sealExclude == "Y") {//是唯一屬性請顯示重複印鑑資訊

                //去撈取 dfx075的SQL將值取回塞入底下明細DuplicateSeal_div
                var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldSealTypeDetails&cocode=' + cocodeVal + '&queryDesc=' + sealName);

                if (resultdfxData.success && Array.isArray(resultdfxData.data) && resultdfxData.data.length > 0) {
                    // 取得第一筆資料
                    var dataItem = resultdfxData.data[0];
                    /*$("#OldSealUsageF_div").show();*/

                    // 將各欄位的值設置到對應的 HTML 元素
                    document.getElementById("lblOldAsno_Ex").innerHTML = dataItem.asno;
                    document.getElementById("lblOldAsDesc_Ex").innerHTML = dataItem.asdesc;
                    document.getElementById("lblOldMemo_Ex").innerHTML = dataItem.memo;
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.empnamec_keepuser;//resultdfxData.data[1].keepuser
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empnamec_empno; //empno
                    document.getElementById("hidOldKeeper").innerHTML = dataItem.keepuser;
                    document.getElementById("hidOldErpEmpno").innerHTML = dataItem.empno;

                    $("#DuplicateSeal_div").show();
                    updateOldSealTypeInformationlbl(OldSealTypeText, ApplyScriptText, OldSealUsageText);//(管制類別,申請原因,舊印處理方式)
                } else {
                    /*$("#OldSealUsageF_div").hide();*/

                    $("#DuplicateSeal_div").hide();
                    document.getElementById("lblOldAsno_Ex").innerHTML = "";
                    document.getElementById("lblOldAsDesc_Ex").innerHTML = "";
                    document.getElementById("lblOldMemo_Ex").innerHTML = "";
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = "";
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = "";


                }

            }

        }

    }



    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function updateDuplicateInformationlbl(ApplySealNameText, selectedText) {//取得重複印鑑資訊lbl紅字
    // 取得 lblDuplicateSeal 元素
    var lblDuplicateSeal = document.getElementById("lblDuplicateSeal");
    if (!lblDuplicateSeal) {
        console.error("元素 lblDuplicateSeal 不存在！");
        return;
    }

    // 確認 ApplySealNameText 和 selectedText 不為 undefined
    if (ApplySealNameText === undefined || selectedText === undefined) {
        //console.warn("參數 ApplySealNameText 或 selectedText 為 undefined，內容不變更。");
        return;
    }

    // 組合顯示文字
    var displayText =
        `${valMsg['lblplayText1']}${ApplySealNameText}${valMsg['lblplayText2']}[${selectedText}]\n` +
        `${valMsg['lblplayText3']}`;

    //var displayText =
    //    `(印鑑類別：${ApplySealNameText}，申請原因：[${selectedText}])\n` +
    //    `重複印鑑資訊如下，請勿重覆申請，如重新刻製請選擇[重製]`;


    // 更新內容
    lblDuplicateSeal.innerText = displayText;
}

function updateOldSealTypeInformationlbl(OldSealTypeText, ApplyScriptText, OldSealUsageText) {//取得重複印鑑資訊lbl紅字
    // 取得 lblDuplicateSeal 元素
    var lblDuplicateSeal = document.getElementById("lblDuplicateSeal");
    if (!lblDuplicateSeal) {
        console.error("元素 lblDuplicateSeal 不存在！");
        return;
    }

    // 確認 ApplySealNameText 和 selectedText 不為 undefined
    if (OldSealTypeText === undefined || ApplyScriptText === undefined) {
        //console.warn("參數 ApplySealNameText 或 selectedText 為 undefined，內容不變更。");
        return;
    }

    // 組合顯示文字
    var displayText =
        `${valMsg['lblplayText1']}${OldSealTypeText}${valMsg['lblplayText2']}[${ApplyScriptText}]\n` +
        `${valMsg['lblplayText4']}[${OldSealUsageText}]`;

    //var displayText =
    //    `(管制類別：${OldSealTypeText}，申請原因：[${ApplyScriptText}]，舊印章處理方式：[${OldSealUsageText}]。)\n` +
    //    `重複印鑑資訊`;

    // 更新內容
    lblDuplicateSeal.innerText = displayText;
}

//function updateDuplicateInformationlbl(ApplySealNameText, selectedText) {
//    // 取得 lblDuplicateSeal 元素
//    var lblDuplicateSeal = document.getElementById("lblDuplicateSeal");
//    if (lblDuplicateSeal) {
//        // 組合顯示文字
//        var displayText =
//            `(印鑑類別：${ApplySealNameText}，申請原因：[${selectedText}])\n` +
//            `重複印鑑資訊如下，請勿重覆申請，如重新刻製請選擇[重製]`;

//        // 更新內容
//        lblDuplicateSeal.innerText = displayText;
//    } else {
//        console.error("元素 lblDuplicateSeal 不存在！");
//    }
//}
