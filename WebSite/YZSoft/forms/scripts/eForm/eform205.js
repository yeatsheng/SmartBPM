var formId = "FRM205";
function applyDoTransaction(data) {

    TOPCO.tempData = data;

    fillMasterFormData();
    fillD1Table();

    //if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm205.ashx?method=DoTransaction', data['FormData']);
    TOPCO.setFormValue('FRM205', 'DestinationUserB', resultData.cosignusers);

    return true;
}
function fillMasterFormData() {
    let gender;
    let genderInputs = $('input[name=gender]');
    for (var i = 0; i < genderInputs.length; i++) {
        if (genderInputs[i].checked) {
            gender = genderInputs[i].value;
        }
    }
    let mailReq;
    let mailReqInputs = $('input[name=needMail]');
    for (var i = 0; i < mailReqInputs.length; i++) {
        if (mailReqInputs[i].checked) {
            mailReq = mailReqInputs[i].value;
        }
    }

    TOPCO.setFormValue(formId, 'NewCocode', $('#ddlCocode :selected').val());
    TOPCO.setFormValue(formId, 'Gender', gender);
    TOPCO.setFormValue(formId, 'DeptNo', $('#ddlDept :selected').val());
    TOPCO.setFormValue(formId, 'DeptName', $('#ddlDept :selected').text());
    TOPCO.setFormValue(formId, 'Leader', '');
    TOPCO.setFormValue(formId, 'LeaderName', '');
    TOPCO.setFormValue(formId, 'Assist', '');
    TOPCO.setFormValue(formId, 'AssistName', '');
    TOPCO.setFormValue(formId, 'Computer', $('#ddlComputer :selected').val());
    TOPCO.setFormValue(formId, 'MailRequire', mailReq);
    TOPCO.setFormValue(formId, 'HireDate', $('#cpHireDate').val().replaceAll("-", "/"));
}
function fillD1Table() {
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
    let result = TOPCO.ajax('../../Handlers/eForm205.ashx?method=GetDefaultCosignUsers&cocode=' + YZSoft.LoginUser.CoCode);    
    TOPCO.appendCosignUsers(result.cosignusers);
}

function validation(data) {
    var msg = '';
    var frm006 = data['FormData']['FRM006'];
    var cosign = data['FormData']['APP_EFORM_COSIGN'];

    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblDescContentTitle]").find('span').removeClass('font-red');
    if ($('#hidBpStation').val() == '') {
        if (frm006['Topic'] == '' || frm006['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtTopicValue'] + '\n');
            result = false;
            $("div[id=lblTopicTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm006['DescContent'] == '' || frm006['DescContent'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtDescContentValue'] + '\n');
            result = false;
            $("div[id=lblDescContentTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (cosign.length < 1) {
            msg += (validateMsg['CosignUserValue'] + '\n');
            result = false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}
//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}

function getDeptListByCocode() {
    let cocode = $('#ddlCocode :selected').val();

    let optionsHTML = '';
    let options = TOPCO.ajax('../../Handlers/eForm205.ashx?method=GetDeptList&&cocode=' + cocode);
    for (var i = 0; i < options.length; i++) {
        optionsHTML += '<option value="' + options[i].DEPTNO + '">' + options[i].DEPTABBV + '</option>';
    }

    $('#ddlDept').html(optionsHTML);
}
function getLeaderAndAssistByCocode(obj, cols, val) {
    let cocode = $('#ddlCocode :selected').val();

    var leaderCacheName = atcLeaderList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.ajax('../../Handlers/eForm205.ashx?method=SetAssistListCache&cacheName=' + leaderCacheName + '&cocode=' + cocode);

    var assistCacheName = atcAssistList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.ajax('../../Handlers/eForm205.ashx?method=SetAssistListCache&cacheName=' + assistCacheName + '&cocode=' + cocode);
}