function applyDoTransaction(data, action) {

    var frm025 = data['FormData']['FRM025'];

    TOPCO.tempData = data;

    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })


    if (!validation(data)) return false;

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + ' ' + frm025['Topic']);
        TOPCO.setFormValue('FRM025', 'HasImportantConfirm', $("#chkHasImportantConfirm").prop('checked'));

        if (Array("0", "1", "3").indexOf(frm025['NoticeImportant']) != -1) {
            checkType = confirm(validateMsg['atcAsNoTitleValue']);//申請人上傳成功後，應附加呈現於公開資訊觀測站資訊畫面方可歸檔。
            if (!checkType) return false;
        }
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm025.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM025', key, val);
        }
    }

    return true;
}

function validation(data) {

    //取的附加檔案
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    })

    var msg = '';
    var result = true;
    var frm025 = data['FormData']['FRM025'];
    $("div[id=lblNoticeImportantTitle]").find('span').removeClass('font-red');
    $("div[id=lblNoticeDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblNoticeListTitle]").find('span').removeClass('font-red');
    $("#spanImportantConfirm1").attr('style', 'color:#006fc3');
    $("#spanImportantConfirm2").attr('style', 'color:#006fc3');

    $('#divFormFileUpload .Title').removeClass('font-red');
    var ApproveFileCount = $('#uceFormFileUpload_attAttachFiles').children().children().children().length - 1;
    var ApplyFileCount = $('#uceFormFileUpload_attAttachFiles').find('small').length;

    if ($('#hidBpStation').val() == '' && frm025['NoticeImportant'] == '') {//公開資訊種類
        msg += (validateMsg['ddlNoticeImportantValue'] + '\n');
        result = false;
        $("div[id=lblNoticeImportantTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['NoticeDate'] == '') {//公告日期
        msg += (validateMsg['dtpNoticeDateValue'] + '\n');
        result = false;
        $("div[id=lblNoticeDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['Topic'] == '') {//主旨
        msg += (validateMsg['txtTopicValue'] + '\n');
        result = false;
        $("div[id=lblTopicTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['NoticeList'] == '') {//說明
        msg += (validateMsg['txtNoticeListValue'] + '\n');
        result = false;
        $("div[id=lblNoticeListTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['NoticeList'] == '') {//說明
        msg += (validateMsg['txtNoticeListValue'] + '\n');
        result = false;
        $("div[id=lblNoticeListTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

    } else if ($('#hidBpStation').val() == '' && Array("1").indexOf(frm025['NoticeImportant']) != -1 && $("#chkHasImportantConfirm").prop('checked') == '0') {
        msg += (validateMsg['ddlAsType_1_Value'] + '\n');//重訊申請發布前，請確認已完成符合法規要求或具重大性之檢視。若完成，請勾選確認。
        result = false;
        $("#spanImportantConfirm1").attr('style', 'color:red');
        $("#spanImportantConfirm2").attr('style', 'color:red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == 'G' && Array("0", "1", "3").indexOf(frm025['NoticeImportant']) != -1 && ApproveFileCount <= ApplyFileCount) {
        msg += (validateMsg['ddlAsType_2_Value'] + '\n');//當申請重大訊息、一般訊息或新聞稿時，申請人應附加呈現於公開資訊觀測站資訊畫面。
        result = false;
        $('#divFormFileUpload .Title').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    if (msg != '') alert(msg);

    return result;
}


function NoticeImportantChange(val, e, target) {
    $("#spanImportantConfirm1").attr('style', 'color:#006fc3');
    $("#spanImportantConfirm2").attr('style', 'color:#006fc3');
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val == '1') {
        $('#tbImportant').removeClass('d-none');
    } else {
        $("#chkHasImportantConfirm").prop('checked', false);
        $('#tbImportant').addClass('d-none');
    }

    return true;
}


//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

function HasImportantConfirm(val, stre, el) {
    if (val == '1') {
        $('#tbImportant').removeClass('d-none');
    } else {
        $('#tbImportant').addClass('d-none');
    }
    return false;
}


function initHasImportantConfirmData(data, disableType) {
    //disableType=false 關閉 ,disableType=true 開啟
    //退件鎖定
    if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {
        disableType = true;
    }
    $("#chkHasImportantConfirm").prop('disabled', disableType);
    for (var i = 0; i < data.length; i++) {
        $("#chkHasImportantConfirm").prop('checked', Boolean(data[i].HasImportantConfirm));
    }
}
