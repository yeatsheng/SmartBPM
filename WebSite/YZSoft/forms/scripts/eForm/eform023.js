var formId = "FRM023";
debugger;

function applyDoTransaction(data) {
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();

    //if (!validation(data)) return false;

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
    //            //TOPCO.setFormValue('FRM147', 'DestinationUserA', data.DestinationUserA);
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
    //如SealType=Control則將isControl寫入Y,SealType!=Control寫入N
    if (frm023['ApplySeal'] == "Control") {
        TOPCO.setFormValue('FRM023', 'isControl', "Y");
    }
    else {
        TOPCO.setFormValue('FRM023', 'isControl', "N");
    }
    debugger;
    //判斷該印鑑是否多保管人，如有資料請將multiCustodians寫入Y，若查無資料multiCustodians寫入N
    var resultValue = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm023['ApplySealType'] + '&sealname=' + frm023['ApplySealName'] );
    TOPCO.setFormValue('FRM023', 'ApplySeal', resultValue.sealNo);//前端DDL儲存ApplySealType，所以在這裏塞入印鑑類別代號
    if (resultValue.result != "") {
        TOPCO.setFormValue('FRM023', 'multiCustodians', resultValue.result);
    }
    else {
        TOPCO.setFormValue('FRM023', 'multiCustodians', 'N');
    }

    
    //TOPCO.setFormValue('FRM023', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM023', 'DestinationUserD', resultData.DestinationUserD);
    //TOPCO.setFormValue('FRM023', 'DestinationUserP', resultData.DestinationUserP);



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
function approveDoTransaction(data, action) {//簽核加上
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
    }

    TOPCO.tempData = data;

    if (!approveValidation(data)) return false;

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm023.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM023', 'DestinationUserA', data.DestinationUserA);
                }

                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserD = $("#hidDestinationUserD").val();
                    if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
                        destinationuserD = destinationuserD.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
                }


            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}


function validation(data) {
    var msg = '';
    var result = true;
    var frm023 = data['FormData']['FRM023'];

    

    if (msg != '') alert(msg);

    return result;

}


