
function addD1Row() {
    
    var grid = agent.findGridFromTableName('', 'FRM013_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
   
}

function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM013_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

function DoTransaction(data) {
    
    TOPCO.tempData = data;
    
    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm013.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {
          
            try {
                
                var data = JSON.parse(result);

                TOPCO.setFormValue('FRM013', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM013', 'DestinationUserB', data.DestinationUserB);
               
               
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
    
    var bpStation = $("#hfBpStation").val();
   
    if (validateMsg === undefined) return true;

    var msg = '';
    var frm013 = data['FormData']['FRM013'];
   
    var frm013d1row = '';
    var ApplyItemval = frm013.ApplyItem;

    var FormFileUpload = data.FormData.APP_EFORM_COMMON.AttachFiles;

    var FormFileUploadlen = data.FormData.APP_EFORM_COMMON.AttachFiles.split(';').length;
    
    if (ApplyItemval == 'New') {

        if (FormFileUpload == '') {

            msg += (validateMsg['txtFormFileUploadValue'] + '\n');
        }
    }

    if (ApplyItemval == 'Modify') {

        if (FormFileUploadlen < 2) {
            
            msg += (validateMsg['txtFormFileUploadAllValue'] + '\n');
        }
    }

    if (ApplyItemval == 'Modify') {

        for (var i = 0; i < 1000; i++) {

            var frm013D1b = data['FormData']['FRM013_D1'][i];
            if (frm013D1b != undefined) {
                frm013d1row = frm013D1b['RelationRowGuid'];
            }
        }

        for (var i = 0; i < frm013d1row; i++) {

            var frm013D1 = data['FormData']['FRM013_D1'][i];

            if (frm013D1['BeforeModifyContent'] == '') {
                msg += (validateMsg['txtSerialNumberValue'] + parseInt(i + 1) + '' + validateMsg['txtBeforeModifyContentValue'] + '\n');
                result = false;
            }

            if (frm013D1['ModifyDescriptionD'] == '') {
                msg += (validateMsg['txtSerialNumberValue'] + parseInt(i + 1) + '' + validateMsg['txtModifyDescriptionDValue'] + '\n');
                result = false;
            }

            if (frm013D1['ModifyPage'] == '') {
                msg += (validateMsg['txtSerialNumberValue'] + parseInt(i + 1) + '' + validateMsg['txtModifyPageValue'] + '\n');
                result = false;
            }
        }

        if (frm013['TotalPageNumber'] == '') {
            msg += (validateMsg['txtTotalPageNumberValue'] + '\n');
            result = false;
        }
    }

    if (frm013['DocumentName'] == '') {
        msg += (validateMsg['txtDocumentNameValue'] + '\n');
        result = false;
    }
    if (bpStation == 'C') {
    
        if ($('#dtpReleaseDate input').val() == '') {
        
            msg += (validateMsg['txtReleaseDateValue'] + '\n');
            result = false;
        }
        
        if (frm013['DocumentNo'] == '') {
            msg += (validateMsg['txtDocumentNoValue'] + '\n');
            result = false;
        }
        if (frm013['ApplyItem'] == 'Modify') {
            
            if ($('#dtpBeforeModifyDate input').val() == '') {
                msg += (validateMsg['txtBeforeModifyDateValue'] + '\n');
                result = false;
            }
        }
        if (frm013['ApplyItem'] == 'Modify') {

            if (frm013['Version'] == '') {
                msg += (validateMsg['txtVersionValue'] + '\n');
                result = false;
            }
        }
        
    }

    if (frm013['ApplyItem'] == '') {
        msg += (validateMsg['txtApplyItemValue'] + '\n');
        result = false;
    }

    if (frm013['ApplyReason'] == '') {
        msg += (validateMsg['txtApplyReasonValue'] + '\n');
        result = false;
    }

    if (frm013['ModifyDescription'] == '') {
        msg += (validateMsg['txtModifyDescriptionValue'] + '\n');
        result = false;
    }


    if (msg != '') alert(msg);

    return msg == '';
}



function rdoApplyItemchange(val, e, target) {
    
    var bpStation = $("#hfBpStation").val();
   

    if (val == 'New') {
              
            $('#divAmendmentExplanation').hide();
            $('#divAddedRevisions').hide();
            $('#tableD1').hide();
            
       
        if (bpStation == 'C') {
            $("#dtpBeforeModifyDate").prop("readonly", true); 
            $("#txtVersion").prop("readonly", true);
        }
        return;
    }
    if (val == 'Modify') {
        
        
            $('#divAmendmentExplanation').show();
            $('#divAddedRevisions').show();
            $('#tableD1').show();
        
        if (bpStation == 'C') {
            $('#dtpBeforeModifyDate').prop('readonly', false);
            $("#txtVersion").prop("readonly", false);
        }
        return;
    }
    if (val == 'Delete') {

       
            $('#divAmendmentExplanation').hide();
            $('#divAddedRevisions').hide();
            $('#tableD1').hide();
      
        if (bpStation == 'C') {
            $('#dtpBeforeModifyDate').prop('readonly', true);
            $("#txtVersion").prop("readonly", true);
        }

        return;
    }
    
}



