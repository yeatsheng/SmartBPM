var formId = "FRM014";

$(document).ready(function () {

    

});


function DoTransaction(data) {

    TOPCO.tempData = data;
    var bpStation = $("#hfBpStation").val();
    var ODExtNo = $("#hfODExtNo").val();
        
    /*if (!validation(data)) return false;*/
    //塞資料
    var resultData = TOPCO.ajax('../../Handlers/eForm014.ashx?method=DoTransaction', data['FormData']);
    var frm014 = data['FormData']['FRM014'];
    var LoginUserCocode = $("#hfLoginUserCocode").val();

    
    //組合職務代碼,對外職務名稱(ExtDutyScript)-公司別(CoCode)-單號(FormInstID)-內部職稱(JobType)+需求部門代碼(DeptNo)EX. A-A.014.24.58-E00195
    var newDUTYNO = data['FormData']['FRM014']['ExtDutyScript'] + '-' + data['FormData']['APP_EFORM_COMMON']['Cocode'] + '-' + data['FormData']['APP_EFORM_COMMON']['FormInstID'] + '-' + data['FormData']['FRM014']['JobType'] + data['FormData']['FRM014']['DeptNo'];
    if (bpStation == "FINISH") {
        TOPCO.setFormValue('FRM014', 'JobCode', data['FormData']['FRM014']['JobCode']);
    }
    else{
        TOPCO.setFormValue('FRM014', 'JobCode', newDUTYNO);
    }
    

    //if (LoginUserCocode != "T" || LoginUserCocode != "Z") {
    //    if (bpStation == "") {
    //        // 將 globalDutyScriptValue 設置到 data['FormData']['FRM014']['DutyScript']
    //        data['FormData']['FRM014']['DutyScript'] = globalDutyScriptValue;//發單暫存值，後續簽核抓db
    //    }
    //}
    

    if (bpStation == "C" || bpStation == "B" || bpStation == "FINISH") { //B-人事主管選擇招募人員的時候存入， C-人資長後面若沒有E-高階主管就會直接到招募人員BUG
        TOPCO.setFormValue('FRM014', 'ODExtNo', ODExtNo);
    }
    
    if (bpStation == "") {
        //公司別非TZ的內部職稱使用自動完成控件
        var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
        if (cocodeVal !== "T" && cocodeVal !== "Z") {
            TOPCO.setFormValue('FRM014', 'DutyScript', globalDutyScriptValue);
            TOPCO.setFormValue('FRM014', 'DutyNo', globalDutyNoValue);
        }
        else {
            TOPCO.setFormValue('FRM014', 'DutyScript', data['FormData']['FRM014']['DutyScript']);
            TOPCO.setFormValue('FRM014', 'DutyNo', data['FormData']['FRM014']['DutyNo']);
        }
    }

    //避免職等尚未塞入就撈高階主管
    TOPCO.setFormValue('FRM014', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM014', 'DestinationUserE', resultData.DestinationUserE);
    TOPCO.setFormValue('FRM014', 'DestinationUserD', resultData.DestinationUserD);
    debugger;
    if (bpStation == "FINISH") {//FINISH
        if (!APIHandle(data)) return false;
    }

    
    
    if (!validation(data)) return false;//避免內部職稱尚未塞入就控卡
    return true;
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm014.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
} 
function APIHandle(tempData) {
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm014.ashx?method=APIHandle', tempData['FormData']);
    
    // 檢查回傳資料是否為空
    if (!resultData) {
        alert("錯誤訊息：API呼叫失敗，未收到回應資料");
        return false;
    }
    
    if (resultData.PostAPIFinish != "true") {
        // 先跳出自己的錯誤提示
        var errorMsg = resultData.PostAPIFinish || "未知錯誤";
        alert("錯誤訊息：" + errorMsg);
        // 直接丟例外，後面不會再執行，也不會被 BPM 底層接住
        //throw new Error("APIHandle 停止流程：" + errorMsg);

        return false
    }
    return true;
}


function toggleJobTypeOptions(condition) {
    // 獲取<select>元素，使用其id或class
    var ddlJobType = document.getElementById('ext-element-16');
    var options = ddlJobType.options;

    // 遍歷所有<option>並根據條件控制顯示/隱藏
    for (var i = 0; i < options.length; i++) {
        var value = options[i].value;

        if (condition !== "T" && condition !== "Z") {
            // 情況1: 顯示Value等於A, B, C, D, E的選項，其餘選項不顯示
            if (["A", "B", "C", "D", "E"].includes(value)) {
                options[i].style.display = "block";
            } else {
                options[i].style.display = "none";
            }
        } else if (condition === "T" || condition === "Z") {
            // 情況2: 隱藏Value等於A, B, C, D, E的選項
            if (["A", "B", "C", "D", "E"].includes(value)) {
                options[i].style.display = "none";
            } else {
                options[i].style.display = "block";
            }
        }
    }
}

function JobTypeChangeForTZ(val, e, target) { //職務類別
    let JobTypeChangeVal = val;
    if (JobTypeChangeVal == '') return;

    $(target).find('input').val($('#ddlJobType select option:selected').text());
    return true;
}
function chkSupervisorExpYearsValueChange(val, e, target) {

    if (val == "1") {

    }
    else {
        $('#txtSeniority input').val('');
    }
    return true;
}
//function JobTypeChange(val, e, target) { //職務類別ddlFOR_COCO_A
//    debugger;
//    let JobTypeChangeVal = val;
//    if (JobTypeChangeVal == '') return;


//    var LoginUserCocode = $("#hfLoginUserCocode").val();
//    let options = TOPCO.ajax('../../Handlers/eForm014.ashx?method=ddlJobTypeChange&newcocode=' + JobTypeChangeVal + '&CoCode=' + LoginUserCocode);


//    // 清除現有選項
//    $('#ext-element-25').empty();

//    // 將新的選項添加到 <select> 元素中
//    if (options && options.length > 0) {
//        options.forEach(function (option) {
//            // 確保 DUTYNO 和 DUTYNAME 存在
//            if (option.DUTYNO && option.DUTYNAME) {
//                $('#ext-element-25').append('<option value="' + option.DUTYNO + '">' + option.DUTYNAME + '</option>');
//            }
//        });
//    }

//    atcSelectEmpOnChange("A", JobTypeChangeVal);


//    $(target).find('input').val($('#ddlJobType select option:selected').text());
//    return true;
//}

function NEWJobTypeChangeOnChange(val, e, target) {
    //var cocode = row.COCODE;
    var JobTypeChangeVal = val;
    if (JobTypeChangeVal == '') return;
    var $hfCacheName = $('#hfAcSelectCocodeCacheName');
    var LoginUserCocode = $("#hfLoginUserCocode").val();
    //if (cocode == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        //url: '../../Handlers/eForm049.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + cocode,
        //url: '../../Handlers/eForm014.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + LoginUserCocode,
        url: '../../Handlers/eForm014.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + LoginUserCocode + '&JobTypeChangeVal=' + encodeURIComponent(JobTypeChangeVal),
        success: function (result) {
            try {

                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcSelectCocode = $('#divAtcSelectCocode');
                    $divAtcSelectCocode.html(TOPCO.convertToHTML(result));
                    TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });

    $(target).find('input').val($('#ddlJobType select option:selected').text());
    return true;
}


var globalDutyNoValue = '';
var globalDutyScriptValue = '';
function atcSelectEmpOnChange(e, row, text) {

    var rank = row.RANK; //05
    var dutyno = row.DUTYNO; //N51
    var rutyname = row.DUTYNAME; //05-專案副理
    var dutystep = row.DUTY_STEP;//2
    var dutytype = row.DUTY_TYPE;//e

    $('#hfATCDutyScript input').val(row.DUTYNAME);
    $('#ddlDutyNo input').val(row.DUTYNO);

    globalDutyNoValue = dutyno;
    globalDutyScriptValue = rutyname;

    //if (cocode == "" && empno == "") return;

    //TOPCO.showLoading();
    //$.ajax({
    //    type: 'Get',
    //    /*url: '../../Handlers/eForm014.ashx?method=GetUseJobTypeToDutytype&CoCode=' + cocode + '&EmpNo=' + empno,*/
    //    url: '../../Handlers/eForm014.ashx?method=GetUseJobTypeToDutytype&CoCode=' + val1 + '&EmpNo=' + val2,
    //    success: function (result) {
    //        var data = JSON.parse(result);
    //        if (data.success != true) {
    //            TOPCO.showLoading(false);
    //            return;
    //        }
    //        //$('#atcOutCocode_xtxt_Value input').val(data.cocode);
    //        //$('#atcOutCocode_txt_Text').val(data.coabbv);
    //        //$('#atcOutDeptno_xtxt_Value input').val(data.deptno);
    //        //$('#atcOutDeptno_txt_Text').val(data.deptabbv);
    //        //$('#lblOutDutyScript').text(data.duty);
    //        //$('#lblOutDClass').text(TOPCO.getDClassNamec(data.dclass));
    //        //$('#hidOutLeaderEmpno input').val(data.leader);
    //        //$('#lblOutLeaderEmpName').text(data.leadername);
    //        //$('#lblOutJobTypeName').text(data.jobtypename);
    //        //$('#hidOutDClass input').val(data.dclass);
    //        //$('#hidNewDClass input').val(data.dclass);
    //        //$('#ddlNewDClass select').val(data.dclass);
    //        //$('#hidOutJobType input').val(data.jobtype);
    //        //$('#ddlNewJobType select').val(data.jobtype);
    //        TOPCO.showLoading(false);
    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        alert(queryFormError);
    //    }
    //});
}
function ddlDutyNoChange(val, e, target) {

    var te123 = val;
    $(target).find('input').val($('#ddlDutyNo select option:selected').text());
    return true;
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
    //加上非TZ再控制開合
    var LoginUserCocode = $("#hfLoginUserCocode").val();
    if (!(LoginUserCocode == "T" || LoginUserCocode == "Z")) {
        if (val == "2") {
            $('#txtExperience input').attr('disabled', false);
            document.getElementById("txtExperience").style.display = "block";
            document.getElementById("XLabel1").style.display = "block";
            //document.getElementById("txtExperienceNotes").style.display = "block";
            //document.getElementById("txtExperience").style.display = "block";
            //document.getElementById("XLabel9").style.display = "block";

            //document.getElementById("txtSeniority").style.display = "block";
            //document.getElementById("XLabel8").style.display = "block";
            //document.querySelector('[xdatabind="BPMFORMDBConnString:FRM014.SupervisorExpYears"]').style.display = "block";
            $("#div_Experience").show();
            
        }
        else {
            $('#txtExperience input').attr('disabled', true);
            document.getElementById("txtExperience").style.display = "none";
            document.getElementById("XLabel1").style.display = "none";
            //document.getElementById("txtExperienceNotes").style.display = "none";
            //document.getElementById("txtExperience").style.display = "none";
            //document.getElementById("XLabel9").style.display = "none";
            $('#txtExperience input').val('');
            $('#txtExperienceNotes textarea').val('');
            //document.getElementById("txtSeniority").style.display = "none";
            $('#txtSeniority input').val('');
            //document.getElementById("XLabel8").style.display = "none";
            //// 隱藏 SupervisorExpYears checkbox span 元素
            //document.querySelector('[xdatabind="BPMFORMDBConnString:FRM014.SupervisorExpYears"]').style.display = "none";

            $("#div_Experience").hide();
        }
    }

    else
    {
        $("#div_Experience").hide();
        if (val == "2") {
            $('#txtExperience input').attr('disabled', false);
            document.getElementById("txtExperience").style.display = "block";
            //document.getElementById("XLabel1").style.display = "block";
            $("#XLabel1").show();
        }
        else {
            $('#txtExperience input').attr('disabled', true);
            document.getElementById("txtExperience").style.display = "none";
            document.getElementById("XLabel1").style.display = "none";
        }
        
        //document.getElementById("txtExperienceNotes").style.display = "none";
        //document.getElementById("XLabel9").style.display = "none";
        //$('#txtExperience input').val('');
        //$('#txtExperienceNotes input').val('');
        //document.getElementById("txtSeniority").style.display = "none";
        //$('#txtSeniority input').val('');
        //document.getElementById("XLabel8").style.display = "none";
        //// 隱藏 SupervisorExpYears checkbox span 元素
        //document.querySelector('[xdatabind="BPMFORMDBConnString:FRM014.SupervisorExpYears"]').style.display = "none";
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
function lblSexChange(val) {

    var target = document.getElementById("lblSex");

    if (val == "0") {
        target.innerText = "男";
    } else if (val == "1") {
        target.innerText = "女";
    } else if (val == "2") {
        target.innerText = "不拘";
    } else {
        target.innerText = "";
    }
}

function EducationChange(val, e, target) {
    //if (val.includes("2")) {
    //    $('#txtOurSideItemDesc input').attr('disabled', false);
    //}
    //else {
    //    $('#txtOurSideItemDesc input').attr('disabled', true);
    //    $('#txtOurSideItemDesc input').val('');//清空
    //}


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function ddlEducationChange(val, e, target) {
    $(target).find('input').val($('#ddlEducation select option:selected').text());
    return true;
}

function ddlWorkDateChange(val, e, target) {
    $(target).find('input').val($('#ddlWorkDate select option:selected').text());
    return true;
}

function MajorName1Change(val, e, target) {
    $(target).find('input').val($('#ddlMajorNo1 select option:selected').text());
    return true;
}
function MajorName2Change(val, e, target) {
    $(target).find('input').val($('#ddlMajorNo2 select option:selected').text());
    return true;
}
function MajorName3Change(val, e, target) {
    $(target).find('input').val($('#ddlMajorNo3 select option:selected').text());
    return true;
}
function ddlEnglishIDChange(val, e, target) {
    $(target).find('input').val($('#ddlEnglishID select option:selected').text());
    return true;
}
function ddlJapaneseIDChange(val, e, target) {
    $(target).find('input').val($('#ddlJapaneseID select option:selected').text());
    return true;
}

function ddlComputeSelectChange(val, e, target) {

    var selectedText = $('#ddlComputeSelect select option:selected').text();
    var selectedValue = $('#ddlComputeSelect select').val();

    // 仅当选择的值不为空且不是“請選擇...”时，追加内容到 textarea
    if (selectedValue && selectedValue !== "") {
        var textarea = $('#txtComputeSkill').find('textarea');
        var currentContent = textarea.val();

        // 如果 textarea 中已有内容，则在内容末尾添加换行符
        if (currentContent) {
            textarea.val(currentContent + "\n" + selectedText);
        } else {
            textarea.val(selectedText);
        }
        // 清空 ddlComputeSelect 的选取值
        $('#ddlComputeSelect select').prop('selectedIndex', -1);
    }


    

    //$('#txtComputeSkill').find('textarea').val($('#ddlComputeSelect select option:selected').text());
    //$('#ddlComputeSelect select').prop('selectedIndex', -1); // 或者選取第一個預設選項

}

function validation(data) { //必填欄位控卡
    var msg = '';
    var frm014 = data['FormData']['FRM014'];

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    //// 計算數量
    //var attachmentCount = attachmentItems.length;
    //if (attachmentCount < 1) {//附件數量
    //    msg += (validateMsg['AttachFilesValue'] + '\n');
    //    result = false;
    //}

    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocodeVal = APP_EFORM_COMMON.Cocode;

    if (frm014['JobType'] == '') {
        msg += (validateMsg['ddlJobTypeValue'] + '\n');
        result = false;
    }
    if (frm014['DeptNo'] == '0' || frm014['DeptNo'] == '') {
        msg += (validateMsg['atcDeptValue'] + '\n');
        result = false;
    }
    
    if (frm014['DutyNo'] == '') {
        msg += (validateMsg['ddlDutyNoValue'] + '\n');
        result = false;
    }
    if (frm014['NeedQty'] == '') {
        msg += (validateMsg['txtNeedQtyValue'] + '\n');
        result = false;
    }
    if (frm014['Item1'] == '') {
        msg += (validateMsg['rblItem1IdValue'] + '\n');
        result = false;
    }
    if (frm014['Item1'] == '2') {
        if (frm014['LeaveEmpName'] == '') {
            msg += (validateMsg['txtLeaveEmpNameValue'] + '\n');
            result = false;
        }
    }

    if (frm014['JobAddress'] == '') {
        msg += (validateMsg['txtJobAddressValue'] + '\n');
        result = false;
    }
    if (frm014['JobScript'] == '') {
        msg += (validateMsg['txtJobScriptValue'] + '\n');
        result = false;
    }
    

    if (frm014['Item3'] == '') {
        msg += (validateMsg['rblItem3Value'] + '\n');
        result = false;
    }
    //if (frm014['Item3'] == '1') {
    //    let isAnyChecked = false;

    //    for (let i = 1; i <= 6; i++) {
    //        if (frm014['DefectiveItem{i}'] == '1') {
    //            isAnyChecked = true;
    //            break;
    //        }
    //    }

    //    if (!isAnyChecked) {
    //        msg += (validateMsg['chkDefectiveItemValue'] + '\n');
    //        result = false;
    //    }
    //}
    if (frm014['Item3'] == '1') {
        let isAnyChecked = false;

        // 分別檢查每個 checkbox 是否被選中
        let chk1 = document.querySelector('input[name="chkDefectiveItem1"]');
        let chk2 = document.querySelector('input[name="chkDefectiveItem2"]');
        let chk3 = document.querySelector('input[name="chkDefectiveItem3"]');
        let chk4 = document.querySelector('input[name="chkDefectiveItem4"]');
        let chk5 = document.querySelector('input[name="chkDefectiveItem5"]');
        let chk6 = document.querySelector('input[name="chkDefectiveItem6"]');

        // 檢查是否有一個checkbox被選中
        if (chk1.checked || chk2.checked || chk3.checked || chk4.checked || chk5.checked || chk6.checked) {
            isAnyChecked = true;
        }
        if (!isAnyChecked) {
            msg += (validateMsg['chkDefectiveItemValue'] + '\n');
            result = false;
        }
    }

   

    var bpStation = $("#hfBpStation").val();
    if (cocodeVal == "T" || cocodeVal == "Z") {
        var checkboxIds = [
            frm014['AttributeItem1'], frm014['AttributeItem2'], frm014['AttributeItem3'], frm014['AttributeItem4'],
            frm014['AttributeItem5'], frm014['AttributeItem6'], frm014['AttributeItem7'],
            frm014['AttributeItem8'], frm014['AttributeItem9'], frm014['AttributeItem10'], frm014['AttributeItem11'],
            frm014['AttributeItem12'], frm014['AttributeItem13'], frm014['AttributeItem14'], frm014['AttributeItem15'],
            frm014['AttributeItem16'], frm014['AttributeItem17'], frm014['AttributeItem18'], frm014['AttributeItem19'],
            frm014['AttributeItem20'], frm014['AttributeItem21'], frm014['AttributeItem22'], frm014['AttributeItem23'],

        ];
        var oneChecked = false;

        // 檢查是否至少有一個 checkbox 的值為 1
        for (var i = 0; i < checkboxIds.length; i++) {
            if (checkboxIds[i] == 1) {
                oneChecked = true;
                break;
            }
        }

        // 如果沒有選中任何一個，設定結果為 false 並顯示錯誤訊息
        if (!oneChecked) {
            msg += (validateMsg['chkAttributeItemValue'] + '\n');
            result = false;
        }
        if (frm014['Ability'] == '') {
            msg += (validateMsg['txtAbilityValue'] + '\n');
            result = false;
        }

    }
    else {
        if (frm014['ExtDutyScript'] == '') {
            msg += (validateMsg['txtExtDutyScriptValue'] + '\n');
            result = false;
        }
        if (frm014['EmpType'] == '2') {
            if (frm014['CT_SDate'] == '' || frm014['CT_EDate'] == '') {
                msg += (validateMsg['EmpTypeDATEValue'] + '\n');
                result = false;
            }
        }
        if (frm014['Item2'] == '2') {
            if (frm014['Experience'] == '') {
                msg += (validateMsg['txtExperienceValue'] + '\n');
                result = false;
            }
            if (frm014['ExperienceNotes'] == '') {
                msg += (validateMsg['txtExperienceNotesValue'] + '\n');
                result = false;
            }
        }
        if (bpStation == 'B') {
            if (frm014['ODEmpNo'] == '') {
                msg += (validateMsg['atcODValue'] + '\n');
                result = false;
            }
        }
    }

    
    
    if (bpStation == 'C') {
        if (frm014['YearQty'] == '') {
            msg += (validateMsg['txtYearQtyValue'] + '\n');
            result = false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';


}
function sendHR(data) {
    var ODExtNo = $("#hfODExtNo").val();
    // 將 ODExtNo 加入到 data['FormData'] 中
    //data['FormData'].ODExtNo = ODExtNo;

    var resultData = TOPCO.ajax('../../Handlers/eForm014.ashx?method=SendRemindEmail', data['FormData']);

}
function setValue() {//寫入db
    $("#hfJsonFormData").val(JSON.stringify(TOPCO.getFormData()));
}

// ==================== PostAPI 重試功能 ====================

/**
 * 初始化PostAPI重試按鈕
 * 在頁面載入完成後自動執行
 */
function initPostAPIRetryButton() {
    // 檢查是否為approve.aspx頁面
    if (window.location.pathname.indexOf('approve.aspx') === -1) {
        return;
    }
    
    // 檢查按鈕是否已存在
    if (document.getElementById('postapi-retry-container')) {
        return;
    }
    
    // 權限控制：只有特定員工編號才能看到此功能
    var allowedEmpNos = ['03052']; // 可以新增更多員工編號
    var currentEmpNo = $('#hfloginuserEmpmo').val() || '';
    
    console.log('當前登入使用者員工編號:', currentEmpNo);
    
    if (allowedEmpNos.indexOf(currentEmpNo) === -1) {
        console.log('PostAPI重試功能權限不足，員工編號:', currentEmpNo, '不在允許清單中:', allowedEmpNos);
        return;
    }
    
    console.log('PostAPI重試功能權限驗證通過，員工編號:', currentEmpNo);
    
    // 尋找合適的插入位置
    var targetSelectors = [
        '.main-box .container-fluid',
        '.bpm-form .main-box',
        'form[runat="server"] .main-box'
    ];
    
    var targetElement = null;
    for (var i = 0; i < targetSelectors.length; i++) {
        targetElement = document.querySelector(targetSelectors[i]);
        if (targetElement) break;
    }
    
    if (!targetElement) {
        console.log('找不到適合的位置插入PostAPI重試按鈕');
        return;
    }
    
    // 建立按鈕HTML
    var buttonHTML = 
        '<div id="postapi-retry-container" style="' +
            'margin: 20px 0; ' +
            'padding: 15px; ' +
            'border: 2px solid #007bff; ' +
            'border-radius: 8px; ' +
            'background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%); ' +
            'text-align: center; ' +
            'box-shadow: 0 2px 4px rgba(0,0,0,0.1);' +
        '">'
        + '<div style="margin-bottom: 10px;">'
        + '<strong style="color: #495057; font-size: 14px;">📡 PostAPI 重新呼叫功能</strong>'
        + '</div>'
        + '<button type="button" id="btn-retry-postapi" class="btn btn-primary" style="' +
            'background: linear-gradient(45deg, #007bff, #0056b3); ' +
            'border: none; ' +
            'padding: 10px 20px; ' +
            'font-size: 14px; ' +
            'font-weight: bold; ' +
            'border-radius: 5px; ' +
            'cursor: pointer; ' +
            'margin-right: 15px;' +
        '">'
        + '🔄 重新呼叫 PostAPI'
        + '</button>'
        + '<span id="postapi-status" style="font-weight: bold; font-size: 13px;"></span>'
        + '<div id="postapi-response-body" style="' +
            'margin-top: 15px; ' +
            'padding: 10px; ' +
            'background: #f8f9fa; ' +
            'border: 1px solid #dee2e6; ' +
            'border-radius: 4px; ' +
            'text-align: left; ' +
            'font-family: monospace; ' +
            'font-size: 12px; ' +
            'white-space: pre-wrap; ' +
            'word-break: break-all; ' +
            'max-height: 200px; ' +
            'overflow-y: auto; ' +
            'display: none;' +
        '"></div>'
        + '</div>';
    
    // 插入按鈕
    targetElement.insertAdjacentHTML('beforeend', buttonHTML);
    
    // 綁定點擊事件
    var retryButton = document.getElementById('btn-retry-postapi');
    if (retryButton) {
        retryButton.onclick = executePostAPIRetry;
        console.log('PostAPI重試按鈕已成功新增');
    }
}

/**
 * 執行PostAPI重試
 */
function executePostAPIRetry() {
    var statusElement = document.getElementById('postapi-status');
    var buttonElement = document.getElementById('btn-retry-postapi');
    var responseBodyElement = document.getElementById('postapi-response-body');
    
    if (!statusElement || !buttonElement || !responseBodyElement) {
        alert('找不到狀態顯示元素');
        return;
    }
    
    // 設定處理中狀態
    updatePostAPIStatus('processing', '⏳ 處理中...', statusElement);
    buttonElement.disabled = true;
    buttonElement.style.opacity = '0.6';
    
    try {
        // 檢查必要的物件是否存在
        if (typeof TOPCO === 'undefined') {
            throw new Error('TOPCO物件未定義');
        }
        
        // 獲取正確的 FormInstID 
        var detectedFormInstID = null;
        var selectedSource = null;
        
        console.log('=== 開始獲取 FormInstID 詳細調試 ===');
        
        // 詳細調試所有可能的數據源
        console.log('檢查 window.currentData:', window.currentData);
        console.log('檢查 TOPCO.tempData:', window.TOPCO ? window.TOPCO.tempData : 'TOPCO 不存在');
        
        // 按指定方式獲取 FormInstID - 最高優先級
        var tempData = $("#hfTempData").val();
        var hfTempDataObj = null;
        
        if (tempData) {
            try {
                hfTempDataObj = JSON.parse(tempData);
                console.log('✅ 成功解析 hfTempData:', hfTempDataObj);
            } catch (e) {
                console.log('❌ 解析 hfTempData 失敗:', e.message);
            }
        } else {
            console.log('⚠️ hfTempData 為空，跳過解析');
        }
        
        // 第一優先：從 data.APP_EFORM_COMMON.FormInstID 獲取（包含指定的 hfTempData 方式）
        var dataSources = [
            { name: 'hfTempData', data: hfTempDataObj },
            { name: 'currentData', data: window.currentData },
            { name: 'TOPCO.tempData', data: window.TOPCO ? window.TOPCO.tempData : null },
            { name: 'TOPCO.getFormData', data: window.TOPCO && typeof window.TOPCO.getFormData === 'function' ? window.TOPCO.getFormData() : null }
        ];
        
        console.log('所有數據源:', dataSources);
        
        for (var i = 0; i < dataSources.length; i++) {
            var dataSource = dataSources[i];
            try {
                // 檢查 APP_EFORM_COMMON.FormInstID（大寫）
                if (dataSource.data && dataSource.data.APP_EFORM_COMMON && dataSource.data.APP_EFORM_COMMON.FormInstID) {
                    detectedFormInstID = dataSource.data.APP_EFORM_COMMON.FormInstID;
                    selectedSource = dataSource.name + '.APP_EFORM_COMMON.FormInstID';
                    console.log('✅ 從 data 對象獲取 FormInstID:', detectedFormInstID, '來源:', selectedSource);
                    break;
                }
                // 檢查 APP_EFORM_COMMON.formInstID（小寫）- 按指定方式
                if (dataSource.data && dataSource.data.APP_EFORM_COMMON && dataSource.data.APP_EFORM_COMMON.formInstID) {
                    detectedFormInstID = dataSource.data.APP_EFORM_COMMON.formInstID;
                    selectedSource = dataSource.name + '.APP_EFORM_COMMON.formInstID';
                    console.log('✅ 從 data 對象獲取 formInstID:', detectedFormInstID, '來源:', selectedSource);
                    break;
                }
                // 也嘗試 FormData 結構
                if (dataSource.data && dataSource.data.FormData && dataSource.data.FormData.APP_EFORM_COMMON && dataSource.data.FormData.APP_EFORM_COMMON.FormInstID) {
                    detectedFormInstID = dataSource.data.FormData.APP_EFORM_COMMON.FormInstID;
                    selectedSource = dataSource.name + '.FormData.APP_EFORM_COMMON.FormInstID';
                    console.log('✅ 從 FormData 對象獲取 FormInstID:', detectedFormInstID, '來源:', selectedSource);
                    break;
                }
            } catch (error) {
                console.log('檢查', dataSource.name, '時發生錯誤:', error.message);
            }
        }
        
        // 第二優先：如果從 data 對象沒找到，使用其他來源
        if (!detectedFormInstID) {
            console.log('從 data 對象未找到 FormInstID，嘗試其他來源...');
            
            var fallbackSources = [
                { name: 'URL tid', value: new URLSearchParams(window.location.search).get('tid') },
                { name: 'URL did', value: new URLSearchParams(window.location.search).get('did') },
                { name: 'URL pid', value: new URLSearchParams(window.location.search).get('pid') },
                { name: 'hfFormInstID', value: $('#hfFormInstID').val() },
                { name: 'hfFolio', value: $('#hfFolio').val() }
            ];
            
            for (var i = 0; i < fallbackSources.length; i++) {
                var source = fallbackSources[i];
                if (source.value) {
                    detectedFormInstID = source.value;
                    selectedSource = source.name;
                    console.log('⚠️ 使用備用來源:', detectedFormInstID, '來源:', selectedSource);
                    break;
                }
            }
        }
        
        // 重要修復：檢查是否為數字ID，如果是則讓後端自動處理
        var formInstID = detectedFormInstID;
        
        // 如果沒有找到 FormInstID，顯示錯誤訊息
        if (!formInstID) {
            console.log('❌ 無法從任何數據源獲取 FormInstID');
            throw new Error('無法找到表單ID (FormInstID)，請確認表單已保存且數據完整');
        }
        
        console.log('🎯 最終使用的 FormInstID:', formInstID, '來源:', selectedSource);
        
        // 建構數據結構，讓後端從資料庫重新載入完整數據
        var formData = {
            'FRM014': {
                'FormInstID': formInstID
            },
            'APP_EFORM_COMMON': {
                'FormInstID': formInstID,
                'Cocode': $('#hfcocode').val() || $('#hfLoginUserCocode').val() || 'A01'
            }
        };
        
        console.log('📤 發送數據到後端:', JSON.stringify(formData, null, 2));
        
        // 直接呼叫TOPCO.ajax取得詳細回應
        var resultData = TOPCO.ajax('../../Handlers/eForm014.ashx?method=APIHandle', formData);
        
        // 顯示完整的ResponseBody
        showResponseBody(resultData, responseBodyElement);
        
        if (!resultData) {
            updatePostAPIStatus('error', '❌ API呼叫失敗，未收到回應資料', statusElement);
        } else if (resultData.PostAPIFinish === "true") {
            updatePostAPIStatus('success', '✅ PostAPI執行成功！', statusElement);
            // 3秒後清除成功訊息
            setTimeout(function() {
                updatePostAPIStatus('', '', statusElement);
            }, 3000);
        } else {
            // 直接顯示後端回應的錯誤訊息
            var errorMsg = resultData.PostAPIFinish || '未知錯誤';
            updatePostAPIStatus('error', '❌ PostAPI失敗：' + errorMsg, statusElement);
            console.log('後端回應詳細:', resultData);
        }
        
    } catch (error) {
        console.error('PostAPI重試發生錯誤:', error);
        updatePostAPIStatus('error', '❌ 執行錯誤：' + error.message, statusElement);
    } finally {
        // 恢復按鈕狀態
        buttonElement.disabled = false;
        buttonElement.style.opacity = '1';
    }
}

/**
 * 更新PostAPI狀態顯示
 */
function updatePostAPIStatus(type, message, element) {
    var colors = {
        'processing': '#ffc107',
        'success': '#28a745',
        'error': '#dc3545',
        '': '#6c757d'
    };
    
    element.textContent = message;
    element.style.color = colors[type] || colors[''];
    
    if (type === 'processing') {
        element.style.animation = 'pulse 1.5s infinite';
    } else {
        element.style.animation = 'none';
    }
}

/**
 * 顯示ResponseBody內容
 */
function showResponseBody(responseData, element) {
    if (!element) return;
    
    try {
        if (responseData) {
            // 格式化JSON顯示
            var formattedResponse = JSON.stringify(responseData, null, 2);
            element.textContent = 'ResponseBody:\n' + formattedResponse;
            element.style.display = 'block';
            
            // 根據內容長度調整高度
            var lineCount = formattedResponse.split('\n').length;
            if (lineCount > 10) {
                element.style.maxHeight = '300px';
            } else {
                element.style.maxHeight = 'auto';
            }
        } else {
            element.textContent = 'ResponseBody: null (無回應資料)';
            element.style.display = 'block';
        }
    } catch (error) {
        element.textContent = 'ResponseBody: 無法解析回應資料 - ' + error.message;
        element.style.display = 'block';
    }
}

// 頁面載入完成後初始化PostAPI重新呼叫功能
$(document).ready(function() {
    // 延遲執行以確保頁面完全載入
    setTimeout(function() {
        initPostAPIRetryButton();
    }, 1000);
});

// 如果jQuery尚未載入，使用原生JavaScript
if (typeof $ === 'undefined') {
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', function() {
            setTimeout(initPostAPIRetryButton, 1000);
        });
    } else {
        setTimeout(initPostAPIRetryButton, 1000);
    }
}