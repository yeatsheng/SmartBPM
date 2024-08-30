var Proj_Name = 'FRM011';
function applyDoTransaction(data, buildQRCodeType) {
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
        frm011['IsPrintQRCode'] = getCheckBoxValues('rblIsPrintQRCode');
    }

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    if ($('#hidBpStation').val() == '') {

        var CoAbbvC = $('#hidCoabbvC input').val();
        var CoAbbvE = $('#hidCoabbvE input').val();

        if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined && $('#hidIsBatchHandler input').val() != 'true') {//批次過了發起人關卡,則不重新生成
            buildQRCodeType = false;
        } else if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined && TOPCO.RecedeStep != '') {//手動發單-退件
            buildQRCodeType = false;
        }

        if (frm011['IsPrintQRCode'] == 'Y') {
            if (buildQRCodeType) {
                var targetUrl = $('#hidPreSiteURL').val();
                var PrintValue = data['FormData']['FRM011']['PrintValue'];
                var DutyScriptC = data['FormData']['FRM011']['DutyScriptC'];
                var DutyScriptE = data['FormData']['FRM011']['DutyScriptE'];
                var EmpNameC = data['FormData']['FRM011']['EmpNameC'];
                var EmpNameE = data['FormData']['FRM011']['EmpNameE'];
                var FileNameC = data['FormData']['FRM011']['EmpNameC'] + '_中文QRCode';
                var FileNameE = data['FormData']['FRM011']['EmpNameC'] + '_英文QRCode';

                var PostDataC = GetQRCodeFormatData(data, CoAbbvC, DutyScriptC, EmpNameC, FileNameC);
                var APIResultDataC = getAPIData(targetUrl + '/CommonApi/QRCode/SrcLink/vCard?', PostDataC);
                frm011['QRCodeC'] = APIResultDataC;

                if (PrintValue == '1') {
                    var PostDataE = GetQRCodeFormatData(data, CoAbbvE, DutyScriptE, EmpNameE, FileNameE);
                    var APIResultDataE = getAPIData(targetUrl + '/CommonApi/QRCode/SrcLink/vCard?', PostDataE);
                    frm011['QRCodeE'] = APIResultDataE;
                }
            }
        }
        else {
            frm011['QRCodeC'] = '';
            frm011['QRCodeE'] = '';
        }
    }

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
    $("div[id=IsPrintQRCodeTitle]").find('span').removeClass('font-red');

    if ($('#hidBpStation').val() == '') {
        if (frm011['IsPrintQRCode'] == '' || frm011['IsPrintQRCode'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['rblIsPrintQRCodeValue'] + '\n');
            result = false;
            $("div[id=IsPrintQRCodeTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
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


//初始化RadioButton
function initRadioButton() {
    var disabledType = true;//預設全鎖定
    //退件鎖定
    if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
        disabledType = false;
    } else if ($('#hidIsBatchHandler input').val() == 'true') {//初次在批次發單(發起人)-解鎖
        disabledType = false;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//退回開始關卡
        disabledType = true;
    }

    initRadioButtonValue('N', 'rblIsPrintQRCode', false); //預設值為N
    if (agent.FormTablesByName['FRM011'].Rows.length > 0) {
        initRadioButtonValue(agent.FormTablesByName['FRM011'].Rows[0].IsPrintQRCode, 'rblIsPrintQRCode', disabledType);
    }
}

//取得RadioButton的Value
function initRadioButtonValue(data, name, disabledType) {
    if (data != undefined || data == '') {
        $("input:radio[name^='" + name + "'][value='" + data + "']").prop('checked', true).css('opacity', '1');
    }
    $("input:radio[name^='" + name + "']").prop('disabled', disabledType);
}

//取得CheckBox的共用value值
function getCheckBoxValues(name) {
    var checkboxValues = $("input[name=" + name + "]:checked").map(function () {
        return this.value;
    }).get();
    return checkboxValues.join(',');
}
//取得QRCode_vCard資料格式
function GetQRCodeFormatData(data, CoAbbv, DutyScript, EmpName, FileName) {
    var Mobilephone = data['FormData']['FRM011']['Mobilephone'];
    var EMail = data['FormData']['FRM011']['EMail'];

    var PostData = {
        "Telephones": [
            {
                "Type": 6,
                "Number": Mobilephone
            }
        ],
        "Emails": [
            {
                "Type": 5,
                "EmailAddress": EMail
            }
        ],
        "Organization": CoAbbv,
        "Title": DutyScript,
        "FormattedName": EmpName,
        "FileName": FileName
    };

    return PostData;
}

///呼叫API共用JS
function getAPIData(url, APIPostData) {
    try {
        APIResultData = null;
        var async = false;
        $.ajax({
            type: 'POST',
            url: url,
            async: async,
            contentType: 'application/json',
            data: JSON.stringify(APIPostData),
            success: function (result) {
                APIResultData = result;
            },
            error: function (jqXHR, textStatus, errorThrown) {
                APIResultData = null;
                var msg = Proj_Name + ': ' + 'GetQRCodeQRCodevCard' + ': ' + textStatus + '\r\n' + errorThrown;
                TOPCO.log(TOPCO.LogLevel.Information, msg);
                return;
            }
        });
    } catch (ex) {
        APIResultData = null;
        var msg = Proj_Name + ': ' + 'GetQRCodeQRCodevCard' + ': ' + ex.ErrorMessage + '\r\n' + ex.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return APIResultData;
}

