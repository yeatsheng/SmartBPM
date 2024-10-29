var formId = "FRM205";
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    fillD1Table(data);

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm205.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM205', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM205', 'DestinationUserB', resultData.cosignusers);
    TOPCO.setFormValue('FRM205', 'HireDateDayOfWeek', resultData.hiredatedayofweek);
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Common['FormTitle'] + ':' + data.FormData.FRM205.EmpNameC + '(' + data.FormData.FRM205.EmpNo + ')'
        + data.FormData.FRM205.HireDate + '(' + data.FormData.FRM205.HireDateDayOfWeek + ')');
    return true;
}
function approveDoTransaction(data) {
    UpdateD1Table(data);

    TOPCO.tempData = data;

    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', Common['FormTitle'] + ':' + data.FormData.FRM205.EmpNameC + '(' + data.FormData.FRM205.EmpNo + ')'
        + data.FormData.FRM205.HireDate + '(' + data.FormData.FRM205.HireDateDayOfWeek + ')');

    return true;
}
function recedeBackDoTransaction(data) {
    //退件要把IsAdded改回預設值
    var isReject = agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined;
    if (isReject) {
        TOPCO.setFormValue('FRM205', 'EIP_IsAdded', 'N');
        let jobs = document.getElementsByName("jobtype");
        for (let i = 0; i < jobs.length; i++) {
            let job = jobs[i].querySelector('div:first-child').title;

            if (job == "EIPType") {
                agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[3].setValue('2');
                break;
            }

        }
    }
    return true;
}
function fillD1Table(data) {
    let jobs = document.getElementsByName("jobtype");
    for (let i = 0; i < jobs.length; i++) {
        let job = jobs[i].querySelector('div:first-child').title;
        let undertaker = jobs[i].querySelector('div:nth-child(2)').title;
        let result = jobs[i].querySelector('div:nth-child(3) input:checked').value

        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[1].setValue(job);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[2].setValue(undertaker);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[3].setValue(result);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[4].setValue(YZSoft.LoginUser.Account);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[5].setValue(GetDatetimeNow());
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[6].setValue(YZSoft.LoginUser.Account);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[7].setValue(GetDatetimeNow());

        data['FormData']['FRM205_D1'][i].Job = job;
        data['FormData']['FRM205_D1'][i].Undertaker = undertaker
        data['FormData']['FRM205_D1'][i].Result = result;
        data['FormData']['FRM205_D1'][i].SUser = YZSoft.LoginUser.Account;
        data['FormData']['FRM205_D1'][i].SDatetime = GetDatetimeNow();
        data['FormData']['FRM205_D1'][i].XUser = YZSoft.LoginUser.Account;
        data['FormData']['FRM205_D1'][i].XDatetime = GetDatetimeNow();
    }
}
function UpdateD1Table(data) {
    let jobs = document.getElementsByName("jobtype");
    for (let i = 0; i < jobs.length; i++) {
        let result = jobs[i].querySelector('div:nth-child(3) input:checked').value

        if (!jobs[i].querySelector('div:nth-child(3) input:checked').disabled) {
            agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[3].setValue(result);
            agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[4].setValue(YZSoft.LoginUser.Account);
            agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[5].setValue(GetDatetimeNow());

            data['FormData']['FRM205_D1'][i].Result = result;
            data['FormData']['FRM205_D1'][i].XUser = YZSoft.LoginUser.Account;
            data['FormData']['FRM205_D1'][i].XDatetime = GetDatetimeNow();
        }
    }
}
function GetDatetimeNow() {
    var now = new Date();

    var year = now.getFullYear();
    var month = String(now.getMonth() + 1).padStart(2, '0');
    var day = String(now.getDate()).padStart(2, '0');
    var hours = String(now.getHours()).padStart(2, '0');
    var minutes = String(now.getMinutes()).padStart(2, '0');
    var seconds = String(now.getSeconds()).padStart(2, '0');

    return year + '/' + month + '/' + day + ' ' + hours + ':' + minutes + ':' + seconds;

}
function fillCosignUsers() {
    let result = TOPCO.ajax('../../Handlers/eForm205.ashx?method=GetDefaultCosignUsers');
    TOPCO.appendCosignUsers(result.cosignusers);
}

