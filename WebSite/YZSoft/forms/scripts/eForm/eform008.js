function applyDoTransaction(data) {
    TOPCO.tempData = data;

    setValue();
    if (!validation(data)) return false;

    var warningMsg = '';
    if (data.FormData.FRM008.isdelayed == "Y") {
        var openday = $('#hidOpenday').val();
        warningMsg += validateMsg["delayWarning"].replace('{0}', openday) + '\r\n';
    }
    var currentDate = new Date();
    var regdate = new Date(data.FormData.FRM008.regdates);
    if (currentDate.getDate() > 10 && currentDate.getMonth() - regdate.getMonth() > 0) {
        warningMsg += validateMsg["regRemind"] + '\r\n';
    }

    var reminderRegCountMsg = $('#hidReminderRegCount').val();
    if (reminderRegCountMsg != '') {
        warningMsg += reminderRegCountMsg + '\r\n';
    }

    if (warningMsg.length > 0) {
        if (!window.confirm(warningMsg)) {
            return false;
        }
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm008.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM008', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM008', 'DestinationUserF', resultData.DestinationUserF);

    var frm008 = data['FormData']['FRM008'];
    var isDelayed = $('#hidDelayed').val() == 'Y' ? '【' + Common['Delayed'] + '】' : '';
    var coname = $('#hidCoName').val();
    var regdate = frm008.regdates;
    if (frm008.regdates != frm008.regdatee) {
        regdate = frm008.regdates + '-' + frm008.regdatee;
    }
    var regresonText = frm008.regreasonname;

    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Common['FormTitle']);
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', isDelayed + Common['FormTitle'] + '-' + coname + ' ' + frm008.empnamec + ' ' + regdate + ' ' + regresonText);

    return true;
}
function tempDoTransaction(data) {
    TOPCO.tempData = data;

    setValue();
    if (!validation(data)) return false;

    var warningMsg = '';
    if (data.FormData.FRM008.isdelayed == "Y") {
        var openday = $('#hidOpenday').val();
        warningMsg += validateMsg["delayWarning"].replace('{0}', openday) + '\r\n';
    }
    var currentDate = new Date();
    var regdate = new Date(data.regdates);
    if (currentDate.getDate() > 10 && currentDate.getMonth() - regdate.getMonth() > 0) {
        warningMsg += validateMsg["regRemind"] + '\r\n';
    }

    var reminderRegCountMsg = $('#hidReminderRegCount').val();
    if (reminderRegCountMsg != '') {
        waringMsg += reminderRegCountMsg + + '\r\n';
    }

    if (warningMsg.length > 0) {
        if (!window.confirm(warningMsg)) {
            return false;
        }
    }

    return true;
}
function afterPostDoTransaction(tempData, data) {
    tempData['FormData'].APP_EFORM_COMMON.FormInstID = data.SN;
    var resultData = TOPCO.ajax('../../Handlers/eForm008.ashx?method=UpdateFormData', tempData['FormData']);
    if (resultData == null) {
        return false;
    }
    return true;
}
function approveDoTransaction(data, action) {
    var bpStation = $("#hidBpStation").val();

    TOPCO.tempData = data;

    if (bpStation == 'F') {
        //action為送件則略過集董簽核
        if ($('#hidIsReportToChairman').val() == 'NO') {
            var groupChairman = $('#hidGroupChairman').val();
            var destinationuserF = $('#hidDestinationUserF').val();
            if (action == '送件' && destinationuserF.indexOf(groupChairman) >= 0) {
                destinationuserF = destinationuserF.replace(';' + groupChairman, '');
                TOPCO.setFormValue('FRM008', 'DestinationUserF', destinationuserF);
            }
        }
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm008.ashx?method=DoTransaction', data['FormData']);

    return true;
}
function recedeApplyHandle() {
    var data = {
        FRM008: agent.FormTablesByName['FRM008'].Rows[0]
    };
    var result = TOPCO.ajax('../../Handlers/eForm008.ashx?method=RecedeApplyHandle', data);

    return result;
}
function validation(data) {
    var msg = '';
    var common = data['FormData']['APP_EFORM_COMMON'];
    var frm008 = data['FormData']['FRM008'];
    var cosign = data['FormData']['APP_EFORM_COSIGN'];
    var validResult = TOPCO.ajax('../../Handlers/eForm008.ashx?method=ValidateFormData', data['FormData']);
    var regreason = frm008.regreason;

    $('.notFilled').removeClass('notFilled');

    //員工檢核
    var empno = frm008.empno;
    if (empno == '') {
        alert(validateMsg["empnoEmpty"]);
        $('#empnoTitle').addClass('notFilled');
        return false;
    }

    //補登原因
    if (regreason == '') {
        alert(validateMsg["regreasonEmpty"]);
        $('#regreasonTitle').addClass('notFilled');
        return false;
    }

    //其他
    if (regreason.indexOf('203') > -1) {
        //臨時卡卡卡號
        //忘帶卡
        var otherregreason = frm008.otherreasonno;
        if (otherregreason == '1') {
            var tempcardno = frm008.tempcardno;
            if (tempcardno == '') {
                alert(validateMsg["tempcardEmpty"]);
                $('#tempcardTitle').addClass('notFilled');
                return false;
            }
        }
        //系統異常
        if (otherregreason == '2') {
            //取的附加檔案
            var files = TOPCO.getUploadFiles().map(function (file) {
                return file.fileid;
            });
            if (files.length == 0) {
                alert(validateMsg["attachFiles"]);
                return false;
            }
        }
    }

    //補登日期檢核
    //1. 開始日期不可大於結束日期
    var regdates = frm008.regdates.replace(/\//g, '-');
    var regdatee = frm008.regdatee.replace(/\//g, '-');
    if (regdates == '' || regdatee == '') {
        alert(validateMsg["regdateEmpty"]);
        $('#regdateTitle').addClass('notFilled');
        return false;
    }
    if (regdates > regdatee) {
        alert(validateMsg["regdateStarEnd"]);
        $('#regdateTitle').addClass('notFilled');
        return false;
    }
    //2. 檢核補登期間是否介於申請日期往前和往後的1個月內
    var currentDate = GetCurrentDate();
    var bounds = getPreviousAndNextMonthBounds(currentDate)
    var lastMonthFirstDay = bounds.firstDayOfPreviousMonth;
    var nextMonthLastDay = bounds.lastDayOfNextMonth;
    if (regdates != '' && regdatee != '') {
        if ((regdates < lastMonthFirstDay || regdates > nextMonthLastDay)
            || (regdatee < lastMonthFirstDay || regdatee > nextMonthLastDay)) {
            alert(validateMsg["regdateOverdue"]);
            return false;
        }
    }
    //3. 檢核資料是否重覆(API)
    if (validResult.DuplicateFormIDs != "") {
        alert(validateMsg["regdateDuplicate"].replace('{0}', validResult.DuplicateFormIDs));
        return false;
    }

    //逾期補登檢核: 逾期補登日期限制須在次月15日(含)前完成提出出勤補登申請
    var currentDate = new Date();
    var regdate = new Date(frm008.regdates);
    if (currentDate.getDate() > 15 && currentDate.getMonth() - regdate.getMonth() > 0) {
        alert(validateMsg["applydateOverdue"]);
        $('#regdateTitle').addClass('notFilled');
        return false;
    }

    //補登時間檢核
    var worktimes_hour = $('#ddlWorktimes_Hour :selected').val();
    var worktimes_min = $('#ddlWorktimes_Min :selected').val();
    if ((worktimes_hour !== '' && worktimes_min === '') || (worktimes_hour === '' && worktimes_min !== '')) {
        alert(validateMsg["worktimesIncomplete"]);
        $('#worktimesTitle').addClass('notFilled');
        return false;
    }
    var worktimee_hour = $('#ddlWorktimee_Hour :selected').val();
    var worktimee_min = $('#ddlWorktimee_Min :selected').val();
    if ((worktimee_hour !== '' && worktimee_min === '') || (worktimee_hour === '' && worktimee_min !== '')) {
        alert(validateMsg["worktimeeIncomplete"]);
        $('#worktimeeTitle').addClass('notFilled');
        return false;
    }
    var resttimes_hour = $('#ddlResttimes_Hour :selected').val();
    var resttimes_min = $('#ddlResttimes_Min :selected').val();
    if ((resttimes_hour !== '' && resttimes_min === '') || (resttimes_hour === '' && resttimes_min !== '')) {
        alert(validateMsg["resttimesIncomplete"]);
        $('#resttimesTitle').addClass('notFilled');
        return false;
    }
    var resttimee_hour = $('#ddlResttimee_Hour :selected').val();
    var resttimee_min = $('#ddlResttimee_Min :selected').val();
    if ((resttimee_hour !== '' && resttimee_min === '') || (resttimee_hour === '' && resttimee_min !== '')) {
        alert(validateMsg["resttimeeIncomplete"]);
        $('#resttimeeTitle').addClass('notFilled');
        return false;
    }
    var secWorktimes = timeToMinutes(frm008.worktimes);
    var secWorktimee = timeToMinutes(frm008.worktimee);
    var secResttimes = timeToMinutes(frm008.resttimes);
    var secResttimee = timeToMinutes(frm008.resttimee);
    if (secWorktimes == 0 && secWorktimee == 0 && secResttimes == 0 && secResttimee == 0) {
        alert(validateMsg["regtimeEmpty"]);
        $('#regtimeTitle').addClass('notFilled');
        return false;
    }
    else {
        //填寫完整檢查先後
        if (secWorktimes > 0 && secWorktimee > 0) {
            if (secWorktimes > secWorktimee) {
                alert(validateMsg["worktimeStartEnd"]);
                $('#regtimeTitle').addClass('notFilled');
                return false;
            }
        }
        if (secResttimes > 0 && secResttimee > 0) {
            if (secResttimes > secResttimee) {
                alert(validateMsg["resttimeStartEnd"]);
                $('#regtimeTitle').addClass('notFilled');
                return false;
            }
        }
    }

    //若補登多天, 且包含假日, 且勾選休息開始或休息結束(API)
    var includeHoliday = validResult.IncludeHoliday == "Y" ? true : false;
    if (includeHoliday) {
        alert(validateMsg["holidayRegOnlyOne"]);
        return false;
    }

    //公務
    if (regreason.indexOf('201') > -1) {
        //公務洽辦對象
        var object = frm008.object;
        if (object == '') {
            alert(validateMsg["objectEmpty"]);
            $('#objectTitle').addClass('notFilled');
            return false;
        }
    }
    //原因說明
    var reasonlist = frm008.reasonlist;
    if (reasonlist == '') {
        alert(validateMsg["reasonListEmpty"]);
        $('#reasonlistTitle').addClass('notFilled');
        return false;
    }
    //忘刷卡
    if (regreason.indexOf('1002') > -1) {
        //證明同仁
        var applicant = common.ApplyEmpNo;
        var attester = frm008.attesterno;
        if (attester == "") {
            alert(validateMsg["attesterEmpty"]);
            $('#attesterTitle').addClass('notFilled');
            return false;
        }
        if (applicant == attester) {
            alert(validateMsg["applyEqualAttester"]);
            $('#attesterTitle').addClass('notFilled');
            return false;
        }
    }

    //判斷考勤資料是否能送審
    if (validResult.MonthClosed != "Y") {
        alert(validateMsg["monthClosed"]);
        return false;
    }
    //補登原因為忘刷卡每月次數檢核
    if (validResult.RegCountCheck_Month != "Y") {
        if (validResult.RegCountCheck_Month == "T") {
            $('#hidReminderRegCount').val(validateMsg["regCountCheck_T"]);
        }
        if (validResult.RegCountCheck_Month == "Z") {
            $('#hidReminderRegCount').val(validateMsg["regCountCheck_Z"]);
        }
        if (validResult.RegCountCheck_Month == "N") {
            alert(validateMsg["regCountCheck"]);
            return false;
        }
    }
    //補登原因為忘刷卡每年次數檢核
    if (validResult.RegCountCheck_Year != "Y") {
        alert(validateMsg["regCountCheck_Year"]);
        return false;
    }

    //專案資訊
    var requireProject = $('#hidIsRequireProject').val();
    var projectNo = frm008.projno;
    if (requireProject == "Y" && projectNo == '') {
        alert(validateMsg["projectEmpty"]);
        $('#projectTitle').addClass('notFilled');
        return false;
    }

    //檢核[員工]所屬公司別
    if (validResult.MathchedCorp != "Y") {
        alert(validateMsg["corpNotMatched"].replace('{0}', validResult.apply_corp).replace('{1}', validResult.form_corp));
        return false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function setValue() {
    var formId = 'FRM008';
    var cocode = $('#hidCocode').val();
    var regreason = $('#ddlRegreason :selected').val();
    var regreasonText = $('#ddlRegreason :selected').text();
    var otherreason = $('#ddlOtherreasonno :selected').val();
    var tempcardno = $('#txtTempcardno input').val();

    var regdates = $('#cpRegdates input').val();
    var regdatee = $('#cpRegdatee input').val();

    var worktimes_hour = $('#ddlWorktimes_Hour :selected').val();
    var worktimes_min = $('#ddlWorktimes_Min :selected').val();
    var worktimee_hour = $('#ddlWorktimee_Hour :selected').val();
    var worktimee_min = $('#ddlWorktimee_Min :selected').val();
    var resttimes_hour = $('#ddlResttimes_Hour :selected').val();
    var resttimes_min = $('#ddlResttimes_Min :selected').val();
    var resttimee_hour = $('#ddlResttimee_Hour :selected').val();
    var resttimee_min = $('#ddlResttimee_Min :selected').val();

    var projectNo = $('#ddlProjno :selected').val();
    var projectName = $('#ddlProjno :selected').text();

    var isdelayed = $('#hidDelayed').val();
    var issales = $('#hidIsSales').val();

    TOPCO.setFormValue(formId, "regreason", regreason);
    TOPCO.setFormValue(formId, "regreasonname", regreasonText);
    TOPCO.setFormValue(formId, "regdates", regdates);
    TOPCO.setFormValue(formId, "regdatee", regdatee);

    if (worktimes_hour != '' && worktimes_min != '') {
        TOPCO.setFormValue(formId, "worktimes", worktimes_hour + ':' + worktimes_min);
    }
    if (worktimee_hour != '' && worktimee_min != '') {
        TOPCO.setFormValue(formId, "worktimee", worktimee_hour + ':' + worktimee_min);
    }

    if (issales == 'Y') {
        if (resttimes_hour != '' && resttimes_min != '') {
            TOPCO.setFormValue(formId, "resttimes", resttimes_hour + ':' + resttimes_min);
        }
        if (resttimee_hour != '' && resttimee_min != '') {
            TOPCO.setFormValue(formId, "resttimee", resttimee_hour + ':' + resttimee_min);
        }
    }

    //公務
    if (regreason.indexOf('201') > -1) {
        TOPCO.setFormValue(formId, "otherreasonno", null);
        TOPCO.setFormValue(formId, "tempcardno", null);
    }
    //忘刷卡
    if (regreason.indexOf('1002') > -1) {
        TOPCO.setFormValue(formId, "otherreasonno", null);
        TOPCO.setFormValue(formId, "tempcardno", null);
    }
    //其他
    if (regreason.indexOf('203') > -1) {
        if (otherreason == '1') {
            TOPCO.setFormValue(formId, "tempcardno", tempcardno);
        }
    }

    if (projectNo != '') {
        TOPCO.setFormValue(formId, "projno", projectNo);
        TOPCO.setFormValue(formId, "projname", projectName);
        if (!((cocode == 'H' || cocode == 'H01') && (projectNo.charAt(3) == 'D' || projectNo.charAt(3) == 'Q'))) {
            var pjInfo = GetProjectInfo(projectNo);
            TOPCO.setFormValue(formId, "smempno", pjInfo.sm);
            TOPCO.setFormValue(formId, "smempname", pjInfo.smname);
            TOPCO.setFormValue(formId, "pmempno", pjInfo.pm);
            TOPCO.setFormValue(formId, "pmempname", pjInfo.pmname);
        }
    }

    TOPCO.setFormValue(formId, "isdelayed", isdelayed);
    TOPCO.setFormValue(formId, "isstaff", $('#hidIsStaff').val());
    TOPCO.setFormValue(formId, "isHRFinish", $('#hidIsHRFinish').val());
}
function includeHighChange(val, e, target) {
    var cocode = $('#hidCocode').val();
    var includehigh = val == 1 ? "Y" : "N";
    var attesterCacheName = ccAttester_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#ccAttester'));
    TOPCO.ajax('../../Handlers/eForm008.ashx?method=SetAttesterListCache&cacheName=' + attesterCacheName + '&cocode=' + cocode + '&includehigh=' + includehigh);

}
function regtimeChecked(trigger) {
    const triggerId = trigger.id;
    const timeTypes = {
        'Worktimes': '#ddlWorktimes',
        'Resttimes': '#ddlResttimes',
        'Resttimee': '#ddlResttimee',
        'Worktimee': '#ddlWorktimee'
    };

    // 找出觸發的時間類型
    const timeType = Object.keys(timeTypes).find(type => triggerId.includes(type));
    if (!timeType) return;

    const selector = timeTypes[timeType];
    const $hourSelect = $(`${selector}_Hour select`);
    const $minSelect = $(`${selector}_Min select`);
    const $hourDiv = $(`${selector}_Hour`);
    const $minDiv = $(`${selector}_Min`);

    if (trigger.checked) {
        // 啟用時間選擇
        $hourSelect.prop('disabled', false);
        $minSelect.prop('disabled', false);
        $hourDiv.removeClass('disabled');
        $minDiv.removeClass('disabled');
    } else {
        // 停用時間選擇
        $hourSelect.prop('disabled', true);
        $minSelect.prop('disabled', true);
        $hourDiv.addClass('disabled');
        $minDiv.addClass('disabled');
        $hourSelect.val('');
        $minSelect.val('');
    }
}
function regreasonChange(val, e, target) {
    $('.divTempcard').hide();
    $('.divObject').hide();
    $('.divAttester').hide();
    $('.divRegdatee').hide();
    $('#cpRegdatee').hide();

    $('.notFilled').removeClass('notFilled');

    var regdates = $('#cpRegdates input').val()
    var regreason = $('#ddlRegreason :selected').val();
    //公務
    if (regreason.indexOf('201') > -1) {
        $('.divObject').show();
        $('#cpRegdatee').show();
        $('.divRegdatee').show();
    }
    //忘刷卡
    if (regreason.indexOf('1002') > -1) {
        $('.divAttester').show();
        $('#cpRegdatee input').val(regdates)
    }
    //其他
    if (regreason.indexOf('203') > -1) {
        $('.divTempcard').show();
        $('#cpRegdatee input').val(regdates)
    }
    regdateChange();
}
function otherregreasonChange(val, e, target) {
    var otherregreason = $('#ddlOtherreasonno :selected').val();
    if (otherregreason == '1') {
        $('#txtTempcardno').show();
        if ($('#txtTempcardno input').val() == '0000') {
            $('#txtTempcardno input').val('');
        }
        $('#tempcardTitle').html(Common["TempCard"]);
    }
    if (otherregreason == '2') {
        $('#txtTempcardno').hide();
        $('#txtTempcardno input').val('0000');
        $('#tempcardTitle').html(Common["SystemError"]);
    }
}
function regdateChange(val, e, target) {
    $('.divIsDelayed').hide();
    $('#hidDelayed').val('N')

    $('.divSales').hide();
    $('#hidIsSales').val('N')

    if ($('#hidTaskId').val() != '') {
        return;
    }

    if ($('#cpRegdatee input').val() == '') {
        var now = new Date();
        var formatedDate = formatInputDate(now);
        $("#cpRegdates input").val(formatedDate);
        $("#cpRegdatee input").val(formatedDate);
    }

    var regreason = $('#ddlRegreason :selected').val();
    //不為公務
    if (regreason.indexOf('201') < 0) {
        var regdates = $('#cpRegdates input').val()
        $('#cpRegdatee input').val(regdates)
    }

    var delayResult = CheckIsDelay();
    if (delayResult != null) {
        if (delayResult.IsDelayed == "Y") {
            $('.divIsDelayed').show();
            $('#hidDelayed').val('Y')
        }
        else if (delayResult.IsDelayed != 'N') {
            alert(delayResult.IsDelayed);
        }
    }

    var salesResult = CheckIsSales();
    if (salesResult != null) {
        if (salesResult.IsSales == "Y") {
            $('.divSales').show();
            $('#hidIsSales').val('Y')
        }
        else if (salesResult.IsSales != 'N') {
            alert(salesResult.IsSales);
        }
    }

}
function CheckIsDelay() {
    var openday = $('#hidOpenday').val();
    var empno = $('#ccEmpList_xtxt_Value input').val();
    var regdate = $('#cpRegdates input').val();

    if (openday == "" || empno == "" || regdate == "") {
        return null
    }
    return TOPCO.ajax('../../Handlers/eForm008.ashx?method=CheckIsDelayed&openday=' + openday + '&empno=' + empno + '&regdate=' + regdate);
}
function CheckIsSales() {
    var empno = $('#ccEmpList_xtxt_Value input').val();
    var regdates = $('#cpRegdates input').val();
    var regdatee = $('#cpRegdatee input').val();

    if (empno == "" || regdates == "" || regdatee == "") {
        return null
    }
    return TOPCO.ajax('../../Handlers/eForm008.ashx?method=CheckIsSales&empno=' + empno + '&regdates=' + regdates + '&regdatee=' + regdatee);
}
function GetProjectInfo(projectNo) {
    return TOPCO.ajax('../../Handlers/eForm008.ashx?method=GetProjectInfo&projectno=' + projectNo);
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

    var year = currentDate.getFullYear();
    var month = String(currentDate.getMonth() + 1).padStart(2, '0');
    var day = String(currentDate.getDate()).padStart(2, '0');

    return `${year}-${month}-${day}`;
}
function timeToMinutes(time) {
    if (time === undefined) return 0;
    const [hours, minutes] = time.split(":").map(Number);
    return hours * 60 + minutes;
}
//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function emplistChange(e, row, val) {
    var empno = row.EMPNO;
    var applier = $('#hidEmpno').val();
    if (applier != empno) {
        $('#divIsAgent').show();
    }
    else {
        $('#divIsAgent').hide();
    }
    regdateChange();
}