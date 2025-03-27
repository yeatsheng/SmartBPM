var formId = "FRM044";

//移除附加表單URL出現/NoAuthCommonApi
document.addEventListener("DOMContentLoaded", function () {
    //var links = document.querySelectorAll("a");
    //links.forEach(function (link) {
    //    var href = link.getAttribute("href");
    //    if (href) {
    //        if (href.includes("/NoAuthCommonApi")) {
    //            href = href.replace("/NoAuthCommonApi", "");
    //        }
    //        if (href.includes("WebERP2/tap1-64/")) {
    //            href = href.replace("WebERP2/tap1-64/", "");
    //        }
    //        link.setAttribute("href", href);
    //    }
    //});
});


function DoTransaction(data) {
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;

    var frm044 = data['FormData']['FRM044'];
    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM044', 'DestinationUserA', resultData.DestinationUserA);
    debugger;
    var val1 = $('#atcBackDeptno_xtxt_Value input').val();
    var val2 = $('#hidBackDeptName input').val();

    var val3 = $('#linkAttach input').val();
    var val4 = $('#hidFormUrl input').val();

    frm044['EmpCocode'] = $('#atcEmpCocode_xtxt_Value input').val();
    var atcEmpCocodeNameVal = $('#atcEmpCocode_xtxt_Text input').val();

    frm044['BackDeptno'] = $('#atcBackDeptno_xtxt_Value input').val();

    TOPCO.setFormValue('FRM044', 'BackDeptno', $('#hidBackDeptno input').val());
    TOPCO.setFormValue('FRM044', 'BackDeptName', $('#hidBackDeptName input').val());


    //txtSLeaveDate 2024 / 12 / 10 ~2025 / 02 / 28
    const dateRange = $('#txtSLeaveDate input').val();
    // 分割日期期間
    const [startDateStr, endDateStr] = dateRange.split("~").map(date => date.trim());
    // 轉換為 Date 物件
    const startDate = new Date(startDateStr);
    const endDate = new Date(endDateStr);
    // 確保是有效日期
    if (!isNaN(startDate) && !isNaN(endDate)) {
        // 呼叫 TOPCO.setFormValue 儲存欄位值
        TOPCO.setFormValue('FRM044', 'SLeaveDate', startDate.toISOString());
        TOPCO.setFormValue('FRM044', 'ELeaveDate', endDate.toISOString());
    } else {
        //console.error("日期格式無效！");
    }
    //判斷是否國際管理部人員，如有資料請將IsEligibleEmp寫入Y，若查無資料IsEligibleEmp寫入N
    var loginID = YZSoft.LoginUser.Account;
    var cocode2 = YZSoft.LoginUser.CoCode;

    var Cocode = cocode2 ? cocode2 : "A"; // 如果cocode2为空，使用值"A"
    var resultValue = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetEligibleEmpNo&cocode=' + Cocode + '&empno=' + loginID);
    if (resultValue.result != "") {
        TOPCO.setFormValue('FRM044', 'IsEligibleEmp', resultValue.result);
    }
    else {
        TOPCO.setFormValue('FRM044', 'IsEligibleEmp', 'N');
    }

    var titleFolio = valueText["titleFolioText"];
    var BackDeptName = frm044['BackDeptName'];
    var BackEmpName = frm044['BackEmpName'];
    var newtitle = titleFolio + "（" + BackDeptName + "-" + BackEmpName + "）";
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', newtitle);

    setValue();
    return true;
}


