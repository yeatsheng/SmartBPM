var formId = "FRM222";

function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;
    var frm222 = data['FormData']['FRM222'];
   
    var resultData = TOPCO.ajax('../../Handlers/eForm222.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM222', 'DestinationUserA', resultData.DestinationUserA);

    return true;
}

function approveDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;

    return true;
}

function checkCompany(companies, cocode) {
    for (const c of companies) {
        if (c === cocode) {
            return true;
        }
    }
    return false;
}

function checkPermission() {
    if ([''].some(value => $('#hfBpStation').val() == value)) {
        debugger;
        var r1Info = TOPCO.ajax('../../Handlers/eForm222.ashx?method=GetRecordInfo');
        var validCompanies = '';     // 目前設定為A,H,H01,J09,M,P
        var validSeniority = '';     // 目前設定為3年(1095日)
        var validSegment = '';       // 目前設定為9月
        for (let i = 0; i < r1Info.length; i++) { // 依申請人公司號查詢公司個別獎學金申請資格
            if (r1Info[i]['GroupName'].trim() === YZSoft.LoginUser.CoCode) {
                validCompanies = r1Info[i]['GroupName'].trim();
                validSeniority = r1Info[i]['Seniority']; 
                validSegment = r1Info[i]['ApplySegment'];
            }
        }
        debugger;
        if (validCompanies === '') {                                        //非崇越、建越、建越台中、群越、敏盛、嘉益能源員工無法使用表單
            TOPCO.OrigAlert(validateMsg['PermissionsError1Value']);
            window.open('', '_self').close();
            window.close();
        } else if ((new Date()).getMonth() + 1 != validSegment) {           //非表單開啟時間(9月1日至9月30日)
            TOPCO.OrigAlert(validateMsg['PermissionsErrorDateValue']);
            window.open('', '_self').close(); 
            window.close();
        } else {
            debugger;
            var APIPostData = { CoCode: YZSoft.LoginUser.CoCode, ApplyEmpNo: YZSoft.LoginUser.Account };
            var dbData = TOPCO.ajax('../../Handlers/eForm222.ashx?method=GetActuallyHireDate', APIPostData);
            if (dbData.length > 0) {
                var ActuallyHireDate = dbData[0]['ACTUALLYHIREDATE'];
                var DClass = dbData[0]['DCLASS'];
                $('#hfActuallyHireDate').val(ActuallyHireDate);

                if (!(getSeniority(ConvertYYYYMMDD(ActuallyHireDate), ConvertYYYYMMDD(new Date())) >= validSeniority)) {    //申請資格未符合年資滿三年且為正職員工
                    TOPCO.OrigAlert(validateMsg['PermissionsError2Value']);
                    window.open('', '_self').close();
                    window.close();
                }
                // 自動填入部門、姓名、工號、到職日期
                $('#lblDepartment div').text(YZSoft.LoginUser.UserDeptFullName);
                $('#lblEmployeeName').text(YZSoft.LoginUser.UserName);
                $('#lblEmployeeID').text(YZSoft.LoginUser.Account);
                $('#lblFirstDayOfWork').text(ActuallyHireDate);
            }
        }
    }
}

//計算年資的JS函式
function getSeniority(date1, date2) {
    const date1utc = Date.UTC(date1.getFullYear(), date1.getMonth(), date1.getDate());
    const date2utc = Date.UTC(date2.getFullYear(), date2.getMonth(), date2.getDate());
    day = 1000 * 60 * 60 * 24;
    var differenceDay = (date2utc - date1utc) / day;
    return differenceDay;// 365;
}

//轉換日期yyyyMMdd
//return yyyy/MM/dd Date
function ConvertYYYYMMDD(date) {
    date = new Date(date);
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return new Date(year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day));

}

function validation(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    var msg = '';
    var msgTRUE = '';
    var frm222 = data['FormData']['FRM222'];
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    });

    if (frm222['SalaryBank'] == '') {
        msg += (validateMsg['txtSalaryBankValue'] + '\n');
        result = false;
    }
    if (frm222['SalaryAccount'] == '') {
        msg += (validateMsg['txtSalaryAccountValue'] + '\n');
        result = false;
    }
    if (frm222['Relationship'] == '') {
        msg += (validateMsg['txtRelationshipValue'] + '\n');
        result = false;
    }
    if (frm222['EligibleApplicantName'] == '') {
        msg += (validateMsg['txtEligibleApplicantNameValue'] + '\n');
        result = false;
    }
    if (frm222['School'] == '') {
        msg += (validateMsg['txtSchoolValue'] + '\n');
        result = false;
    }
    if (frm222['SchoolDepartment'] == '') {
        msg += (validateMsg['txtSchoolDepartmentValue'] + '\n');
        result = false;
    }
    if (frm222['SchoolGrade'] == '') {
        msg += (validateMsg['txtSchoolGradeValue'] + '\n');
        result = false;
    }
    if (files.length == 1) {//附件未上傳或缺漏!
        msg += (validateMsg['uceFormFileUploadValue'] + '\n');
        result = false;
        $('#divFormFileUpload .Title').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg + msgTRUE);
     return msg == '' ;
}


window.onload = function () {
    var ddlPriority = document.getElementById('ext-element-6');
    if (ddlPriority !== null) {
        ddlPriority.disabled = true;
    }

    // 找到所有包含 "附加檔案" 的元素
    const elements = document.querySelectorAll('.col-2.Title.bg-gray');
    const targetText = '附加檔案';
    elements.forEach(element => {
        if (element.textContent.trim() === targetText) {
            // 創建一個包含星號 "*" 的 span 元素
            const starSpan = document.createElement('span');
            starSpan.textContent = '*';
            starSpan.style.color = 'red';
            // 插入 span 元素到元素的開頭
            element.insertBefore(starSpan, element.firstChild);
        }
    });
    // 簽核不顯示刪除附加檔案的按鈕
    var elementToHide = document.querySelector('span.del.yz-xform-field-notprint');

    if (elementToHide) {
        elementToHide.style.display = 'none';
    }
}

