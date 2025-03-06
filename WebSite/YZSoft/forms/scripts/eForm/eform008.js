function applyDoTransaction(data) {
    TOPCO.tempData = data;

    setValue();
    if (!validation(data)) return false;

    var warningMsg = '';
    if (data.FormData.FRM008.isdelayed == "Y") {
        var openday = $('#hidOpenday').val();
        warningMsg += '提醒您，出勤補登日期須於出勤異常當日起' + openday + '個工作日內登錄, 逾期補登將簽核至總經理，請確認！';
    }
    var currentDate = new Date();
    var regdate = new Date(data.regdates);
    if (currentDate.getDate() > 10 && currentDate.getMonth() - regdate.getMonth() > 0) {
        warningMsg += '提醒：以後請注意補登時間請於"當月份"底完成補登,以免影響出缺勤補登權益';
    }


    var resultData = TOPCO.ajax('../../Handlers/eForm008.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM008', 'DestinationUserA', resultData.cosignusers);
    TOPCO.setFormValue('FRM008', 'DestinationUserF', resultData.DestinationUserF);

    return false;
}
function validation(data) {
    debugger;
    var msg = '';
    var common = data['FormData']['APP_EFORM_COMMON'];
    var frm008 = data['FormData']['FRM008'];
    var cosign = data['FormData']['APP_EFORM_COSIGN'];

    //補登日期檢核
    //1. 開始日期不可大於結束日期
    var regdates = frm008.regdates.replace(/\//g, '-');
    var regdatee = frm008.regdatee.replace(/\//g, '-');
    if (regdates > regdatee) {
        msg += "補登日期的開始日期需小於結束日期";
    }
    //2. 檢核補登期間是否介於申請日期往前和往後的1個月內
    var currentDate = GetCurrentDate();
    var bounds = getPreviousAndNextMonthBounds(currentDate)
    var lastMonthFirstDay = bounds.firstDayOfPreviousMonth;
    var nextMonthLastDay = bounds.lastDayOfNextMonth;
    if ((regdates < lastMonthFirstDay || regdates > nextMonthLastDay)
        || (regdatee < lastMonthFirstDay || regdatee > nextMonthLastDay)) {
        msg += "補登日期已逾補登期限！補登起訖日期應於表單發起日往前一個月的月初至往後一個月的月底期限內。";
    }
    //3. 檢核資料是否重覆(API)

    //逾期補登檢核: 逾期補登日期限制須在次月15日(含)前完成提出出勤補登申請
    var currentDate = new Date();
    var regdate = new Date(data.regdates);
    if (currentDate.getDate() > 15 && currentDate.getMonth() - regdate.getMonth() > 0) {
        msg += '表單申請日期已超過期限，無法進行補登！\n逾期補登-應於需補登日期次月15日前完成申請。';
    }

    //公務
    if (true) {        
    }
    //忘刷卡
    if (true) {

    }
    //其他
    if (true) {

    }

    var vaildResult = TOPCO.ajax('../../Handlers/eForm008.ashx?method=DoTransaction', data['FormData']);

    if (msg != '') alert(msg);

    return msg == '';
}
function approveDoTransaction(data) {
    TOPCO.tempData = data;

    return true;
}
function setValue() {
    var formId = 'FRM008';
    var regreason = $('#ddlRegreason :selected').val();
    var regreasonText = $('#ddlRegreason :selected').text();
    var regdates = $('#cpRegdates').val();
    var isdelayed = $('#hidDelayed').val();
    var worktimes_hour = $('#ddlWorktimes_Hour :selected').val();
    var worktimes_min = $('#ddlWorktimes_Min :selected').val();
    var worktimee_hour = $('#ddlWorktimee_Hour :selected').val();
    var worktimee_min = $('#ddlWorktimee_Min :selected').val();
    var resttimes_hour = $('#ddlWorktimes_Hour :selected').val();
    var resttimes_min = $('#ddlWorktimes_Min :selected').val();
    var resttimee_hour = $('#ddlResttimee_Hour :selected').val();
    var resttimee_min = $('#ddlResttimee_Min :selected').val();

    TOPCO.setFormValue(formId, "regreason", regreason);
    TOPCO.setFormValue(formId, "regreasonname", regreasonText);
    TOPCO.setFormValue(formId, "worktimes", worktimes_hour + ':' + worktimes_min);
    TOPCO.setFormValue(formId, "worktimee", worktimee_hour + ':' + worktimee_min);
    TOPCO.setFormValue(formId, "resttimes", resttimes_hour + ':' + resttimes_min);
    TOPCO.setFormValue(formId, "resttimee", resttimee_hour + ':' + resttimee_min);           

    ////公務
    //if (true) {
    //}
    ////忘刷卡
    //if (true) {
    //    TOPCO.setFormValue(formId, "regdatee", regdates);
    //}
    ////其他
    //if (true) {
    //    TOPCO.setFormValue(formId, "regdatee", regdates);
    //}

    TOPCO.setFormValue(formId, "isdelayed", isdelayed);
}
function includeHighChange(val, e, target) {
    var cocode = $('#hidCocode').val();
    var includehigh = val == 1 ? "Y" : "N";
    var attesterCacheName = ccAttester_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#ccAttester'));
    TOPCO.ajax('../../Handlers/eForm008.ashx?method=SetAttesterListCache&cacheName=' + attesterCacheName + '&cocode=' + cocode + '&includehigh=' + includehigh);

}
function regreasonChange(val, e, target) {
    //隱藏全部非共通欄位
    $('.divTempcard').hide();
    $('.divObject').hide();
    $('.divAttester').hide();
    $('.divRegdatee').hide();
    $('#cpRegdatee').hide();

    var regdates = $('#cpRegdates input').val()
    var regreasonText = $('#' + target.id + ' :selected').text()
    if (regreasonText == "公務") {
        $('.divObject').show();
        $('#cpRegdatee').show();
        $('.divRegdatee').show();
    }
    if (regreasonText == "忘刷卡") {
        $('.divAttester').show();
        $('#cpRegdatee input').val(regdates)
    }
    if (regreasonText == "其他") {
        $('.divTempcard').show();
        $('#cpRegdatee input').val(regdates)
    }
}
function regdateChange(val, e, target) {
    debugger;
    $('.divIsDelayed').hide();
    $('#hidDelayed').val('N')

    $('.divSales').hide();
    $('#hidIsSales').val('N')

    var regReason = $('#ddlRegreason :selected').val();
    if (regReason.indexOf('201') < 0) {
        var regdates = $('#cpRegdates input').val()
        $('#cpRegdatee input').val(regdates)
    }

    var delayResult = CheckIsDelay();
    if (delayResult != null) {
        if (delayResult.IsDelayed == "Y") {
            $('.divIsDelayed').show();
            $('#hidDelayed').val('Y')
        }
        else if (delayResult.IsDelayed != '') {
            alert(delayResult.IsDelayed);
        }
    }

    var salesResult = CheckIsSales();
    if (salesResult != null) {
        $('.divSales').show();
        $('#hidIsSales').val('Y')
    }

}
function CheckIsDelay() {
    var openday = $('#hidOpenday').val();
    var empno = $('#hidEmpno').val();
    var regdate = $('#cpRegdates input').val();

    if (openday == "" || empno == "" || regdate == "") {
        return null
    }
    return TOPCO.ajax('../../Handlers/eForm008.ashx?method=CheckIsDelayed&openday=' + openday + '&empno=' + empno + '&regdate=' + regdate);
}
function CheckIsSales() {
    var empno = $('#hidEmpno').val();
    var regdates = $('#cpRegdates input').val();
    var regdatee = $('#cpRegdatee input').val();

    if (empno == "" || regdates == "" || regdatee == "") {
        return null
    }
    return TOPCO.ajax('../../Handlers/eForm008.ashx?method=CheckIsSales&empno=' + empno + '&regdates=' + regdates + '&regdatee=' + regdatee);
}
function getPreviousAndNextMonthBounds(dateString) {
    let date = new Date(dateString.replace(/\//g, '-'));

    let firstDayOfMonth = new Date(date.getFullYear(), date.getMonth(), 1);

    let firstDayOfPreviousMonth = new Date(firstDayOfMonth);
    firstDayOfPreviousMonth.setMonth(firstDayOfPreviousMonth.getMonth() - 1);

    let lastDayOfNextMonth = new Date(firstDayOfMonth);
    lastDayOfNextMonth.setMonth(lastDayOfNextMonth.getMonth() + 2);
    lastDayOfNextMonth.setDate(0); 

    return {
        firstDayOfPreviousMonth: firstDayOfPreviousMonth.toISOString().split('T')[0],
        lastDayOfNextMonth: lastDayOfNextMonth.toISOString().split('T')[0]
    };
}
function GetCurrentDate() {
    var currentDate = new Date();

    // 获取年份、月份和日期
    var year = currentDate.getFullYear();
    var month = String(currentDate.getMonth() + 1).padStart(2, '0'); // getMonth() 返回值从 0 开始，所以需要加 1
    var day = String(currentDate.getDate()).padStart(2, '0');

    // 格式化为 yyyy-MM-dd
    return `${year}-${month}-${day}`;
}