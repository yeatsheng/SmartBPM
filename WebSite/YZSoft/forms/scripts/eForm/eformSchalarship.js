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

function validation(data) {
    debugger;
    var bpStation = $("#hfBpStation").val();
    var msg = '';
    var msgTRUE = '';
    var frmSchalarship = data['FormData']['FRMSchalarship'];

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

    if (msg != '') alert(msg + msgTRUE);

     return msg == '' ;

}




