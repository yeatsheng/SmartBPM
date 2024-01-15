var formId = "FRM148";
debugger;
function applyDoTransaction(data) {
    TOPCO.tempData = data;
    debugger;
    var bpStation = $("#hidBpStation").val();

    ////提示訊息
    //var result = windowsconfrim(data);
    //if (result) {
    //    checkType = confirm(validateMsg['Notice2Value']);
    //    if (!checkType) return false;

    //} else {

    //}

    if (!validation(data)) return false;
    

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm148.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM148', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM148', 'DestinationUserD', data.DestinationUserD);

            } catch (e) {
                return false;
            }
            finally {
                TOPCO.showLoading(false);
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });



    var resultData = TOPCO.ajax('../../Handlers/eForm148.ashx?method=DoTransaction', data['FormData']);
    var frm148 = data['FormData']['FRM148'];
    
    //TOPCO.setFormValue('FRM148', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM148', 'DestinationUserE', resultData.DestinationUserE);

    

    return true;
}
function approveDoTransaction(data, action) {
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserA = $("#hidDestinationUserA").val();
        if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
            destinationuserA = destinationuserA.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM148', 'DestinationUserA', destinationuserA);
    }

    TOPCO.tempData = data;

    if (!approveValidation(data)) return false;

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm148.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM148', 'DestinationUserA', data.DestinationUserA);
                }

                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserA = $("#hidDestinationUserA").val();
                    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
                        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM148', 'DestinationUserA', destinationuserA);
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





function CategoryValueChange(val, e, target) {//案件類別(ABC)
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function CategoryExpress(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return ;
}



function RequiredValueChange(val, e, target) { //設計

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
} 
function RequiredExpress(val, e, target) { //設計

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return ;
}

function validation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msgConfirm = '';
    var msg = '';
    var frm148 = data['FormData']['FRM148'];

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    var attachmentCount = attachmentItems.length;
    if (attachmentCount < 1) {//附件數量
        msg += (validateMsg['AttachFilesValue'] + '\n');
        result = false;
    }


    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        //沒選擇簽核類別
        if (frm005['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm005['ApproveType'] == 'PRJ' && frm005['ProjNo'] == '') {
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

    //if (msgConfirm != '') alert(msgConfirm);
    return msg == '';
}
function validationD1(data) {
    var msg = '';
    $("div[id=lblApplyTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblContextTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsReportToChairmanTitle]").find('span').removeClass('font-red');
    var frm148 = data['FormData']['FRM148'];

    //if (frm005['ApplyType'] == '') {
    //    msg += (validateMsg['ddlApplyTypeValue'] + '\n');
    //    result = false;
    //    $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
    //    if (msg != '')
    //        return msg;
    //}


    return msg;
}

function approveValidation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm148 = data['FormData']['FRM148'];
    if (bpStation === 'B') {
        if (frm148['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }


    if (bpStation === 'D') {
        var uploadedFiles = TOPCO.getUploadFiles();
        if (uploadedFiles.length <= 1) {
            var files = uploadedFiles.map(function (file) {
                msg += (validateMsg['AttachFilesValue'] + '\n');
                return false;
            });
        }

    }

    if (msg != '') alert(msg);

    return msg == '';

}