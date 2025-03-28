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
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();
    
    //if (!validation(data)) return false;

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



    var val22 = $('#txtApplySubsidy input');
    var val23 = $('#txtApplySubsidy input').val();

    return true;
}


function validation(data) {

    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm003 = data['FormData']['FRM003'];

    if (frm003['AttachList'] == '') {
        msg += (validateMsg['AttachListValue'] + '\n');
        result = false;
    }

    var isWorkingDaysCONFIRM = WorkingDaysCONFIRM(frm003['SBuisnessTripDate'], frm003['EBuisnessTripDate']);
    if (isWorkingDaysCONFIRM === false) {
        msg += (validateMsg['isWorkingDaysCONFIRMValue'] + '\n');
        result = false;
    }

    if (frm003['SBuisnessTripDate'] == '') {
        msg += (validateMsg['dptSBuisnessTripDateValue'] + '\n');
        result = false;
    }

    if (frm003['EBuisnessTripDate'] == '') {
        msg += (validateMsg['dtpEBuisnessTripDateValue'] + '\n');
        result = false;
    }
    if (frm003['Area'] == '') {
        msg += (validateMsg['rblAreaIdValue'] + '\n');
        result = false;
    }
    if (frm003['BuisnessTripLocation'] == '') {
        msg += (validateMsg['txtBuisnessTripLocationValue'] + '\n');
        result = false;
    }
    if (frm003['BuisnessTripList'] == '') {
        msg += (validateMsg['txtBuisnessTripListValue'] + '\n');
        result = false;
    }
  

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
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
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    //if (!validation(data)) return false;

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
    //var isOverValue = "";
    //isOverValue = isWorkingDaysGreaterThan5(frm003['SBuisnessTripDate'], frm003['EBuisnessTripDate']);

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

    TOPCO.setFormValue('FRM003', 'AreaName', labelText);

    if (bpStation === "") {
        TOPCO.setFormValue('FRM003', 'DestinationUserB', resultData.cosignusers);
    }

    var val22 = $('#txtApplySubsidy input');
    var val23 = $('#txtApplySubsidy input').val();

    return true;
}

function FinishHandle(tempData) {
    debugger;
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

    }
    else {
        document.getElementById("div_delbtn").style.display = "none";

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
    debugger;
    TOPCO.tempData = e;
    var COCODE = row.COCODE;
    var FORMINSTID = row.FORMINSTID;
    var FOLIO = row.FOLIO;
    var ITEMCLIENT = row.ITEMCLIENT;
    //D1明細
    //var resultDataD1 = TOPCO.ajax('../../Handlers/eForm003.ashx?method=GetAllDateD1&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);
    //var SubClassName = resultDataD1.SubClassName;
    //var SubClassTime = resultDataD1.SubClassTime;





    $.ajax({
        url: '../../Handlers/eForm003.ashx?method=GetAllDateD1&COCODE=' + encodeURIComponent(COCODE) + '&FORMINSTID=' + encodeURIComponent(FORMINSTID),
        type: 'GET',
        dataType: 'json',
        success: function (data) {
            console.log("Response Data:", data);

            if (data.success) {
                console.log("有資料");

                // 清空 tableD1 的資料，保留標題列
                $('#tableD1 tbody').find("tr:gt(0)").remove();

                try {

                    var newRow = `<tr>
                   
                    <td>${data.SubClassName || ''}</td>
                    <td>${data.SubClassTime || ''}</td>
                </tr>`;

                    $('#tableD1 tbody').append(newRow);
                } catch (ex) {
                    console.error("拼接 newRow 錯誤:", ex);
                    alert("拼接表格資料發生錯誤！");
                }
            } else {
                alert('查無資料');
            }




        },
        error: function (xhr) {
            console.error("XHR Error:", xhr);

            let errorMsg = "系統發生錯誤，請聯繫管理員！";
            if (xhr.status === 500) {
                try {
                    let errorData = JSON.parse(xhr.responseText);
                    console.error("Server Error Data:", errorData);
                    errorMsg = errorData.errorMessage || errorMsg;
                } catch (e) {
                    console.error("JSON 解析錯誤:", e);
                }
            }
            alert(errorMsg);
        }
    });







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

    var isDomestic = resultData.Area == "1";
    $('#rblArea_1 input').prop('checked', isDomestic);
    $('#rblArea_2 input').prop('checked', !isDomestic);



    var isClassCategory = resultData.ClassCategory == "S";
    $('#rblClassCategory_1 input').prop('checked', isClassCategory);
    $('#rblClassCategory_2 input').prop('checked', !isClassCategory);
    if (isClassCategory) {

        //隱藏d1
        document.getElementById("div_delbtn").style.display = "none";
    } else {
        document.getElementById("div_delbtn").style.display = "block";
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

}
function formatToThousands(value) {
    debugger;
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

function setAttachLink(val, constructor, dom) {
    debugger;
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