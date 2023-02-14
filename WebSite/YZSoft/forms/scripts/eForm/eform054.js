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
    debugger;
    //if (!rblCarportTypeapply()) return false;
    //rblCarportTypeapply();

    TOPCO.showLoading();
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm054.ashx?method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);

    //            //將要寫入的資料補充進去
    //            //TOPCO.setFormValue('FRM054', 'DestinationUserA', data.DestinationUserA);
    //            TOPCO.setFormValue('FRM054', 'DestinationUserB', data.DestinationUserB);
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


    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm054.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {

                var data = JSON.parse(result);

                TOPCO.setFormValue('FRM054', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM054', 'DestinationUserB', data.DestinationUserB);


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
    var frm054 = data['FormData']['FRM054'];

    if (frm054['ApplicationType'] == '0') {
        msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
        result = false;
    }

    if (frm054['CarClass'] == '') {
        msg += (validateMsg['rblCarClassValue'] + '\n');
        result = false;
    }

    //debugger;
    //if (frm054['CarportType'] == '2') {
    //    //if (rblCarportTypeapply === undefined) return true;
    //    if (rblCarportTypeapply().val != "") {
    //        msg += (validateMsg['errCarportType'] + '\n');
    //        result = false;
    //    }
    //    result = false;
    //}
    

    //rblCarportTypeapply();
    if (msg != '') alert(msg);

    return msg == '';
}


function ddlAppTypechangeapply(val, e, target) {
    debugger;
    var bpStation = $("#hfBpStation").val();

    if (bpStation == "" || bpStation == undefined) {
        bpStation = "Apply";
    }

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
        $('#ParkingDate').hide();
        $('#ParkingRemark').hide();
        $('#TempRemark').hide();
        //$('#date1').hide();
        $('#date2').hide();
        $('#date3').hide();
        
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue'])

    }

    if (val == '1') {
        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#ParkingCarCCTit').show();
        $('#ParkingCarCC').show();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#divTempDate').hide();
        $('#TempCarType').hide();
        $('#ParkingDate').show();
        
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
        $('#ParkingCarCCTit').hide();
        $('#ParkingCarCC').hide();
        $('#TempVisitorTit').show();
        $('#TempVisitor').show();
        $('#txtCarType').hide();
        $('#ddlCarType').show();
        //$('#ParkingDate').hide();
        $('#divTempDate').show();
        $('#TempCarType').show();
        $('#ParkingDate').show();
        $('#ParkingRemark').hide();
        $('#TempRemark').show();

        
        //$('#changedate1').hide();
        $('#changedate2').hide();
        $('#changedate3').hide();
        //$('#date1').show();
        $('#date2').show();
        $('#date3').show();

        $('#lblCarType').hide();//種類為臨時停車隱藏label
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);
    }

}

function rblCarportTypeapply(val, e, target) {
    debugger;
    
    var msg1 = '';
    var fullDate = new Date();
    var yyyy = fullDate.getFullYear();
    var MM = (fullDate.getMonth() + 1) >= 10 ? (fullDate.getMonth() + 1) : ("0" + (fullDate.getMonth() + 1));
    var dd = fullDate.getDate() < 10 ? ("0" + fullDate.getDate()) : fullDate.getDate();
    var today =  MM + dd;
    //return today;
    //document.write(today);

    //車位種類(rblCarportType)=收費停車位(value=2)開放時間
    if (val == '2') {
        if (!(today >= "1201" && today <= "1220" || today >= "0601" && today <= "0620")) {
            //document.write("收費停車位，申請時間為每年12月1日~20日或6月1日~20日。");
            msg1 += (validateMsg['errCarportType'] + '\n');

            if (msg1 != '') alert(msg1);
            return msg1 == '';
        }

    }
    
    //if (val == '1') {
    //    if (msg1 != '') alert(msg1);
    //    return msg1 == '';

    //}

    return false;
    
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
//function ddlAppTypechangeapprove(val, e, target) {

    
//    if (val == '1') {
//        $('#TempVisitorTit').hide();
//        $('#TempVisitor').hide();
//        $('#ParkingCarCCTit').show();
//        $('#ParkingCarCC').show();
//        $('#txtCarType').show();
//        $('#ddlCarType').hide();
//        $('#divTempDate').hide();
//        $('#TempCarType').hide();
//        $('#ParkingDate').show();

//        //$('#ParkingDate').show();

//        $('#ParkingRemark').show();
//        $('#TempRemark').hide();


//        //$('#date1').hide();
//        $('#date2').hide();
//        $('#date3').hide();
//        //$('#changedate1').show();
//        $('#changedate2').show();
//        $('#changedate3').show();
//        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value']);
//        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);



//    }

//    if (val == '2') {

        

//        $('#ParkingCarCCTit').hide();
//        $('#ParkingCarCC').hide();
//        $('#TempVisitorTit').show();
//        $('#TempVisitor').show();
//        $('#txtCarType').hide();
//        $('#ddlCarType').show();
//        //$('#ParkingDate').hide();
//        $('#divTempDate').show();
//        $('#TempCarType').show();
//        $('#ParkingDate').show();
//        $('#ParkingRemark').hide();
//        $('#TempRemark').show();


//        //$('#changedate1').hide();
//        $('#changedate2').hide();
//        $('#changedate3').hide();
//        //$('#date1').show();
//        $('#date2').show();
//        $('#date3').show();

//        $('#lblCarType').hide();//種類為臨時停車隱藏label
//        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
//        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);

//    }
//}



