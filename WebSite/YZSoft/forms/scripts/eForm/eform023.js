var formId = "FRM023";
debugger;
function ShowSealTypeTable() {

}
function ShowKeeperTable() {
    debugger;
    var keeperDiv = document.getElementById("Keeper_div");
    if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
        keeperDiv.style.display = "block";
    } else {
        keeperDiv.style.display = "none";
    }
}

function applyDoTransaction(data, action) {
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;
    

    
    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=DoTransaction', data['FormData']);
    var frm023 = data['FormData']['FRM023'];
    if (resultData == null) {
        return false;
    }

    TOPCO.setFormValue('FRM023', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM023', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('FRM023', 'DestinationUserP', resultData.DestinationUserP);


    //var title = "公函審閱用印";
    var titleText = valueText["titleText"];
    var txtGist = frm023['Gist'];

    var titleFolio = titleText + "-" + txtGist;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);

    //專案簽核API出錯訊息
    if (resultData.DestinationUserP != null && resultData.DestinationUserP.indexOf('API') != -1) {
        alert(resultData.DestinationUserP);
        return false;
    }

    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0) {
            destinationuserD = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
        }
    }

    return true;
}
function approveDoTransaction(data, action) {
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
    }

    TOPCO.tempData = data;

    if (!approveValidation(data)) return false;

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm023.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM023', 'DestinationUserA', data.DestinationUserA);
                }

                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserD = $("#hidDestinationUserD").val();
                    if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
                        destinationuserD = destinationuserD.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
                }


            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}


function validation(data) {
    var msg = '';
    var result = true;
    var frm023 = data['FormData']['FRM023'];

    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        //沒選擇簽核類別
        if (frm023['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm023['ApproveType'] == 'PRJ' && frm023['ProjNo'] == '') {
            msg += (validateMsg['uctProjValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }
        //簽核類別後欄位依序檢核
        else {
            if (validationD1(data) != '') {
                result = false;
                alert(validationD1(data));
            }
            return result;
        }
    }
    //無專案簽核時依序檢核各欄位
    else {
        if (validationD1(data) != '') {
            result = false;
            alert(validationD1(data));
        }
        return result;
    }

    if (msg != '') alert(msg);

    return result;

}
function validationD1(data) {
    var msg = '';
    var frm023 = data['FormData']['FRM023'];

    //var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    //var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    //var attachmentCount = attachmentItems.length;
    //if (attachmentCount < 1) {//附件數量
    //    msg += (validateMsg['AttachFilesValue'] + '\n');
    //    result = false;
    //    $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
    //    if (msg != '')
    //        return msg;
    //}
    
    if (frm023['SealTypeId'] == '') {
        msg += (validateMsg['ddlSealTypeIdValue'] + '\n');
        result = false;
        if (msg != '')
            return msg;
    }
    if (frm023['DocumentTypeId'] == '') {
        msg += (validateMsg['ddlDocumentTypeIdValue'] + '\n');
        result = false;
        if (msg != '')
            return msg;
    }
    if (frm023['Gist'] == '') {
        msg += (validateMsg['txtGistValue'] + '\n');
        result = false;
        if (msg != '')
            return msg;
    }
    if (frm023['Description'] == '') {
        msg += (validateMsg['txtDescriptionValue'] + '\n');
        result = false;
        if (msg != '')
            return msg;
    }


        return msg;
}

function approveValidation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm023 = data['FormData']['FRM023'];
    if (bpStation === 'B') {
        if (frm023['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }

    if (msg != '') alert(msg);

    return msg == '';

}





function DocumentTypeIdValueChange(val, e, target) {//文件性質
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-19");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function DocumentTypeIdValueProject(val, e, target) {//文件性質

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-21");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueChange(val, e, target) {//用印種類

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueProject(val, e, target) {//用印種類
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function chkIsGroupProjectChange(val, e, target) {

    // 將 val 值轉換為相應的字母
    var convertedValue = (val === 1) ? 'Y' : 'N';

    // 將轉換後的值設定給 input 元素
    $(target).find('input').val(convertedValue);
    return true;
}
function hidIsGroupProjectShow(val, e, target) {
    var checkbox = $(target).find('input');

    if (val === 'Y') {
        checkbox.prop('checked', true);
    } else {
        checkbox.prop('checked', false);
    }

    return false;
}
function ApproveIsGroupProjectShow(val, e, target) {
    debugger;
    var checkbox = $(target).find('input');
    var label = $(target).find('.yz-xform-field-label');

    if (val === 'Y') {
        checkbox.prop('checked', true);
        //label.text('是');
        label.text(valueText["yes"]);
    } else {
        checkbox.prop('checked', false);
        //label.text('否');
        label.text(valueText["no"]);
    }

    return false;
}