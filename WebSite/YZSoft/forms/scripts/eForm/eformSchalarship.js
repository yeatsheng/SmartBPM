var formId = "FRMSchalarship";

function applyDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;
    var frmSchalarship = data['FormData']['FRMSchalarship'];
   
    var resultData = TOPCO.ajax('../../Handlers/eFormSchalarship.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRMSchalarship', 'DestinationUserA', resultData.DestinationUserA);

    return true;
}

function approveDoTransaction(data) {
    TOPCO.tempData = data;//固定用法，將區域變數指定給全域，這樣在AJAX呼叫後才指定的到(call by ref)

    if (!validation(data)) return false;

    return true;
}

function checkPermission() {
    if ([''].some(value => $('#hfBpStation').val() == value)) {
        if (
            (new Date()).getMonth() + 1 != 9) {
            TOPCO.OrigAlert(validateMsg['PermissionsErrorDateValue']);//非表單開啟時間(9月1日至9月30日)
            window.open('', '_self').close(); 
            window.close();
        } else if (YZSoft.LoginUser.CoCode != 'A' && YZSoft.LoginUser.CoCode != 'H' && YZSoft.LoginUser.CoCode != 'H01' && YZSoft.LoginUser.CoCode != 'J09' && YZSoft.LoginUser.CoCode != 'M' && YZSoft.LoginUser.CoCode != 'P'){
            TOPCO.OrigAlert(validateMsg['PermissionsError1Value']);//非崇越、建越、建越台中、群越、敏盛、嘉益能源員工無法使用表單
            window.open('', '_self').close();
            window.close();
        } else {
            var APIPostData = { CoCode: YZSoft.LoginUser.CoCode, ApplyEmpNo: YZSoft.LoginUser.Account };
            var dbData = TOPCO.ajax('../../Handlers/eFormSchalarship.ashx?method=GetActuallyHireDate', APIPostData);
            if (dbData.length > 0) {
                var ActuallyHireDate = dbData[0]['ACTUALLYHIREDATE'];
                var DClass = dbData[0]['DCLASS'];
                $('#hfActuallyHireDate').val(ActuallyHireDate);//您申請資格未符合年資滿三年且為正職員工

                if (!(getSeniority(ConvertYYYYMMDD(ActuallyHireDate), ConvertYYYYMMDD(new Date())) > 1094)) {

                    TOPCO.OrigAlert(validateMsg['PermissionsError2Value']);//您申請資格未符合年資滿三年且為正職員工
                    window.open('', '_self').close();
                    window.close();
                }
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
    var frmSchalarship = data['FormData']['FRMSchalarship'];
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    });

    if (frmSchalarship['Department'] == '') {
        msg += (validateMsg['txtDepartmentValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['EmployeeID'] == '') {
        msg += (validateMsg['txtEmployeeIDValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['EmployeeName'] == '') {
        msg += (validateMsg['txtEmployeeNameValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['FirstDayOfWork'] == '') {
        msg += (validateMsg['dtpFirstDayOfWorkValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['SalaryBank'] == '') {
        msg += (validateMsg['txtSalaryBankValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['SalaryAccount'] == '') {
        msg += (validateMsg['txtSalaryAccountValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['Relationship'] == '') {
        msg += (validateMsg['txtRelationshipValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['EligibleApplicantName'] == '') {
        msg += (validateMsg['txtEligibleApplicantNameValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['School'] == '') {
        msg += (validateMsg['txtSchoolValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['SchoolDepartment'] == '') {
        msg += (validateMsg['txtSchoolDepartmentValue'] + '\n');
        result = false;
    }
    if (frmSchalarship['SchoolGrade'] == '') {
        msg += (validateMsg['txtSchoolGradeValue'] + '\n');
        result = false;
    }
    if (files.length == 0) {//附件未上傳或缺漏!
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

    // 检查元素是否存在
    if (elementToHide) {
        // 设置元素的样式为"display: none;"
        elementToHide.style.display = 'none';
        //console.log('Element hidden successfully!');
    } else {
        //console.log('Element not found!');
    }
}

