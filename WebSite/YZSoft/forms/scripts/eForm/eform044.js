var formId = "FRM044";
$(document).ready(function () { 
    TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return DoTransaction(data);
    }
    
    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
        return DoTransaction(data);
    }
});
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

////ERR
//document.addEventListener("DOMContentLoaded", function () {
//    var links = document.querySelectorAll("a.yz-xform-field-hyperlink"); // 选择具有特定类名的链接
//    links.forEach(function (link) {
//        var href = link.getAttribute("href");
//        if (href) {
//            //去掉 "eForm/HR/" 之前的部分，除非包含 "portal.topco-global.com"
//            href = href.replace(/^(?!https:\/\/portal\.topco-global\.com).*?(eForm\/HR\/)/, '$1');
//            var formInstSN = link.textContent.trim();
//            href = href.replace(/(FormInstSN=)[^&]+/, `$1${formInstSN}`);
//            link.setAttribute("href", href);
//        }
//    });
//});



function DoTransaction(data) {
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;

    var radioElements = document.querySelectorAll('input[type="radio"][name="rblAreaId"]');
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

    var frm044 = data['FormData']['FRM044'];
    var isOverValue = "";
    isOverValue = isWorkingDaysGreaterThan5(frm044['SBuisnessTripDate'], frm044['EBuisnessTripDate']);

    if (isOverValue === true) {//後續再開啟
        //var starS = frm044['SBuisnessTripDate'];
        //starS = starS.split(' ')[0];
        //var starE = frm044['EBuisnessTripDate'];
        //starE = starE.split(' ')[0];
        //var msgTRUE = (validateMsg['starS'] + starS + validateMsg['starE'] + starE + validateMsg['isOverValue'] + '\n');

        //var isConfirm = confirm(msgTRUE);
        //if (!isConfirm) return false;
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM044', 'DestinationUserA', resultData.DestinationUserA);
    
    TOPCO.setFormValue('FRM044', 'Area', labelText);

    if (bpStation === "") {
        TOPCO.setFormValue('FRM044', 'DestinationUserB', resultData.cosignusers);
    }


    return true;
}


function validation(data) {

    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm044 = data['FormData']['FRM044'];

    if (frm044['AttachList'] == '') {
        msg += (validateMsg['AttachListValue'] + '\n');
        result = false;
    }

    var isWorkingDaysCONFIRM = WorkingDaysCONFIRM(frm044['SBuisnessTripDate'], frm044['EBuisnessTripDate']);
    if (isWorkingDaysCONFIRM === false) {
        msg += (validateMsg['isWorkingDaysCONFIRMValue'] + '\n');
        result = false;
    }

    if (frm044['SBuisnessTripDate'] == '') {
        msg += (validateMsg['dptSBuisnessTripDateValue'] + '\n');
        result = false;
    }

    if (frm044['EBuisnessTripDate'] == '') {
        msg += (validateMsg['dtpEBuisnessTripDateValue'] + '\n');
        result = false;
    }
    if (frm044['AreaId'] == '') {
        msg += (validateMsg['rblAreaIdValue'] + '\n');
        result = false;
    }
    if (frm044['BuisnessTripLocation'] == '') {
        msg += (validateMsg['txtBuisnessTripLocationValue'] + '\n');
        result = false;
    }
    if (frm044['BuisnessTripList'] == '') {
        msg += (validateMsg['txtBuisnessTripListValue'] + '\n');
        result = false;
    }
  

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}

function genBuisnessTripDate(val, stre, el) {

    var sDate = $('#hidSBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEBuisnessTripDate input').val().substring(0, 10).replace(/-/g, '/');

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


//function ddlBackDutyTypeChange(val, e, target) {//復職職務類別
//    debugger;
//    //取得cocode
//    var cocode = $('#atcEmpCocode_xtxt_Value input').val;
//    var cocode1 = document.getElementById('atcEmpCocode_txt_Value').value;
//    var cocode2 = "A";
//    var cocode3 = $('#atcEmpCocode input').val;


//    //var element = document.getElementById('atcEmpCocode_txt_Value').val();
//    //var cocode = element.value;
//    //if (!cocode) {
//    //    return; // 終止函數執行
//    //}

//    //復職職稱的DUTYTYPE就是復職職務類別的VALUE
//    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDutyNo&COCODE=' + cocode2 +'&isactive=' + val);
//    $('#ddlBackDutyNo input').val(resultData.DUTYNO);


//    //$('#atcEmpCocode_txt_Text').val(resultData.COABBV);
//    //ddlBackDutyNo


//    $(target).find('input').val($('#ddlBackDutyType select option:selected').text());
//    return true;
//}

function ddlBackDutyTypeChange(val, e, target) { //復職職務類別
    debugger;
    if (val == "") return;

    var cocode2 = $('#hidAuditCoCode input').val();
    var cocode = cocode2 ? cocode2 : "A"; // 如果cocode2为空，使用值"A"
    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDutyNo&COCODE=' + cocode + '&duty_type=' + val);

    if (resultData.success) {
        var ddl = document.getElementById('ext-element-36'); // 獲取<select>復職職稱
        ddl.innerHTML = ''; // 清空選單
        // 新增一個空白選項
        var emptyOption = document.createElement('option');
        emptyOption.value = ''; // 空值
        emptyOption.text = ''; // 空文字
        ddl.appendChild(emptyOption);
        // 動態新增選項
        resultData.data.forEach(function (item) {
            var option = document.createElement('option');
            option.value = item.DUTYNO;
            option.text = item.NEWTYPE;
            ddl.appendChild(option);
        });
    } else {
        console.error(resultData.message);
    }

    return true;
}


//function ddlBackDutyNoChange(val, e, target) {//復職職稱
//    debugger;
//    if (val == "") return;
//    //撈取職等
//    var cocode2 = $('#hidAuditCoCode input').val();
//    var cocode = cocode2 ? cocode2 : "A"; // 如果cocode2为空，使用值"A"
//    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDClass&COCODE=' + cocode + '&DUTYNO=' + val);
//    var RankValue = resultData.RANK;
//    // 獲取 select 元素
//    var selectElement = document.querySelector('#ddlBackDClass select');

//    // 定義數字到中文職等的對應關係
//    var chineseNumbers = [
//        "一", "二", "三", "四", "五", "六", "七", "八", "九",
//        "十", "十一", "十二", "十三", "十四", "十五", "十六",
//        "十七", "十八", "十九"
//    ];
//    var gradeMapping = function (leavedClass) {
//        var num = parseInt(leavedClass, 10); // 將字串轉換為數字
//        if (num >= 1 && num <= 19) {
//            return chineseNumbers[num - 1] + "職等"; // 對應中文數字並加上 "職等"
//        } else {
//            return "零職等"; // 超出範圍時的處理
//        }
//    };

//    // 取得對應的職等
//    var RANK = gradeMapping(RankValue);



//    // 檢查元素是否存在
//    if (selectElement) {
//        // 創建 "請選擇" 的選項
//        var option = document.createElement('option');
//        option.value = ''; // 設置為空值
//        option.textContent = RANK; // 設置顯示的文本
//        option.selected = true; // 設置為預設選項

//        // 將選項添加到 select 中
//        selectElement.appendChild(option);
//    } else {
//        console.error('未找到 ID 為 ddlBackDClass 的 select 元素');
//    }

//    //var selectedOption = $('#ddlBackDClass select option:selected');
//    //var BackDClass = selectedOption.val(); // 取得選中的值 (value)
//    //var BackDClassText = selectedOption.text();
//    //var BackDClassText = RankValue;

//    //ddlBackDClass

//    $(target).find('input').val($('#ddlBackDutyNo select option:selected').text());
//    return true;
//}

//復職公司別

function ddlBackDutyNoChange(val, e, target) { // 復職職稱
    debugger;
    if (val == "") return;

    // 撈取職等
    var cocode2 = $('#hidAuditCoCode input').val();
    var cocode = cocode2 ? cocode2 : "A"; // 如果 cocode2 為空，使用 "A"
    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDClass&COCODE=' + cocode + '&DUTYNO=' + val);
    var RankValue = resultData.RANK;

    // 獲取 select 元素
    var selectElement = document.querySelector('#ddlBackDClass select');

    // 定義數字到中文職等的對應關係
    var chineseNumbers = [
        "一", "二", "三", "四", "五", "六", "七", "八", "九",
        "十", "十一", "十二", "十三", "十四", "十五", "十六",
        "十七", "十八", "十九"
    ];
    var gradeMapping = function (leavedClass) {
        var num = parseInt(leavedClass, 10); // 將字串轉換為數字
        if (num >= 1 && num <= 19) {
            return chineseNumbers[num - 1] + "職等"; // 對應中文數字並加上 "職等"
        } else {
            return "零職等"; // 超出範圍時的處理
        }
    };

    // 取得對應的職等
    var RANK = gradeMapping(RankValue);

    // 確保元素存在
    if (selectElement) {
        // **清空下拉選單的選項**
        selectElement.innerHTML = "";

        // **添加預設選項**
        var defaultOption = document.createElement('option');
        defaultOption.value = ''; // 設置為空值
        defaultOption.textContent = "請選擇"; // 設置顯示的文本
        selectElement.appendChild(defaultOption);

        // **動態添加所有職等選項**
        for (let i = 0; i <= 14; i++) { // 根據需求調整範圍
            var option = document.createElement('option');
            option.value = i.toString(); // 設置值為數字字串
            option.textContent = (i === 0 ? "零" : chineseNumbers[i - 1]) + "職等";
            if (option.textContent === RANK) {
                option.selected = true; // 預設選中動態撈取的職等
            }
            selectElement.appendChild(option);
        }
    } else {
        console.error('未找到 ID 為 ddlBackDClass 的 select 元素');
    }

    // 更新隱藏輸入框的值
    $(target).find('input').val($('#ddlBackDutyNo select option:selected').text());
    return true;
}

function atcSelectCocodeOnChange(e, row, text) {
    var cocode = row.COCODE;
    var $hfCacheName = $('#hfAcSelectCocodeCacheName');

    if (cocode == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm049.ashx?DateFormat=text&method=GetAcEmp&CoCode=' + cocode,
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
}

//附加表單
function atcAttachListOnChange(e, row, text) {
    debugger;

    //切換人員塞入值
    var EMPNO = row.EMPNO;
    var EMPNAMEC = row.EMPNAMEC;

    var FOLIO = row.FOLIO;
    var COCODE = row.COCODE;
    var LEAVEDUTYSCRIPT = row.LEAVEDUTYSCRIPT;//職稱 "資深經理"
    var LEAVEDCLASS = row.LEAVEDCLASS;//職等 "08"
    var HIREDATE = row.HIREDATE;//到職日期
    var formattedHIREDATE = HIREDATE.replace(/-/g, "/").replace("T00:00:00", "");
    var SLEAVEDATE = row.SLEAVEDATE;//"2024-12-10T00:00:00"
    var ELEAVEDATE = row.ELEAVEDATE;//"2025-02-28T00:00:00"
    var LEAVESCRIPT = row.LEAVESCRIPT;//原因說明
    var ACCOUNTRESERVED = row.ACCOUNTRESERVED;//留職其他事項
    var LEAVESRESERVED = row.LEAVESRESERVED;//留職其他事項
    var LEAVEDEPTNO = row.LEAVEDEPTNO;//00252
    var LEAVEDEPTNAME = row.LEAVEDEPTNAME;//應用系統部

/*    $('#hidAuditCoCode input').val(row.COCODE);//給復職職稱使用*/
    // 申請留停期間格式轉換
    var formattedSLEAVEDATE = SLEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "");
    var formattedELEAVEDATE = ELEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "");
    // 組合為起迄日期期間
    var DatePeriod = formattedSLEAVEDATE + " ~ " + formattedELEAVEDATE;
    
    
    // 定義數字到中文職等的對應關係
    var chineseNumbers = [
        "一", "二", "三", "四", "五", "六", "七", "八", "九",
        "十", "十一", "十二", "十三", "十四", "十五", "十六",
        "十七", "十八", "十九"
    ];
    var gradeMapping = function (leavedClass) {
        var num = parseInt(leavedClass, 10); // 將字串轉換為數字
        if (num >= 1 && num <= 19) {
            return chineseNumbers[num - 1] + "職等"; // 對應中文數字並加上 "職等"
        } else {
            return "零職等"; // 超出範圍時的處理
        }
    };

    // 取得對應的職等
    var jobGrade = gradeMapping(LEAVEDCLASS);


    var AccountReservedradioButton1 = document.querySelector('input[name="rblAccountReserved"][value="0"]');
    var AccountReservedradioButton2 = document.querySelector('input[name="rblAccountReserved"][value="1"]');
    if (ACCOUNTRESERVED == "0") {
        AccountReservedradioButton1.checked = true; //“否”
    } else if (ACCOUNTRESERVED == "1") {
        AccountReservedradioButton2.checked = true; //“是”
    }

    var LeavesReservedradioButton1 = document.querySelector('input[name="rblLeavesReserved"][value="0"]');
    var LeavesReservedradioButton2 = document.querySelector('input[name="rblLeavesReserved"][value="1"]');
    if (LEAVESRESERVED == "0") {
        LeavesReservedradioButton1.checked = true; //“否”
    } else if (LEAVESRESERVED == "1") {
        LeavesReservedradioButton2.checked = true; //“是”
    }

    $('#txtBackEmpName input').val(EMPNAMEC);
    $('#txtBackEmpno input').val(EMPNO);
    $('#txtLeaveDutyScript input').val(LEAVEDUTYSCRIPT);
    $('#txtLeaveDClass input').val(jobGrade);
    $('#txtHireDate input').val(formattedHIREDATE);
    $('#txtSLeaveDate input').val(DatePeriod);//格式要處理

    $('#txtLeaveScript input').val(LEAVESCRIPT);//原因說明
    $('#rblAccountReserved input').val(ACCOUNTRESERVED);
    $('#rblLEAVESRESERVED input').val(LEAVESRESERVED);

    //$('#atcEmpCocode_txt_Text').val(COCODE);
    //$('#atcEmpCocode_txt_Value').val(COCODE);



    //組合復職部門
    var BackDeptno = "(" + LEAVEDEPTNO + ")" + LEAVEDEPTNAME
    $('#atcBackDeptno_txt_Text').val(BackDeptno);
    //$('#atcBackDeptno_txt_Value').val(BackDeptno);
    //$('#atcBackDeptno input').val(BackDeptno);//塞到atc，但這樣的寫法會讓BackDeptno儲存中文值

    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetCOABBV&COCODE=' + COCODE);
    $('#atcEmpCocode_xtxt_Value input').val(resultData.COCODE);
    $('#atcEmpCocode_txt_Text').val(resultData.COABBV);

    
}


function atcAttachListOnChange1(e, row, text) {
    debugger;
    TOPCO.tempData = e;
    var COCODE = row.COCODE;
    var FORMINSTID = row.FORMINSTID;
    var FOLIO = row.FOLIO;
    var ITEMCLIENT = row.ITEMCLIENT;

    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetSDate&COCODE=' + COCODE + '&FORMINSTID=' + FORMINSTID);
    var isDomestic = resultData.AreaId == "1";
    $('#rblAreaId_1 input').prop('checked', isDomestic);
    $('#rblAreaId_2 input').prop('checked', !isDomestic);

    //$('#rblAreaId_1 input').prop('disabled', true).parent().addClass('disabled');
    //$('#rblAreaId_2 input').prop('disabled', true).parent().addClass('disabled');

    var SBuisnessTripDateValue = resultData.SbookingDate;
    var EBuisnessTripDateValue = resultData.EbookingDate;

    var formatSDate = formatTripDate(SBuisnessTripDateValue);
    var formatEDate = formatTripDate(EBuisnessTripDateValue);

    $('#dtpSBuisnessTripDate input').val(formatSDate);
    $('#dtpEBuisnessTripDate input').val(formatEDate);

    //新增URL塞到hidFormUrl欄位 EXE格式 /eForm/HR/eForm/eform028_v1_approve.aspx?FormStatus=FILED&FormInstSN=028.11.360&cocode=A
    // FORMINSTID 028.11.360
    //FOLIO 2024-07-18 15:43:55 陳藝中::出差申請表
    //ITEMCLIENT /eForm/HR/eForm/eform028_v1_approve.aspx?FormStatus=FILED&FormInstSN=028.11.360&cocode=A
    $('#hidFormUrl input').val(ITEMCLIENT);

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

function AreaIdValueChange(val, e, target) {

    // 获取所有的radio元素
    const radioElements = document.querySelectorAll('input[type="radio"][name="rblAreaId"]');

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