function validation(data) {

    //if (validateMsg === undefined) return true;
    var msg = '';
    var msgTRUE = '';
    var frm044 = data['FormData']['FRM044'];
    frm044['EmpCocode'] = $('#atcEmpCocode_xtxt_Value input').val();
    frm044['BackDeptno'] = $('#atcBackDeptno_xtxt_Value input').val();

    if (frm044['BackDate'] == '') {
        msg += (validateMsg['dtpBackDateValue'] + '\n');
        result = false;
    }

    //if (frm044['CocodeName'] == '') {
    //    msg += (validateMsg['CocodeNameValue'] + '\n');
    //    result = false;
    //}

    if (frm044['AttachList'] == '') {
        msg += (validateMsg['AttachListValue'] + '\n');
        result = false;
    }
    if (frm044['BackDeptno'] == '') {
        msg += (validateMsg['BackDeptnoValue'] + '\n');
        result = false;
    }
    if (frm044['BackDutyType'] == '') {
        msg += (validateMsg['ddlBackDutyTypeValue'] + '\n');
        result = false;
    }

    if (frm044['BackDutyNo'] == '') {
        msg += (validateMsg['ddlBackDutyNoValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg + msgTRUE);

    return msg == '' ;
}

function setValue() {
    debugger;
    var val9 = $('#hidBackDeptName input').val();
    var val8 = $('#hidBackDeptno input').val();
    var val7 = $('#atcBackDeptno_xtxt_Value input').val();
    var val6 = $('#atcEmpCocode_xtxt_Value input').val();
    TOPCO.setFormValue('FRM044', 'EmpCocode', $('#atcEmpCocode_xtxt_Value input').val());
    TOPCO.setFormValue('FRM044', 'CocodeName', $('#atcEmpCocode_txt_Text').val());
    TOPCO.setFormValue('FRM044', 'BackDeptno', $('#hidBackDeptno input').val());
    TOPCO.setFormValue('FRM044', 'BackDeptName', $('#hidBackDeptName input').val());
    
}

function ddlBackDutyTypeChange(val, e, target) { //復職職務類別
    debugger;
    if (val == "") return;

    var cocode2 = $('#hidAuditCoCode input').val();
    var cocode = cocode2 ? cocode2 : "A"; // 如果cocode2为空，使用值"A"
    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDutyNo&COCODE=' + cocode + '&duty_type=' + val);

    if (resultData.success) {
        var ddl = document.getElementById('ext-element-38'); // 獲取<select>復職職稱 //ext-element-36改38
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
        //console.error(resultData.message);
    }

    return true;
}


function ddlBackDutyNoChange(val, e, target) { // 復職職稱
    debugger;
    if (val == "") return;

    // 撈取職等
    var cocode2 = $('#hidAuditCoCode input').val();
    var cocode = cocode2 ? cocode2 : "A"; // 如果 cocode2 為空，使用 "A"
    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDClass&COCODE=' + cocode + '&DUTYNO=' + val);
    var RankValue = resultData.RANK;

    // 獲取 select 元素
    //var selectElement = document.querySelector('#ddlBackDClass select');
    var selectElement = document.querySelector('#ddlBackDClassName select');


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
        
    }

    // 更新隱藏輸入框的值
    $(target).find('input').val($('#ddlBackDutyNo select option:selected').text());
    return true;
}


function hidBackDClassChange(val, e, target) { // 復職職等
    debugger;
    if (val == "") return;


    // 獲取 select 元素
    var selectElement = document.querySelector('#ddlBackDClassName select');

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
    var RANK = gradeMapping(val);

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
    } 

    
    $(target).find('input').val($('#hidBackDClass select option:selected').text());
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
    var FORMINSTID = row.FORMINSTID;
    var SELECTVALUE = row.SELECTVALUE;//原留停表單
    var FOLIO = row.FOLIO;
    var COCODE = row.COCODE;
    var LEAVEDUTYNO = row.LEAVEDUTYNO; //J81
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
    var ITEMCLIENT = row.ITEMCLIENT;

    $('#hidLeaveFormInstID input').val(SELECTVALUE);

/*    $('#hidAuditCoCode input').val(row.COCODE);//給復職職稱使用*/
    // 申請留停期間格式轉換，replace 之前先確認 SLEAVEDATE 和 ELEAVEDATE 是否為 NULL 或 undefined
    var formattedSLEAVEDATE = SLEAVEDATE ? SLEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "") : "";
    var formattedELEAVEDATE = ELEAVEDATE ? ELEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "") : "";


    //var formattedSLEAVEDATE = SLEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "");
    //var formattedELEAVEDATE = ELEAVEDATE.replace(/-/g, "/").replace("T00:00:00", "");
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


    var FormUrlVal = ITEMCLIENT + '?FormStatus=FILED&FormInstSN=' + FORMINSTID + '&cocode=' + COCODE;
    $('#linkAttach input').val(FOLIO);
    $('#hidFormUrl input').val(FormUrlVal);

    //$('#atcEmpCocode_txt_Text').val(COCODE);
    //$('#atcEmpCocode_txt_Value').val(COCODE);



    //組合復職部門
    var BackDeptno = "(" + (LEAVEDEPTNO || "") + ")" + (LEAVEDEPTNAME || "");
    $('#atcBackDeptno_txt_Text').val(BackDeptno);

    $('#atcBackDeptno_xtxt_Value input').val(LEAVEDEPTNO || "");
    $('#hidBackDeptName input').val(LEAVEDEPTNAME || "");
    $('#hidBackDeptno input').val(LEAVEDEPTNO || "");


    //var BackDeptno = "(" + LEAVEDEPTNO + ")" + LEAVEDEPTNAME
    //$('#atcBackDeptno_txt_Text').val(BackDeptno);
    ////$('#atcBackDeptno_txt_Value').val(BackDeptno);
    ////$('#atcBackDeptno input').val(BackDeptno);//塞到atc，但這樣的寫法會讓BackDeptno儲存中文值
    //$('#atcBackDeptno_xtxt_Value input').val(LEAVEDEPTNO);
    //$('#hidBackDeptName input').val(LEAVEDEPTNAME);
    //$('#hidBackDeptno input').val(LEAVEDEPTNO);

    var resultData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetCOABBV&COCODE=' + COCODE);
    $('#atcEmpCocode_xtxt_Value input').val(resultData.COCODE);
    $('#atcEmpCocode_txt_Text').val(resultData.COABBV);


    //復職職務類別 使用LEAVEDUTYNO去dcd004$master取得duty_type
    var dutyNo = LEAVEDUTYNO || "00";  // 如果 LEAVEDUTYNO 為 NULL 或 undefined，則設置為空字符串
    var resultDutyTypeData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDutyType&COCODE=' + COCODE + '&DUTYNO=' + dutyNo);

    //var resultDutyTypeData = TOPCO.ajax('../../Handlers/eForm044.ashx?method=GetBackDutyType&COCODE=' + COCODE + '&DUTYNO=' + LEAVEDUTYNO); 
    //if (resultDutyTypeData.success && resultDutyTypeData.data && resultDutyTypeData.data.length > 0)
    if (resultDutyTypeData && resultDutyTypeData.success && resultDutyTypeData.data && resultDutyTypeData.data.length > 0)
    {
        var dutyType = resultDutyTypeData.data[0].DUTY_TYPE; // 提取 DDTY_TYPE 的值
        //var ddlBackDutyType = document.getElementById('ext-element-38');
        var $ddlBackDutyType = $('#ext-element-36'); //element-34
        if ($ddlBackDutyType.length) {
            $ddlBackDutyType.val(dutyType); // 設置值為 1
            var selectedText = $ddlBackDutyType.find('option:selected').text();//中文
            //console.log("選擇的文字是：" + selectedText); // 顯示選擇的文字

            // 顯示在畫面上，例如設置到輸入框
            //$('#ext-element-35').val(selectedText);
        } 
    }


    //復職職稱
    $('#hidBackDutyName input').val(LEAVEDUTYSCRIPT);//name
    $('#hidBackDutyName').hide();
    var BackDutyVal = LEAVEDUTYNO + "-" + LEAVEDUTYSCRIPT; // 构造值
    var $SelectddlBackDuty = $('#ddlBackDutyNo select'); // 选择 select 元素

    // 清空 select 元素并动态添加一个新选项
    $SelectddlBackDuty.empty();
    $SelectddlBackDuty.append($('<option>', {
        value: LEAVEDUTYNO, // 设置选项的值
        text: BackDutyVal   // 设置选项的显示文本
    }));
    // 设置新选项为选中状态
    //$SelectddlBackDuty.val(BackDutyVal);

    //復職職等
    let $SELBackDClass = $('#ddlBackDClassName select');
    if ($SELBackDClass.find(`option[value='${jobGrade}']`).length === 0) {
        // 动态添加选项
        $SELBackDClass.append(new Option(jobGrade, jobGrade));
    }
    // 设置选中的值
    $SELBackDClass.val(jobGrade);
    $('#hidBackDClass input').val(LEAVEDCLASS);//name
    $('#hidBackDClass').hide();
    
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


