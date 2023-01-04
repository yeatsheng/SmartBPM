function applyDoTransaction(data) {
    var frm011 = data['FormData']['FRM011'];
    frm011['CompanyAddressC'] = $('#atcCompanyAddressC input').val();
    frm011['CompanyTelephone'] = $('#atcCompanyTelephone input').val();
    frm011['CompanyFax'] = $('#atcCompanyFax input').val();
    frm011['CompanyAddressE'] = $('#atcCompanyAddressE input').val();

    if ($('#hidBpStation').val() == '') {
        frm011['PrintText'] = $('#ddlPrintValue select :selected').text();
        frm011['PrintQtyTip'] = $('#lblPrintQtyTip span').text();
        frm011['EmpNameC'] = $('#lblEmpNameC span').text();
        frm011['DutyScriptC'] = $('#lblDutyScriptC span').text();
        frm011['DeptNameC'] = $('#lblDeptNameC span').text();
        frm011['EMail'] = $('#lblEMail span').text();
        frm011['DutyScriptE'] = $('#lblDutyScriptE span').text();
        frm011['DeptNameE'] = $('#lblDeptNameE span').text();
    }

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm011.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM011', 'DestinationUserA', data.DestinationUserA);
            } catch (e) {
                return false;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });

    return true;
}
function validation(data) {
    var msg = '';  
    var frm011 = data['FormData']['FRM011'];

    $("div[id=lblCompanyAddressCTitle]").find('span').removeClass('font-red');
    $("div[id=lblCompanyTelephoneTitle]").find('span').removeClass('font-red');
    $("div[id=lblCompanyFaxTitle]").find('span').removeClass('font-red');
    $("div[id=lblEmpNameETitle]").find('span').removeClass('font-red');
    $("div[id=lblCompanyAddressETitle]").find('span').removeClass('font-red');
    if ($('#hidBpStation').val() == '') {
        if (frm011['CompanyAddressC'] == '' || frm011['CompanyAddressC'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['atcCompanyAddressCValue'] + '\n');
            result = false;
            $("div[id=lblCompanyAddressCTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm011['CompanyTelephone'] == '' || frm011['CompanyTelephone'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['atcCompanyTelephoneValue'] + '\n');
            result = false;
            $("div[id=lblCompanyTelephoneTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm011['CompanyFax'] == '' || frm011['CompanyFax'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['atcCompanyFaxValue'] + '\n');
            result = false;
            $("div[id=lblCompanyFaxTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm011['PrintValue'] == '1') {
            if (frm011['EmpNameE'] == '' || frm011['EmpNameE'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
                msg += (validateMsg['txtEmpNameEValue'] + '\n');
                result = false;
                $("div[id=lblEmpNameETitle]").find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
            if (frm011['CompanyAddressE'] == '' || frm011['CompanyAddressE'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
                msg += (validateMsg['atcCompanyAddressEValue'] + '\n');
                result = false;
                $("div[id=lblCompanyAddressETitle]").find('span').addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }
    }    

    if (msg != '') alert(msg);

    return msg == '';
}

function showEng(val, str, el) {
    if (val == '2') {
        $(el).parent().parent().parent().addClass('d-none');
        //清除英文欄位資料
        $(el).find('input').val('');
        $(el).parent().parent().parent().find('#lblDutyScriptE span').html('');
        $(el).parent().parent().parent().find('#lblDeptNameE span').html('');
        $(el).parent().parent().parent().find('#atcCompanyAddressE input').val('');
        $(el).parent().parent().parent().find('#txtRemark textarea').val('');
        return true;
    }
    else {
        $(el).parent().parent().parent().removeClass('d-none');
        return false;
    }
}
function PrintValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ShowUserData() {
    $('#ddlPrintValue select').val('1');
    $('#ddlPrintQty select').val('2');
    $('#lblEmpNameC span').text(YZSoft.LoginUser.UserName);
    $('#lblDutyScriptC span').text(YZSoft.LoginUser.UserDutyScript);
    $('#lblDeptNameC span').text(YZSoft.LoginUser.UserDeptFullName);
    $('#lblEMail span').text(YZSoft.LoginUser.Mail);
    $('#lblDutyScriptE span').text(YZSoft.LoginUser.UserDutyScriptE);
    $('#lblDeptNameE span').text(YZSoft.LoginUser.UserDeptNameE);
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm011.ashx?method=GetPrintQty&CoCode=' + YZSoft.LoginUser.CoCode,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            $('#lblPrintQtyTip span').html(data.PrintQtyTip);
            $('#hidPrintQtyTipTitleKey input').val(data.PrintQtyTipTitleKey);
            $('#hidGroupForm input').val(data.GroupForm);
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
}

