$.getScript('/BPM/YZSoft/forms/scripts/eForm/Numeral.js');
$(document).ready(function () {
    getDate();

    TOPCO.FnBeforeDraft = function (data) {
        if ($('#hidIsSbu').val() == 'False') {
            TOPCO.clearEmptyItem(data, 'FRM071_D1', ['JobTopic']);
        }
        return applyDoTransaction(data);
    }
    TOPCO.FnBeforeSubmit = function (data) {
        if ($('#hidIsSbu').val() == 'False') {
            TOPCO.clearEmptyItem(data, 'FRM071_D1', ['JobTopic']);
        }
        return applyDoTransaction(data);
    }
});

function applyDoTransaction(data) {
    var common = data['FormData']['APP_EFORM_COMMON'];
    common['Title'] = $('#hidTitle').val();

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
                TOPCO.setFormValue('FRM071', 'DestinationUserA', data.DestinationUserA);
                setValue();
                setD1Value();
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
    var issbu = false;
    var msg = '';
    var frm071 = data['FormData']['FRM071'];
    frm071['SumSun'] = $('#txtSumSun input').val();
    frm071['SumMon'] = $('#txtSumMon input').val();
    frm071['SumTues'] = $('#txtSumTues input').val();
    frm071['SumWed'] = $('#txtSumWed input').val();
    frm071['SumThur'] = $('#txtSumThur input').val();
    frm071['SumFri'] = $('#txtSumFri input').val();
    frm071['SumSat'] = $('#txtSumSat input').val();
    var hours = 24;
    if (!issbu) {
        if (parseFloat(frm071['SumSun']) > hours) {
            msg += (validateMsg['txtSumSunValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumMon']) > hours) {
            msg += (validateMsg['txtSumMonValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumTues']) > hours) {
            msg += (validateMsg['txtSumTuesValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumWed']) > hours) {
            msg += (validateMsg['txtSumWedValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumThur']) > hours) {
            msg += (validateMsg['txtSumThurValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumFri']) > hours) {
            msg += (validateMsg['txtSumFriValue'] + '\n');
            result = false;
        }
        if (parseFloat(frm071['SumSat']) > hours) {
            msg += (validateMsg['txtSumSatValue'] + '\n');
            result = false;
        }
    }    

    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {
    if ($('#hidIsTemp').val() === 'N') {
        TOPCO.setFormValue('FRM071', 'Year', $('#hidYear').val());
        TOPCO.setFormValue('FRM071', 'WeekNumber', $('#hidWeekNumber').val());
        TOPCO.setFormValue('FRM071', 'WeekStartDate', $('#hidWeekStartDate').val());
        TOPCO.setFormValue('FRM071', 'WeekEndDate', $('#hidWeekEndDate').val());
        TOPCO.setFormValue('FRM071', 'Date1', $('#hidDate1').val());
        TOPCO.setFormValue('FRM071', 'Date2', $('#hidDate2').val());
        TOPCO.setFormValue('FRM071', 'Date3', $('#hidDate3').val());
        TOPCO.setFormValue('FRM071', 'Date4', $('#hidDate4').val());
        TOPCO.setFormValue('FRM071', 'Date5', $('#hidDate5').val());
        TOPCO.setFormValue('FRM071', 'Date6', $('#hidDate6').val());
        TOPCO.setFormValue('FRM071', 'Date7', $('#hidDate7').val());
    }   

    TOPCO.setFormValue('FRM071', 'SumSun', $('#txtSumSun input').val());
    TOPCO.setFormValue('FRM071', 'SumMon', $('#txtSumMon input').val());
    TOPCO.setFormValue('FRM071', 'SumTues', $('#txtSumTues input').val());
    TOPCO.setFormValue('FRM071', 'SumWed', $('#txtSumWed input').val());
    TOPCO.setFormValue('FRM071', 'SumThur', $('#txtSumThur input').val());
    TOPCO.setFormValue('FRM071', 'SumFri', $('#txtSumFri input').val());
    TOPCO.setFormValue('FRM071', 'SumSat', $('#txtSumSat input').val());
    TOPCO.setFormValue('FRM071', 'SumTotal', $('#txtSumTotal input').val());

    TOPCO.setFormValue('FRM071', 'Date1_M_Desc', $('#txtDate1_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date1_A_Desc', $('#txtDate1_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date2_M_Desc', $('#txtDate2_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date2_A_Desc', $('#txtDate2_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date3_M_Desc', $('#txtDate3_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date3_A_Desc', $('#txtDate3_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date4_M_Desc', $('#txtDate4_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date4_A_Desc', $('#txtDate4_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date5_M_Desc', $('#txtDate5_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date5_A_Desc', $('#txtDate5_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date6_M_Desc', $('#txtDate6_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date6_A_Desc', $('#txtDate6_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date7_M_Desc', $('#txtDate7_M_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Date7_A_Desc', $('#txtDate7_A_Desc textarea').val());
    TOPCO.setFormValue('FRM071', 'Important', $('#txtImportant textarea').val());


    TOPCO.setFormValue('FRM071', 'ReviewJob', $('#txtReviewJob textarea').val());
    TOPCO.setFormValue('FRM071', 'NextWeekJob', $('#txtNextWeekJob textarea').val());
}
function setD1Value() {
    if (everyDataRow === undefined) return;
    var jobtopic = everyDataRow['JobTopic'];
    var jobscript = everyDataRow['JobScript'];
    var sun = everyDataRow['Sun'];
    var mon = everyDataRow['Mon'];
    var tues = everyDataRow['Tues'];
    var wed = everyDataRow['Wed'];
    var thur = everyDataRow['Thur'];
    var fri = everyDataRow['Fri'];
    var sat = everyDataRow['Sat'];
    var total = everyDataRow['Total'];

    var grid = agent.findGridFromTableName('', 'FRM071_D1');
    var index = grid.Blocks.length - 1;

    grid.appendBlock(0);
    index++;

    grid.Blocks[index].Eles[1].setValue(jobtopic);
    grid.Blocks[index].Eles[2].setValue(jobscript);
    grid.Blocks[index].Eles[3].setValue(format(sun));
    grid.Blocks[index].Eles[4].setValue(format(mon));
    grid.Blocks[index].Eles[5].setValue(format(tues));
    grid.Blocks[index].Eles[6].setValue(format(wed));
    grid.Blocks[index].Eles[7].setValue(format(thur));
    grid.Blocks[index].Eles[8].setValue(format(fri));
    grid.Blocks[index].Eles[9].setValue(format(sat));
    grid.Blocks[index].Eles[10].setValue(total);
}

function getDate() {
    var now = new Date(); //當前日期
    var nowDayOfWeek = now.getDay(); //今天是本週的第幾天
    var nowDay = now.getDate(); //當前日
    var nowMonth = now.getMonth(); //當前月
    var nowYear = now.getFullYear(); //當前年
    var weekStartDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek);//本週第一天
    var weekEndDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek + 6);//本週最後一天
    var yearStartDate = new Date(nowYear, 0, 1);//年度第一天
    var days = Math.floor((now - yearStartDate) / (24 * 60 * 60 * 1000));
    var weekNumber = Math.ceil(days / 7);//本週是第幾週

    //當前時間的星期為週五或週六:判斷星期為：五六：抓取下週的週數
    if (nowDayOfWeek == '5' || nowDayOfWeek == '6') {
        weekNumber = weekNumber + 1;
        weekStartDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek + 7);
        weekEndDate = new Date(nowYear, nowMonth, nowDay - nowDayOfWeek + 13);
    }

    if ($('#hidIsTemp').val() == 'N') {
        $('#lblYear').text(nowYear);
        $('#lblWeekNumber').text(weekNumber);
        $('#lblWeekStartDate').text(formatDate(weekStartDate));
        $('#lblWeekEndDate').text(formatDate(weekEndDate));
        $('#lblYear1').text(nowYear);
        $('#lblWeekNumber1').text(weekNumber);
        $('#lblWeekStartDate1').text(formatDate(weekStartDate));
        $('#lblWeekEndDate1').text(formatDate(weekEndDate));
    }
    
    $('#hidYear').val(nowYear);
    $('#hidWeekNumber').val(weekNumber);
    $('#hidWeekStartDate').val(formatDate(weekStartDate));
    $('#hidWeekEndDate').val(formatDate(weekEndDate));

    for (var i = 1; i < 8; i++) {
        if ($('#hidIsTemp').val() == 'N') {
            $('#lblDate' + i).text(formatDate(new Date(weekStartDate.getFullYear(), weekStartDate.getMonth(), weekStartDate.getDate() - weekStartDate.getDay() + i - 1)));
            $('#lblSbuDate' + i).text(formatDate(new Date(weekStartDate.getFullYear(), weekStartDate.getMonth(), weekStartDate.getDate() - weekStartDate.getDay() + i - 1)));
        }

        $('#hidDate' + i).val(formatDate(new Date(weekStartDate.getFullYear(), weekStartDate.getMonth(), weekStartDate.getDate() - weekStartDate.getDay() + i - 1)));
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

function AddRow(e, row, val) {
    var grid = agent.findGridFromTableName('', 'FRM071_D1');
    grid.appendBlock(1);
    everyDataRow = row;
}

function DelRow(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM071_D1');
    grid.deleteBlocks(index - 1, 1);
}

function sum(type) {
    var sum = numeral(0); //預設要宣告這樣，才不會因為切換注音而跳錯誤訊息
    var length = type.length;
    var start = numeral(parseFloat(type));

    if (length === undefined) {
        sum = start; //頁面載入預設的值
    }

    for (var i = 0; i < type.length; i++) {
        sum = sum.add(type[i]); //加總每一個row的時數
    }

    return format(sum.value());
}

function everysum(sun, mon, tues, wed, thur, fri, sat) {
    var arr = [sun, mon, tues, wed, thur, fri, sat];
    var sum = numeral(0);
    for (var i = 0; i < arr.length; i++) {
        sum = sum.add(arr[i]);
    }
    return format(sum.value());
}

function format(number) {
    return numeral(number).format('0.0');
}

function GetPlan() {
    var cocode = YZSoft.LoginUser.CoCode;
    var empno = YZSoft.LoginUser.Account;

    if (cocode == "" && empno == "") return;

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm071.ashx?method=GetPlan&CoCode=' + cocode + '&EmpNo=' + empno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }
            var grid = agent.findGridFromTableName('', 'FRM071_D1');
            var jobtopicary = data.jobtopic.split(',');
            for (var i = 0; i < data.count; i++) {
                grid.appendBlock(0);
                grid.Blocks[i].Eles[1].setValue(jobtopicary[i]);
            }
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN($(el).find('input').val())) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}