function approveValidation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm023 = data['FormData']['FRM023'];
    if (bpStation === 'B') {
        if (frm023['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }

    if (msg != '') alert(msg);

    return msg == '';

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



function ApplyScriptValueChange(val, e, target) {//申請原因
    //變更申請原因時，由所選擇的印鑑類別在frm023_r1 資料表Keeper欄位得到保管人角色=>去變更保管人列表
    //申請原因選擇重製或註銷申請，請顯示原保管人、舊印章處理方式欄位=>舊印章處理方式自動選擇註銷
    //取得印鑑類別選擇
    var cocodeVal = YZSoft.LoginUser.CoCode;
    var sealType = document.getElementById("ext-element-15").value;
    var selectElement = document.getElementById("ext-element-15");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text

    document.getElementById('atcInterviewee_txt_Text').value = '';
    document.getElementById('atcInterviewee_txt_Value').value = '';

    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式
            // 找到下拉選單 (select 元素) 並設置值
            var SealDepartmentElement = document.getElementById('ext-element-21');
            SealDepartmentElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            document.getElementById('ext-element-21').disabled = true;
            // 找到隱藏的輸入框 (input 元素) 並設置值
            var inputSealDepartmentElement = document.getElementById('ext-element-22');
            inputSealDepartmentElement.value = '1';



            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-25');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-26');
            inputSealUsageName.value = '註銷';

            //document.getElementById('ddlSealDepartment').value = "行政（台北）";//無效
            //var selectElement21 = document.getElementById('ext-element-21');
            //selectElement21.value = "註銷";
            //document.getElementById('ext-element-25').value = "註銷";

            //document.getElementById('ddlOldSealUsage').value = "註銷";//無效
            //var ddlOldSealUsage = $('#<%= ddlOldSealUsage.ClientID %>');


            $('#ddlSealDepartment input').attr('disabled', true);


            // 讓 select 保持 disabled（不可選擇）
            document.getElementById("ddlSealDepartment").disabled = true;

            
        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();
            document.getElementById('ext-element-21').disabled = false;;
        }
    }
    else if (val == "0") {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        document.getElementById('ext-element-21').disabled = true;
        //checkDuplicateSeal();//觸發重複印鑑明細撈取
    }
    else {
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
        var selectSealUsage = document.getElementById('ext-element-25');
        var ddlOldSealUsageValue = selectSealUsage.value;
        if (ddlOldSealUsageValue === "1") { //舊印章是保留

            
           
        }

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplyScriptFORTZValueChange(val, e, target) {//申請原因

    var selectedValue = document.getElementById("ext-element-15").value;
    var selectElement = document.getElementById("ext-element-15");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    document.getElementById("ddlSealDepartment").disabled = true;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (selectedValue == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-25');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-26');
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
    document.getElementById('ext-element-21').disabled = true;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ApplyScriptFORMValueChange(val, e, target) {//申請原因
    var selectedValue = document.getElementById("ext-element-15").value;
    var selectElement = document.getElementById("ext-element-15");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    document.getElementById("ddlSealDepartment").disabled = true;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (selectedValue == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-25');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-26');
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
    
    //印鑑類別選擇需重新撈取原保管人
    //印鑑類別是管制章(SealType=Control)時，承辦刻印單位顯示行政（台北）選項，並設定唯讀else關閉唯獨   

    //印鑑類別非管制章(SealType!=Control)時，隱藏原保管人、舊印章處理方式欄位
    //印鑑類別空白，清空保管人，承辦刻印單位可供選擇
    debugger;
    //checkDuplicateSeal();//觸發重複印鑑明細撈取

    

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            //$('#ddlSealDepartment input').attr('disabled', true);
            //$('#ddlSealDepartment select').val("行政（台北）");

            // 設定選項顯示為"行政（台北）"
            //document.getElementById("ddlSealDepartment").value = "行政（台北）";//無效
            var selectElement = document.getElementById('ext-element-21');
            selectElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            document.getElementById('ext-element-22').value = '1';

            //管制章[舊印處理方式]自動選註銷
            var selectSealUsage = document.getElementById('ext-element-25');
            selectSealUsage.value = '0'; // '0' 代表註銷
            var inputSealUsageName = document.getElementById('ext-element-26');
            inputSealUsageName.value = '註銷';

        }
        else {
            document.getElementById('ext-element-21').value = '行政（台北）';
            document.getElementById('ext-element-21').disabled = true;
            document.getElementById('ext-element-22').value = '1';
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
        getKeepUser();
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        getKeepUser();
    } else if (val === '') {

        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcInterviewee_txt_Text').value = '';
        document.getElementById('atcInterviewee_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }


    //帶入重複印鑑資訊表：當申請原因是原始申請 or 重製
    //且舊印章處理方式 = 保留
    //或申請原因 = 註銷申請 or 舊印章處理方式是保留
    //符合以上條件時，需再檢查印鑑的唯一屬性是Y時則將ERP保管人設定中的印鑑類別標題、資產編號、印鑑類別、印鑑內容、原保管人、原盤點人，帶入重複印鑑資訊表中，並寫入所對應欄位，如不符合以上條件則不需顯示
    //方法可以是寫在另一個function，符合條件return true，在執行下一個檢查印鑑的唯一 的function最後是y，顯示重複印鑑資訊表



    //底下邏輯應觸發在[舊印章處理方式]、[申請原因]
    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-25');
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
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartment input').attr('disabled', true);
        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcInterviewee_txt_Text').value = '';
        document.getElementById('atcInterviewee_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplySealFORMValueChange(val, e, target) {//印鑑類別

    checkDuplicateSeal();//觸發重複印鑑明細撈取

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
        else {

        }
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartment input').attr('disabled', true);

        //印鑑類別為空時清空保管人承辦刻印單位可供選擇
        document.getElementById('atcInterviewee_txt_Text').value = '';
        document.getElementById('atcInterviewee_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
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
    var sealType = document.getElementById("ext-element-15").value;
    var selectElement = document.getElementById("ext-element-15");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlApplyScriptValue == "0" || ddlApplyScriptValue == "1" || ddlApplyScriptValue == "2") {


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
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.empnamec_keepuser;
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empnamec_empno;
                } else {
                    console.error("取得的資料無效或為空");
                }

            }
        }


    }


}

function getKeepUser() {
    debugger;
    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-25');
    var ddlOldSealUsageValue = selectSealUsage.value;
    var cocodeVal = YZSoft.LoginUser.CoCode;
    //取得印鑑類別選擇
    var sealType = document.getElementById("ext-element-15").value;
    var selectElement = document.getElementById("ext-element-15");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlOldSealUsageValue === "1") { //舊印章是保留



    }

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
    var keeperVal = keeperVal;

    if (keeperVal != "") {
        //使用腳色名稱取得保管人工號
        var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeperNo&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
        var keeperuser = resultdfxData.keeperUserName;
        //塞到畫面欄位atcInterviewee
        document.getElementById('atcInterviewee_txt_Text').value = keeperuser;
        document.getElementById('atcInterviewee_txt_Value').value = keeperuser;

    }
}

function SealDepartmentValueChange(val, e, target) {//承辦刻印單位
    

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function OldSealUsageValueChange(val, e, target) {//舊印章處理方式

    //選擇保留=>顯示管理類別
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
                    } else {
                        console.error("取得的資料無效或為空");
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
function ddlOldSealTypeValueChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function DocumentTypeIdValueChange(val, e, target) {//文件性質
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-19");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function DocumentTypeIdValueProject(val, e, target) {//文件性質

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-21");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueChange(val, e, target) {//用印種類

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueProject(val, e, target) {//用印種類
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function chkIsGroupProjectChange(val, e, target) {

    // 將 val 值轉換為相應的字母
    var convertedValue = (val === 1) ? 'Y' : 'N';

    // 將轉換後的值設定給 input 元素
    $(target).find('input').val(convertedValue);
    return true;
}
function hidIsGroupProjectShow(val, e, target) {
    var checkbox = $(target).find('input');

    if (val === 'Y') {
        checkbox.prop('checked', true);
    } else {
        checkbox.prop('checked', false);
    }

    return false;
}
function ApproveIsGroupProjectShow(val, e, target) {
    debugger;
    var checkbox = $(target).find('input');
    var label = $(target).find('.yz-xform-field-label');

    if (val === 'Y') {
        checkbox.prop('checked', true);
        //label.text('是');
        label.text(valueText["yes"]);
    } else {
        checkbox.prop('checked', false);
        //label.text('否');
        label.text(valueText["no"]);
    }

    return false;
}