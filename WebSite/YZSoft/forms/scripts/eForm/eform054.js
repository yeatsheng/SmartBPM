debugger;
var formId = "FRM054";

$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {
        return doTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return doTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});

function doTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm054.ashx?DateFormat=text&method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {

    //            var data = JSON.parse(result);

    //            if (data.success !== undefined && !data.success) {
    //                alert(data.errorMessage);
    //                doTransactionresult = false;
    //                return;
    //            }
    //            if (data.BpStation == "") {
    //                TOPCO.setFormValue('FRM054', 'DestinationUserD', data.DestinationUserD);
    //                TOPCO.setFormValue('FRM054', 'DestinationUserB', data.DestinationUserB);

    //            }


    //        } catch (e) {
    //            return false;
    //        }

    //        TOPCO.showLoading(false);
    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        return false;
    //    }
    //});
    return true;
}

function validation(data) {

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm054 = data['FormData']['FRM054'];

    if (frm054['ApplicationType'] == '0') {
        msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
        result = false;
    }

    if (frm054['CarClass'] == '') {
        msg += (validateMsg['rblCarClassValue'] + '\n');
        result = false;
    }
    //if (frm054['CarType'] == '') {
    //    msg += (validateMsg['txtCarTypeValue'] + '\n');
    //    result = false;
    //}
 


    if (msg != '') alert(msg);

    return msg == '';
}


function ddlAppTypechangeapply(val, e, target) {
    debugger;
    var bpStation = $("#hfBpStation").val();

    //if (bpStation == "" || bpStation == undefined) {
    //    bpStation = "Apply";
    //}

    if (val == '0') {
        
        //if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

        //    $('#ext-element-14')[0].selectedIndex = 0;
        //    $('#ext-element-16')[0].selectedIndex = 0;
        //}

        
        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#ParkingCarType').hide();
        $('#ParkingRemark').hide();
        $('#TempRemark').hide();
        //$('#date1').hide();
        $('#date2').hide();
        $('#date3').hide();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue'])

    }

    if (val == '1') {
        debugger;
        //if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

        //    $('#ddlSexHH select').val('01');
        //    $('#ddlEexHH select').val('01');
        //}
        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#ParkingCarCCTit').show();
        $('#ParkingCarCC').show();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#divTempDate').hide();
        $('#TempCarType').hide();

        
        //$('#ParkingDate').show();

        $('#ParkingRemark').show();
        $('#TempRemark').hide();

        
        //$('#date1').hide();
        $('#date2').hide();
        $('#date3').hide();
        //$('#changedate1').show();
        $('#changedate2').show();
        $('#changedate3').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);

    }

    if (val == '2') {
        debugger;
        //if (bpStation == "Apply" && $("#hfIsReject").val() != "Y") {

        //    $('#ddlSexHH select').val('08');
        //    $('#ddlEexHH select').val('18');
        //}

        $('#ParkingCarCCTit').hide();
        $('#ParkingCarCC').hide();
        $('#TempVisitorTit').show();
        $('#TempVisitor').show();
        $('#txtCarType').hide();
        $('#ddlCarType').show();
        //$('#ParkingDate').hide();
        $('#divTempDate').show();
        $('#TempCarType').show();

        $('#ParkingRemark').hide();
        $('#TempRemark').show();

        
        //$('#changedate1').hide();
        $('#changedate2').hide();
        $('#changedate3').hide();
        //$('#date1').show();
        $('#date2').show();
        $('#date3').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);
    }

}

//function ddlAppTypechangeapprove(val, e, target) {

//    if (val == '0') {

//        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue']);
//        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue']);

//    }

//    if (val == '1') {

//        $('#divFloorOption').hide();
//        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value'])
//        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);

//    }

//    if (val == '2') {

//        $('#divFloorOption').show();
//        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value'])
//        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value'])
//    }
//}