function validation(data) {
    var msg = '';
    if (data.FormData.FRM205.DeptNo == '')
        data.FormData.FRM205.DeptName = $('#txtDeptName input').val();
    else
        data.FormData.FRM205.DeptName = $('#hidDeptName input').val();
    if (data.FormData.FRM205.Leader == '')
        data.FormData.FRM205.LeaderName = $('#txtLeaderName input').val();
    else
        data.FormData.FRM205.LeaderName = $('#atcLeaderList_txt_Text').val();
    if (data.FormData.FRM205.Assist == '')
        data.FormData.FRM205.AssistName = $('#txtAssistName input').val();
    else
        data.FormData.FRM205.AssistName = $('#atcAssistList_txt_Text').val();
    if (data.FormData.FRM205.NewCocode == undefined || data.FormData.FRM205.NewCocode.length == 0) msg += validateMsg["txtCocodeValue"] + '\r\n';
    if (data.FormData.FRM205.EmpNameC == undefined || data.FormData.FRM205.EmpNameC.length == 0) msg += validateMsg["txtEmpNameCValue"] + '\r\n';
    if (data.FormData.FRM205.EmpNameE == undefined || data.FormData.FRM205.EmpNameE.length == 0) msg += validateMsg["txtEmpNameEValue"] + '\r\n';
    if (data.FormData.FRM205.EmpNo == undefined || data.FormData.FRM205.EmpNo.length == 0) msg += validateMsg["txtEmpNoValue"] + '\r\n';
    if (data.FormData.FRM205.Gender == undefined || data.FormData.FRM205.Gender.length == 0) msg += validateMsg["txtGenderValue"] + '\r\n';
    if (data.FormData.FRM205.DutyScript == undefined || data.FormData.FRM205.DutyScript.length == 0) msg += validateMsg["txtDutyScriptValue"] + '\r\n';
    if (data.FormData.FRM205.DeptName == undefined || data.FormData.FRM205.DeptName.length == 0) msg += validateMsg["txtDeptValue"] + '\r\n';
    if (data.FormData.FRM205.Location == undefined || data.FormData.FRM205.Location.length == 0) msg += validateMsg["txtLocationValue"] + '\r\n';
    if (data.FormData.FRM205.LeaderName == undefined || data.FormData.FRM205.LeaderName.length == 0) msg += validateMsg["txtLeaderValue"] + '\r\n';
    if (data.FormData.FRM205.AssistName == undefined || data.FormData.FRM205.AssistName.length == 0) msg += validateMsg["txtAssistValue"] + '\r\n';
    if (data.FormData.FRM205.MobilePhone == undefined || data.FormData.FRM205.MobilePhone.length == 0) msg += validateMsg["txtMobileValue"] + '\r\n';
    if (data.FormData.FRM205.MailRequire == undefined || data.FormData.FRM205.MailRequire.length == 0) msg += validateMsg["txtMailRequireValue"] + '\r\n';


    let jobs = document.getElementsByName("jobtype");
    for (let i = 0; i < jobs.length; i++) {
        let job = jobs[i].querySelector('div:first-child').title;
        let result = jobs[i].querySelector('div:nth-child(3) input:checked').value
        if (job == 'CardType' && result == '1') {
            if (data.FormData.FRM205.CardVersion == undefined || data.FormData.FRM205.CardVersion.length == 0) msg += validateMsg["txtCardVersionValue"] + '\r\n';
            if (data.FormData.FRM205.CardEmpName == undefined || data.FormData.FRM205.CardEmpName.length == 0) msg += validateMsg["txtCardEmpNameValue"] + '\r\n';
            if (data.FormData.FRM205.CardDeptName == undefined || data.FormData.FRM205.CardDeptName.length == 0) msg += validateMsg["txtCardDeptValue"] + '\r\n';
            if (data.FormData.FRM205.CardDutyScript == undefined || data.FormData.FRM205.CardDutyScript.length == 0) msg += validateMsg["txtCardDutyScriptValue"] + '\r\n';
            if (data.FormData.FRM205.CardExtNumber == undefined || data.FormData.FRM205.CardExtNumber.length == 0) msg += validateMsg["txtCardExtNumberValue"] + '\r\n';
            if (data.FormData.FRM205.CardMobile == undefined || data.FormData.FRM205.CardMobile.length == 0) msg += validateMsg["txtMobileValue"] + '\r\n';
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function CocodeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    let cocode = val;
    if (cocode == '') return;
    let optionsHTML = '';
    let options = TOPCO.ajax('../../Handlers/eForm205.ashx?method=GetDeptList&&newcocode=' + cocode);
    $('#ddlDeptNo select').empty();
    $('#ddlDeptNo select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {
        $('#ddlDeptNo select').append($('<option>').val(options[i].DEPTNO).text(options[i].DEPTABBV));
    }

    var leaderCacheName = atcLeaderList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#atcLeaderList'));
    TOPCO.ajax('../../Handlers/eForm205.ashx?method=SetAssistListCache&cacheName=' + leaderCacheName + '&newcocode=' + cocode);

    var assistCacheName = atcAssistList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#atcAssistList'));
    TOPCO.ajax('../../Handlers/eForm205.ashx?method=SetAssistListCache&cacheName=' + assistCacheName + '&newcocode=' + cocode);

    return true;
}
function SelectValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    return true;
}
function DateValueChange(val, e, target) {
    $(target).find('input').val($('#dtpDate input').val());

    return true;
}
function GenderValueChange(val, e, target) {
    if (val == 'M')
        $(target).find('input').val(valueText["MaleText"]);
    else
        $(target).find('input').val(valueText["FemaleText"]);
    return true;
}
function MailRequireValueChange(val, e, target) {
    if (val == 'Y')
        $(target).find('input').val(valueText["NeedText"]);
    else
        $(target).find('input').val(valueText["NotNeedText"]);
    return true;
}
function OtherValueChange(val,type, e, target) {
    if (val == '1') {
        $(target).find('input').attr('disabled', false);
        $(target).css('background-color', '#fff');
        if (type == 'DropDownList') {
            $(target).parent().parent().find('select').parent().parent().parent().parent().css('background-color', '#e9ecef');
            $(target).parent().parent().find('select').attr('disabled', true);
            $(target).parent().parent().find('select').val('');
        }
        else {
            $(target).parent().parent().find('table input').parent().parent().parent().parent().css('background-color', '#e9ecef');
            $(target).parent().parent().find('table input').attr('disabled', true);
            $(target).parent().parent().find('table input').val('');
        }
    }
    else {
        $(target).find('input').attr('disabled', true);
        $(target).find('input').val('');
        $(target).css('background-color', '#e9ecef');
        if (type == 'DropDownList') {
            $(target).parent().parent().find('select').parent().parent().parent().parent().css('background-color', '#fff');
            $(target).parent().parent().find('select').attr('disabled', false);
        }
        else {
            $(target).parent().parent().find('table input').parent().parent().parent().parent().css('background-color', '#fff');
            $(target).parent().parent().find('table input').attr('disabled', false);
        }
    }
    return false;
}