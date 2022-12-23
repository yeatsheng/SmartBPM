

$(document).ready(function () {

    var bpStation = $("#hfBpStation").val();
   
    $('input[type=radio][name=rdoApplyItem]').change(function () {

        $('#txtModifyContent textarea').val('');
        $('#txtBeforeModifyContent textarea').val('');
        $('#txtModifyDescriptionD textarea').val('');
        $('#txtModifyPage textarea').val('');
        $('#txtTotalPageNumber input').val('');
    
    if (this.value == 'New') {
               
        setTimeout(function () {

        //$('#divAmendmentExplanation').hide();
        $('#divAddedRevisions').hide();
            $('#tableD1').hide();

        }, 200);
        //if (bpStation == 'C') {
        //    $("#dtpBeforeModifyDate").prop("readonly", true);
        //}
        
    }
    else if (this.value == 'Modify') {
        // ...
        //alert(this.value);
       
        setTimeout(function () {
        //$('#divAmendmentExplanation').show();
        $('#divAddedRevisions').show();
            $('#tableD1').show();
        }, 200);
        //if (bpStation == 'C') {
        //    $('#dtpBeforeModifyDate').prop('readonly', false);
        //}
        
    }
    else if (this.value == 'Delete') {
        
        setTimeout(function () {
        //$('#divAmendmentExplanation').hide();
        $('#divAddedRevisions').hide();
            $('#tableD1').hide();
        }, 200);
        //if (bpStation == 'C') {
        //    $('#dtpBeforeModifyDate').prop('readonly', true);
        //}
    }
  });
});

function addD1Row() {
   
    var grid = agent.findGridFromTableName('', 'FRM194_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
   
}

function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM194_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

//function DoTransaction(data) {
   
//    TOPCO.tempData = data;
    
//    if (!validation(data)) return false;

//    TOPCO.showLoading();
//    $.ajax({
//        type: 'Post',
//        url: '../../Handlers/eForm194.ashx?DateFormat=text&method=DoTransaction',
//        async: false,
//        data: JSON.stringify(data['FormData']),
//        success: function (result) {
          
//            try {
                
//                var data = JSON.parse(result);

//                TOPCO.setFormValue('FRM194', 'DestinationUserD', data.DestinationUserD);
//                TOPCO.setFormValue('FRM194', 'DestinationUserB', data.DestinationUserB);
               
//                setValue();
//            } catch (e) {
//                return false;
//            }

//            TOPCO.showLoading(false);
//        },
//        error: function (jqXHR, textStatus, errorThrown) {
//            TOPCO.showLoading(false);
//            return false;
//        }
//    });
//    return true;
//}
function validation(data) {

    var bpStation = $("#hfBpStation").val();
   
    if (validateMsg === undefined) return true;

    var msg = '';
    var frm194 = data['FormData']['FRM194'];
   
    var frm194d1row = '';
    var ApplyItemval = $('input:radio[name="rdoApplyItem"]:checked').val();

    var FormFileUpload = $('#divFormFileUpload input').val();

    var FormFileUploadlen = $('#divFormFileUpload input').val().split(';').length;
    
    if (ApplyItemval == 'New') {

        if (FormFileUpload == '') {

            msg += ('請附辦法全文檔案' + '\n');
        }
    }

    if (ApplyItemval == 'Modify') {

        if (FormFileUploadlen < 2) {
            
            msg += ('請附辦法全文檔案及修訂對照表檔案' + '\n');
        }
    }

    if (ApplyItemval == 'Modify') {

        for (var i = 0; i < 1000; i++) {

            var frm194D1b = data['FormData']['FRM194_D1'][i];
            if (frm194D1b != undefined) {
                frm194d1row = frm194D1b['RelationRowGuid'];
            }
        }

        for (var i = 0; i < frm194d1row; i++) {

            var frm194D1 = data['FormData']['FRM194_D1'][i];

            if (frm194D1['BeforeModifyContent'] == '') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtBeforeModifyContentValue'] + '\n');
                result = false;
            }

            if (frm194D1['ModifyDescriptionD'] == '') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtModifyDescriptionDValue'] + '\n');
                result = false;
            }

            if (frm194D1['ModifyPage'] == '') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtModifyPageValue'] + '\n');
                result = false;
            }
        }

        if (frm194['TotalPageNumber'] == '') {
            msg += (validateMsg['txtTotalPageNumberValue'] + '\n');
            result = false;
        }
    }

    if (frm194['DocumentName'] == '') {
        msg += (validateMsg['txtDocumentNameValue'] + '\n');
        result = false;
    }
    if (bpStation == 'C') {
    
        if ($('#dtpReleaseDate').val() == '') {
        
            msg += (validateMsg['txtReleaseDateValue'] + '\n');
            result = false;
        }
        
        if (frm194['DocumentNo'] == '') {
            msg += (validateMsg['txtDocumentNoValue'] + '\n');
            result = false;
        }
        if (frm194['ApplyItem'] == 'Modify') {

            if ($('#dtpBeforeModifyDate').val() == '') {
                msg += (validateMsg['txtBeforeModifyDateValue'] + '\n');
                result = false;
            }
        }
        if (frm194['ApplyItem'] == 'Modify') {

            if (frm194['Version'] == '') {
                msg += (validateMsg['txtVersionValue'] + '\n');
                result = false;
            }
        }
        
    }

    if (frm194['ApplyItem'] == '') {
        msg += (validateMsg['txtApplyItemValue'] + '\n');
        result = false;
    }

    if (frm194['ApplyReason'] == '') {
        msg += (validateMsg['txtApplyReasonValue'] + '\n');
        result = false;
    }

    if (frm194['ModifyDescription'] == '') {
        msg += (validateMsg['txtModifyDescriptionValue'] + '\n');
        result = false;
    }


    if (msg != '') alert(msg);

    return msg == '';
}

