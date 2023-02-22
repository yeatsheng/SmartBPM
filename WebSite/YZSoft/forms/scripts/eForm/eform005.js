function applyDoTransaction(data, action) {
    var frm005 = data['FormData']['FRM005'];
    if (frm005 != null) {
        frm005['ProjNo'] = $('#uctApproveType_ddlProjNo select').val();
        frm005['ProjName'] = $('#uctApproveType_ddlProjNo select :selected').text();
    }

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    doTransactionresult = false;

    setD1ToValue(data);

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm005.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                if (data.DestinationUserP != null && data.DestinationUserP.indexOf('API') != -1) {
                    alert(data.DestinationUserP);
                    doTransactionresult = false;
                    return;
                }

                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM005', 'ProjNo', $('#uctApproveType_ddlProjNo select').val());
                    TOPCO.setFormValue('FRM005', 'ProjName', approvetype);
                    TOPCO.setFormValue('FRM005', 'DestinationUserB', data.DestinationUserB);
                    TOPCO.setFormValue('FRM005', 'DestinationUserP', data.DestinationUserP);
                    TOPCO.setFormValue('FRM005', 'DestinationUserA', data.DestinationUserA);
                }
                //action為送件則略過集董簽核
                //if ($('#hidIsReportToChairman').val() == 'NO') {
                //    var groupChairman = $('#hidGroupChairman').val();
                //    var destinationuserA = $("#hidDestinationUserA").val();
                //    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
                //        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
                //    TOPCO.setFormValue('FRM021', 'DestinationUserA', destinationuserA);
                //}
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
    var frm005 = data['FormData']['FRM005'];

    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    $('#ddlDocNo').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {
        //沒選擇簽核類別
        if (frm021['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');         
            if (msg != '') {
                result = false;
                alert(msg);
            } 
            return result;
        }
        //選擇專案但沒選專案編號
        else if (frm005['ApproveType'] == 'PRJ' && frm021['ProjNo'] == '') {
            msg += (validateMsg['uctProjValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');            
            if (msg != '') {
                result = false;
                alert(msg);
            } 
            return result;
        }

    }
       
    if (msg != '') alert(msg);

    return result;
}

function ApplyTpyeValueChange(val, e, target) {
    if ($(target).parent().parent().find('select option:selected').attr('applytypetip') != '') {
        $('#divExp').removeClass('d-none');
    }
    else {
        $('#divExp').addClass('d-none');
    }
    $(target).find('span').text($(target).parent().parent().find('select option:selected').attr('applytypetip'));
    return false;
}
