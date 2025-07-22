var formId = "FRM014";

$(document).ready(function () {
    // 初始化 FRM014 PostAPI 測試按鈕
    initFRM014TestButton();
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
    if (resultData.PostAPIFinish != "true") {
        // 先跳出自己的錯誤提示
        alert("錯誤訊息：" + resultData.PostAPIFinish);
        // 直接丟例外，後面不會再執行，也不會被 BPM 底層接住
        //throw new Error("APIHandle 停止流程：" + resultData.PostAPIFinish);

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

    
    }

    // ============= FRM014 PostAPI 測試功能 =============

    // 初始化測試按鈕
    function initFRM014TestButton() {
        // 檢查是否已存在測試按鈕，避免重複新增
        if ($('#btnTestFRM014API').length > 0) {
            return;
        }
        
        // 建立測試按鈕的 HTML
        var testButtonHtml = `
            <div id="frm014TestContainer" style="position: fixed; top: 10px; right: 10px; z-index: 9999; margin: 10px 0; padding: 15px; border: 2px solid #007bff; background-color: #f8f9fa; border-radius: 5px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); max-width: 450px;">
                <h4 style="color: #007bff; margin-bottom: 15px; font-weight: bold;">🔧 FRM014 PostAPI 測試工具</h4>
                
                <!-- 環境和公司別選擇 -->
                <div style="margin-bottom: 15px; padding: 10px; background-color: #e9ecef; border-radius: 4px;">
                    <div style="margin-bottom: 10px;">
                        <label style="font-weight: bold; color: #495057; margin-right: 10px;">🌐 環境：</label>
                        <select id="envSelect" style="padding: 4px 8px; border: 1px solid #ced4da; border-radius: 3px; margin-right: 15px;">
                            <option value="test">🟡 測試區</option>
                            <option value="prod">🔴 正式區</option>
                        </select>
                        <label style="font-weight: bold; color: #495057; margin-right: 10px;">🎯 目前站台：</label>
                        <span id="currentStationDisplay" style="padding: 4px 8px; background-color: #e9ecef; border-radius: 3px; font-weight: bold;">🔄 偵測中...</span>
                    </div>
                    <div style="margin-bottom: 10px;">
                        <label style="font-weight: bold; color: #495057; margin-right: 10px;">🏢 公司別：</label>
                        <select id="cocodeSelect" style="padding: 4px 8px; border: 1px solid #ced4da; border-radius: 3px; margin-right: 15px;">
                            <option value="T">🔵 T - 預設（TSC）</option>
                            <option value="A">🟢 A - A公司（TSC）</option>
                            <option value="J18">🟠 J18 - XPORTS</option>
                            <option value="A01">🟡 A01 - XPORTS</option>
                            <option value="J10">🟣 J10 - ANYO</option>
                            <option value="J17">🔴 J17 - ANYO</option>
                            <option value="J07">🟢 J07 - ANYO</option>
                            <option value="H">🟠 H - ECO</option>
                            <option value="HXX">🟡 HXX - ECO</option>
                            <option value="P">🟣 P - ECO</option>
                            <option value="PXX">🔴 PXX - ECO</option>
                            <option value="J23">🟢 J23 - ECO</option>
                            <option value="J24">🟠 J24 - ECO</option>
                            <option value="J27">🟡 J27 - ECO</option>
                        </select>
                    </div>
                </div>
                
                <div style="margin-bottom: 10px;">
                    <button id="btnTestFRM014API" type="button" class="btn btn-primary" style="margin-right: 5px; margin-bottom: 5px; font-weight: bold; background-color: #007bff; border: none; padding: 8px 16px; border-radius: 4px; color: white; cursor: pointer;">
                        🚀 測試 FRM014 PostAPI
                    </button>
                    <button id="btnShowCallFormat" type="button" class="btn btn-info" style="margin-right: 5px; margin-bottom: 5px; background-color: #17a2b8; border: none; padding: 8px 16px; border-radius: 4px; color: white; cursor: pointer;">
                        📄 顯示呼叫格式
                    </button>
                    <button id="btnClearTestResult" type="button" class="btn btn-secondary" style="margin-right: 5px; margin-bottom: 5px; background-color: #6c757d; border: none; padding: 8px 16px; border-radius: 4px; color: white; cursor: pointer;">
                        🗑️ 清除結果
                    </button>
                    <button id="btnCloseTestTool" type="button" class="btn btn-light" style="margin-bottom: 5px; background-color: #f8f9fa; border: 1px solid #dee2e6; padding: 8px 16px; border-radius: 4px; cursor: pointer;">
                        ✖️ 關閉
                    </button>
                </div>
                <div id="frm014TestResult" style="margin-top: 15px; padding: 15px; background-color: #fff; border: 1px solid #dee2e6; border-radius: 3px; display: none;">
                    <h5 style="color: #28a745; margin-bottom: 10px;">📋 測試結果：</h5>
                    <pre id="frm014ResultContent" style="white-space: pre-wrap; word-wrap: break-word; background-color: #f8f9fa; padding: 10px; border-radius: 3px; font-size: 12px; max-height: 300px; overflow-y: auto; margin: 0;"></pre>
                </div>
            </div>
        `;
        
        // 將測試按鈕插入到頁面
        $('body').append(testButtonHtml);
        
        // 偵測並顯示目前站台
        updateCurrentStationDisplay();
        
        // 綁定測試按鈕點擊事件
        $('#btnTestFRM014API').click(function() {
            testFRM014PostAPI();
        });
        
        // 綁定顯示呼叫格式按鈕點擊事件
        $('#btnShowCallFormat').click(function() {
            showFRM014CallFormat();
        });
        
        // 綁定清除結果按鈕點擊事件
        $('#btnClearTestResult').click(function() {
            $('#frm014TestResult').hide();
            $('#frm014ResultContent').text('');
        });
        
        // 綁定關閉按鈕點擊事件
        $('#btnCloseTestTool').click(function() {
            $('#frm014TestContainer').hide();
        });
    }

    // 偵測並更新目前站台顯示
    function updateCurrentStationDisplay() {
        try {
            var bpStation = $("#hfBpStation").val() || "";
            var stationText = "";
            var stationColor = "";
            
            switch(bpStation) {
                case "":
                    stationText = "🚀 發起人";
                    stationColor = "#28a745"; // 綠色
                    break;
                case "B":
                    stationText = "👔 人事主管";
                    stationColor = "#007bff"; // 藍色
                    break;
                case "C":
                    stationText = "👑 人資長";
                    stationColor = "#6f42c1"; // 紫色
                    break;
                case "E":
                    stationText = "🏆 高階主管";
                    stationColor = "#fd7e14"; // 橘色
                    break;
                case "FINISH":
                    stationText = "✅ 結束";
                    stationColor = "#dc3545"; // 紅色
                    break;
                default:
                    stationText = "❓ 未知站台 (" + bpStation + ")";
                    stationColor = "#6c757d"; // 灰色
                    break;
            }
            
            $('#currentStationDisplay').html(stationText).css('color', stationColor);
        } catch (ex) {
            $('#currentStationDisplay').html('❌ 偵測失敗').css('color', '#dc3545');
        }
    }

    // 測試 FRM014 PostAPI 的主要函數
    function testFRM014PostAPI() {
        try {
            // 取得選擇的環境、公司別和部門代碼
            var selectedEnv = $('#envSelect').val();
            var selectedCocode = $('#cocodeSelect').val();
            // 自動從畫面上的需求部門代碼欄位取得
            var cocodeDept = '';
            try {
                // 嘗試從各種可能的部門代碼欄位取得值
                cocodeDept = $('[id*="DeptNo"]').val() || $('[name*="DeptNo"]').val() || 
                           $('[id*="CocodeDept"]').val() || $('[name*="CocodeDept"]').val() || 
                           $('[id*="需求部門"]').val() || $('[name*="需求部門"]').val() || '';
                cocodeDept = cocodeDept.trim();
            } catch (ex) {
                console.log('無法取得部門代碼：', ex);
                cocodeDept = '';
            }
            var envText = selectedEnv === 'prod' ? '🔴 正式區' : '🟡 測試區';
            var cocodeText = getCocodeText(selectedCocode);
            
            // 顯示載入中狀態
            $('#frm014ResultContent').text(`🔄 正在測試 FRM014 PostAPI（${envText} - ${cocodeText}），請稍候...`);
            $('#frm014TestResult').show();
            
            // 準備測試資料（部門代碼會在函數內自動取得）
            var testData = prepareTestData(selectedCocode);
            
            // 決定 API URL
            var apiUrl = getApiUrl(selectedEnv, selectedCocode, cocodeDept);
            
            // 顯示發送的資料
            $('#frm014ResultContent').text(`📤 發送測試資料（${envText} - ${cocodeText}）：\n` + 
                `🔗 API URL: ${apiUrl}\n` +
                `🏢 公司別: ${selectedCocode}` + (cocodeDept ? ` | 部門: ${cocodeDept}` : '') + '\n\n' +
                JSON.stringify(testData, null, 2) + '\n\n🔄 正在呼叫 API...');
            
            // 呼叫 FRM014 的 APIHandle
            $.ajax({
                type: 'POST',
                url: apiUrl,
                data: JSON.stringify(testData),
                contentType: 'application/json; charset=utf-8',
                dataType: 'json',
                success: function(result) {
                    var resultText = '✅ API 呼叫成功！\n\n';
                    resultText += '📥 回應結果：\n';
                    resultText += JSON.stringify(result, null, 2);
                    
                    $('#frm014ResultContent').text(resultText);
                    
                    // 如果有錯誤訊息，特別標示
                    if (result.PostAPIFinish && result.PostAPIFinish !== 'true') {
                        $('#frm014ResultContent').prepend('⚠️ API 回應包含錯誤：\n' + result.PostAPIFinish + '\n\n');
                    }
                },
                error: function(xhr, status, error) {
                    var errorText = '❌ API 呼叫失敗！\n\n';
                    errorText += '錯誤狀態：' + status + '\n';
                    errorText += '錯誤訊息：' + error + '\n';
                    errorText += '回應內容：' + xhr.responseText;
                    
                    $('#frm014ResultContent').text(errorText);
                }
            });
            
        } catch (ex) {
            $('#frm014ResultContent').text('💥 測試過程發生例外：\n' + ex.message);
            $('#frm014TestResult').show();
        }
    }

    // 取得公司別文字描述
    function getCocodeText(cocode) {
        switch(cocode) {
            case 'T': return '🔵 T - 預設（TSC）';
            case 'A': return '🟢 A - A公司（TSC）';
            case 'J18': return '🟠 J18 - XPORTS';
            case 'A01': return '🟡 A01 - XPORTS';
            case 'J10': return '🟣 J10 - ANYO';
            case 'J17': return '🔴 J17 - ANYO';
            case 'J07': return '🟢 J07 - ANYO';
            case 'H': return '🟠 H - ECO';
            case 'HXX': return '🟡 HXX - ECO';
            case 'P': return '🟣 P - ECO';
            case 'PXX': return '🔴 PXX - ECO';
            case 'J23': return '🟢 J23 - ECO';
            case 'J24': return '🟠 J24 - ECO';
            case 'J27': return '🟡 J27 - ECO';
            default: return '🔵 ' + cocode + ' - 預設（TSC）';
        }
    }
    
    // 取得外部 API URL（根據公司別和部門代碼）
    function getExternalApiUrl(cocodeVal, cocodeDept) {
        var url = '';
        if (cocodeVal == "J18" || cocodeVal == "A01" || cocodeDept == "AXX00G50") {
            url = "https://app.talentonline.io/xports/talent-server/extension/requisitions";
        } else if (cocodeVal == "J10" || cocodeVal == "J17" || cocodeVal == "J07") {
            url = "https://app.talentonline.io/anyo/talent-server/extension/requisitions";
        } else if (cocodeVal == "H" || cocodeVal == "HXX" || cocodeVal == "P" || cocodeVal == "PXX" || cocodeVal == "J23" || cocodeVal == "J24" || cocodeVal == "J27") {
            url = "https://app.talentonline.io/eco/talent-server/extension/requisitions";
        } else if (cocodeVal == "A" || cocodeVal == "T" || cocodeVal == "Z") {
            // A公司、T公司、Z公司都使用 TSC 端點
            url = "https://app.talentonline.io/tsc/talent-server/extension/requisitions";
        } else {
            // 預設使用 TSC 端點
            url = "https://app.talentonline.io/tsc/talent-server/extension/requisitions";
        }
        return url;
    }
    
    // 取得 API URL
    function getApiUrl(env, cocodeVal, cocodeDept) {
        if (env === 'test') {
            // 測試區使用內部 Handler
            return '../../Handlers/eForm014.ashx?method=APIHandle&env=test';
        } else {
            // 正式區使用外部 API
            return getExternalApiUrl(cocodeVal, cocodeDept);
        }
    }

    // 準備測試資料
    function prepareTestData(cocode) {
        // 自動從畫面上取得部門代碼
        var cocodeDept = '';
        try {
            console.log('=== 開始搜尋部門代碼欄位 ===');
            
            // 嘗試各種可能的選擇器
            var selectors = [
                '[id*="DeptNo"]', '[name*="DeptNo"]',
                '[id*="CocodeDept"]', '[name*="CocodeDept"]',
                '[id*="需求部門"]', '[name*="需求部門"]',
                '[id*="部門"]', '[name*="部門"]',
                '[id*="Dept"]', '[name*="Dept"]'
            ];
            
            for (var i = 0; i < selectors.length; i++) {
                var selector = selectors[i];
                var elements = $(selector);
                console.log('選擇器 "' + selector + '" 找到 ' + elements.length + ' 個元素');
                
                if (elements.length > 0) {
                    elements.each(function(index) {
                        var val = $(this).val() || '';
                        console.log('  元素 ' + index + ': id="' + ($(this).attr('id') || '') + '", name="' + ($(this).attr('name') || '') + '", value="' + val + '"');
                        if (val.trim() && !cocodeDept) {
                            cocodeDept = val.trim();
                            console.log('✅ 找到部門代碼：', cocodeDept);
                        }
                    });
                }
            }
            
            if (!cocodeDept) {
                console.log('⚠️ 未找到部門代碼，嘗試從 TOPCO.tempData 取得');
                if (typeof TOPCO !== 'undefined' && TOPCO.tempData && TOPCO.tempData.FormData && TOPCO.tempData.FormData.FRM014) {
                    cocodeDept = TOPCO.tempData.FormData.FRM014.DeptNo || '';
                    if (cocodeDept) {
                        console.log('✅ 從 TOPCO.tempData 取得部門代碼：', cocodeDept);
                    }
                }
            }
            
        } catch (ex) {
            console.log('❌ 無法取得部門代碼：', ex);
            cocodeDept = '';
        }
        // 嘗試從頁面取得現有資料，如果沒有則使用預設測試資料
        var testData = {
            'FRM014': {},
            'APP_EFORM_COMMON': {
                'Cocode': cocode || 'T',
                'FormInstID': 'TEST_' + new Date().getTime()
            }
        };
        
        // 如果有部門代碼，也加入測試資料
        if (cocodeDept) {
            testData.CocodeDept = cocodeDept;
        }
        
        // 嘗試從頁面表單取得實際資料
        try {
            if (typeof TOPCO !== 'undefined' && TOPCO.tempData && TOPCO.tempData.FormData) {
                testData = JSON.parse(JSON.stringify(TOPCO.tempData.FormData)); // 深度複製
                console.log('使用頁面現有資料進行測試');
            } else {
                // 如果沒有現有資料，使用基本測試資料
                testData.FRM014 = {
                    'JobCode': 'TEST_JOB_CODE_' + new Date().getTime(),
                    'ExtDutyScript': 'TEST_DUTY_' + cocode,
                    'JobType': 'E',
                    'DeptNo': '00001',
                    'DutyScript': '測試職務_' + cocode,
                    'DutyNo': 'TEST001',
                    'NeedQty': '1',
                    'Item1': '1',
                    'JobAddress': '測試工作地點',
                    'JobScript': '測試工作內容描述'
                };
                console.log('使用預設測試資料');
            }
        } catch (ex) {
            console.log('無法取得頁面資料，使用預設測試資料：', ex);
            // 使用預設測試資料
            testData.FRM014 = {
                'JobCode': 'TEST_JOB_CODE_' + new Date().getTime(),
                'ExtDutyScript': 'TEST_DUTY_' + cocode,
                'JobType': 'E',
                'DeptNo': '00001',
                'DutyScript': '測試職務_' + cocode,
                'DutyNo': 'TEST001',
                'NeedQty': '1',
                'Item1': '1',
                'JobAddress': '測試工作地點',
                'JobScript': '測試工作內容描述'
            };
        }
        
        // 根據公司別調整資料
        if (cocode && cocode !== 'T') {
            // 設定公司別相關資料
            testData.APP_EFORM_COMMON.Cocode = cocode;
            
            // 根據不同公司別調整特定欄位
            if (cocode.startsWith('J') || cocode.startsWith('A') || cocode.startsWith('H') || cocode.startsWith('P')) {
                // 外部公司的特殊設定
                testData.FRM014.ExtDutyScript = '外部職務_' + cocode;
                testData.FRM014.DutyScript = '內部職稱_' + cocode;
            }
        }
        
        // 如果有部門代碼，調整相關資料
        if (cocodeDept) {
            testData.FRM014.DeptNo = cocodeDept.substring(0, 5) || '00001'; // 取部門代碼的前5碼
        }
        
        return testData;
    }

    // 顯示 FRM014 PostAPI 呼叫格式
    function showFRM014CallFormat() {
        try {
            // 準備範例資料
            var sampleData = {
                'FRM014': {
                    'JobCode': 'SAMPLE_JOB_CODE_' + new Date().getTime(),
                    'ExtDutyScript': '對外職務名稱',
                    'JobType': 'E',
                    'DeptNo': '00001',
                    'DutyScript': '內部職稱',
                    'DutyNo': 'DUTY001',
                    'NeedQty': '1',
                    'Item1': '1',
                    'JobAddress': '工作地點',
                    'JobScript': '工作內容描述'
                },
                'APP_EFORM_COMMON': {
                    'Cocode': 'T',
                    'FormInstID': 'SAMPLE_' + new Date().getTime()
                }
            };

            // 建立呼叫格式說明
            var callFormatText = '📋 FRM014 PostAPI 標準呼叫格式\n\n';
            callFormatText += '🔗 API 端點：\n';
            callFormatText += '../../Handlers/eForm014.ashx?method=APIHandle\n\n';
            
            callFormatText += '📤 HTTP 方法：POST\n\n';
            
            callFormatText += '📋 Content-Type：\n';
            callFormatText += 'application/json; charset=utf-8\n\n';
            
            callFormatText += '📦 請求資料格式：\n';
            callFormatText += JSON.stringify(sampleData, null, 2);
            callFormatText += '\n\n';
            
            callFormatText += '💡 JavaScript/jQuery 呼叫範例：\n';
            callFormatText += '```javascript\n';
            callFormatText += '$.ajax({\n';
            callFormatText += '    type: "POST",\n';
            callFormatText += '    url: "../../Handlers/eForm014.ashx?method=APIHandle",\n';
            callFormatText += '    data: JSON.stringify(formData),\n';
            callFormatText += '    contentType: "application/json; charset=utf-8",\n';
            callFormatText += '    dataType: "json",\n';
            callFormatText += '    success: function(result) {\n';
            callFormatText += '        // 處理成功回應\n';
            callFormatText += '        console.log("API 呼叫成功:", result);\n';
            callFormatText += '        if (result.PostAPIFinish === "true") {\n';
            callFormatText += '            // API 執行成功\n';
            callFormatText += '        } else {\n';
            callFormatText += '            // API 執行失敗，顯示錯誤訊息\n';
            callFormatText += '            alert("錯誤：" + result.PostAPIFinish);\n';
            callFormatText += '        }\n';
            callFormatText += '    },\n';
            callFormatText += '    error: function(xhr, status, error) {\n';
            callFormatText += '        // 處理錯誤\n';
            callFormatText += '        console.error("API 呼叫失敗:", error);\n';
            callFormatText += '    }\n';
            callFormatText += '});\n';
            callFormatText += '```\n\n';
            
            callFormatText += '📝 重要欄位說明：\n';
            callFormatText += '• JobCode: 職務代碼（系統自動產生）\n';
            callFormatText += '• ExtDutyScript: 對外職務名稱\n';
            callFormatText += '• JobType: 職務類別（A/B/C/D/E等）\n';
            callFormatText += '• DeptNo: 需求部門代碼\n';
            callFormatText += '• DutyScript: 內部職稱\n';
            callFormatText += '• DutyNo: 職務編號\n';
            callFormatText += '• Cocode: 公司別（T/Z/M/H/K/P/L等）\n';
            callFormatText += '• FormInstID: 表單實例ID\n\n';
            
            callFormatText += '✅ 成功回應格式：\n';
            callFormatText += '{\n';
            callFormatText += '    "PostAPIFinish": "true"\n';
            callFormatText += '}\n\n';
            
            callFormatText += '❌ 錯誤回應格式：\n';
            callFormatText += '{\n';
            callFormatText += '    "PostAPIFinish": "錯誤訊息內容"\n';
            callFormatText += '}\n\n';
            
            callFormatText += '📋 點擊下方按鈕可複製此格式到剪貼簿';

            // 顯示格式內容
            $('#frm014ResultContent').text(callFormatText);
            $('#frm014TestResult').show();
            
            // 新增複製按鈕（如果不存在的話）
            if ($('#btnCopyFormat').length === 0) {
                var copyButtonHtml = '<button id="btnCopyFormat" type="button" class="btn btn-success" style="margin-top: 10px; background-color: #28a745; border: none; padding: 8px 16px; border-radius: 4px; color: white; cursor: pointer;">📋 複製格式到剪貼簿</button>';
                $('#frm014TestResult').append(copyButtonHtml);
                
                // 綁定複製按鈕事件
                $('#btnCopyFormat').click(function() {
                    copyToClipboard(callFormatText);
                });
            }
            
        } catch (ex) {
            $('#frm014ResultContent').text('💥 顯示呼叫格式時發生錯誤：\n' + ex.message);
            $('#frm014TestResult').show();
        }
    }

    // 複製文字到剪貼簿
    function copyToClipboard(text) {
        try {
            // 建立臨時文字區域
            var textArea = document.createElement('textarea');
            textArea.value = text;
            textArea.style.position = 'fixed';
            textArea.style.left = '-999999px';
            textArea.style.top = '-999999px';
            document.body.appendChild(textArea);
            textArea.focus();
            textArea.select();
            
            // 執行複製
            var successful = document.execCommand('copy');
            document.body.removeChild(textArea);
            
            if (successful) {
                alert('✅ 呼叫格式已複製到剪貼簿！');
            } else {
                alert('❌ 複製失敗，請手動選取文字複製。');
            }
        } catch (ex) {
            alert('❌ 複製功能不支援，請手動選取文字複製。');
        }
    }