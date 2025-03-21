function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm123.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM123', key, val);
    }
    if ($('#hidBpStation').val() === '' || $('#hidBpStation').val() === 'A') {
        TOPCO.setFormValue('FRM123', 'RecomDeptName', $('#lblRecomDeptName span').text());
        TOPCO.setFormValue('FRM123', 'NewCoCodeName', $('#lblNewCoCodeName span').text());
        TOPCO.setFormValue('FRM123', 'NewDeptName', $('#lblNewDeptName span').text());
        TOPCO.setFormValue('FRM123', 'NewHireDate', $('#lblNewHireDate span').text());
        TOPCO.setFormValue('FRM123', 'NewEduName', $('#lblNewEduName span').text());
        TOPCO.setFormValue('FRM123', 'NewDutyName', $('#lblNewDutyName span').text());
        TOPCO.setFormValue('FRM123', 'NewLeaderName', $('#lblNewLeaderName span').text());
        TOPCO.setFormValue('FRM123', 'RecomTypeName', $('#ddlRecomType select :selected').text());
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio').text() + ':(' + data['FormData']['APP_EFORM_COMMON']['Cocode'] + ')' + data['FormData']['FRM123']['RecomEmpName'] + '(' + data['FormData']['FRM123']['RecomEmpNo'] + ')推薦' + '(' + data['FormData']['FRM123']['NewCoCode'] + ')' + data['FormData']['FRM123']['NewEmpName'] + '(' + data['FormData']['FRM123']['NewEmpNo'] + ')-' + data['FormData']['FRM123']['RecomClassName']);
    }

    return true;
}
function validation(data) {
    var msg = '';
    var frm123 = data['FormData']['FRM123'];
    $("div[id=lblRecomEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblNewEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblRecomTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblRecomClassTitle]").find('span').removeClass('font-red');
    $("div[id=lblRecomAmtTitle]").find('span').removeClass('font-red');
    if (frm123['RecomEmpNo'] == '') {
        msg += (validateMsg['RecomEmpValue'] + '\n');
        result = false;
        $("div[id=lblRecomEmpTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm123['NewEmpNo'] == '') {
        msg += (validateMsg['NewEmpValue'] + '\n');
        result = false;
        $("div[id=lblNewEmpTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm123['RecomType'] == '') {
        msg += (validateMsg['RecomTypeValue'] + '\n');
        result = false;
        $("div[id=lblRecomTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm123['RecomClass'] == '') {
        msg += (validateMsg['RecomClassValue'] + '\n');
        result = false;
        $("div[id=lblRecomClassTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm123['RecomAmt'] !== '') {
        if (isNaN(frm123['RecomAmt']) == true) {
            msg += (validateMsg['RecomAmtIsNaNValue'] + '\n');
            result = false;
            $("div[id=lblRecomAmtTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#txtRecomAmt input').val('');
            return false;
        }
        else {
            if (frm123['RecomAmt'] < 1) {
                msg += (validateMsg['RecomAmtErrorValue'] + '\n');
                result = false;
                $("div[id=lblRecomAmtTitle]").find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }
    }
    else {
        if (frm123['RecomAmt'] < 1) {
            msg += (validateMsg['RecomAmtErrorValue'] + '\n');
            result = false;
            $("div[id=lblRecomAmtTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function atcRecomEmpOnChange(e, row, text) {
    if (row === undefined || row === '') {
        $('#lblRecomDeptName span').text('');
        return;
    } 
    $('#lblRecomDeptName span').text(row.DEPTABBV);
    $('#hidRecomEmpName input').val(row.EMPNAMEC);
    $('#hidlRecomDeptNo input').val(row.DEPTNO);
}
function atcNewEmpOnChange(e, row, text, newcocode, newempno) {
    var cocode = '';
    var empno = '';
    if (row !== undefined && row !== '') {
        cocode = row.COCODE;
        empno = row.EMPNO;
        $('#hidNewEmpName input').val(row.EMPNAMEC);
        $('#hidNewDeptNo input').val(row.DEPTNO);
        $('#ddlRecomClass select').val('');
        $('#txtRecomAmt input').val('');
    }
    else {
        cocode = newcocode;
        empno = newempno;
    }
    if (empno === undefined || empno === '') return;
    $('#hidNewCoCode input').val(cocode);
    GetHighEducation(empno);
    var data = TOPCO.ajax('../../Handlers/eForm123.ashx?method=getTSC&EmpNo=' + empno);
    var result = data[0]['string'][1]['diffgr:diffgram']['NewDataSet']['EmployeeData'];
    var coabbv = result['DirectDeptShortName'];
    var deptname = result['DepartmentShortName'];
    var position = result['PositionName'];
    var leader = result['DirectorCode'];
    var leadername = result['DirectorCnName'];
    var dclass = result['Grade'];
    var hiredate = formatInputDate(new Date(result['Date']));
    var soprole = result['sop_role'];
    $('#lblNewCoCodeName span').text(coabbv);
    $('#lblNewDeptName span').text(deptname);
    $('#lblNewDutyName span').text(position);
    $('#hidNewLeaderNo input').val(leader);
    $('#lblNewLeaderName span').text(leadername);
    $('#lblNewDClass span').text(dclass);
    $('#lblNewHireDate span').text(hiredate);
    GetRecomType(cocode, soprole);

    if (cocode === 'A') {
        $('#divA').show();
        $('#divJXX').hide();
        $('#divA01').hide();
        $('#divH').hide();
        $('#divJ23').hide();
    }
    else {
        $('#divA').hide();
        if (cocode === 'J07' || cocode === 'J10' || cocode === 'J17') {
            $('#divJXX').show();
        }
        if (cocode === 'A01' || cocode === 'J18')
            $('#divA01').show();
        if (cocode === 'H' || cocode === 'H01')
            $('#divH').show();
        if (cocode === 'J23')
            $('#divJ23').show();
    }
}
function GetHighEducation(empno) {
    var data = TOPCO.ajax('../../Handlers/eForm123.ashx?method=getHighEducation&EmpNo=' + empno);
    var result = data[0]['string'][1]['Result'];
    var education = result['Education'];
    var educationschool = result['EducationSchool'];
    var major = result['Major'];
    $('#lblNewEduName span').text('(' + education + ') ' + educationschool + ' ' + major);
}
function GetRecomType(cocode, soprole) {
    $('#ddlRecomType select').empty();
    if (soprole === undefined || soprole === '') {
        if (cocode === 'H' || cocode === 'H01') {
            $('#ddlRecomType select').append($('<option>').val('3').text(validateMsg['RecomType3']));
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomType4']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
        }
        else if (cocode === 'J23') {
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomType4']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
        }
        else {
            $('#ddlRecomType select').append($('<option>').val('3').text(validateMsg['RecomTypeA3']));
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomTypeA4']));
            $('#ddlRecomType select').append($('<option>').val('5').text(validateMsg['RecomTypeA5']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
        }
    }
    else {
        var business = ['001', '004', '005', '006']; //業務主管、一般業務、設備業務、工程業務
        var tech = ['002', '007']; //工程主管、技術同仁
        var admin = ['008', '009', '012', '003']; //秘書、幕僚、其他、行政幕僚主管
        if (cocode === 'H' || cocode === 'H01') {
            $('#ddlRecomType select').append($('<option>').val('3').text(validateMsg['RecomType3']));
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomType4']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
            if (business.includes(soprole))
                $('#ddlRecomType select').val('3');
            else if (tech.includes(soprole))
                $('#ddlRecomType select').val('4');
            else if (admin.includes(soprole))
                $('#ddlRecomType select').val('6');
        }
        else if (cocode === 'J23') {
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomType4']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
            if (tech.includes(soprole))
                $('#ddlRecomType select').val('4');
            else if (admin.includes(soprole))
                $('#ddlRecomType select').val('6');
        }
        else {
            $('#ddlRecomType select').append($('<option>').val('3').text(validateMsg['RecomTypeA3']));
            $('#ddlRecomType select').append($('<option>').val('4').text(validateMsg['RecomTypeA4']));
            $('#ddlRecomType select').append($('<option>').val('5').text(validateMsg['RecomTypeA5']));
            $('#ddlRecomType select').append($('<option>').val('6').text(validateMsg['RecomType6']));
            if (business.includes(soprole))
                $('#ddlRecomType select').val('3');
            else if (soprole === '002')
                $('#ddlRecomType select').val('4');
            else if (soprole === '007')
                $('#ddlRecomType select').val('5');
            else if (admin.includes(soprole))
                $('#ddlRecomType select').val('6');
        }
    }   
}
function showAmt(val, str, el) {
    if (val === undefined || val === '') return;
    var cocode = $('#hidNewCoCode input').val();
    var recomtype = $('#ddlRecomType select').val();
    var newdclass = $('#lblNewDClass span').text();
    if (cocode === 'J07' || cocode === 'J10' || cocode === 'J17') {
        $('#txtRecomAmt input').val('1000');
    }
    else if (cocode === 'J18' || cocode === 'A01') {
        switch (val) {
            case 'A':
                $('#txtRecomAmt input').val('0');
                break;
            case 'B':
                $('#txtRecomAmt input').val('1000');
                break;
            case 'C':
                $('#txtRecomAmt input').val('2000');
                break;
        }
    }
    else if (cocode === 'H' || cocode === 'H01') {
        if (val === 'A') {
            $('#txtRecomAmt input').val('3000');
        }
        else if (val === 'B') {
            if (recomtype === '3') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if ('04' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('5000');
                else if ('04' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('8000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if ('04' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('2000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
        }
        else if (val === 'C') {
            if (recomtype === '3') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('4000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('6000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('9000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('10000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('2000');
                else if (newdclass === '05')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('07' <= newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass >= '09')
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    else if (cocode === 'J23') {
        if (val === 'A')
            $('#txtRecomAmt input').val('2000');
        else if (val === 'B') {
            if (recomtype === '04') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('8000');
                else if ('05' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '06') {
                if ('01' <= newdclass <= '02')
                    $('#txtRecomAmt input').val('2000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('4000');
                else if ('05' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('10000');
            }
        }
        else if (val === 'C') {
            if (recomtype === '04') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('9000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('10000');
                else if ('05' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '06') {
                if (newdclass === '01')
                    $('#txtRecomAmt input').val('3000');
                else if (newdclass === '02')
                    $('#txtRecomAmt input').val('4000');
                else if (newdclass === '03')
                    $('#txtRecomAmt input').val('5000');
                else if (newdclass === '04')
                    $('#txtRecomAmt input').val('6000');
                else if ('05' <= newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('7000');
                else if (newdclass >= 07)
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    else {
        if (val === 'A')
            $('#txtRecomAmt input').val('1000');
        else if (val === 'B' || val === 'C') {
            if (recomtype === '3' || recomtype === '5') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('2000');
                else if ('03' < newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('4000');
                else if ('06' < newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('8000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('10000');
            }
            else if (recomtype === '4') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('3000');
                else if ('03' < newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('8000');
                else if ('06' < newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('15000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('20000');
            }
            else if (recomtype === '6') {
                if (newdclass <= '03')
                    $('#txtRecomAmt input').val('0');
                else if ('03' < newdclass && newdclass <= '06')
                    $('#txtRecomAmt input').val('2000');
                else if ('06' < newdclass && newdclass <= '08')
                    $('#txtRecomAmt input').val('6000');
                else if (newdclass > '08')
                    $('#txtRecomAmt input').val('10000');
            }
        }
    }
    return false;
}
function AmtFormat(val, e, target) {
    $(target).find('span').text(numberComma(val));
    return false;
}
function RecomTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function RecomClassValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val === 'D')
        $('#pJXXExp1').text(validateMsg['pJXXExp1D']);
    else
        $('#pJXXExp1').text(validateMsg['pJXXExp1']);
    return true;
}
//XML字串轉JSON
//function parseXmlToJson(xml) {
//    var json = {};
//    for (var res of xml.matchAll(/(?:<(\w*)(?:\s[^>]*)*>)((?:(?!<\1).)*)(?:<\/\1>)|<(\w*)(?:\s*)*\/>/gm)) {
//        var key = res[1] || res[3];
//        var value = res[2] && parseXmlToJson(res[2]);
//        json[key] = ((value && Object.keys(value).length) ? value : res[2]) || null;
//    }
//    return json;
//}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function numberComma(num) {
    var comma = /\B(?<!\.\d*)(?=(\d{3})+(?!\d))/g
    return num.toString().replace(comma, ',')
}

function FinishHandle() {
    var type = false;
    var Proj_Name = 'FRM123';
    try {
        var data = TOPCO.ajax('../../Handlers/eForm123.ashx?method=FinishHandle');
        if (data === null) return false;//其他錯誤回傳null
        var result = JSON.parse(data['result'])[0]['string'][0];
        if (result === "Y") type = true;
        else TOPCO.log(TOPCO.LogLevel.Information, JSON.parse(data['result'])[0]['string'][1]);
    } catch (e) {
        var msg = Proj_Name + ':' + 'FinishHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}