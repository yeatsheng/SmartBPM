var formId = "FRM205";
$(document).ready(function () {
    var now = new Date();

    var formatedDate = formatInputDate(now);

    $("#cpHireDate").val(formatedDate);
});

function applyDoTransaction(data) {

    TOPCO.tempData = data;

    fillMasterFormData();
    fillD1Table();

    return false;

    if (!validation(data)) return false;

    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm006.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM006', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM006', 'DestinationUserB', data.DestinationUserB);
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
function fillMasterFormData() {
    TOPCO.setFormValue(formId, 'NewCocode', $('#ddlCocode :selected').val());
    TOPCO.setFormValue(formId, 'Gender', '');
    TOPCO.setFormValue(formId, 'DeptNo', '');
    TOPCO.setFormValue(formId, 'DeptName', '');
    TOPCO.setFormValue(formId, 'Leader', '');
    TOPCO.setFormValue(formId, 'LeaderName', '');
    TOPCO.setFormValue(formId, 'Assist', '');
    TOPCO.setFormValue(formId, 'AssistName', '');
    TOPCO.setFormValue(formId, 'Computer', '');
    TOPCO.setFormValue(formId, 'MailRequire', '');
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
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[4].setValue(result);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[5].setValue(result);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[6].setValue(result);
        agent.findGridFromTableName('', 'FRM205_D1').Blocks[i].Eles[7].setValue(result);
    }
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

function demo(obj, cols, val) {
    var cacheName = atcAssistList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.ajax('../../Handlers/eForm205.ashx?method=SetAssistListCache&cacheName=' + cacheName);
}