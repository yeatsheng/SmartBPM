function applyDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    if (!validation(data, bpStation)) return false;


    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm206.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    TOPCO.setFormValue('FRM206', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM206', 'DestinationUserB', resultData.DestinationUserB);
    TOPCO.setFormValue('FRM206', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML+ ' ' + data.FormData.FRM206.Topic);
    return true;
}

function validation(data, bpStation) {
    var result = true;
    var msg = '';
    var frm206 = data['FormData']['FRM206'];

    $("div[id=lblNoticeImportantTitle]").find('span').removeClass('font-red');
    $("div[id=lblInternalLoginTitle]").find('span').removeClass('font-red');
    $("div[id=lblNoticeDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblPlatNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblPlatSiteTitle]").find('span').removeClass('font-red');
    $("div[id=lblNoticeListTitle]").find('span').removeClass('font-red');

    if (frm206['NoticeImportant'] == '-1') {
        result = false;
        msg += validateMsg['NoNoticeImportantValue'] + '\n';
        $("div[id=lblNoticeImportantTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#ddlNoticeImportant').focus();
        return false;
    }
    if (frm206['NoticeImportant'] =='2' &&(frm206['InternalLogin'] == '' || frm206['InternalLogin'].trim().length == 0)) {
        result = false;
        msg += validateMsg['NoInternalLoginValue'] + '\n';
        $("div[id=lblInternalLoginTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#chlInternalLogin').focus();
        return false;
    }
    if (frm206['NoticeDate'] == '' || frm206['NoticeDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoNoticeDateValue'] + '\n';
        $("div[id=lblNoticeDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpNoticeDate').focus();
        return false;
    }
    if (frm206['Topic'] == '' || frm206['Topic'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTopicValue'] + '\n';
        $("div[id=lblTopicTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtTopic').focus();
        return false;
    }
    if (frm206['PlatName'] == '' || frm206['PlatName'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoPlatNameValue'] + '\n';
        $("div[id=lblPlatNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtPlatName').focus();
        return false;
    }
    if (frm206['PlatSite'] == '' || frm206['PlatSite'].trim().length == 0) {
        result = false;
        msg += validateMsg['NanPlatSiteValue'] + '\n';
        $("div[id=lblPlatSiteTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtPlatSite').focus();
        return false;
    }
    if (frm206['NoticeList'] == '' || frm206['NoticeList'].trim().length == 0) {
        result = false;
        msg += validateMsg['NanNoticeListValue'] + '\n';
        $("div[id=lblNoticeListTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtNoticeList').focus();
        return false;
    }
    if (frm206['NoticeImportant'] == '1' && bpStation == "FINISH1") {
            var ApproveFileCount = $('#uceFormFileUpload_attAttachFiles').children().children().children().length - 1;
            var ApplyFileCount = $('#uceFormFileUpload_attAttachFiles').find('small').length;
            if (ApproveFileCount - ApplyFileCount <= 0) {
                result = false;
                msg += validateMsg['NanFile'] + '\n';

                if (msg != '') alert(msg);

                return false;
            
            }
    }
    return result;
}





//判斷ddlNoticeImportant是否為內部授權
function NoticeImportantChange(val, str, el) {
    var selectval = $(el).parent().find('select option:selected').val();
    var selecttext = $(el).parent().find('select option:selected').text();

    if (selectval == '2') {
        $("#InternalLogin").show();//登入方式
    }
    else {
        $("#InternalLogin").hide();
        $("input[name='chkInternalLogin1']").prop("checked", false);
        $("input[name='chkInternalLogin2']").prop("checked", false);
        $("input[name='chkInternalLogin3']").prop("checked", false);
        $("div[id=txtInternalLogin]").find('input').val('');
        $("div[id=txtInternalLoginName]").find('input').val('');
    }
    
    return selecttext;
}
function ApplyShowUI() {

    var NoticeImportantValue = $("div[id=ddlNoticeImportant]").find('select').val();
    if (NoticeImportantValue == '1') {
        $("#InternalLogin").hide();
    }
    else if (NoticeImportantValue == '2') {
        var login = $("div[id=txtInternalLogin]").find('input').val().split(';');
        if (login[0] == '') {
            $("#InternalLogin").hide();
        }
        else {
            for (var i = 1; i <= 3; i++) {
                for (var j = 0; j < login.length; j++) {
                    if (i == parseInt(login[j])) {
                        $("input[name='chkInternalLogin" + i.toString() + "']").prop('checked', true);
                    }

                }
            }
        }
    }
}
function InternalLoginChange(val, str, el) {

    var realval = "";
    var realName = "";
    for (var i = 1; i <= 3; i++) {
        var InternalLogin = $("input[name='chkInternalLogin" + i.toString() + "']").prop('checked');
        var InternalLoginName=$("input[name='chkInternalLogin" + i.toString() + "']")[0].nextSibling.outerText;
        if (InternalLogin == true) {
            if (realval == "") {
                realval = i.toString();
                realName = InternalLoginName;
            }
            else {
                realval = realval + ";" + i.toString();
                realName = realName +"｜"+InternalLoginName;
            }
        }
    }
    $("div[id=txtInternalLogin]").find('input').val(realval);
    $("div[id=txtInternalLoginName]").find('input').val(realName);
    return val;
}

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
function ApproveShowUI() {

    var NoticeImportantValue = agent.FormTablesByName.FRM206.Rows[0].NoticeImportant;
    if (NoticeImportantValue == 1) {
        $("#InternalLogin").hide();
    }
}