function ApproveBackDClassVal(val, e, target) { // 復職職稱
    debugger;
    if (val == "") return;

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

    // 獲取對應的職等名稱
    var rank = gradeMapping(val);

    // 更新 lblBackDClass 的顯示文字
    var lblElement = document.getElementById("lblBackDClass");
    if (lblElement) {
        lblElement.querySelector(".yz-xform-field-label").innerText = rank; // 更新顯示的文字
    }
    //return true;

}
function txtHireDateChange(val, e, target) {

    var formatDate = "";

    if (val) {
        // 將輸入的日期字串轉換為 Date 物件
        var date = new Date(val);

        // 檢查日期是否有效
        if (!isNaN(date.getTime())) {
            // 格式化為 yyyy/MM/dd
            var year = date.getFullYear();
            var month = String(date.getMonth() + 1).padStart(2, '0'); // 月份需要+1
            var day = String(date.getDate()).padStart(2, '0');
            formatDate = `${year}/${month}/${day}`;
        } else {
            console.error("無效的日期格式");
        }
    } else {
        console.warn("val 為空");
    }

    // 設定格式化的日期到輸入框
    $('#txtHireDate input').val(formatDate);
    return false;
}
function rangeDateChange(val1, e, target) {
    debugger;

    // 取得 `#hidELeaveDate` 的值
    var val2 = $('#hidELeaveDate input').val();

    function formatDate(val) {
        if (!val) {
            console.warn("val 為空");
            return "";
        }

        // 提取日期部分，例如 "2025-02-28"
        var datePart = val.split(" ")[0];

        // 將日期轉換為標準格式
        var date = new Date(datePart);

        if (!isNaN(date.getTime())) {
            var year = date.getFullYear();
            var month = String(date.getMonth() + 1).padStart(2, '0'); // 月份需要 +1
            var day = String(date.getDate()).padStart(2, '0');
            return `${year}/${month}/${day}`;
        } else {
            console.error("無效的日期格式");
            return "";
        }
    }

    // 格式化兩個日期
    var formatDate1 = formatDate(val1);
    var formatDate2 = formatDate(val2);

    // 合併範圍值
    var rangVal = formatDate1 + "~" + formatDate2;

    // 設置範圍值到輸入框
    $('#txtSLeaveDate input').val(rangVal);

    return false;
}
function sendHR() {
    debugger;
    var tid = $("#hfDataTid").val();

    if (tid != "" && tid != undefined) {
        var pid = $("#hfDataPid").val();
        param = "&pid=" + pid + "&tid=" + tid;

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm044.ashx?method=SendRemindEmail' + param,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);

                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
}

