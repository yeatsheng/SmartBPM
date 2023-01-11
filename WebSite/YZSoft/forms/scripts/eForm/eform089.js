
function DoTransaction(data) {
   
    TOPCO.tempData = data;
    
    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm089.ashx?DateFormat=text&method=DoTransaction',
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
                    TOPCO.setFormValue('FRM089', 'DestinationUserD', data.DestinationUserD);
                    TOPCO.setFormValue('FRM089', 'DestinationUserB', data.DestinationUserB);
                   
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

   
    if (validateMsg === undefined) return true;

    var msg = '';
    var frm089 = data['FormData']['FRM089'];
    var DateS = '';
    var DateE = '';
   
    if (frm089['ApplicationType'] == '0') {
        msg += (validateMsg['ddlApplicationTypeValue'] + '\n');
        result = false;
    }

    if (frm089['SexDate'] == '') {
        msg += (validateMsg['txtSexDateValue'] + '\n');
        result = false;
    }

    if (frm089['EexDate'] == '') {
        msg += (validateMsg['txtEexDateValue'] + '\n');
        result = false;
    }

    if (frm089['Remark'] == '') {
        msg += (validateMsg['txtRemarkValue'] + '\n');
        result = false;
    }

    DateS = frm089['SexDate'] + frm089['SexHH'] + frm089['SexMM'];
    DateE = frm089['EexDate'] + frm089['EexHH'] + frm089['EexMM'];

    if (DateS == DateE) {
        msg += (validateMsg['txtDateValue'] + '\n');
        result = false;
    }

    if (DateS > DateE) {
        msg += (validateMsg['txtDateCompareValue'] + '\n');
        result = false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}



function ddlAppTypechangeapply(val, e, target) {

    var bpStation = $("#hfBpStation").val();
     
    if (bpStation == "" || bpStation == undefined) {
        bpStation = "Apply";
    }

    if (val == '0') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ext-element-14')[0].selectedIndex = 0;
            $('#ext-element-16')[0].selectedIndex = 0;
        }

        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue'])
        
    }

    if (val == '01') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ddlSexHH select').val('01');
            $('#ddlEexHH select').val('01');
        }
        $('#divFloorOption').hide();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);
        
    }

    if (val == '02') {

        if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

            $('#ddlSexHH select').val('08');
            $('#ddlEexHH select').val('18');
        }
        $('#divFloorOption').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);
    }
 
}

function ddlAppTypechangeapprove(val, e, target) {

    if (val == '0') {
       
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue']);
       
    }

    if (val == '01') {
    
        $('#divFloorOption').hide();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);
        
    }

    if (val == '02') {
      
        $('#divFloorOption').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value'])
    }
}




