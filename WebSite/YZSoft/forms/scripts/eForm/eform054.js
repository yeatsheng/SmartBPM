var formId = "FRM054";

$(document).ready(function () {

    TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return doTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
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

    
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm054.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM054', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM054', 'DestinationUserB', data.DestinationUserB);
                //if (frm054['ApplicationType'] == '2') {
                //    TOPCO.setFormValue('FRM054', 'CarType', $('#ddlCarType select').val());
                //}
                //setValue();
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

    if (frm054['CarNO'] == '') {
        msg += (validateMsg['txtCarNOValue'] + '\n');
        result = false;
    }
    if (frm054['CarColor'] == '') {
        msg += (validateMsg['txtCarColorValue'] + '\n');
        result = false;
    }

    //var today = new Date();
    //if (frm054['UseDate'] < today) {
    //    msg += (validateMsg['dptUseDateValue'] + '\n');
    //    result = false;
    //    //alert("您必須選擇今天或以後的日期");
    //    //return false;
    //}

    
    debugger;
    //先創建一個Date實體
    var time = new Date();
    var today = new Date();
    //獲取當前時間(取得的值為一個毫秒数值)
    var theTime = time.getTime(); //1558492972644
    
    var timeDetails = {
        year: time.getFullYear(),
        month: time.getMonth() + 1,
        date: time.getDate(),
    };
    //var date2 = new Date(time.getFullYear() - time.getMonth() + 1 - time.getDate());
    //var date3 = new Date(year - month - date);


    var date1 = new Date(frm054['UseDate']); // 假設所選日期為 2023 年 3 月 10 日
    //var date1 = frm054['UseDate'];

    var date1Details = {
        year: date1.getFullYear(),
        month: date1.getMonth() + 1,
        date: date1.getDate(),
    };

   //// 轉換格式比大小
   // if (frm054['UseDate'] > timeDetails) {
   //     msg += (validateMsg['dptUseDateValue'] + '\n');
   //     result = false;
   // }

    if (date1.getFullYear() < today.getFullYear()) {
        //alert('請確認需求日期');
        alert("您必須選擇今天或以後的日期");
        return false;
    }
    if (date1.getMonth() < today.getMonth()) {
        //alert('請確認需求日期');
        alert("您必須選擇今天或以後的日期");
        return false;
    }
    else {
        if (date1.getDate() < today.getDate()) {
            //alert('請確認需求日期');
            alert("您必須選擇今天或以後的日期");
            return false;
        }
    }




    if (frm054['ApplicationType'] == '1') { //車位種類選擇"停車位申請單"
        if (frm054['CarType'] == '') {//填寫車輛型式
            msg += (validateMsg['txtCarTypeValue'] + '\n');
            result = false;
        }
        if (frm054['CarCC'] == '') {//排氣量
            msg += (validateMsg['txtCarCCValue'] + '\n');
            result = false;
        }

    }
    debugger;
    //下拉預設轎車
    if (frm054['ApplicationType'] == '2') { //車位種類選擇"停車位申請單"
        //setValue();
        //if (frm054['CarType'] == '') {//選擇車輛型式
        //    msg += (validateMsg['ddlCarTypeValue'] + '\n');
        //    result = false;
        //}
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

        $('#divCarClass').show();//車輛類別
        $('#divCarClassRadio').show();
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
        $('#ParkingRemark').hide();//備註說明
        $('#TempRemark').show();
        $('#divCarClass').hide();//車輛類別  
        $('#divCarClassRadio').hide();

        //$('#changedate1').hide();
        $('#changedate2').hide();//車位種類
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
    
    var msg1 = '';
    var fullDate = new Date();
    var yyyy = fullDate.getFullYear();
    var MM = (fullDate.getMonth() + 1) >= 10 ? (fullDate.getMonth() + 1) : ("0" + (fullDate.getMonth() + 1));
    var dd = fullDate.getDate() < 10 ? ("0" + fullDate.getDate()) : fullDate.getDate();
    var today =  MM + dd;

    //車位種類(rblCarportType)=收費停車位(value=2)開放時間
    if (val == '2') {
        if (!(today >= "1201" && today <= "1220" || today >= "0601" && today <= "0620")) {      
            //document.write("收費停車位，申請時間為每年12月1日~20日或6月1日~20日。");
            msg1 += (validateMsg['errCarportType'] + '\n');

            if (msg1 != '') alert(msg1);

            $('#rblCarportType_1 input').prop('checked', true);//選擇收費停車位在不符合日期內，自動選回免費停車位
            return false;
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

function setValue() {
    //var ddlCarType = $('#divAtcSelectCocode div[id *= "atcChangeEmpno_xtxt_Value"] input').val();
    //var changeempname = $('#divAtcSelectCocode .ac_input').val();
    //var newdeptno = $('#divAtcInCocode div[id *= "atcNewDeptno_xtxt_Value"] input').val();
    //var newdeptname = $('#divAtcInCocode .ac_input').val();
    //var newleaderempno = $('#divAtcInCocode1 div[id *= "atcNewLeaderEmpno_xtxt_Value"] input').val();
    //var newleaderempname = $('#divAtcInCocode1 .ac_input').val();

    var frm054 = data['FormData']['FRM054'];
    if (frm054['ApplicationType'] == '2') {
        TOPCO.setFormValue('FRM054', 'CarType', $('#ddlCarType select').val());
    }
    //TOPCO.setFormValue('FRM054', 'CarType', $('#ddlCarType select').val());
    //TOPCO.setFormValue('FRM054', 'CarType', $('#txtCarType input').val());

   
}