debugger;
var formId = "FRM003";

//移除附加表單URL出現/NoAuthCommonApi
document.addEventListener("DOMContentLoaded", function () {
    var links = document.querySelectorAll("a");
    links.forEach(function (link) {
        var href = link.getAttribute("href");
        if (href) {
            if (href.includes("/NoAuthCommonApi")) {
                href = href.replace("/NoAuthCommonApi", "");
            }
            if (href.includes("WebERP2/tap1-64/")) {
                href = href.replace("WebERP2/tap1-64/", "");
            }
            link.setAttribute("href", href);
        }
    });
});




function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();
    
    


    var $TempApplySubsidy = $('#txtTempApplySubsidy input[type="text"]');
    var TempApplySubsidyVal = $TempApplySubsidy.val().replace(/,/g, '');
    var $TempApprovedSubsidy = $('#txtTempApprovedSubsidy input[type="text"]');
    var TempApprovedSubsidyVal = $TempApprovedSubsidy.val().replace(/,/g, '');
    var $TempAccumulatedSubsidy = $('#txtTempAccumulatedSubsidy input[type="text"]');
    var TempAccumulatedSubsidyVal = $TempAccumulatedSubsidy.val().replace(/,/g, '');
    
    TOPCO.setFormValue('FRM003', 'ApplySubsidy', TempApplySubsidyVal);
    TOPCO.setFormValue('FRM003', 'ApprovedSubsidy', TempApprovedSubsidyVal);
    TOPCO.setFormValue('FRM003', 'AccumulatedSubsidy', TempAccumulatedSubsidyVal);


    //TOPCO.setFormValue('FRM002', 'ClassAmt', TempClassAmtVal);
    //TOPCO.setFormValue('FRM002', 'ApplySubsidy', TempApplySubsidyVal);
    //TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', TempApprovedSubsidyVal);


    TOPCO.setFormValue('FRM003', 'Area', data.FormData.FRM003.Area);
    var radioElements = document.querySelectorAll('input[type="radio"][name="rblArea"]');
    var labelText = '';
    radioElements.forEach(radio => {
        // 判断radio是否被選中
        if (radio.checked) {
            // 取得radio后面的label元素
            var label = radio.nextElementSibling;
            if (label && label.tagName === 'LABEL') {
                labelText = label.textContent;
            }
        }
    });

    var frm003 = data['FormData']['FRM003'];
    var isOverValue = "";
    isOverValue = isWorkingDaysGreaterThan5(frm003['SBuisnessTripDate'], frm003['EBuisnessTripDate']);

    if (isOverValue === true) {//後續再開啟
        //var starS = frm003['SBuisnessTripDate'];
        //starS = starS.split(' ')[0];
        //var starE = frm003['EBuisnessTripDate'];
        //starE = starE.split(' ')[0];
        //var msgTRUE = (validateMsg['starS'] + starS + validateMsg['starE'] + starE + validateMsg['isOverValue'] + '\n');

        //var isConfirm = confirm(msgTRUE);
        //if (!isConfirm) return false;
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm003.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM003', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM003', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM003', 'AreaName', labelText);
    //setD1Value();


    var titleFolioAll = "";
    var titleFolio = valueText["titleFolioText"];
    var SClassDate = frm003.SClassDate ? frm003.SClassDate.split(' ')[0] : '';
    var EClassDate = frm003.EClassDate ? frm003.EClassDate.split(' ')[0] : '';
    titleFolioAll = titleFolio + SClassDate + '-' + EClassDate;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolioAll);

    if (!validation(data)) return false;

    return true;
}


