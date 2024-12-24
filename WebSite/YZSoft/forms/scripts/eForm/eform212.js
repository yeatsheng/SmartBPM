function applyDoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm212.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM212', key, val);
    }
    if ($('#hidBpStation').val() === '' || $('#hidBpStation').val() === 'A') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio').text() + '(' + data['FormData']['FRM212']['EmpNo'] + ' ' + data['FormData']['FRM212']['EmpName'] + ')');
    }

    return true;
}
function validation(data) {
    var msg = '';
    var frm212 = data['FormData']['FRM212'];
    if ($('#hidIsBatchHandler input').val() != 'true') {
        $("div[id=lblEmpTitle]").find('span').removeClass('font-red');
        $("div[id=lblCtDateTitle]").find('span').removeClass('font-red');
        $("div[id=lblSignTimesTitle]").find('span').removeClass('font-red');
        if (frm212['EmpNo'] == '') {
            msg += (validateMsg['EmpValue'] + '\n');
            result = false;
            $("div[id=lblEmpTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm212['Ct_sdate'] == '') {
            msg += (validateMsg['SDateValue'] + '\n');
            result = false;
            $("div[id=lblCtDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm212['Ct_edate'] == '') {
            msg += (validateMsg['EDateValue'] + '\n');
            result = false;
            $("div[id=lblCtDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if (frm212['SignTimes'] == '') {
        msg += (validateMsg['SignTimesValue'] + '\n');
        result = false;
        $("div[id=lblSignTimesTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if ($('#hidBpStation').val() === 'C') {
        $("div[id=lblReSignYNTitle]").find('span').removeClass('font-red');
        $("div[id=lblSignTypeTitle]").find('span').removeClass('font-red');
        $("div[id=lblRemarkTitle]").find('span').removeClass('font-red');
        if ($('#hidLeaders input').val().indexOf(YZSoft.LoginUser.Account) != -1) {
            if (frm212['ReSignYN'] == '') {
                msg += (validateMsg['ReSignYNValue'] + '\n');
                result = false;
                $("div[id=lblReSignYNTitle]").find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            else {
                if (frm212['ReSignYN'] == 'Y') {
                    if (frm212['SignYears'] == '') {
                        msg += (validateMsg['SignYearsValue'] + '\n');
                        result = false;
                        $("div[id=lblReSignYNTitle]").find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                    if (frm212['SignType'] == '') {
                        msg += (validateMsg['SignTypeValue'] + '\n');
                        result = false;
                        $("div[id=lblSignTypeTitle]").find('span').addClass('font-red');
                        if (msg != '') alert(msg);
                        return false;
                    }
                }
            }
        }
        if (frm212['Remark'] == '') {
            msg += (validateMsg['RemarkValue'] + '\n');
            result = false;
            $("div[id=lblRemarkTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function atcEmpOnChange(e, row, text) {
    $('#hidDeptNo input').val(row.DEPTNO);
    $('#hidEmpNo input').val(row.EMPNO);
    $('#hidEmpName input').val(row.EMPNAMEC);
    $('#lblDeptName span').text(row.DEPTABBV);
    $('#lblDutyScript span').text(row.DUTYSCRIPT);
    $('#dtpCt_sdate input').val(row.CT_SDATE);
    $('#dtpCt_edate input').val(row.CT_EDATE);
}
function SetSDate(target) {
    var val = $(target).val();
    if (val !== '' && val !== undefined)
        val = formatInputDate(new Date(val));
    var sdate = val.replace(/\//g, '');
    $(target).parent().parent().parent().find('#hidCt_sdate input').val(sdate); 
}
function SetEDate(target) {
    var val = $(target).val();
    if (val !== '' && val !== undefined)
        val = formatInputDate(new Date(val));
    var edate = val.replace(/\//g, '');
    $(target).parent().parent().parent().find('#hidCt_edate input').val(edate);
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date, type) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();
    if (type === 'Y')
        return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
    else
        return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function SignTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    $('#hidSignType input').val(val);
    return true;
}
function SignTypeNameValue(val, e, target) {
    $(target).find('span').text(val);
    return false;
}
function check(target) {
    var val = $(target).val();
    $('#hidReSignYN input').val(val);
    $('#ddlSignYears select').val('');
    $('#ddlSignType select').val('');
    $('#hidSignTypeName input').val('');
    if (val === 'Y') {
        $('#spanresign').show();
        $('#spansigntype').show();
        $('#ddlSignYears select').attr('disabled', false);
        $('#ddlSignType select').attr('disabled', true);
    }
    else {
        $('#spanresign').hide();
        $('#spansigntype').hide();
        $('#ddlSignYears select').attr('disabled', true);
        $('#ddlSignType select').attr('disabled', false);
    }
}
function SignYearsValueChange(val, e, target) {
    return true;
}
function SignYearsValueChange1(val, e, target) {
    $(target).find('select').attr('disabled', true);
    if ($('#hidReSignYN input').val() === 'Y') {
        if (val !== '') {
            if (val === '0')
                $(target).find('select').val('N');
            else
                $(target).find('select').val('Y');
        }
        else
            $(target).find('select').val('');
    }
    else if ($('#hidReSignYN input').val() === 'N')
        $('#ddlSignType select').attr('disabled', false);
    return false;
}