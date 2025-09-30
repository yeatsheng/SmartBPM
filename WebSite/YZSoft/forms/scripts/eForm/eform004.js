function applyDoTransaction(data, action) {
    var bpStation = $("#hidBpStation").val();
    TOPCO.tempData = data;

    if ((bpStation === '' || bpStation === 'I') && !validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm004.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM004', key, val);
    }
    if (bpStation === '' || bpStation === 'I') {
        //電子代理流程
        if ($('#chkSetagent_0').is(':checked') === true)
            TOPCO.setFormValue('FRM004', 'Set_eflow_agent', 'Y');
        else
            TOPCO.setFormValue('FRM004', 'Set_eflow_agent', 'N');
        if ($('#chkSetagent_1').is(':checked') === true)
            TOPCO.setFormValue('FRM004', 'Set_weberp_agent', 'Y');
        else
            TOPCO.setFormValue('FRM004', 'Set_weberp_agent', 'N');

        //收件匣主旨設定
        var leavedate = data['FormData']['FRM004']['Leave_begin_date'] === data['FormData']['FRM004']['Leave_end_date'] ? data['FormData']['FRM004']['Leave_begin_date'] + ' ' + data['FormData']['FRM004']['Leave_begin_time'] + '~' + data['FormData']['FRM004']['Leave_end_time'] : data['FormData']['FRM004']['Leave_begin_date'] + ' ' + data['FormData']['FRM004']['Leave_begin_time'] + '~' + data['FormData']['FRM004']['Leave_end_date'] + ' ' + data['FormData']['FRM004']['Leave_end_time'];
        var leavearr = [];
        $('#tableD1 tr #lblleave_type_name').each(function () {
            leavearr.push($(this).find('span').text());
        });
        var leaveresult = leavearr.length > 1 ? leavearr.join('/') : leavearr[0]; //假別名稱
        var latestr = $('#hidLate_applied_form input').val() === 'Y' ? validateMsg["OverNoteValue"] + ' ' : ''; //逾期申請顯示
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', latestr + $('#uceFormHeader_lblFolio').text() + '-' + $('#hidCorporationName input').val() + ' ' + data['FormData']['FRM004']['Empnamec'] + ' ' + leavedate + ' ' + leaveresult);

        if (action == '送件') {
            var savedatacheck = TOPCO.ajax('../../Handlers/eForm004.ashx?method=saveLeaveData&Action=Check&FormInstId=0', data['FormData']);
            if (savedatacheck[0]['string'][0] !== 'Y') {
                alert(savedatacheck[0]['string'][1]);
                TOPCO.log(TOPCO.LogLevel.Information, savedatacheck[0]['string'][1]);
                return false;
            }
        }
        //逾期申請跳提示訊息
        if (data['FormData']['FRM004']['Late_applied_form'] === 'Y') {
            var cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
            var str = validateMsg["OverNoteValue"];
            if (cocode === '003') {
                var has008 = false;
                $('#tableD1 tr #hidleave_type_code').each(function () {
                    if ($(this).find('input').val() !== cocode + '008') {
                        has008 = true;
                        return false;
                    }
                });
            }
            //if (cocode === 'H' || cocode === 'H01') {
            //    alert(str + validateMsg["OverNotePassValue"]);
            //    return false; //逾期不可送審
            //}
            if (cocode === 'H' || cocode === 'H01'||cocode === 'A01' || cocode === 'J18' || cocode === 'J07' || cocode === 'J10' || (cocode === '003' && has008))
                return confirm(str + validateMsg["OverNoteSupers3Value"]); //總經理層級
            else return confirm(str + validateMsg["OverNoteSupers1Value"]); //執行長層級
        }
        //超過部門人數上限跳提示訊息
        if (data['FormData']['FRM004']['Exceed_dept_limit'] === 'Y') {
            return confirm(validateMsg['OverCountNoteValue1']);
        }
    }
    if (bpStation === 'C') {
        InsertAgentData();
        if (!$('#divAgent').hasClass('d-none')) {
            InsertAgentDataNewAgent();
        }
        if ($('#uceFormComment_txtComment').val() !== '')
            TOPCO.setFormValue('FRM004', 'IsHaveComments', 'Y');
    }

    return true;
}
function validation(data) {
    var msg = '';
    var common = data['FormData']['APP_EFORM_COMMON'];
    var frm004 = data['FormData']['FRM004'];
    var cocode = common['Cocode'];
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var emptypeid = $('#hidEmployTypeId input').val(); //判斷約聘員工
    var empgrade = $('#hidGrade input').val(); //員工職等
    var isdisaster = true;
    //取得附加檔案
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    })
    $("div[id=lblEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblRemarksTitle]").find('span').removeClass('font-red');
    $("div[id=lblAgentTitle]").find('span').removeClass('font-red');
    $("div[id=lblefAgentTitle]").find('span').removeClass('font-red');
    $("div[id=lblReplaceEmpTitle]").find('span').removeClass('font-red');
    $("div[id=lblProjectTitle]").find('span').removeClass('font-red');
    //請假明細只有防災假就是true，若還有其他的會是false
    $("div[id=hidleave_type_code]").each(function () {
        var leavetypecode = $(this).find('input').val();
        if (leavetypecode !== companycode + '009') {
            isdisaster = false;
            return false; // 提早跳出 each 迴圈
        }
    });
    if (!isdisaster) {
        //不是防災假且專案資訊為空且有顯示專案資訊欄位且請假明細不只防災假才檢核專案資訊
        if (frm004['Remotecreate_Serino'] == '' && frm004['Project_id'] == '' && $('#divproj').is(':visible')) {
            msg += (validateMsg['ProjectValue'] + '\n');
            result = false;
            $("div[id=lblProjectTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm004['Remarks'] == '' || frm004['Remarks'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['RemarksValue'] + '\n');
            result = false;
            $("div[id=lblRemarksTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        //不是防災假且職務代理人為空且職位不是司機且請假明細不只防災假才檢核職務代理人
        if (frm004['Remotecreate_Serino'] == '' && frm004['Agentid'] == '' && $('#hidJobCode input').val() !== '085') {
            msg += (validateMsg['AgentValue'] + '\n');
            result = false;
            $("div[id=lblAgentTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        //不是防災假且職位不是司機且電子代理流程為空才檢核
        if (frm004['Remotecreate_Serino'] == '' && frm004['Setagent'] == '' && $('#hidJobCode input').val() !== '085') {
            msg += (validateMsg['rblSetagentValue'] + '\n');
            result = false;
            $("div[id=lblefAgentTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm004['Remotecreate_Serino'] == '' && frm004['Setagent'] == 'Y' && ($('#chkSetagent_0').is(':checked') === false && $('#chkSetagent_1').is(':checked') === false)) {
            msg += (validateMsg['efAgentValue'] + '\n');
            result = false;
            $("div[id=lblefAgentTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($('#tableD1 tr #lblleave_type_name').length === 0) {
        msg += (validateMsg['NoLeaveDataValue'] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return false;
    }
    else {
        for (var i = 0; i < $('#tableD1 tr #lblleave_type_name').length - 1; i++) {
            //請假時間必須為連續
            var checkdatetimedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=checkContinuousLeaveDateTime&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&Date1=' + $("div[id=lblend_date]").eq(i).find('span').text() + ' ' + $("div[id=lblend_time]").eq(i).find('span').text() + '&Date2=' + $("div[id=lblbegin_date]").eq(i + 1).find('span').text() + ' ' + $("div[id=lblbegin_time]").eq(i + 1).find('span').text());
            if (checkdatetimedata === null || checkdatetimedata.length === 0) return;
            if (checkdatetimedata[0]['string'][0] === 'N') {
                msg += (validateMsg["CheckDateTimeValue"] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
        }
        for (var i = 0; i < $('#tableD1 tr #lblleave_type_name').length; i++) {
            var leavetypecode = $("div[id=hidleave_type_code]").eq(i).find('input').val();
            //假別選擇公假(健檢半日)(J10不卡控)
            if (cocode !== 'J10' && leavetypecode === companycode + '314' && $('#ucUsereFormHistory_atcAttachForm_txt_Value').val().indexOf('076.') === -1) {
                msg += (validateMsg["WelfareValue"] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
            //請假明細中有需要檢附證明之假別，而且附件數量為0
            var efleavedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEFLeaveIsHaveData&LeaveTypeCode=' + $("div[id=hidleave_type_code]").eq(i).find('input').val() + '&Hours=' + $("div[id=lblhours]").eq(i).find('span').text());
            if (efleavedata.length > 0) {
                TOPCO.setFormValue('FRM004', 'NeedVoucher', 'Y');
                if (files.length === 0) {
                    var isConfirm = confirm(validateMsg["EFLeaveData1"] + efleavedata[0]['LeaveTypeName'] + validateMsg["EFLeaveData2"] + '\n');
                    if (!isConfirm) return;
                }
            }
            else TOPCO.setFormValue('FRM004', 'NeedVoucher', 'N');
            //若符合相關福委會之補助資格
            var validCodes = ['101', '011', '018', '012', '103', '104', '105'].map(code => companycode + code);
            var validCocodes = ['003', 'A', 'A01', 'H', 'H01', 'J07', 'J09', 'J10', 'J17', 'J18', 'K', 'M', 'P'];
            var validEmpType = ['EmployType_001', 'EmployType_002'];
            if (validCodes.includes(leavetypecode) && validCocodes.includes(cocode) && !validEmpType.includes(emptypeid) && empgrade!=='00') {
                var isConfirm = confirm(validateMsg["IsWelfare"]  + '\n');
                if (!isConfirm) return;
            }
            //避免有人在選項加入非防災假應選的選項，防呆
            var DisasterPreventions = ['406', '408', companycode + '009'];
            if (frm004['Remotecreate_Serino'] !== '' && !DisasterPreventions.includes(leavetypecode)) {
                msg += (validateMsg["NotDisPreValue"] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
        }
        var attrankdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmployeeAttendanceRank&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&Date=' + $('#hidLeave_begin_date input').val());
        var attrankresult = attrankdata[0]['string'];
        var begintime = attrankresult[1];
        var endtime = attrankresult[2];
        var issalesrank = attrankresult[5];
        //班次08:00~17:30，請假08:00~17:30，開始或結束時間相減不等於0，才需出現提示
        if (isLeaveHour(begintime, $('#hidLeave_begin_time input').val()) === false || isLeaveHour(endtime, $('#hidLeave_end_time input').val()) === false) {
            //最晚只能到班次結束，最早只能到班次開始
            if ($('#hidLeave_begin_time input').val() < begintime || $('#hidLeave_end_time input').val() > endtime) {
                msg += (validateMsg["AttrankTimeValue1"] + begintime + '~' + endtime + validateMsg["AttrankTimeValue2"] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
            //若請假開始時間-班次開始時間大於0且小於60分鐘
            if (isLeaveWithin1Hour(begintime, $('#hidLeave_begin_time input').val()) === true) {
                var isConfirm = confirm(validateMsg["AttrankTimeValue3"] + begintime + validateMsg["AttrankTimeValue4"] + '\n');
                if (!isConfirm) return;
            }
            //若班次結束時間-請假結束時間大於0且小於60分鐘
            if (isLeaveEndWithin1HourBeforeShiftEnd(endtime, $('#hidLeave_end_time input').val()) === true) {
                var isConfirm = confirm(validateMsg["AttrankTimeValue5"] + endtime + validateMsg["AttrankTimeValue4"] + '\n');
                if (!isConfirm) return;
            }
        }
        //若賣場班且請4小時
        if ($('#lblLeave_hours span').text() === '4' && issalesrank === 'Y') {
            var isConfirm = confirm(validateMsg["AttrankTimeValue6"] + '\n');
            if (!isConfirm) return;
        }
        //請假期間所選擇的職務代理人是否也休假
        if ($('#hidRemotecreate_Serino input').val() === '' && $('#hidJobCode input').val() !== '085' && !isdisaster) {
            var checkempattleavedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=checkEmployeeAttendanceLeave&EmployeeId=' + $('#hidHrm_agent_id input').val() + '&BeginDate=' + $('#hidLeave_begin_date input').val() + '&BeginTime=' + $('#hidLeave_begin_time input').val() + '&EndDate=' + $('#hidLeave_end_date input').val() + '&EndTime=' + $('#hidLeave_end_time input').val());
            if (checkempattleavedata[0]['string'][0] !== 'Y') {
                msg += ($('#atcAgent_txt_Text').val() + validateMsg["AgentIsFail1"] + $('#hidLeave_begin_date input').val() + ' ' + $('#hidLeave_begin_time input').val() + '~' + $('#hidLeave_end_date input').val() + ' ' + $('#hidLeave_end_time input').val() + validateMsg["AgentIsFail2"] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
        }
    }
    //是否擔任別人的代理人
    if ($('#agentinfo tr').length > 0) {
        var isConfirm = false;
        $("#agentinfo tr").each(function (index) {
            isConfirm = confirm($(this).find("td:eq(3)").text().trim() + '~' + $(this).find("td:eq(4)").text().trim() + validateMsg["agentValue1"] + '\n' + $(this).find("td:eq(1)").text().trim() + validateMsg["agentValue2"] + $('#atcAgent_txt_Text').val());
        });
        if (isConfirm) TOPCO.setFormValue('FRM004', 'Agent_transfer', 'Y');
        else TOPCO.setFormValue('FRM004', 'Agent_transfer', 'N');
        return true;
    }
    else TOPCO.setFormValue('FRM004', 'Agent_transfer', 'N'); //沒有資料就是確定沒有
    //已申請離職不可申請超過(含)2個工作天
    var getIsHaveStopDatedata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getIsHaveStopDate', data['FormData']);
    if (getIsHaveStopDatedata.result) {
        msg += (validateMsg["HaveStopDateValue"] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return false;
    }
    //避免因切換公司別誤發(若請假人非國際管理部同仁，則檢核員工公司與表單公司必需一致)
    if ($('#hidCorporationCode input').val() !== companycode && $('#hidDepartmentCode input').val() !== $('#hidCorporationCode input').val() + '00093') {
        msg += (validateMsg["CoCodeInValidValue1"] + $('#hidCorporationCode input').val() + validateMsg["CoCodeInValidValue2"] + companycode + validateMsg["CoCodeInValidValue3"] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
function ProjectValueChange(val, e, target) {
    TOPCO.showLoading();
    $(target).parent().find('#lblSmempname span').text('');
    $(target).parent().find('#hidSmempno input').val('');
    $(target).parent().parent().find('#lblPmempname span').text('');
    $(target).parent().parent().find('#hidPmempno input').val('');
    $('#hidProject_idc input').val($('#ddlProject_id').find('select option:selected').text());
    if (val === undefined || val === '') {
        $(target).parent().find('#lblSmempname span').text('');
        $(target).parent().find('#hidSmempno input').val('');
        $(target).parent().parent().find('#lblPmempname span').text('');
        $(target).parent().parent().find('#hidPmempno input').val('');
        TOPCO.showLoading(false);
        return;
    }
    var smempdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getSmemp&ProjNo=' + val);
    if (smempdata.length === 0) {
        TOPCO.showLoading(false);
        return;
    }
    //申請人若是工地主任, 則不將工號寫入Smempno和Smempname
    if (YZSoft.LoginUser.Account !== smempdata[0].EMPNO) {
        $(target).parent().find('#lblSmempname span').text(smempdata[0].EMPNAMEC);
        $(target).parent().find('#hidSmempno input').val(smempdata[0].EMPNO);
    }
    var pmempdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getPmemp&ProjNo=' + val);
    if (pmempdata.length === 0) {
        TOPCO.showLoading(false);
        return;
    }
    //申請人若是專案經理, 則不將工號寫入Pmempno和Pmempname,
    if (YZSoft.LoginUser.Account !== pmempdata[0].EMPNO) {
        $(target).parent().parent().find('#lblPmempname span').text(pmempdata[0].EMPNAMEC);
        $(target).parent().parent().find('#hidPmempno input').val(pmempdata[0].EMPNO);
    }
    TOPCO.showLoading(false);
    return false;
}
function ReplaceEmpValueChange(val,serino, e, target) {
    $('#hidEmpnamec input').val($('#ddlEmpno').find('select option:selected').text());
    EmpData(val);
    GetProjects(val);
    LeaveType(val,serino);
    if (val === YZSoft.LoginUser.Account)
        return true;
    else return false;
}
//自動發起專用
function IsAutoValueChange(val, e, target) {
    var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
    var companycode = padCompanyCode(cocode); //公司別要3碼
    if (val === '' || val === undefined) {
        //請假人職稱為司機職務代理人設為唯讀，不開放填寫
        if ($('#hidJobCode input').val() === '085') {
            $('#atcAgent input').prop('disabled', true);
            $('#atcAgent').addClass('bg-gray');
            $('#rblSetagent_0').prop('disabled', true);
            $('#rblSetagent_1').prop('disabled', true);
            $('#ucSelectCoSign_macCoSign').prop('disabled', true);
            $('#ucSelectCoSign_macCoSign').addClass('bg-gray');
        }
        return false;
    }
    else {
        GetCreateAlert(companycode, val);
        $('#dtpBeginDate input').prop('disabled', true);
        $('#dtpEndDate input').prop('disabled', true);
        $('div.yz-xform-field-trigger-date').remove();
        $('#dtpBeginDate input').val($('#hidLeave_begin_date input').val());
        $('#dtpEndDate input').val($('#hidLeave_end_date input').val());
        DisasterDataDisabled();
        return true;
    }
}
function BeginDateValueChange(val, e, target) {
    var dayOfWeek = GetDayOfWeek(val);
    $(target).find('span').text(GetWeek(dayOfWeek));
    $('#hidBeginWeek input').val(dayOfWeek);
}
function EndDateValueChange(val, e, target) {
    var dayOfWeek = GetDayOfWeek(val);
    $(target).find('span').text(GetWeek(dayOfWeek));
    $('#hidEndWeek input').val(dayOfWeek);
}
function GetDayOfWeek(inputDate) {
    var date = null;

    // 如果是 Date 物件
    if (inputDate instanceof Date) {
        date = inputDate;
    }
    // 如果是字串
    else if (typeof inputDate === 'string') {
        // 移除前後空白
        var trimmed = inputDate.trim();

        // 嘗試用 - 或 / 分割
        var parts = trimmed.split(/[-\/]/);

        if (parts.length === 3) {
            var y = parseInt(parts[0], 10);
            var m = parseInt(parts[1], 10) - 1; // 月份從 0 開始
            var d = parseInt(parts[2], 10);

            date = new Date(y, m, d);
        } else {
            return null; // 格式不符
        }
    }
    // 其他情況無效
    else {
        return null;
    }

    // 驗證日期
    if (!(date instanceof Date) || isNaN(date.getTime())) {
        return null;
    }

    return date.getDay(); // 0~6 (週日=0)
}
function BeginTimeValueChange(val, e, target) {
    if (val === 4)
        return false;
    else {
        $('#ddlBeginH select').val('');
        $('#ddlBeginM select').val('');
        return true;
    }
}
function EndTimeValueChange(val, e, target) {
    if (val === 4)
        return false;
    else {
        $('#ddlEndH select').val('');
        $('#ddlEndM select').val('');
        return true;
    }
}
function SetagentValueChange(val, e, target) {
    if (val === 'Y')
        return false;
    else {
        $('#chkSetagent_0').prop('checked', false);
        $('#chkSetagent_1').prop('checked', false);
        return true;
    }     
}
function GetProjects(val) {
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getProject&EmpNo=' + val);
    $('#ddlProject_id select').empty();
    if (data === null || data.length === 0) {
        $('#divproj').hide();
        $('#divsmepme').hide();
        return;
    }
    else {
        $('#divproj').show();
        $('#divsmepme').show();
        $('#ddlProject_id select').append($('<option>').val('').text(validateMsg['ChooseProj']));
        for (var i = 0; i < data.length; i++) {
            $('#ddlProject_id select').append($('<option>').val(data[i].PROJNO).text(data[i].PROJNAME));
        }
    }
}
function LeaveType(val, serino) {
    var cocode = $('#hidCoCode').val();
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getLeaveType&EmpNo=' + val + '&CoCode=' + companycode);
    $('#ddlLeaveType select').empty();
    $('#ddlLeaveType select').append($('<option>').val('').text(''));
    if (data === null || data.length === 0) return;
    var finalData = data;
    if (serino !== '') {
        var allowedCodes = ['408', '406', companycode + '009'];
        finalData = data.filter(item => allowedCodes.includes(item.Code));
    }
    for (var i = 0; i < finalData.length; i++) {
        $('#ddlLeaveType select').append($('<option>').val(finalData[i].Code).text(finalData[i].Name).attr('atid', finalData[i].AttendanceTypeId));
    }
}
function EmpData(val) {
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmpData&EmpNo=' + val);
    if (data === null || data.length === 0) return;
    var corporationcode = data[0].corporationcode;
    var corporationname = data[0].corporationname;
    var empguid = data[0].empguid;
    var admrank = data[0].admrank;
    var employtypeid = data[0].employtypeid;
    var grade = data[0].grade;
    var jobcode = data[0].jobcode;
    var departmentcode = data[0].departmentcode;
    $('#hidCorporationCode input').val(corporationcode);
    $('#hidCorporationName input').val(corporationname);
    $('#hidHrm_employee_id input').val(empguid);
    $('#hidAdm_rank input').val(admrank);
    $('#hidEmployTypeId input').val(employtypeid);
    $('#hidGrade input').val(grade);
    $('#hidJobCode input').val(jobcode);
    $('#hidDepartmentCode input').val(departmentcode);
    GetEmpLeaveInfo(empguid,val);
    GetRecentBusinessDay(empguid);
    GetAgentList(val);
    GetDepartment(departmentcode);

    //代填重新選人初始化開始結束日期時間、請假時數、請假明細
    //agent.findGridFromTableName('', 'FRM004_D1').clearBlocks();
    $('#spanovernote').text('');
    $('#spanovercountnote').text('');
    BeginDateValueChange($('#dtpBeginDate input').val(), '', $('#lblBeginWeek'));
    EndDateValueChange($('#dtpEndDate input').val(), '', $('#lblEndWeek'));
    $("input[name*='rblBeginTime']").prop("checked", false);
    $("input[name*='rblEndTime']").prop("checked", false);
    $('#ddlBeginH select').val('');
    $('#ddlBeginM select').val('');
    $('#ddlBeginH select').prop('disabled', true);
    $('#ddlBeginM select').prop('disabled', true);
    $('#ddlEndH select').val('');
    $('#ddlEndM select').val('');
    $('#ddlEndH select').prop('disabled', true);
    $('#ddlEndM select').prop('disabled', true);
    $('#lblLeave_hours span').text(0);
    $('#hidLeave_hours input').val(0);
}
function GetDepartment(code) {
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getDepartment&DepartmentCode=' + code);
    var result = data[0]['string'][1]['diffgr:diffgram']['NewDataSet']["EmployeeData"]["CostTypeCode"];
    if (result === "2")
        $('#hidIsManagementFee input').val('Y');
    else
        $('#hidIsManagementFee input').val('N');
}
function atcAgentValueChange(e, row, text) {
    if (row === undefined) return;
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmpData&EmpNo=' + row.CODE);
    if (data === null || data.length === 0) return;
    var empguid = data[0].empguid;
    $('#hidHrm_agent_id input').val(empguid);
}
function GetAgentList(empno) {
    TOPCO.clearAutoComplete($('#atcAgent')); //清空原本autoComplete的選項
    var atcAgentCacheName = atcAgent_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
    var AtcPostData = {
        EmpNo: empno,
        cacheName: atcAgentCacheName
    };
    TOPCO.ajax('../../Handlers/eForm004.ashx?method=getAgentList', AtcPostData); //autoComplete換上新選項
}
function GetEmpLeaveInfo(guid, empno) {
    TOPCO.showLoading();
    var data = GetEmpLeaveInfo004(guid);
    if (data === null || data.length === 0) return;

    $('#empleaveinfo').empty();
    for (var i = 0; i < data.length; i++) {
        var detailId = data[i]['LeaveTypeId'];
        var leavetypename = (detailId === '406' && data[i]['TotalAmount'] > 0) ? data[i]['LeaveTypeName'] + `<span class="icon-expand">⯈</span><span class="icon-collapse" >⯆</span>` : data[i]['LeaveTypeName'];
        $('#empleaveinfo').append(`
    <tr class="bg-white text-center" data-bs-toggle="collapse" data-bs-target="#detailRow${detailId}" aria-expanded="false" style="cursor:pointer;">
      <td class="d-none">`+ data[i]['LeaveTypeCode'] +`</td>
      <td class="align-middle TBborder col-2">`+ leavetypename +`</td>
      <td class="align-middle TBborder col-2">`+ data[i]['BeginDate'] +`</td>
      <td class="align-middle TBborder col-2">`+ data[i]['EndDate'] +`</td>
      <td class="align-middle TBborder col-2">`+ data[i]['TotalAmount'] +`</td>
      <td class="align-middle TBborder col-2">`+ data[i]['RemainAmount'] +`</td>
      <td class="align-middle TBborder col-2">`+ data[i]['ActualAmount'] +`</td>
    </tr>
  `);
        if (detailId === '406' && data[i]['TotalAmount'] > 0) {
            var detaildata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getAttendanceOTAdjust&EmpNo=' + empno);
            $('#empleaveinfo').append(`
            <tr id="detailRow${detailId}" class="collapse">
                <td colspan="6">
                    <div class="p-3 bg-light rounded">
                        <table class="table table-bordered">
                            <thead class="table-secondary">
                                <tr>
                                    <th class="TBborder bg-gray align-middle col-2">`+ validateMsg['AdjustBeginDateTitle']+`</th>
                                    <th class="TBborder bg-gray align-middle col-2">`+ validateMsg['AdjustDateTitle'] +`</th>
                                    <th class="TBborder bg-gray align-middle col-2">`+ validateMsg['AdjustHoursTitle'] +`</th>
                                    <th class="TBborder bg-gray align-middle col-2">`+ validateMsg['RemainTitle'] +`</th>
                                    <th class="TBborder bg-gray align-middle col-2">`+ validateMsg['ActualAdjustHoursTitle'] +`</th>
                                </tr>
                            </thead>
                            <tbody id='attotajust' style="border-top: none;">                                    
                            </tbody>
                        </table>
                    </div>
                </td>
            </tr>
            `);
            $('#attotajust').empty();
            for (var j = 0; j < detaildata.length; j++) {
                $('#attotajust').append(`
                <tr class="bg-white text-center">
                    <td class="align-middle TBborder col-2">`+ detaildata[j]['AdjustBeginDate'] + `</td>
                    <td class="align-middle TBborder col-2">`+ detaildata[j]['AdjustDate'] + `</td>
                    <td class="align-middle TBborder col-2">`+ detaildata[j]['AdjustHours'] + `</td>
                    <td class="align-middle TBborder col-2">`+ detaildata[j]['Remain'] + `</td>
                    <td class="align-middle TBborder col-2">`+ detaildata[j]['ActualAdjustHours'] + `</td>
                </tr>
                `);
            }
        }
    }
    TOPCO.showLoading(false);
}
function GetRecentBusinessDay(guid) {
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getRecentBusinessDay&EmployeeId=' + guid);
    if (data === null || data.length === 0) return;
    var issuccess = data[0]['string'][0];
    var result = data[0]['string'][1];
    if (issuccess === 'Y') {
        $('#dtpBeginDate input').val(result);
        $('#dtpEndDate input').val(result);
    }
    else {
        var now = new Date(); //當前日期
        var today = formatInputDate(now);
        $('#dtpBeginDate input').val(today);
        $('#dtpEndDate input').val(today);
    }
}
function addD1Row() {
    var cocode = YZSoft.LoginUser.CoCode;
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var attrankdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmployeeAttendanceRank&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&Date=' + $('#dtpBeginDate input').val());
    var attrankresult = attrankdata[0]['string'];
    if (attrankdata[0]['string'][0] === 'N') {
        alert(attrankdata[0]['string'][1]);
        TOPCO.log(TOPCO.LogLevel.Information, attrankdata[0]['string'][1]);
        return;
    }
    var begintime = attrankresult[1];
    var endtime = attrankresult[2];
    var attrankrestdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmployeeAttendanceRankRest&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&Date=' + $('#dtpBeginDate input').val());
    var attrankrestresult = attrankrestdata[0]['string'][1]['diffgr:diffgram']['NewDataSet']['Table1'];
    var attarr = Array.isArray(attrankrestresult) ? attrankrestresult : [attrankrestresult];
    var restbegintime = attarr.length === 1 ? attrankrestresult['RestBeginTime'] : attrankrestresult[2]['RestBeginTime'];
    var restendtime = attarr.length === 1 ? attrankrestresult['RestEndTime'] : attrankrestresult[0]['RestEndTime'];
    var begintimetype = $("input:radio[name='rblBeginTime']:checked").val();
    var endtimetype = $("input:radio[name='rblEndTime']:checked").val();
    var leavetype = $('#ddlLeaveType select').find('option:selected').text();

    //假別不為空
    if (leavetype !== '') {
        //明細已經有此假別
        if ($("#tableD1 td:contains('" + leavetype + "')").length > 0) {
            alert(validateMsg["LeaveTypeExistsValue"]);
            $('#ddlLeaveType select').val('');
            return;
        }
        //請假起日不能大於請假迄日
        if ($('#dtpBeginDate input').val() > $('#dtpEndDate input').val()) {
            alert(validateMsg["DateValue"]);
            return;
        }
        //沒勾選開始時間(全天上午下午其他)
        if (begintimetype === '' || begintimetype === undefined) {
            alert(validateMsg["BeginTimeValue"]);
            return;
        }
        else {
            //選擇開始時間其他要選時分
            if (begintimetype === '4') {
                if (($('#ddlBeginH select').val() === '' && $('#ddlBeginM select').val() === '') || ($('#ddlBeginH select').val() === '' && $('#ddlBeginM select').val() !== '') || ($('#ddlBeginH select').val() !== '' && $('#ddlBeginM select').val() === '')) {
                    alert(validateMsg["BeginTimeValue"]);
                    return;
                }
            }
        }
        //沒勾選結束時間(全天上午下午其他)
        if (endtimetype === '' || endtimetype === undefined) {
            alert(validateMsg["EndTimeValue"]);
            return;
        }
        else {
            //選擇結束時間其他要選時分
            if (endtimetype === '4') {
                if (($('#ddlEndH select').val() === '' && $('#ddlEndM select').val() === '') || ($('#ddlEndH select').val() === '' && $('#ddlEndM select').val() !== '') || ($('#ddlEndH select').val() !== '' && $('#ddlEndM select').val() === '')) {
                    alert(validateMsg["EndTimeValue"]);
                    return;
                }
            }
        }
        var empleaveinfodata = GetEmpLeaveInfo004($('#hidHrm_employee_id input').val());
        var item408,item406,item101;
        $.each(empleaveinfodata, function (i, item) {
            if (item.LeaveTypeId === '408') {
                item408 = item;
            }
            if (item.LeaveTypeId === '406') {
                item406 = item;
            }
            if (item.LeaveTypeId === '101') {
                item101 = item;
            }
        });
        //上海崇誠或蘇州崇越，假別順序年假，年假請完才允許請特別假(調休)，特別假和年假請完才允許請事假
        if (cocode === 'T' || cocode === 'Z') {
            var leavepriority = false;
            if ($('#ddlLeaveType select').val() === companycode + '001') {
                // 先判斷特休
                if (item408) {
                    var usable408 = parseFloat(item408.RemainAmount);
                    if (usable408 > 0) {
                        leavepriority = true;
                        alert(validateMsg["YearLeaveFirst"]);
                    }
                }
                // 再判斷調休，只有當特休不可用時才進來
                if (!leavepriority && item406) {
                    var usable406 = parseFloat(item406.RemainAmount);
                    if (usable406 > 0) {
                        leavepriority = true;
                        alert(validateMsg["SpecialLeaveFirst"]);
                    }
                }
            }
            if ($('#ddlLeaveType select').val() === '406') {
                if (item408) {
                    var usable408 = parseFloat(item408.RemainAmount);
                    if (usable408 > 0) {
                        leavepriority = true;
                        alert(validateMsg["YearLeaveFirst"]);
                    }
                }
            }
            if (leavepriority) {
                TOPCO.showLoading(false);
                return;
            }
        }

        TOPCO.showLoading();
        var grid = agent.findGridFromTableName('', 'FRM004_D1');
        var length = grid.getBlockCountDom();//獲取當前明細表總行數

        var realbegintime = "";
        var realendtime = "";
        if (begintimetype === '1' || begintimetype === '2') realbegintime = begintime;
        if (begintimetype === '3') realbegintime = restbegintime;
        if (begintimetype === '4') realbegintime = $('#ddlBeginH select').val() + ':' + $('#ddlBeginM select').val();
        if (endtimetype === '1' || endtimetype === '3') realendtime = endtime;
        if (endtimetype === '2') realendtime = restendtime;
        if (endtimetype === '4') realendtime = $('#ddlEndH select').val() + ':' + $('#ddlEndM select').val();

        //取得請假時數
        var hoursdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getCalculateLeaveHours&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&LeaveTypeId=' + $('#ddlLeaveType').find('select option:selected').attr('atid') + '&BeginDate=' + $('#dtpBeginDate input').val() + '&BeginTime=' + realbegintime + '&EndDate=' + $('#dtpEndDate input').val() + '&Endtime=' + realendtime + '&Comp=' + companycode);
        var issuccess = hoursdata[0]['string'][0];
        var hoursresult = hoursdata[0]['string'][1];
        if (issuccess === 'Y') {
            var newleavetype = $('#ddlLeaveType select').val().replace(companycode, '');
            var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getFRM004R1&LeaveType=' + newleavetype);
            if (data !== null && data.length > 0) {
                var minleavehours = data[0].MinLeaveHours; //最小時數
                var minleave = false;
                //調休
                if ($('#ddlLeaveType select').val() === '406') {
                    if (item406) {
                        var usable406 = parseFloat(item406.RemainAmount); //剩餘時數
                        //剩餘時數大於等於最小時數且請假時數小於最小時數
                        if (usable406 >= minleavehours && hoursresult < minleavehours) {
                            alert(validateMsg["MinLeave4"] + minleavehours + validateMsg["MinLeave5"]);
                            minleave = true;
                        }
                        //若剩餘時數小於最小時數且請假時數小於剩餘時數
                        if (usable406 < minleavehours && hoursresult < usable406) {
                            alert(validateMsg["MinLeave1"] + usable406 + validateMsg["MinLeave2"] + minleavehours + validateMsg["MinLeave3"]);
                            minleave = true;
                        }
                    }
                }
                //蘇州崇越喪假，規格沒寫喪假剩餘時數怎撈，喪假要聯絡人事開放，不好測試，這段只能盲寫
                if ($('#ddlLeaveType select').val() === '101') {
                    if (item101) {
                        var usable101 = parseFloat(item101.RemainAmount); //剩餘時數
                        if (usable101 >= minleavehours && hoursresult < minleavehours) {
                            alert(validateMsg["MinLeave4"] + minleavehours + validateMsg["MinLeave5"]);
                            minleave = true;
                        }
                        if (usable101 < minleavehours && hoursresult < usable101) {
                            alert(validateMsg["MinLeave1"] + usable101 + validateMsg["MinLeave2"] + minleavehours + validateMsg["MinLeave3"]);
                            minleave = true;
                        }
                    }
                }
                if (minleave) {
                    TOPCO.showLoading(false);
                    return;
                }
            }
            //取到請假時數才新增明細
            grid.appendBlock(0);//增加一行明細  
            $("div[id=lblleave_type_name]").eq(length).find('span').text($('#ddlLeaveType select').find('option:selected').text());
            $("div[id=hidleave_type_Id]").eq(length).find('input').val($('#ddlLeaveType select').find('option:selected').attr('atid'));
            $("div[id=hidleave_type_code]").eq(length).find('input').val($('#ddlLeaveType select').val());
            $("div[id=lblbegin_date]").eq(length).find('span').text($('#dtpBeginDate input').val());
            $("div[id=lblend_date]").eq(length).find('span').text($('#dtpEndDate input').val());
            $("div[id=lblbegin_time]").eq(length).find('span').text(realbegintime);
            $("div[id=lblend_time]").eq(length).find('span').text(realendtime);
            $("div[id=lblhours]").eq(length).find('span').text(hoursresult);
            $("div[id=hidbegin_week]").eq(length).find('input').val($('#hidBeginWeek input').val());
            $("div[id=hidend_week]").eq(length).find('input').val($('#hidEndWeek input').val());
        } 
        else {
            //沒請假時數的假別
            alert(hoursresult);
            TOPCO.log(TOPCO.LogLevel.Information, hoursresult);
            TOPCO.showLoading(false);
            return;
        }        
        //一些要通知的欄位在這邊塞，要動態加減
        getTotalAddDel();
        //清空假別
        $('#ddlLeaveType select').val('');
    }
    else {
        //沒選擇假別跳訊息
        alert(validateMsg["NoLeaveTypeValue"]);
        TOPCO.showLoading(false);
        return;
    }
    TOPCO.showLoading(false);
}
function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM004_D1');
    var length = grid.getBlockCountDom();//獲取當前明細表總行數
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    grid.deleteBlocks(index - 1, 1);
    //一些要通知的欄位在這邊塞，要動態加減
    getTotalAddDel();
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();
    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function getTotalAddDel() {
    //取請假起日最早日期
    var bitems = [];
    $("div[id=lblbegin_date]").each(function (index) {
        var dateText = $(this).find('span').text().trim();
        var timeText = $("div[id=lblbegin_time]").eq(index).find('span').text().trim();
        var dateTimeString = `${dateText} ${timeText}`;
        bitems.push({
            dateTime: dateTimeString
        });
    });
    var earliestItem = Array.isArray(bitems) && bitems.length > 0
        ? bitems.reduce((earliest, current) =>
            new Date(current.dateTime) < new Date(earliest.dateTime) ? current : earliest)
        : null;
    var earliestdate = earliestItem !== null ? earliestItem.dateTime.split(' ')[0] : '';
    var earliesttime = earliestItem !== null ? earliestItem.dateTime.split(' ')[1] : '';
    $('#hidLeave_begin_date input').val(earliestdate);
    $('#hidLeave_begin_time input').val(earliesttime);
    //取請假迄日最晚日期
    var eitems = [];
    $("div[id=lblend_date]").each(function (index) {
        var dateText = $(this).find('span').text().trim();
        var timeText = $("div[id=lblend_time]").eq(index).find('span').text().trim();
        var dateTimeString = `${dateText} ${timeText}`;
        eitems.push({
            dateTime: dateTimeString
        });
    });
    var latestItem = Array.isArray(eitems) && eitems.length > 0
        ? eitems.reduce((latest, current) =>
            new Date(current.dateTime) > new Date(latest.dateTime) ? current : latest)
        : null;
    var latestdate = latestItem !== null ? latestItem.dateTime.split(' ')[0] : '';
    var latesttime = latestItem !== null ? latestItem.dateTime.split(' ')[1] : '';
    $('#hidLeave_end_date input').val(latestdate);
    $('#hidLeave_end_time input').val(latesttime);
    //總請假時數
    var totalhours = 0;
    $("div[id=lblhours]").each(function () {
        var hours = parseFloat($(this).find('span').text());
        totalhours += isNaN(hours) ? 0 : hours;
    });
    $('#lblLeave_hours span').text(totalhours);
    $('#hidLeave_hours input').val(totalhours);

    if (earliestdate === '' || earliestdate === undefined) return;
    var cocode = YZSoft.LoginUser.CoCode;
    var companycode = padCompanyCode(cocode); //公司別要3碼
    GetIsLate(cocode, earliestdate); //逾期申請
    $('#hidIsNotifyHR input').val('N');
    $('#hidIsMailtoWelfareMember input').val('N');
    $('#hidIsOfficialLeave input').val('N');
    $("div[id=hidleave_type_code]").each(function () {
        var leavetypecode = $(this).find('input').val();
        //是否請公傷或謀職
        if (leavetypecode === companycode + '006' || leavetypecode === companycode + '106')
            $('#hidIsNotifyHR input').val('Y');
        //是否通知健檢承辦(表單公司別為崇越(A))
        if (cocode === 'A' && (leavetypecode === companycode + '018' || leavetypecode === companycode + '011' || leavetypecode === companycode + '010'))
            $('#hidIsMailtoWelfareMember input').val('Y');
        //是否請公假方便階層主管流程判斷，統一在前端做掉不要一下前端一下後端做的，該開的資料表欄位還是要開
        if (leavetypecode === companycode + '008')
            $('#hidIsOfficialLeave input').val('Y');
    });
    if ($('#hidRemotecreate_Serino input').val() === '') {
        //明細是否僅為防災假
        if ($("div[id=hidleave_type_code]").length === 1 && $("div[id=hidleave_type_code]").find('input').val() === companycode + '009') {
            $('#hidIsDisasterPrevention input').val('Y');
            DisasterDataDisabled();
        }
        else {
            $('#hidIsDisasterPrevention input').val('N');
            if ($('#hidJobCode input').val() !== '085')
                DisasterDataOpen();
        }
    }
    else
        DisasterDataDisabled();


    //請假明細只有防災假=Y或自動起單(Remotecreate_Serino有值)
    if ($('#hidIsDisasterPrevention input').val() !== 'Y' && $('#hidRemotecreate_Serino input').val() === '')
        GetIsOverDeptCount($('#ddlEmpno select').val(), earliestdate, earliesttime, latestdate, latesttime); //超過部門人數上限
    GetIsAgent($('#ddlEmpno select').val(), earliestdate, earliesttime, latestdate, latesttime); //取得請假人代理的表單
}
function GetIsLate(cocode, earliestdate) {
    if (earliestdate === undefined || earliestdate === '') return;
    var str = validateMsg["OverNoteValue"];
    var now = new Date(); //當前日期
    var today = formatInputDate(now); //取系統當天日期比較保險，誰知道是否先暫存後才發單，那申請日期直接抓當下較準
    var availablebusdata = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getAvailableBusinessDate&EmpNo=' + $('#ddlEmpno select').val() + '&Date=' + earliestdate);
    if (availablebusdata === null || availablebusdata.length === 0) {
        alert(validateMsg["OverNoteNoDataValue"]);
    };
    var availablebusissuccess = availablebusdata[0]['string'][0];
    var availablebusresult = availablebusdata[0]['string'][1];
    if (availablebusissuccess === 'N') {
        alert(validateMsg["OverNoteNoDataValue"]);
    }
    if (today > availablebusresult) {
        //if (cocode === 'H' || cocode === 'H01')
        //    $('#spanovernote').text(str + validateMsg["OverNotePassValue"]);
        if (cocode === 'H' || cocode === 'H01'||cocode === 'A01' || cocode === 'J18' || cocode === 'J07' || cocode === 'J10' || (cocode === '003' && $('#ddlLeaveType select').val() !== '003008'))
            $('#spanovernote').text(str + validateMsg["OverNoteSupers3Value"]);
        else $('#spanovernote').text(str + validateMsg["OverNoteSupers1Value"]);
        $('#hidLate_applied_form input').val('Y'); //逾期申請
    }
    else {
        $('#spanovernote').text('');
        $('#hidLate_applied_form input').val('N');
    }
}
function GetIsOverDeptCount(empno, begindate, begintime, enddate, endtime) {
    $('#spanovercountnote').text('');
    var deptcount = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getDeptCount&EmpNo=' + empno); //部門人數
    var raw = Number(deptcount[0]['string'][1]) * 0.4; //部門請假人數上限
    var overcount = raw < 1 ? Math.ceil(raw) : Math.round(raw); //部門請假人數上限<1無條件進位，>1四捨五入
    //該天部門請假人數
    var getdepartmentleaveData = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getDepartmentLeaveData&EmployeeId=' + $('#hidHrm_employee_id input').val() + '&BeginDate=' + begindate + '&BeginTime=' + begintime + '&EndDate=' + enddate + '&EndTime=' + endtime);
    var result = getdepartmentleaveData[0]['string'][1]['diffgr:diffgram'];
    if (result === null | result === '') {
        $('#hidExceed_dept_limit input').val('N'); //該天部門請假人數沒資料那就沒人請假，所以不會超過部門人數上限
        return;
    }
    var obj = getdepartmentleaveData[0]['string'][1]['diffgr:diffgram']['NewDataSet']['Table1'];
    var dataArray = Array.isArray(obj) ? obj : [obj];
    var uniqueByEmployee = Array.from(
        new Map(dataArray.map(item => [item.EmployeeCode, item])).values()
    );
    var count = uniqueByEmployee.length + 1; //該天部門請假人數需要加自己
    if (count > overcount) {
        $('#spanovercountnote').text(validateMsg["OverCountNoteValue"]);
        $('#hidExceed_dept_limit input').val('Y');
    }
    else {
        $('#spanovercountnote').text('');
        $('#hidExceed_dept_limit input').val('N');
    }       
}
function GetIsAgent(empno, begindate, begintime, enddate, endtime) {
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getIsAgent&EmpNo=' + empno + '&BeginDate=' + begindate + '&BeginTime=' + begintime + '&EndDate=' + enddate + '&EndTime=' + endtime);
    if (data === null || data.length === 0) {
        $('#divAgent').addClass('d-none');
        return;
    } 
    $('#divAgent').removeClass('d-none');
    $('#agentinfo').empty();
    for (var i = 0; i < data.length; i++) {
        var issetagent = validateMsg["NoSetAgent"];
        var isapproved = validateMsg["NoApproved"];
        var begin = new Date(data[i]['Leave_begin_date']);
        var begindayOfWeek = begin.getDay();
        var end = new Date(data[i]['Leave_end_date']);
        var enddayOfWeek = end.getDay();
        var beginweek = GetWeek(begindayOfWeek);
        var endweek = GetWeek(enddayOfWeek);
        if (data[i]["Set_eflow_agent"] === 'Y' || data[i]["Set_weberp_agent"] === 'Y')
            issetagent = validateMsg["SetAgent"];
        if (data[i]['State'].trim() === 'Approved')
            isapproved = validateMsg["Approved"];
        $('#agentinfo').append(`
    <tr class="bg-white text-center">
      <td class="align-middle TBborder col-2">`+ data[i]['FormInstID'] + `</td>
      <td class="align-middle TBborder col-2">`+ data[i]['Empnamec'] + '(' + data[i]['Empno'] + ')' + `</td>
      <td class="align-middle TBborder col-2">`+ data[i]['leave_type_name'] + `</td>
      <td class="align-middle TBborder col-2">`+ data[i]['Leave_begin_date'] + '(' + beginweek + ')' + data[i]['Leave_begin_time'] + `</td>
      <td class="align-middle TBborder col-2">`+ data[i]['Leave_end_date'] + '(' + endweek + ')' + data[i]['Leave_end_time'] + `</td>
      <td class="align-middle TBborder col-1">`+ issetagent + `</td>
      <td class="align-middle TBborder col-1">`+ isapproved + `</td>
    </tr>
  `);
    }
}
//補滿公司別為3碼
function padCompanyCode(code) {
    if (code === undefined || code === '') return;
    if (code.length >= 3) {
        return code;
    } else {
        return code + "X".repeat(3 - code.length);
    }
}
function timeToMinutes(timeStr) {
    var [h, m] = timeStr.split(":").map(Number);
    return h * 60 + m;
}
function isLeaveHour(time1, time2) {
    var time1Minutes = timeToMinutes(time1);
    var time2Minutes = timeToMinutes(time2);
    var diff = time1Minutes - time2Minutes;
    return diff === 0;
}
function isLeaveWithin1Hour(shiftStart, leaveStart) {
    var shiftMinutes = timeToMinutes(shiftStart);
    var leaveMinutes = timeToMinutes(leaveStart);
    var diff = leaveMinutes - shiftMinutes;
    return diff > 0 && diff < 60;
}
function isLeaveEndWithin1HourBeforeShiftEnd(shiftEnd, leaveEnd) {
    var shiftEndMin = timeToMinutes(shiftEnd);
    var leaveEndMin = timeToMinutes(leaveEnd);
    var diff = shiftEndMin - leaveEndMin;
    return diff > 0 && diff < 60;
}
function GetEmpLeaveInfo004(guid){
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getEmployeeLeaveInfo&EmployeeId=' + guid);
    return data;
}
function GetCreateAlert(cocode, serino) {
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getCreateAlert&CoCode=' + companycode + '&Serino=' + serino);
    alert(data.result);
}
function GetFirstSignerBer(cocode) {
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getFirstSignerBer&CoCode=' + companycode);
    if (data.result === 'Y')
        alert(validateMsg["BerValue"]);
}
function GetFirstSignerSick(cocode) {
    var companycode = padCompanyCode(cocode); //公司別要3碼
    var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=getFirstSignerSick&CoCode=' + companycode);
    if (data.result === 'Y')
        alert(validateMsg["SickValue"]);
}
//簽核員工名字及工號顯示
function EmpnamecValue(empno, empname, e, target) {
    var empnamec = empname + '(' + empno + ')';
    $(target).find('span').text(empnamec);
    return false;
}
//簽核代填才出現員工欄位並顯示代填文字
function ReplaceEmpValueChange1(empno, applyempno, e, target) {
    if (empno === applyempno) {
        $('#divEmp').hide();
        return true;
    }
    else {
        $('#divEmp').show();
        return false;
    }
}
//簽核請假明細開始日期顯示
function BeginDateWeekTimeValue(date,week, time, e, target) {
    var beginweektime = date + ' (' + GetWeek(week) + ') ' + time;
    $(target).find('span').text(beginweektime);
    return false;
}
//簽核請假明細結束日期顯示
function EndDateWeekTimeValue(date,week, time, e, target) {
    var endweektime = date + ' (' + GetWeek(week) + ') ' + time;
    $(target).find('span').text(endweektime);
    return false;
}
//將取得的星期數字改為中文
function GetWeek(dayOfWeek) {
    var days = ['SunDay', 'MonDay', 'TuesDay', 'WednesDay', 'ThursDay', 'FriDay', 'SaturDay'];
    return validateMsg[days[dayOfWeek]];
}
function InsertAgentData() {
    var type = false;
    var Proj_Name = 'FRM004';
    try {
        var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=InsertAgentData');
        if (data === null) return false;//其他錯誤回傳null
        if (data.result === "Y") type = true;
        else TOPCO.log(TOPCO.LogLevel.Information, Proj_Name + ':' + 'InsertAgentData' + ':' + '新增資料失敗！');
    } catch (e) {
        var msg = Proj_Name + ':' + 'InsertAgentData' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}
function InsertAgentDataNewAgent() {
    var type = false;
    var Proj_Name = 'FRM004';
    try {
        var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=InsertAgentDataNewAgent');
        if (data === null) return false;//其他錯誤回傳null
        if (data.result === "Y") type = true;
        else TOPCO.log(TOPCO.LogLevel.Information, Proj_Name + ':' + 'InsertAgentDataNewAgent' + ':' + '新增資料失敗！');
    } catch (e) {
        var msg = Proj_Name + ':' + 'InsertAgentDataNewAgent' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}
function FinishHandle(data) {
    TOPCO.showLoading();
    if (SetLeaveApproveResult(1) && DoRollCall())
        return true;
    else {
        TOPCO.log(TOPCO.LogLevel.Information, data.SN + ' 歸檔寫入資料失敗'); //Log紀錄免多語化
        return false;
    }
    TOPCO.showLoading(false);
}
function SetLeaveApproveResult(status) {
    var type = false;
    var Proj_Name = 'FRM004';
    try {
        var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=SetLeaveApproveResult&Status=' + status);
        if (data === null) return false;//其他錯誤回傳null
        var result = JSON.parse(data['result'])[0]['string'][0];
        if (result === "Y") type = true;
        else TOPCO.log(TOPCO.LogLevel.Information, JSON.parse(data['result'])[0]['string'][1]);
    } catch (e) {
        var msg = Proj_Name + ':' + 'SetLeaveApproveResult' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}
function DoRollCall() {
    var type = false;
    var Proj_Name = 'FRM004';
    try {
        var data = TOPCO.ajax('../../Handlers/eForm004.ashx?method=DoRollCall');
        if (data === null) return false;//其他錯誤回傳null
        var result = JSON.parse(data['result'])[0]['string'][0];
        if (result === "Y") type = true;
        else TOPCO.log(TOPCO.LogLevel.Information, JSON.parse(data['result'])[0]['string'][1]);
    } catch (e) {
        var msg = Proj_Name + ':' + 'DoRollCall' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}
function DisasterDataDisabled() {
    $('#txtRemarks textarea').val(validateMsg['DisPre']);
    $('#ddlEmpno select').prop('disabled', true);
    $('#atcAgent input').prop('disabled', true);
    $('#divSelectCoSign textarea').prop('disabled', true);
    $('#atcAgent_txt_Text').prop('disabled', true);
    $('#ddlProject_id select').prop('disabled', true);
    $('#txtRemarks textarea').prop('disabled', true);
    $('#rblSetagent_0').prop('disabled', true);
    $('#rblSetagent_1').prop('disabled', true);
    $('#atcAgent input').val('');
    $('#divSelectCoSign textarea').val('');
    $('#ddlProject_id select').val('');
    $('#rblSetagent_0').prop('checked', false);
    $('#rblSetagent_1').prop('checked', false);
    $('#chkSetagent_0').prop('disabled', true);
    $('#chkSetagent_1').prop('disabled', true);
    $('#chkSetagent_0').prop('checked', false);
    $('#chkSetagent_1').prop('checked', false);
    $('#atcAgent').addClass('bg-gray');
    $('#ucSelectCoSign_macCoSign').prop('disabled', true);
    $('#ucSelectCoSign_macCoSign').addClass('bg-gray');
}
function DisasterDataOpen() {
    $('#ddlEmpno select').prop('disabled', false);
    $('#atcAgent input').prop('disabled', false);
    $('#divSelectCoSign textarea').prop('disabled', false);
    $('#atcAgent_txt_Text').prop('disabled', false);
    $('#ddlProject_id select').prop('disabled', false);
    $('#txtRemarks textarea').prop('disabled', false);
    $('#rblSetagent_0').prop('disabled', false);
    $('#rblSetagent_1').prop('disabled', false);
    $('#atcAgent').removeClass('bg-gray');
    $('#ucSelectCoSign_macCoSign').prop('disabled', false);
    $('#ucSelectCoSign_macCoSign').removeClass('bg-gray');
}