function validation(data) {
    debugger;
    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm003 = data['FormData']['FRM003'];

    if (frm003['AttachList'] == '') {
        msg += (validateMsg['AttachListValue'] + '\n');
        result = false;
    }
    
    if (frm003['Unit'] == '') {
        msg += (validateMsg['UnitValue'] + '\n');
        result = false;
    }
    
    if (frm003['ClassTime'] == '') {
        msg += (validateMsg['ClassTimeValue'] + '\n');
        result = false;
    }
    if (frm003['ApplySubsidy'] == '') {
        msg += (validateMsg['ApplySubsidyValue'] + '\n');
        result = false;
    }
    if (frm003['QuitScript'] == '') {
        msg += (validateMsg['QuitScriptValue'] + '\n');
        result = false;
    }

    if (frm003['CourseContent'] == '') {
        msg += (validateMsg['CourseContentValue'] + '\n');
        result = false;
    }

    if (frm003['LearningExperience'] == '') {
        msg += (validateMsg['LearningExperienceValue'] + '\n');
        result = false;
    }
    if (frm003['WorkApplication'] == '') {
        msg += (validateMsg['WorkApplicationValue'] + '\n');
        result = false;
    }


    
    //「上課起始日期」超過(不含) 「上課截止日期」：不允許送單
    var SClassDate = new Date(frm003['SClassDate']);
    var EClassDate = new Date(frm003['EClassDate']);
    SClassDate.setHours(0, 0, 0, 0);
    EClassDate.setHours(0, 0, 0, 0);
    if (Date.parse(frm003['SClassDate']).valueOf() > Date.parse(frm003['EClassDate']).valueOf()) {
        msg += validateMsg['DateLateValue'] + '\n';
        //ClassDateTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }

    //「實際總訓練時數」為0：不允許送單
    //「實際申請費用」不可超過(不含)「核定補助金額」
    var applySubsidy = parseInt(frm003['ApplySubsidy'], 10) || 0;
    var ApprovedSubsidy = parseInt(frm003['ApprovedSubsidy'], 10) || 0;
    if (applySubsidy > 0) {
        if (applySubsidy > ApprovedSubsidy) {

            msg += (validateMsg['applySubsidyhigValue'] + '\n');
            result = false;
        }
    }
    

    if (frm003['ClassCategory'] == 'M') {//系列課程檢查明細
        
        var frm003d1row = '';
        for (var i = 0; i < 1000; i++) {

            var frm003D1b = data['FormData']['FRM003_D1'][i];
            if (frm003D1b != undefined) {
                frm003d1row = frm003D1b['RelationRowGuid'];
            }
        }
        if (frm003d1row == "") {
            msg += (validateMsg['frm106d1rowNULL'] + '\n');
            result = false;
        }

        for (var i = 0; i < frm003d1row; i++) {

            var frm003D1 = data['FormData']['FRM003_D1'][i];

            if (frm003D1['SubClassName'] == '') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SubClassNameyValue'] + '\n');
                result = false;
            }
            if (frm003D1['SubClassTime'] == '') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtSubClassTimeValue'] + '\n');
                result = false;
            }

        } 

        //計算明細時數
        var totalSubClassTime = 0;
        var frm003D1List = data['FormData']['FRM003_D1'];

        if (!frm003D1List || frm003D1List.length === 0) {
            msg += (validateMsg['frm106d1rowNULL'] + '\n');
            result = false;
        } else {
            for (var i = 0; i < frm003D1List.length; i++) {
                var frm003D1 = frm003D1List[i];

                // 檢查 SubClassName 是否為空
                if (!frm003D1['SubClassName']) {
                    msg += ('序號:' + (i + 1) + ' ' + validateMsg['SubClassNameyValue'] + '\n');
                    result = false;
                }

                // 檢查 SubClassTime 是否為空並累加
                if (!frm003D1['SubClassTime']) {
                    msg += ('序號:' + (i + 1) + ' ' + validateMsg['txtSubClassTimeValue'] + '\n');
                    result = false;
                } else {
                    totalSubClassTime += parseFloat(frm003D1['SubClassTime']) || 0;  // 確保轉換為數字
                }
            }
        }

        //「課程類別」選擇"系列課程" 且 「實際總訓練時數」和系列課程加總的上課時數不同：跳出Confirm「實際總訓練時數與系列課程加總時數不同，是否確定送出？
        if (frm003['ClassTime'] != totalSubClassTime) {
            if (!confirm(validateMsg['confirm5'])) {
                result = false;
                return result; // 這行很重要，return false 才能阻擋提交
            }
        }

    }

    


    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}