function setValue() {

    
    var ApplyItemval = $('input:radio[name="rdoApplyItem"]:checked').val();
    var rdoDirectorsval = $('input:radio[name="rdoDirectors"]:checked').val();
    var dtpBeforeModifyDateval = $('#dtpBeforeModifyDate').val();
    
    var dtpReleaseDateval = $('#dtpReleaseDate').val();
    var dtpBeforeModifyDateval = $('#dtpBeforeModifyDate').val();
    var bpStation = $("#hfBpStation").val();
    
    TOPCO.setFormValue('FRM194', 'ApplyItem', ApplyItemval);
    TOPCO.setFormValue('FRM194', 'Directors', rdoDirectorsval);
    if (bpStation == 'C') {
        TOPCO.setFormValue('FRM194', 'ReleaseDate', dtpReleaseDateval);
        TOPCO.setFormValue('FRM194', 'BeforeModifyDate', dtpBeforeModifyDateval);
    }     
    
}

//載入簽核頁資料與控制
function loadApproveData() {
    var tempData = $("#hfJsonFormData").val();
    var data = Ext.decode(tempData);
    var bpStation = $("#hfBpStation").val();
   
    
    if (data.FRM194 == null)
        return;  

    if (data.FRM194.ApplyItem == "New") {

        $('#divAmendmentExplanation').hide();
        $('#divAddedRevisions').hide();
        $('#tableD1').hide();
        $('#dtpBeforeModifyDate').prop('readonly', true);
        $('#txtVersion').prop('readonly', true);
        
    }
    if (data.FRM194.ApplyItem == "Modify") {

        $('#divAmendmentExplanation').show();
        $('#divAddedRevisions').show();
        $('#tableD1').show();
    }
    if (data.FRM194.ApplyItem == "Delete") {

        $('#divAmendmentExplanation').hide();
        $('#divAddedRevisions').hide();
        $('#tableD1').hide();
        $('#dtpBeforeModifyDate').prop('readonly', true);
        $('#txtVersion').prop('readonly', true);
    }

    if (bpStation != 'C') {

        if (data.FRM194.ReleaseDate != null) {
            if (data.FRM194.ReleaseDate != '') {
                var formatdate = new Date(data.FRM194.ReleaseDate);
                var convertMM = '';
                var convertDD = '';
                var d = '';
                if ((formatdate.getMonth() + 1) < 10) {

                    convertMM = '0' + (formatdate.getMonth() + 1).toString();
                }
                else {

                    convertMM = (formatdate.getMonth() + 1).toString();
                }

                if ((formatdate.getDate()) < 10) {

                    convertDD = '0' + (formatdate.getDate()).toString();
                }
                else {

                    convertDD = (formatdate.getDate()).toString();
                }
                d = (formatdate.getFullYear()).toString() + '-' + convertMM + '-' + convertDD.toString();
                $('#dtpReleaseDate').val(d);
            }
        }
        if (data.FRM194.BeforeModifyDate != null) {

            if (data.FRM194.BeforeModifyDate != '') {
                var formatdate = new Date(data.FRM194.ReleaseDate);
                var convertMM = '';
                var convertDD = '';
                var d = '';
                if ((formatdate.getMonth() + 1) < 10) {

                    convertMM = '0' + (formatdate.getMonth() + 1).toString();
                }
                else {

                    convertMM = (formatdate.getMonth() + 1).toString();
                }

                if ((formatdate.getDate()) < 10) {

                    convertDD = '0' + (formatdate.getDate()).toString();
                }
                else {

                    convertDD = (formatdate.getDate()).toString();
                }
                d = (formatdate.getFullYear()).toString() + '-' + convertMM + '-' + convertDD.toString();

                $('#dtpBeforeModifyDate').val(d);
            }
            
        }
       
        $('#dtpReleaseDate').prop("readonly", true);
        $("#dtpBeforeModifyDate").prop("readonly", true);

       
    }
    if (data.FRM194.ApplyItem != null) {

        if (data.FRM194.ApplyItem == 'New') {

            $("input[type=radio][name=rdoApplyItem]")[0].checked = true;
        }
        if (data.FRM194.ApplyItem == 'Modify') {

            $("input[type=radio][name=rdoApplyItem]")[1].checked = true;
        }
        if (data.FRM194.ApplyItem == 'Delete') {

            $("input[type=radio][name=rdoApplyItem]")[2].checked = true;
        }
    }
    if (data.FRM194.Directors != null) {

        if (data.FRM194.Directors == 'Y') {

            $("input[type=radio][name=rdoDirectors]")[0].checked = true;
        }
        if (data.FRM194.Directors == 'N') {

            $("input[type=radio][name=rdoDirectors]")[1].checked = true;
        }
    }
}



