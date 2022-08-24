$(document).ready(function () {
    getDate();
    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});
TOPCO.FnsReady.push(function () {

});
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm071.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                setValue();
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


    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {

}

function getDate() {
    var now = new Date(); //當前日期
    var nowDayOfWeek = now.getDay(); //今天是本週的第幾天
    var nowDay = now.getDate(); //當前日
    var nowMonth = now.getMonth(); //當前月
    var nowYear = now.getYear(); //當前年
    var weekStartDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek);//本週第一天
    var weekEndDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek + 6);//本週最後一天
    var yearStartDate = new Date(now.getFullYear(), 0, 1);//年度第一天
    var days = Math.floor((now - yearStartDate) / (24 * 60 * 60 * 1000));
    var weekNumber = Math.ceil(days / 7);//本週是第幾週
    $('#lblYear').text(now.getFullYear());
    $('#lblWeekNumber').text(weekNumber);
    $('#lblWeekStartDate').text(formatDate(weekStartDate));
    $('#lblWeekEndDate').text(formatDate(weekEndDate));
    $('#lblYear1').text(now.getFullYear());
    $('#lblWeekNumber1').text(weekNumber);
    $('#lblWeekStartDate1').text(formatDate(weekStartDate));
    $('#lblWeekEndDate1').text(formatDate(weekEndDate));
    for (var i = 1; i < 8; i++) {
        $('#lblDate' + i).text(weekStartDate.getDate() + i - 1);
        $('#lblSbuDate' + i).text(weekStartDate.getDate() + i - 1);
    }
}
function formatDate(date) {
    var myyear = date.getFullYear();
    var mymonth = date.getMonth() + 1;
    var myweekday = date.getDate();
    if (mymonth < 10) {
        mymonth = "0" + mymonth;
    }
    if (myweekday < 10) {
        myweekday = "0" + myweekday;
    }
    return (mymonth + "/" + myweekday);
}