function ValidationApprove(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();
    var msg = '';

    var frm003 = data['FormData']['FRM003'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];
    var cocode = APP_EFORM_COMMON.Cocode;

    //核定總學分數TotalScore教育訓練承辦(A)和教育訓練主管(C)關卡：必填
    if (bpStation === 'A' || bpStation === 'C' ) {

        if (frm003['TotalScore'] === '') {
            msg += validateMsg['TotalScoreValue'] + '\n';
            result = false;
        }

       
    }
    
    if (msg != '') alert(msg);

    return msg == '';
       
}
function formatNumberInput($input) {
    let value = $input.val().replace(/,/g, "").replace(/[^\d]/g, "");
    if (value !== "" && !isNaN(value)) {
        $input.val(Number(value).toLocaleString());
    }
}

function restrictInputToNumbers(event) {
    if (!/[0-9]/.test(event.key)) {
        event.preventDefault();
    }
}


function approveDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!ValidationApprove(data)) return false;

    debugger;
    var $TempApplySubsidy = $('#txtTempApplySubsidy input[type="text"]');
    var TempApplySubsidyVal = $TempApplySubsidy.val().replace(/,/g, '');
    var $TempApprovedSubsidy = $('#txtTempApprovedSubsidy input[type="text"]');
    var TempApprovedSubsidyVal = $TempApprovedSubsidy.val().replace(/,/g, '');
    var $TempAccumulatedSubsidy = $('#txtTempAccumulatedSubsidy input[type="text"]');
    var TempAccumulatedSubsidyVal = $TempAccumulatedSubsidy.val().replace(/,/g, '');

    TOPCO.setFormValue('FRM003', 'ApplySubsidy', TempApplySubsidyVal);
    TOPCO.setFormValue('FRM003', 'ApprovedSubsidy', TempApprovedSubsidyVal);
    TOPCO.setFormValue('FRM003', 'AccumulatedSubsidy', TempAccumulatedSubsidyVal);


    //TOPCO.setFormValue('FRM002', 'ClassAmt', TempClassAmtVal);
    //TOPCO.setFormValue('FRM002', 'ApplySubsidy', TempApplySubsidyVal);
    //TOPCO.setFormValue('FRM002', 'ApprovedSubsidy', TempApprovedSubsidyVal);



    var radioElements = document.querySelectorAll('input[type="radio"][name="rblArea"]');
    var labelText = '';
    radioElements.forEach(radio => {
        // 判断radio是否被選中
        if (radio.checked) {
            // 取得radio后面的label元素
            var label = radio.nextElementSibling;
            if (label && label.tagName === 'LABEL') {
                labelText = label.textContent;
            }
        }
    });

    var frm003 = data['FormData']['FRM003'];
    

    var resultData = TOPCO.ajax('../../Handlers/eForm003.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM003', 'DestinationUserA', resultData.DestinationUserA);

    TOPCO.setFormValue('FRM003', 'AreaName', labelText);

    if (bpStation === "") {
        TOPCO.setFormValue('FRM003', 'DestinationUserB', resultData.cosignusers);
    }

    var val22 = $('#txtApplySubsidy input');
    var val23 = $('#txtApplySubsidy input').val();

    return true;
}

