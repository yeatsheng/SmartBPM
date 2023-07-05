
function DoTransaction(data) {
    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm010.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {

                var data = JSON.parse(result);

                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    doTransactionresult = false;
                    return;
                }
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM010', 'DestinationUserD', data.DestinationUserD);
                    TOPCO.setFormValue('FRM010', 'DestinationUserB', data.DestinationUserB);

                }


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
    var result = true;
    var frm010 = data['FormData']['FRM010'];

    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        debugger
        //沒選擇簽核類別
        if (frm010['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                debugger
                alert(msg);
            }
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm010['ApproveType'] == 'PRJ' && frm010['ProjNo'] == '') {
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
            debugger
            //if (validationD1(data) != '') {
            //    result = false;
            //    alert(validationD1(data));
            //}
            return result;
        }
    }
    //無專案簽核時依序檢核各欄位
    else {
        //if (validationD1(data) != '') {
        //    result = false;
        //    alert(validationD1(data));
        //}
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}



function SealTypeChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());

    var coCode = YZSoft.LoginUser.CoCode;

    var DocumentTypelist = '';
    var GetDocumentTypeID = '';

    if (coCode != "" && coCode != undefined) {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetDocumentType&cocode=' + coCode + '&SealTypeid=' + val,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                DocumentTypelist = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        GetDocumentTypeID = DocumentTypelist.split("§");

        var DocumentTypeSelect = document.querySelector("#ddlDocumentTypeId select");

        var option = document.createElement("option");
        // 清空現有的選項
        DocumentTypeSelect.innerHTML = "";
        $('#hidDocumentType input').val('');

        for (var i = 0; i < GetDocumentTypeID.length; i++) {

            var GetDocdetail = '';
            GetDocdetail = GetDocumentTypeID[i].split("Φ");

            var option = new Option(GetDocdetail[1], GetDocdetail[0]);
            DocumentTypeSelect.appendChild(option);

            if ($('#hidDocumentType input').val() == '') {

                $('#hidDocumentType input').val(GetDocdetail[1])
            }

        }

    }

    return true;
}

function DocumentTypeChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val == '14') {

        $('#divOtherDesc').show();
    }
    else {

        $('#divOtherDesc').hide();
    }
    return true;
}

function lblIsGroupProjecttran(val, e, target) {

    if (validateMsg === undefined) return true;

    var IsGroupProjectValueY = '';
    IsGroupProjectValueY = (validateMsg['IsGroupProjectValueY']);
    var IsGroupProjectValueN = '';
    IsGroupProjectValueN = (validateMsg['IsGroupProjectValueN']);


    if (val == '0') {

        $('#lblIsGroupProject').text(IsGroupProjectValueN)
    }
    if (val == '1') {

        $('#lblIsGroupProject').text(IsGroupProjectValueY)
    }

}
function SealUseMethodChange(val, e, target) {
 
    if (val == '0') {

        $('#hidSealUseMethod').text(validateMsg['SealUseMethodValue1'])
    }
    if (val == '1') {

        $('#hidSealUseMethod').text(validateMsg['SealUseMethodValue2'])
    }
    $('#hidSealUseMethod').hide();
}

//附加表單的檔案下載資訊處理完後
function afterShowUpFiles(files) {

    var $btnUpload = $('#uceFormFileUpload_attAttachFiles input[type="file"]');
    $btnUpload.removeAttr('disabled');//移除按鈕鎖定
   
    //var ContractCode = $('#hidContractCode input').val();
    //if (ContractCode == '') { document.getElementById('hidShowOptionCtrl').value = 'true'; } else { document.getElementById('hidShowOptionCtrl').value = 'true'; }
   
    //選擇的附加表單沒有附加檔案或是有出現狀況時，什麼都不做
    if (files === undefined || files.length === 0) return;

    TOPCO.alert('所選的附加表單檔案已經帶入', function () {
        TOPCO.clearUploadFiles();//清空當前表單的附加檔案
        $btnUpload.attr('disabled', true);//加入按鈕鎖定
    }, 'info');
   
    //TODO 其他事情
}

function formSelectedValueChanged(obj, selectedRow, selectedText) {

    //isShowOptionFiles = false; <= 關閉檔案帶入
    debugger;
}









