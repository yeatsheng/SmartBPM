var formId = "FRM054";

$(document).ready(function () {
    
    TOPCO.FnBeforeDraft = function (data) {
        debugger;
        //暫存前事件
        return DoTransaction(data);
    }
    
    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
        return DoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});

function DoTransaction(data) {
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

    debugger;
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

    if (bpStation == "") {
        var time = new Date();
        var today = new Date();
        var theTime = time.getTime();

        var timeDetails = {
            year: time.getFullYear(),
            month: time.getMonth() + 1,
            date: time.getDate(),
        };

        //var date1 = new Date(frm054['UseDate']);

        debugger; //2024/12/17 00:00:00
        var dateInput = frm054['UseDate']; // 獲取日期輸入值，例如 "2023-03-06 00:00:00.000"

        // 轉換日期格式，將 "/" 替換為 "-"
        var standardizedDateInput = dateInput.replace(/\//g, "-");

        // 建立 Date 物件
        var date1 = new Date(standardizedDateInput);

        // 獲取今天的日期
        var today = new Date();
        today.setHours(0, 0, 0, 0); // 清除時間部分，僅比較日期

        if (date1 <= today) {

            if (frm054['ApplicationType'] !== '2') {//車位種類選擇"台北汽車臨停申請單" 不檢查日期
                //alert("所選日期必須在今天之後！");
                msg += (validateMsg['alerttODAYValue'] + '\n');
                result = false;
            }
            
        }

        //else {
        //    alert("日期有效，繼續提交！");
        //    // 執行其他邏輯，如表單提交
        //    // $('#yourFormId').submit();
        //}

        //// 解析日期，確保兼容性
        //var dateParts = dateInput.split(" ")[0].split("-"); // 提取日期部分 "2023-03-06"
        //var date1 = new Date(dateParts[0], dateParts[1] - 1, dateParts[2]); // 年、月(0開始)、日

        //var today = new Date(); // 獲取今天的日期
        //today.setHours(0, 0, 0, 0); // 清除時間部分，僅比較日期

        //if (date1 <= today) {
        //    alert("您必須選擇今天或以後的日期！");
        //} 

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

    if (frm054['ApplicationType'] == '2') { //車位種類選擇"台北汽車臨停申請單"
        TOPCO.setFormValue('FRM054', 'CarType', $('#ddlCarType select').val());

        //需求日期dptUseDate 可以選今日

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

        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#ParkingCarType').hide();
        $('#ParkingDate').hide();
        $('#ParkingRemark').hide();
        $('#TempRemark').hide();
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

        $('#ParkingRemark').show();
        $('#TempRemark').hide();
        $('#date2').hide();
        $('#date3').hide();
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
        $('#divTempDate').show();
        $('#TempCarType').show();
        $('#ParkingDate').show();
        $('#ParkingRemark').hide();//備註說明
        $('#TempRemark').show();
        $('#divCarClass').hide();//車輛類別  
        $('#divCarClassRadio').hide();
        $('#changedate2').hide();//車位種類
        $('#changedate3').hide();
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
    var MM = (fullDate.getMonth() + 1) >= 10 ? (fullDate.getMonth() + 1).toString() : "0" + (fullDate.getMonth() + 1).toString();
    var dd = fullDate.getDate() < 10 ? "0" + fullDate.getDate().toString() : fullDate.getDate().toString();
    var today = MM + dd;


    debugger;
    //車位種類(rblCarportType)=收費停車位(value=2)開放時間
    if (val == '2') {
        if (!(today >= "1112" && today <= "1212" || today >= "0512" && today <= "0612")) {      

            msg1 += (validateMsg['errCarportType'] + '\n');

            if (msg1 != '') alert(msg1);

            $('#rblCarportType_1 input').prop('checked', true);//選擇收費停車位在不符合日期內，自動選回免費停車位
            return false;
        }

    }
    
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