function FinishHandle(tempData) {

    var resultData = TOPCO.ajax('../../Handlers/eForm003.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}
function CateIDValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ClassCategoryapprove(val, e, target) {//單一課程、系列
    
    if (val == "M") {
        document.getElementById("div_delbtn").style.display = "block";
        document.getElementById("divAddedRevisions").style.display = "block";
    }
    else {
        document.getElementById("div_delbtn").style.display = "none";
        document.getElementById("divAddedRevisions").style.display = "none";
        
    }

    return false;
}
function genBuisnessTripDate(val, stre, el) {
     
    var sDate = $('#hidSClassDate input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEClassDate input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}
//檢查工作日
function isWorkingDaysGreaterThan5(SBuisnessTripDate, EBuisnessTripDate) {

    var count = 0;
    var currentDate = new Date(SBuisnessTripDate);
    var targetDate = new Date(EBuisnessTripDate);
    if (currentDate > targetDate) {
        return false;
    }


    while (currentDate <= targetDate) {
        if (currentDate.getDay() !== 0 && currentDate.getDay() !== 6) {
            count++;
        }

        currentDate.setDate(currentDate.getDate() + 1);
    }
    return count > 5;

}


function WorkingDaysCONFIRM(SBuisnessTripDate, EBuisnessTripDate) {
    var count = 0;
    var currentDate = new Date(SBuisnessTripDate);
    var targetDate = new Date(EBuisnessTripDate);
    if (currentDate > targetDate) {
        return false;
    }

    return true;
}


//附加表單
function atcAttachListOnChange(e, row, text) {
    
    TOPCO.tempData = e;
    var COCODE = row.COCODE;
    var FORMINSTID = row.FORMINSTID;
    var FOLIO = row.FOLIO;
    var ITEMCLIENT = row.ITEMCLIENT;
    


    //debugger;
    //if (resultData['Table2'].length > 0) {
    //    $('#tableTemp').find('tr').remove();//清除預設130D1資料
    //    agent.findGridFromTableName('', 'FRM1003_D1').clearBlocks();//清除預設131D1資料
    //   /* $("#D1_UI").show();*/
    //    for (var i = 0; i < resultData['Table2'].length; i++) {
    //        var Aaron = new Person({
    //            SubClassName: IsNullOrEmpty(resultData['Table2'][i]['SubClassName']) === true ? "" : resultData['Table2'][i]['SubClassName'].toString(),
    //            SubClassTime: IsNullOrEmpty(resultData['Table2'][i]['SubClassTime']) === true ? "" : resultData['Table2'][i]['SubClassTime'].toString(),
    //            //empname: IsNullOrEmpty(resultData['Table2'][i]['TrainEmpname']) === true ? "" : resultData['Table2'][i]['TrainEmpname'].toString(),
    //            //deptno: IsNullOrEmpty(resultData['Table2'][i]['TrainDeptno']) === true ? "" : resultData['Table2'][i]['TrainDeptno'].toString(),
    //            //deptname: IsNullOrEmpty(resultData['Table2'][i]['TrainDeptname']) === true ? "" : resultData['Table2'][i]['TrainDeptname'].toString(),
    //            //Amt: IsNullOrEmpty(resultData['Table2'][i]['TrainAmt']) === true ? "" : resultData['Table2'][i]['TrainAmt'].toString()
    //        });
    //        AddDetailsData(Aaron);
    //    }
    //}

    //var resultDataD1 = TOPCO.ajax('../../Handlers/eForm003.ashx?method=GetAllDateD1&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);
    ////var SubClassName = resultDataD1.SubClassName;
    ////var SubClassTime = resultDataD1.SubClassTime;
    ////addD1Row(SubClassName, SubClassTime);
    //debugger;
    //if (resultDataD1 && resultDataD1.length > 0) {
    //    debugger;
    //    resultDataD1.forEach(function (item, index) {
    //        debugger;
    //        addD1Row(item.SubClassName, item.SubClassTime);
    //    });
    //}



    









    /*var resultData = TOPCO.ajax('../../Handlers/eForm003.ashx?method=GetSDate&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);*/
    var resultData = TOPCO.ajax('../../Handlers/eForm003.ashx?method=GetAllDate&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);
    var AccumulatedSubsidy = resultData.AccumulatedSubsidy;
    var ApplySubsidy = resultData.ApplySubsidy;
    var ApprovedSubsidy = resultData.ApprovedSubsidy;
    var ClassAmt = resultData.ClassAmt;
    var ClassCategory = resultData.ClassCategory;
    var ClassName = resultData.ClassName;
    var ClassTime = resultData.ClassTime;
    var ClassType = resultData.ClassType;
    var ClassTypeDesc = resultData.ClassTypeDesc;
    var ClassTypeOtherDesc = resultData.ClassTypeOtherDesc;
    var SClassDate = resultData.SClassDate;
    var EClassDate = resultData.EClassDate;
    var EClassTime = resultData.EClassTime;
    var Unit = resultData.Unit;
    var QuitScript = resultData.QuitScript;



    var formatAccumulatedSubsidy = formatToThousands(AccumulatedSubsidy);
    $('#txtTempAccumulatedSubsidy input').val(formatAccumulatedSubsidy); //累計補助金額
    $('#txtAccumulatedSubsidy input').val(AccumulatedSubsidy);

    var formatApplySubsidy = formatToThousands(ApplySubsidy);
    $('#txtTempApplySubsidy input').val(formatApplySubsidy); //實際申請費用
    $('#txtApplySubsidy input').val(ApplySubsidy);

    var formatApprovedSubsidy = formatToThousands(ApprovedSubsidy);
    $('#txtTempApprovedSubsidy input').val(formatApprovedSubsidy); //核定補助金額
    $('#txtApprovedSubsidy input').val(ApprovedSubsidy);

    $('#txtClassName input').val(ClassName);
    
    $('#txtClassTime input').val(ClassTime);
    $('#txtClassTypeDesc input').val(ClassTypeDesc);
    $('#txtUnit input').val(Unit);

    //var isDomestic = resultData.Area == "1";
    //$('#rblArea_1 input').prop('checked', isDomestic);
    //$('#rblArea_2 input').prop('checked', !isDomestic);
    var isDomestic = resultData.Area == "1";
    $('#rblArea_1 input').prop('checked', isDomestic).prop('disabled', true);
    $('#rblArea_2 input').prop('checked', !isDomestic).prop('disabled', true);


    debugger;
    var isClassCategory = resultData.ClassCategory == "S";
    $('#rblClassCategory_1 input').prop('checked', isClassCategory).prop('disabled', true);
    $('#rblClassCategory_2 input').prop('checked', !isClassCategory).prop('disabled', true);
    if (isClassCategory) {

        //隱藏d1
        document.getElementById("div_delbtn").style.display = "none";
        document.getElementById("div_addbtn").style.display = "none";
        
    } else {
        document.getElementById("div_delbtn").style.display = "block";
        document.getElementById("div_addbtn").style.display = "block";

        //執行撈取d1
        //D1明細
        var resultDataD1 = TOPCO.ajax('../../Handlers/eForm003.ashx?method=GetAllDateD1&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);
        debugger;
        // 確保回傳資料不為 null 且包含有效的 data
        if (resultDataD1 && resultDataD1.success && resultDataD1.data && resultDataD1.data.length > 0) {
            resultDataD1.data.forEach(function (item, index) {
                //addD1Row(item.SubClassName, item.SubClassTime);
                addATCD1Row(item.SubClassName, item.SubClassTime);
            });
            //檢查d1明細是否有空值
            delEmptyD1();
        }


    }


    //$('#rblAreaId_1 input').prop('disabled', true).parent().addClass('disabled');
    //$('#rblAreaId_2 input').prop('disabled', true).parent().addClass('disabled');


    var formatSDate = formatTripDate(SClassDate);
    var formatEDate = formatTripDate(EClassDate);
    $('#dtpSClassDate input').val(formatSDate);
    $('#dtpEClassDate input').val(formatEDate);
    $('#txtQuitScript textarea').val(QuitScript);


    //新增URL塞到hidFormUrl欄位 EXE格式 /eForm/HR/eForm/eform028_v1_approve.aspx?FormStatus=FILED&FormInstSN=028.11.360&cocode=A
    // FORMINSTID 028.11.360
    //FOLIO 2024-07-18 15:43:55 陳藝中::出差申請表
    //ITEMCLIENT /eForm/HR/eForm/eform028_v1_approve.aspx?FormStatus=FILED&FormInstSN=028.11.360&cocode=A
    $('#hidFormUrl input').val(ITEMCLIENT);


    $("tbody textarea").css({
        "border": "none",
        "background-color": "transparent",
        "resize": "none",
        "outline": "none",
        "pointer-events": "none"
    });

    $("tbody .yz-xform-field-wrap").css("border", "none"); // 移除外層 div 的邊框


}
function formatToThousands(value) {

    if (!value) return '0';
    // 將數值轉成千分位格式（加上逗號）
    return parseFloat(value).toLocaleString('en-US');
}
function formatTripDate(dateValue) {
    var date = new Date(dateValue);
    var year = date.getFullYear();
    var month = String(date.getMonth() + 1).padStart(2, '0');
    var day = String(date.getDate()).padStart(2, '0');
    return year + '/' + month + '/' + day;
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

function AreaIdValueChange(val, e, target) {//AreaNameValueChange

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

function setAttachLink(val, constructor, dom) {

    var $a = $(dom).find('a');

    if (val.indexOf('/EFNET/') === 0) val = '<%= EasyFlowURL  %>' + val + '&UserId=<%= LoginUser.UserID %>&Key=<%= EasyFlowId %>';

    var text = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachFormName'];

    if (text === undefined) return false;

    if (text.indexOf(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm']) < 0) {
        text += ('(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm'] + ')');
    }

    $a.attr('href', val);
    $a.html(text);

    return false;
}
function addD1Row(subClassName, subClassTime, row) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM003_D1'); // 取得BPM明細物件
    grid.appendBlock(0); // 增加一行明細


    var table = document.querySelector('table.table-bordered');
    var lastRow = table.rows[table.rows.length - 1]; // 取得最後一行

    if (lastRow) {
        // 設定系列課程名稱 (只處理第一個符合條件的元素)
        var txtSubClassName = $('[id$="txtSubClassName"]').first(); // 選擇第一個符合條件的元素
        if (txtSubClassName.length > 0) { // 檢查元素是否存在
            txtSubClassName.closest('td.tg-0pky.table-light').text(subClassName);
        }

        // 設定時數 (只處理第一個符合條件的元素)
        var txtSubClassTime = $('[id$="txtSubClassTime"]').first(); // 選擇第一個符合條件的元素
        if (txtSubClassTime.length > 0) { // 檢查元素是否存在
            txtSubClassTime.closest('td.tg-0pky.table-light').text(subClassTime);
        }
    }
}

function addATCD1Row(subClassName, subClassTime) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM003_D1'); // 取得BPM明細物件
    grid.appendBlock(0); // 增加一行明細


    var table = document.querySelector('table.table-bordered');
    //var lastRow = table.rows[table.rows.length - 1]; // 取得最後一行

    //if (table && table.rows.length > 0) {
    //    var firstRow = table.rows[1]; // 取得第一行
    //    var lastRow = table.rows[table.rows.length - 1]; // 取得最後一行

    //    // 取得第一行內的所有 textarea
    //    var firstRowTextAreas = firstRow.querySelectorAll("textarea");

    //    // 檢查第一行是否有值，若沒有則刪除該行
    //    var isFirstRowEmpty = Array.from(firstRowTextAreas).every(textarea => textarea.value.trim() === "");

    //    if (isFirstRowEmpty) { //第一行是空
    //        //table.deleteRow(1); // 刪除第一行

    //        //把值加到第一行
    //        firstRowTextAreas[0].value = subClassName; // 第一個 textarea
    //        firstRowTextAreas[0].readOnly = true; // 設為唯讀
    //        firstRowTextAreas[1].value = subClassTime; // 第二個 textarea
    //        firstRowTextAreas[1].readOnly = true; // 設為唯讀
    //    }
    //    else
    //    {
    //        //第一行有值，就加到最後一行
    //        // 取得最後一行內的所有 textarea
    //        var lastRowTextAreas = lastRow.querySelectorAll("textarea");

    //        if (lastRowTextAreas.length >= 2) {
    //            lastRowTextAreas[0].value = subClassName; // 第一個 textarea
    //            lastRowTextAreas[0].readOnly = true; // 設為唯讀
    //            lastRowTextAreas[1].value = subClassTime; // 第二個 textarea
    //            lastRowTextAreas[1].readOnly = true; // 設為唯讀
    //        }
    //    }

        

        
    //}


    var firstRow = table.rows[1]; // 取得第一行
    var lastRow = table.rows[table.rows.length - 1]; // 取得最後一行

    // 取得第一行內的所有 textarea
    var firstRowTextAreas = firstRow.querySelectorAll("textarea");

    // 檢查第一行是否有值，若沒有則刪除該行
    var isFirstRowEmpty = Array.from(firstRowTextAreas).every(textarea => textarea.value.trim() === "");

    if (isFirstRowEmpty) {
        //table.deleteRow(1); // 刪除第一行
    }


    //var textArea = lastRow.querySelector("textarea"); // 取得最後一列內的 textarea
    //var textValue = textArea ? textArea.value : ""; // 取得值

    if (lastRow) {
        var textAreas = lastRow.querySelectorAll("textarea"); // 取得最後一列內的所有 textarea
        //textAreas[0].value = subClassName; // 第一個 textarea
        //textAreas[1].value = subClassTime; // 第二個 textarea
        if (textAreas.length >= 2) {
            textAreas[0].value = subClassName; // 第一個 textarea
            textAreas[0].readOnly = true; // 設為唯讀
            textAreas[1].value = subClassTime; // 第二個 textarea
            textAreas[1].readOnly = true; // 設為唯讀
        }


        //// 設定系列課程名稱 (只處理第一個符合條件的元素)
        //var txtSubClassName = $('[id$="txtSubClassName"]').first(); // 選擇第一個符合條件的元素
        //if (txtSubClassName.length > 0) { // 檢查元素是否存在
        //    txtSubClassName.closest('td.tg-0pky.table-light').text(subClassName);
        //}

        //// 設定時數 (只處理第一個符合條件的元素)
        //var txtSubClassTime = $('[id$="txtSubClassTime"]').first(); // 選擇第一個符合條件的元素
        //if (txtSubClassTime.length > 0) { // 檢查元素是否存在
        //    txtSubClassTime.closest('td.tg-0pky.table-light').text(subClassTime);
        //}
    }


}




//function addD1Row(subClassName, subClassTime) {
//    debugger;
//    var grid = agent.findGridFromTableName('', 'FRM003_D1'); // 取得BPM明細物件
//    grid.appendBlock(0); // 增加一行明細

//    var table = document.querySelector('table.table-bordered');

//    var lastRow = table.rows[table.rows.length - 1]; // 取得最後一行

//    if (lastRow) {
//        // 設定系列課程名稱

//        $('[id$="txtSubClassName"]').each(function () {
//            var tdElement = $(this).closest('td.tg-0pky.table-light');

//            $(this).closest('td.tg-0pky.table-light').text(subClassName);

   
//        });

//        //var txtSubClassName = lastRow.cells[1].querySelector('input[name="SubClassName"]');
//        //txtSubClassName.value = "test123";
//        //if (txtSubClassName) {
//        //    txtSubClassName.value = subClassName || '';
//        //}

//        // 設定時數
//        $('[id$="txtSubClassTime"]').each(function () {
//            var tdElement = $(this).closest('td.tg-0pky.table-light');

//            $(this).closest('td.tg-0pky.table-light').text(subClassTime);

//        });
//    }

//}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM003_D1'); // 取得BPM明細物件
    var $btn = $(obj); // 取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html()); // 取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1); // 刪除該行資料列

    //calculateTotal(); // 如果需要重新計算總數，取消註解
}
function delEmptyD1() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM003_D1'); // 取得BPM明細物件
    var table = document.querySelector('table.table-bordered');
    var firstRow = table.rows[1]; // 取得第一行
    // 取得第一行內的所有 textarea
    var firstRowTextAreas = firstRow.querySelectorAll("textarea");
        // 檢查第一行是否有值，若沒有則刪除該行
    var isFirstRowEmpty = Array.from(firstRowTextAreas).every(textarea => textarea.value.trim() === "");
    if (isFirstRowEmpty) {
        var no = parseInt($(firstRow).find('td').first().find('span').html()); // 取得 XGridLineNo 編號
        grid.deleteBlocks(no - 1, 1); // 刪除該行資料列
    }

    //if (isFirstRowEmpty) {
    //    //table.deleteRow(1); // 刪除第一行

    //    var no = parseInt($btn.parent().parent().find('td').first().find('span').html()); // 取得XGridLineNo編號
    //    grid.deleteBlocks(no - 1, 1); // 刪除該行資料列
    //}
}



function setD1Value() {

    debugger;
    //$('#tableD1 tbody tr').each(function () {
    //    var courseName = $(this).find('tr td.tg-0pky.table-light').eq(0).text().trim();  // 取得"系列課程名稱"
    //    var classTime = $(this).find('tr td.tg-0pky.table-light').eq(1).text().trim();   // 取得"時數"

    //    // 確保課程名稱和時數不為空
    //    if (courseName && classTime) {
    //        console.log("課程名稱: " + courseName);
    //        console.log("時數: " + classTime);
    //    }
    //});




    $('#tableD1 tbody td.tg-0pky.table-light').each(function () {

        debugger;
        var subClassName = $(this).text();  // 取得系列課程名稱
        //var subClassTime = $(this).next().text();  // 取得時數 (接下來的 td)
        var subClassTime = $(this).parent().find('td').eq(2).text();
        if (subClassName != "") {
            // 例如，可以將資料傳遞給某個函式
            setD1(subClassName, subClassTime);
        }

        
    });

   

    


}
function setD1(subClassName, subClassTime) {
    debugger;
    var SubClassName = subClassName;  // 使用傳入的參數
    var SubClassTime = subClassTime;  // 使用傳入的參數


    var grid = agent.findGridFromTableName('', 'FRM003_D1');
    var index = grid.Blocks.length - 1;

    //grid.appendBlock(0);
    //index++;

    if (index >= 1 && grid.Blocks[0].Eles[1].getValue() != '') {
        for (var i = 0; i < index; i++) {

            grid.Blocks[index].Eles[1].setValue(SubClassName);
            grid.Blocks[index].Eles[2].setValue(SubClassTime);

            //var Aaron = new Person({


            //    cocode: grid.Blocks[i].Eles[1].getValue(),
            //    empno: grid.Blocks[i].Eles[2].getValue(),
            //    empname: grid.Blocks[i].Eles[3].getValue(),
            //    deptno: grid.Blocks[i].Eles[4].getValue(),
            //    deptname: grid.Blocks[i].Eles[5].getValue(),
            //    Amt: grid.Blocks[i].Eles[6].getValue()
            //});
            //AddTempData(Aaron);
        }
    }

    //grid.Blocks[index].Eles[1].setValue(SubClassName);
    //grid.Blocks[index].Eles[2].setValue(SubClassTime);

}

