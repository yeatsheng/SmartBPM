var FORM_NO = 'FRM036';

function applyDoTransaction(data, action) {
    var frm036 = data['FormData']['FRM036'];
    frm036['DocType'] = $('input[id*=atcDocType_txt_Value]').val();
    frm036['DocTypeName'] = $('input[id*=atcDocType_txt_Text]').val();
    frm036['ReceiveEmpNo'] = $("#atcReceiver_txt_Value").val();

    TOPCO.tempData = data;

    if (!validation(data)) return false;

    var resultData = TOPCO.ajax('../../Handlers/eForm036.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (var i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];

        if (val !== null)
            TOPCO.setFormValue('FRM036', key, val);
    }

    if ($('#hidBpStation').val() == 'C') {
        TOPCO.setFormValue('FRM036', 'ReceiveEmpNo', $("#atcReceiver_txt_Value").val());
        TOPCO.setFormValue('FRM036', 'ReceiveEmpName', $("#atcReceiver_txt_Text").val());
    }

    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserA = $('#hidDestinationUserA input').val();
        if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0) {
            destinationuserA = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM036', 'DestinationUserA', destinationuserA);
        }
    }

    return true;
}
function validation(data) {
    var msg = '';
    var frm036 = data['FormData']['FRM036'];
    var frm036_d1 = data['FormData']['FRM036_D1'];
    var frm036_d2 = data['FormData']['FRM036_D2'];
    var systemid = frm036['SystemId'];
    var systemsubid = frm036['ReportClass'];
    var changecolumntypearr = [];

    $("div[id=lblSystemTitle]").find('span').removeClass('font-red');
    $("div[id=lblGistTitle]").find('span').removeClass('font-red');
    $("div[id=lblRemarkTitle]").find('span').removeClass('font-red');

    if ($('#hidBpStation').val() == '') {
        if (frm036['SystemId'] == '') {
            msg += (validateMsg['ddlSystemValue'] + '\n');
            result = false;
            $("div[id=lblSystemTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm036['Gist'] == '' || frm036['Gist'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtGistValue'] + '\n');
            result = false;
            $("div[id=lblGistTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm036['Gist'].length > 100) {
            msg += (validateMsg['gistMaxLen'] + frm036['Gist'].length +'\n');
            result = false;
            $("div[id=lblGistTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm036['Remark'] == '' || frm036['Remark'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            msg += (validateMsg['txtRemarkValue'] + '\n');
            result = false;
            $("div[id=lblRemarkTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm036['Remark'].length > 1000) {
            msg += (validateMsg['remarkMaxLen'] + frm036['Remark'].length +'\n');
            result = false;
            $("div[id=lblRemarkTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if ($('#tableD1 tr #ddlChangeColumnType').length === 0) {
            msg += (validateMsg['NoChooseDataValue'] + '\n');
            result = false;
            if (msg != '') alert(msg);
            return false;
        }
        else {
            for (var i = 0; i < $('#tableD1 tr #ddlChangeColumnType').length; i++) {
                var changecolumntype = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select option:selected').val();
                var $tr = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').parent().parent();
                var $source = $tr.find('#hidSourceData1 textarea');
                var $source2 = $tr.find('#hidSourceData2 input');
                var $change = $tr.find('#hidChangeData1 textarea');
                var $change2 = $tr.find('#hidChangeData2 input');
                var $worktype = $tr.find('#hidNewWorkType input');
                var $oldworktype = $tr.find('#ddlOldWorkType select');
                var $newworktype = $tr.find('#ddlNewWorkType0 select');
                var $sourcedata = $tr.find('#ddlSourceData select');
                var $changedata = $tr.find('#ddlChangeData select');
                var $sourcedata3 = $tr.find('#ddlSourceData3 select');
                var $changedata3 = $tr.find('#ddlChangeData3 select');
                var $changename = $tr.find('#txtChangeColumnName input');
                var $lblsource = $tr.find('#lblSource span');
                var $seq = $tr.find('#hidReportSeq input');
                var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
                var rowd2Num = $tr.find('#gnoD2 span').html();

                if (changecolumntype !== '0') {
                    if ((systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2'))
                        changecolumntypearr.push(rowd1Num + '-' + changecolumntype + '-' + $source.val() + '-' + $seq.val());
                    else
                        changecolumntypearr.push(rowd1Num + '-' + changecolumntype + '-' + $source.val());
                }


                //統一判斷hidSourceData1和hidChangeData1(異動工時例外(工時在ddlChangeData3))是否為空
                if ((($source.val() == '' || $source.val().replace(/(^\s*)|(\s*$)/g, "").length == 0) && changecolumntype !== '7') || (($change.val() == '' || $change.val().replace(/(^\s*)|(\s*$)/g, "").length == 0) && $worktype.val() == '' && ($changedata3.val() == '' || $changedata3.val() == null || $changedata3.val() == '0'))) {
                    msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['CompletedValue'] + '\n');
                    result = false;
                    if (msg != '') alert(msg);
                    return false;
                }

                if (changecolumntype === '0' && ($changename.val() === '' || $changename.val().replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
                    msg += (validateMsg['NoChangeName'] + '\n');
                    result = false;
                    if (msg != '') alert(msg);
                    return false;
                }

                if (($source.val() !== '' && $source.val().replace(/(^\s*)|(\s*$)/g, "").length != 0) || ($change.val() !== '' && $change.val().replace(/(^\s*)|(\s*$)/g, "").length != 0)) {
                    if ((systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2')) {
                        if (($.trim($source.val()) === $.trim($change.val()) || $.trim($sourcedata.val()) === $.trim($changedata.val())) && ($.trim($oldworktype.val()) === $.trim($newworktype.val())) && ($.trim($sourcedata3.val()) === $.trim($changedata3.val()))) {
                            msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['SameValue'] + '\n');
                            result = false;
                            if (msg != '') alert(msg);
                            return false;
                        }
                    }
                    else {
                        if ($.trim($source.val()) === $.trim($change.val()) && !(systemid === '1' && changecolumntype === '1')) {
                            msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['SameValue'] + '\n');
                            result = false;
                            if (msg != '') alert(msg);
                            return false;
                        }
                    }
                }

                if ($.trim($source.val()).indexOf('請選擇') != -1 || $.trim($change.val()).indexOf('請選擇') != -1) {
                    msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['CompletedValue'] + '\n');
                    result = false;
                    if (msg != '') alert(msg);
                    return false;                  
                }

                if (systemid === '3' && (systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2')) {
                    if ($newworktype.val() === '0') {
                        msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['CompletedValue'] + '\n');
                        result = false;
                        if (msg != '') alert(msg);
                        return false;
                    }
                    else {
                        if ($changedata3.val() === '0') {
                            msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['CompletedValue'] + '\n');
                            result = false;
                            if (msg != '') alert(msg);
                            return false;
                        }
                    }
                }

                if (systemid === '3' && (systemsubid === '3' || systemsubid === '4') && changecolumntype === '7') {
                    if (($change.val() === '' || $change.val().replace(/(^\s*)|(\s*$)/g, "").length == 0)) {
                        msg += (validateMsg['the'] + rowd1Num + validateMsg['Number'] + rowd2Num + validateMsg['CompletedValue'] + '\n');
                        result = false;
                        if (msg != '') alert(msg);
                        return false;
                    }
                }               
            }
            var issamechangecolumntype = changecolumntypearr.filter((el, index) => {
                return changecolumntypearr.indexOf(el) !== index
            })
            //異動欄位不能重複
            if (issamechangecolumntype.length > 0) {
                msg += (validateMsg['SameChangeName'] + '\n');
                result = false;
                if (msg != '') alert(msg);
                return false;
            }
        }      
    }
    if ($('#hidBpStation').val() == 'C' && $("#atcReceiver_txt_Value").val() === '') {
        msg += (validateMsg['atcReceiverValue'] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return false;
    }

    if (msg != '') alert(msg);

    return msg == '';
}
//系統類別切換事件
function SystemValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    agent.findGridFromTableName('', 'FRM036_D1').clearBlocks();
    $('#divD1 select').val('');
    $('#ddlPlatFormId select').val('');
    $('#hidPlatFormName input').val('')
    var now = new Date(); //當前日期
    var today = formatInputDate(now);
    var nowDay = now.getDate(); //當前日
    var nowMonth = now.getMonth(); //當前月
    var nowYear = now.getFullYear(); //當前年
    if (nowMonth == 0) {
        nowYear = nowYear - 1;
        nowMonth = 12;
    }
    var prevdate = new Date(nowYear + '/' + nowMonth + '/' + nowDay);
    $('#dtpEndDate').val(today.replaceAll("/", "-"));
    $('#dtpReportDate').val(today.replaceAll("/", "-"));
    $('#dtpStartDate').val(formatInputDate(prevdate).replaceAll("/", "-"));
    if (val !== '') {
        $('#divStep3').removeClass('d-none');
        $('#divData').removeClass('d-none');
        $('#tableD1').removeClass('d-none');
    }
    else {
        $('#divStep3').addClass('d-none');
        $('#divData').addClass('d-none');
    }
    //電子表單、WEB-EEP、EF
    if (val === '2' || val === '1' || val === '4') {
        GetDocType(val,$('#hidStatus').val());
        $('.EForm').removeClass('d-none');
        if (val === '1')
            $('#weberpexp').removeClass('d-none');
        else
            $('#weberpexp').addClass('d-none');
    }
    else {
        $('.EForm').addClass('d-none');
        $('#weberpexp').addClass('d-none');
    }
    //日週報
    if (val === '3') {
        $('input[name=rblReportClass]')[0].checked = true;
        $('.Report').removeClass('d-none');
    }
    else {
        $('input[name=rblReportClass]').prop('checked', false);
        $('.Report').addClass('d-none');
    }
    var arr = ['','1', '2', '3', '4'];
    //ERP、TT、POS系統(預設系統類別畫面)
    if (val === '0' || val === '6' || arr.indexOf(val) === -1) {
        $('#ddlPlatFormId select').val('');
        $('.ERPTT').removeClass('d-none');
        $('#divD1').removeClass('d-none');
        $('#tableData').addClass('d-none');
        var grid = agent.findGridFromTableName('', 'FRM036_D1');//取得BPM明細物件
        grid.appendBlock(0);//增加一行明細
        $('#divChangeInfo').addClass('d-none');
        GetControl($('#tableD2'));
        $('input[name="btnAddD2"]').attr('onclick', 'GetControl(this)');
        $('[id=tableD2]').each(function () {
            $(this).find('tr:eq(0) td:last').addClass('d-none'); //標題列
            $(this).find('tr:eq(1) td:last').addClass('d-none'); //第一筆
        })
    }
    else {
        $('.ERPTT').addClass('d-none');
        $('#divD1').addClass('d-none');
        $('#tableData').removeClass('d-none');
    }
    $('#hidStatus').val('');
    $('#txtGist input').val('');
    $('#txtRemark textarea').val('');
    $('input[id*=atcDocType_txt_Value]').val('')
    $('input[id*=atcDocType_txt_Text]').val('')

    $('#txtPlatFormName').hide();

    return true;
}
function PlatValueChange(val, e, target) {
    if ($('#ddlSystemId select').val() === '0' || $('#ddlSystemId select').val() === '6') {
        if (val === '0')
            $(target).find('input').val($(target).parent().find('#txtPlatFormName input').val());
        else
            $(target).find('input').val($(target).parent().find('select option:selected').text());
    }
    else
        $(target).find('input').val('');
    return true;
}
function ChangeColumnTypeValueChange(val, e, target) {
    if (val === '0') {
        $(target).parent().find('#txtChangeColumnName').removeClass('d-none');
        $(target).parent().find('#txtChangeColumnName').addClass('pt-3');
    }
    else {
        $(target).parent().find('#txtChangeColumnName').addClass('d-none');
        $(target).parent().find('#txtChangeColumnName').removeClass('pt-3');
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function ChangeColumnTypeValueChange1(val, e, target) {
    if (val !== '0')
        $(target).find('input').val($(target).parent().find('select option:selected').attr('key'));
    return true;
}
function ChangeColumnTypeValueChange2(val, e, target) {
    if (val !== '0' && $('#ddlSystemId select').val() === '1')
        $(target).find('input').val($(target).parent().parent().parent().parent().parent().parent().find('#hidFormDocNo input').val());
    return true;
}
function ChangeColumnTypeValueChange3(val, e, target) {
    if (val !== '0' && $('#ddlSystemId select').val() === '1')
        $(target).find('input').val($(target).parent().parent().parent().parent().parent().parent().find('#hidDocType input').val());
    return true;
}
function ControlTypeValueChange(val, e, target) {
    $('#txtPlatFormName input').val('');//清空原先輸入資料
    if (val === '0') {
        return false
    }
    return true;
}
function SerinoSeqValueGet(val, type, e, target) {
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemsubid === '3' && changecolumntype === '3')
        $(target).find('input').val($(target).parent().find('select option:selected').attr(type));
    return true;
}
//異動欄位切換帶出原始資料控件
function SourceControlTypeValueChange(val, type, e, target) {
    var result = '';
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var source = $(target).parent().parent().find('select option:selected').attr('source');
    var $div = $(target).parent().parent().parent().parent().parent().find('#lblChangeInfo span').text();
    var $oldweekno = $(target).parent().parent().parent().parent().parent().find('#hidOldWeekNo input').val();
    var $oldprojectno = $(target).parent().parent().parent().parent().parent().find('#hidProjectNo input').val();

    $(target).parent().find('#txtSource textarea').val('');
    $(target).parent().parent().find('#txtChangeColumnName input').val('');
    $(target).parent().find('#hidSourceData1 textarea').val('');
    $(target).parent().find('#hidSourceData2 input').val('');
    $(target).parent().find('#hidOldCDeptNo input').val('');
    $(target).parent().find('#hidOldCDeptAbbv input').val('');
    $(target).parent().parent().find('div#divAtcSourceData table input').val('');

    if (systemid = '1' && val !== '1') {
        $(target).parent().parent().find('#hidChangeColumnKey input').val('');
        $(target).parent().parent().parent().parent().parent().parent().find('#hidFormDocNoD input').val('')
        $(target).parent().parent().parent().parent().parent().parent().find('#hidDocTypeD input').val('');
    }

    if (val !== '3') {
        $(target).parent().find('#hidOldJobType input').val('');
        $(target).parent().find('#ddlOldWorkType select').val('');
    }
    if (systemsubid !== '2')
        $(target).parent().find('#hidOldWeek input').val('');
    if (val !== '2')
        $(target).parent().find('#hidOldProjectNo input').val('');
    if (val !== '3')
        $(target).parent().find('#ddlSourceData3 select').val('');

    if (source === type) {
        if (source === 'Label') {
            if (systemsubid == '1')
                result = $div.split(' ')[$div.split(' ').length - 1];
            else if (systemsubid == '3' || systemsubid == '4') {
                switch (val) {
                    case '1':
                        result = $div.split(' ')[$div.split(' ').length - 1];
                        break;
                    case '2':
                        result = $.trim($div.replace($div.split(' ')[$div.split(' ').length - 1], '').replace($div.split(' ')[0], ''));
                        $(target).parent().find('#hidOldProjectNo input').val($oldprojectno);
                        SourceValueChange('', '', '', $(target).parent().find('#ddlOldWorkType'));
                        SourceValueChange1('', '', $(target).parent().find('#ddlSourceData3'));
                        break;
                }
            }
            else {
                result = $div;
                $(target).parent().find('#hidOldWeek input').val($oldweekno);
            }
            $(target).find('span').text(result);
        }
        if (source === 'DropDownList' && (systemsubid == '3' || systemsubid == '4')) {
            if (val == '3') {
                $(target).parent().find('#ddlOldWorkType').removeClass('d-none');
                $(target).parent().find('#ddlSourceData3').removeClass('d-none');
            }                
            else {
                $(target).parent().find('#ddlOldWorkType').addClass('d-none');
                $(target).parent().find('#ddlSourceData3').addClass('d-none');
            }               
            GetWorkItemData(val,'','','','','', target, $(target).parent().find('#lblSource'));

            for (var i = 0; i < $(target).find('select option').length; i++) {
                var content = $(target).find('select option').eq(i).html();
                if (content.length > 30) {
                    var text = content.substring(0, 30) + '...';
                    $(target).find('select option').eq(i).html(text);
                }
                $(target).find('select option').eq(i).attr('title', content);
            }
        }
        else {
            if (systemsubid === '4' && val === '2') {
                $(target).parent().find('#ddlOldWorkType').removeClass('d-none');
                $(target).parent().find('#ddlSourceData3').removeClass('d-none');
            }
            else {
                $(target).parent().find('#ddlOldWorkType').addClass('d-none');
                $(target).parent().find('#ddlSourceData3').addClass('d-none');
            }
        }
        return false;
    }
    else if (source === 'AutoComplete') {
        //明細內自動完成特殊寫法
        var $tr = $(target).parent().parent();
        var $table = $tr.find('div#divAtcSourceData table');
        var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
        var rowd2Num = $tr.find('#gnoD2 span').html();
        var rowNum = rowd1Num + '-' + rowd2Num;
        var realId = TOPCO.resetAutoComplete($table, rowNum);
        if (realId != '') $tr.find('div#divAtcSourceData #' + realId).removeClass('d-none');
    }
    else {
        $(target).parent().parent().find('div#divAtcSourceData table').addClass('d-none');
    }
    return true;
}
//異動欄位切換帶出異動資料控件
function ChangeControlTypeValueChange(val, type, e, target) {
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var change = $(target).parent().parent().find('select option:selected').attr('change');
    var $div = $(target).parent().parent().parent().parent().parent().find('#lblChangeInfo span').text();
    var weekval = $(target).parent().parent().find('#hidOldWeek input').val();
    var date = $div.split(' ')[$div.split(' ').length - 1].replace(/\//g, '');
    GetWorkHour($(target).parent().find('#ddlChangeData3'));

    $(target).parent().find('#txtChange textarea').val('');
    $(target).parent().find('#ddlChangeData select').val('');
    $(target).parent().find('#hidChangeData1 textarea').val('');
    $(target).parent().find('#hidChangeData2 input').val('');
    $(target).parent().find('#hidNewCDeptNo input').val('');
    $(target).parent().find('#hidNewCDeptAbbv input').val('');
    $(target).parent().find('#hidNewJobType input').val('');
    $(target).parent().find('#hidNewWorkType input').val('');
    $(target).parent().parent().find('div#divAtcChangeData table input').val('');
    if (systemsubid !== '2')
        $(target).parent().find('#hidNewWeek input').val('');
    if (val !== '2')
        $(target).parent().find('#hidNewProjectNo input').val('');
    if ((systemsubid === '3' && val !== '3') || (systemsubid === '4' && val !== '2'))
        $(target).parent().find('#ddlChangeData3 select').val('');

    if (change === type) {
        $(target).parent().find('#ddlChangeData3').addClass('d-none');
        if (change === 'DropDownList') {
            if (systemsubid == '2')
                GetReportNo(target, weekval);
            if (systemsubid == '3' || systemsubid == '4') {
                $(target).find('select').empty();
                if (val == '2') {
                    //GetProjData(date, '異動欄位', true);
                    GetProjects(target,date);
                    if (systemsubid === '4')
                        $(target).parent().find('#ddlChangeData3').removeClass('d-none');
                }
                if (val == '3') {
                    GetWorkItems(target);
                    $(target).parent().find('#ddlChangeData3').removeClass('d-none');
                }
            }
            $(target).parent().find('.DateChange').addClass('d-none');
        }
        return false;
    }
    else if (change === 'AutoComplete') {
        //明細內自動完成特殊寫法
        var $tr = $(target).parent().parent();
        var $table = $tr.find('div#divAtcChangeData table');
        var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
        var rowd2Num = $tr.find('#gnoD2 span').html();
        var rowNum = rowd1Num + '-' + rowd2Num;
        var realId = TOPCO.resetAutoComplete($table, rowNum);
        if (realId != '') $tr.find('div#divAtcChangeData #' + realId).removeClass('d-none');
        $(target).parent().find('#ddlChangeData3').addClass('d-none');
        $(target).parent().find('.DateChange').addClass('d-none');
    }
    else if (change === 'CalendarPicker') {
        var now = new Date(); //當前日期
        var today = formatInputDate(now,'Y');
        //$(target).parent().find('#dtpChange').val(today);
        $(target).parent().find('#ddlChangeData3').addClass('d-none');
        $(target).parent().find('.DateChange').removeClass('d-none');
    }
    else {
        $(target).parent().parent().find('div#divAtcChangeData table').addClass('d-none');
        $(target).parent().find('.DateChange').addClass('d-none');
    }
    return true;
}
//日週報切換radiobutton選項事件
function ReportClassValueChange(val, e, target) {
    agent.findGridFromTableName('', 'FRM036_D1').clearBlocks();
    if ($('#ddlSystemId select').val() === '3') {
        $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
        if (val === '1' || val === '3' || val === '4') {
            $('#dtpReportDate').removeClass('d-none');
            $('#ddlWeek').addClass('d-none');
            $('#lblDateTitle').removeClass('d-none');
            $('#lblWeekTitle').addClass('d-none');
            $('#divWeekNoShow').removeClass('d-none');
            $('#divD1').addClass('d-none');
        }
        else if (val === '2') {
            $('#divWeekNoShow').addClass('d-none');
            GetFormData();
        }
    }
    else
        $(target).find('input').val('');

    return true;
}
//取得原資料(查詢鈕事件觸發)
function GetFormData(doctype, status, temp) {
    var grid = agent.findGridFromTableName('', 'FRM036_D1');
    var length = grid.getBlockCountDom();//獲取當前明細表總行數
    var type = $('#ddlSystemId select').val();
    var cocode = YZSoft.LoginUser.CoCode;
    var empno = YZSoft.LoginUser.Account;
    var formid = "0";
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    if (type !== '3') {
        formid = doctype != undefined ? doctype : $('input[id*=atcDocType_txt_Value]').val() != '' ? $('input[id*=atcDocType_txt_Value]').val() : ($('#hidDocType input').val() != undefined && $('#hidDocType input').val() != '') ? $('#hidDocType input').val() : '0';
        systemsubid = '0';
    }
    var start = $('#dtpStartDate').val();
    var end = $('#dtpEndDate').val();
    var date = $('#dtpReportDate').val();
    var forminstid = "0";
    if ($('#txtFormInstID input').val() !== '')
        forminstid = $('#txtFormInstID input').val();
    var formdata = '';
    $('#ddlFormInstID select').empty();
    $('#ddlFormInstID select').append($('<option>').val('').text(validateMsg['Choose']));
    if (cocode == "" && empno == "" && formid == "" && start == "" && end == "" && forminstid == "") return;

    var resultcocode = "";
    var resultforminstid = "";
    var resultfolio = "";
    var resulturl = "";
    var resultweekno = "";
    var resultprojno = "";

    if (doctype !== undefined && doctype !== '') return;

    if (temp === undefined || temp === '')
        TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm036.ashx?method=GetFormData&Type=' + type + '&CoCode=' + cocode + '&EmpNo=' + empno + '&FormID=' + formid + '&StartDate=' + start + '&EndDate=' + end + '&FormInstID=' + forminstid + '&Date=' + date + '&Systemsubid=' + systemsubid,
        success: function (result) {
            var data = JSON.parse(result);
            if ((data.success === false || data.length === 0) && status !== 'Y') {
                if (length === 0) {
                    $('#divD1').removeClass('d-none');
                    $('#divNoData').removeClass('d-none');
                    $('#divFormData').addClass('d-none');
                    $('#tableD1').addClass('d-none');
                    TOPCO.showLoading(false);
                    return;
                }
                else {
                    $('#divD1').removeClass('d-none');
                    $('#divNoData').removeClass('d-none');
                    $('#divFormData').addClass('d-none');
                    $('#tableD1').removeClass('d-none');
                    TOPCO.showLoading(false);
                    return;
                }
            }
            $('#divD1').removeClass('d-none');
            $('#divNoData').addClass('d-none');
            $('#divFormData').removeClass('d-none');
            $('#tableD1').removeClass('d-none');
            $.each(data, function (k, v) {
                resultcocode = v.CoCode;
                resultforminstid = v.FormInstID;
                resultfolio = v.Folio;
                resulturl = v.FormUrl;
                formdata = '(' + resultcocode + ') ' + resultforminstid + ' ' + resultfolio;
                if (type === '1') {
                    resultcocode = v.COCODE;
                    resultforminstid = v.FORMINSTID;
                    resultfolio = v.FOLIO;
                    resulturl = v.FORMURL;
                    formdata = '(' + resultcocode + ')  ' + $('#atcDocType_txt_Value').val() + '- ' + resultforminstid + ' ' + resultfolio;
                }                
                if (type === '3') {
                    resultforminstid = v.REPORT_NO;
                    formdata = v.ORIDATA;
                    resultprojno = v.PROJNO;
                    if (systemsubid === '2' || systemsubid === '3' || systemsubid === '4') {
                        formdata = '(' + v.REPORT_NO + ') ' + v.ORIDATA;
                        if (systemsubid === '2')
                            resultweekno = v.WEEK_NO;
                    }
                }
                if (formdata.indexOf(undefined) === -1)
                    $('#ddlFormInstID select').append($('<option>').val(resultforminstid).text(formdata).attr('cocode', resultcocode).attr('docno', resultforminstid).attr('folio', resultfolio).attr('url', resulturl).attr('weekno', resultweekno).attr('projno', resultprojno));
            });
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//取得控件資料，由設定表R3帶出對應控件及暫存後顯示資料(選擇鈕及加入異動資料鈕觸發)
function GetControl(obj, ChangeColumnType, ChangeColumnName, SourceData1, SourceData2, SourceData3, ChangeData1, ChangeData3, OldJobType, NewJobType, OldWorkType, NewWorkType,NewWeek,NewProj, SystemId, SystemsubId,ReportSeriNo,ReportSeq,NewSetNo,temp) {
    var count = 0;
    var table = obj;
    if ($(obj).attr('id') !== 'tableD2') {
        count = parseInt($(obj).parent().parent().parent().parent().find('tr:last').index() + 1) - 2;
        table = $(obj).parent().parent().parent().parent();
    }

    var cocode = YZSoft.LoginUser.CoCode;
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $('#ddlSystemId select').val() == '3' ? $("input:radio[name='rblReportClass']:checked").val() : '*';
    if (cocode == "" && systemid == "" && systemsubid == "") return;

    /*if (temp === undefined || temp === '')*/
        TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm036.ashx?method=GetControl&CoCode=' + cocode + '&SystemId=' + systemid + '&SystemSubId=' + systemsubid,
        success: function (result) {
            var data = JSON.parse(result);
            var length = data.length;
            $(table).find('tr #ddlChangeColumnType:eq(' + count + ') select').empty();

            if (length > 1) {
                $(table).find('tr #ddlChangeColumnType:eq(' + count + ') select').append($('<option>').val('').text(validateMsg['Choose']));
            }

            //頁面初始資料，為了處理異動欄位選項只有一筆時
            $.each(data, function (k, v) {
                $(table).find('tr #ddlChangeColumnType:eq(' + count + ') select').append($('<option>').val(v.ChangeColumnType).text(v.ChangeColumnNameN).attr('source', v.SourceControlType).attr('change', v.ChangeControlType).attr('key', v.ChangeColumnKey));
                var source = $(table).find('tr #ddlChangeColumnType:eq(' + count + ')  select option:selected').attr('source');
                var change = $(table).find('tr #ddlChangeColumnType:eq(' + count + ')  select option:selected').attr('change');
                if (length <= 1) {
                    if (v.ChangeColumnType === '0') {
                        $(table).find('tr #ddlChangeColumnType:eq(' + count + ')').addClass('d-none');
                        $(table).find('tr #txtChangeColumnName:eq(' + count + ')').removeClass('d-none');
                    }
                    else {
                        $(table).find('tr #ddlChangeColumnType:eq(' + count + ')').removeClass('d-none');
                        $(table).find('tr #txtChangeColumnName:eq(' + count + ')').addClass('d-none');
                        $(table).find('#tradd:eq(' + count + ')').addClass('d-none');
                    }
                    var $div = $(table).find('tr #ddlChangeColumnType:eq(' + count + ')').parent().parent().parent().parent().parent().find('#lblChangeInfo span').text();
                    var date = $div.split(' ')[$div.split(' ').length - 1];
                    var weekval = $(table).find('tr #ddlChangeColumnType:eq(' + count + ')').parent().parent().parent().parent().parent().find('#hidOldWeekNo input').val();
                    if (source === 'TextBox')
                        $(table).find('tr #txtSource:eq(' + count + ')').show();
                    if (source === 'Label') {
                        $(table).find('tr #lblSource:eq(' + count + ')').show();
                        if (systemid === '3' && systemsubid === '1') {
                            $(table).find('tr #lblSource:eq(' + count + ') span').text(date);
                            $(table).find('tr #hidSourceData1:eq(' + count + ') textarea').val(date);
                        }
                        if (systemid === '3' && systemsubid === '2') {
                            $(table).find('tr #lblSource:eq(' + count + ') span').text($div);
                            $(table).find('tr #hidSourceData1:eq(' + count + ') textarea').val($div);
                            $(table).find('tr #hidOldWeek:eq(' + count + ') input').val(weekval);
                        }
                        $(table).find('tr #hidChangeColumnName:eq(' + count + ') input').val(v.ChangeColumnNameN);
                        $(table).find('tr #hidChangeColumnKey:eq(' + count + ') input').val(v.ChangeColumnKey);
                    }
                    if (source === 'DropDownList') {
                        $(table).find('tr #ddlSourceData:eq(' + count + ')').show();
                    }
                    if (source == 'CalendarPicker') {
                        $(table).find('tr .DateSource:eq(' + count + ')').removeClass('d-none');
                    }
                    if (source === 'AutoComplete') {
                        $(table).find('tr #UcAtcSource_atcCostCentre:eq(' + count + ')').show();
                    }
                    if (change === 'TextBox')
                        $(table).find('tr #txtChange:eq(' + count + ')').show();
                    if (change === 'Label')
                        $(table).find('tr #lblChange:eq(' + count + ')').show();
                    if (change === 'DropDownList') {
                        $(table).find('tr #ddlChangeData:eq(' + count + ')').show();
                        GetReportNo($(table).find('tr #ddlChangeData:eq(' + count + ')'), weekval);
                    }
                    if (change == 'CalendarPicker') {
                        $(table).find('tr .DateChange:eq(' + count + ')').removeClass('d-none');
                        $(table).find('tr #hidChangeData1:eq(' + count + ') textarea').val('');
                    }
                    if (change === 'AutoComplete') {
                        $(table).find('tr #UcAtcChange_atcCostCentre:eq(' + count + ')').show();
                    }
                }
            });

            //暫存後顯示資料
            if (ChangeColumnType != undefined) {
                var isReject = agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined;
                var $divAtcDocType = $('#divAtcDocType');
                if (systemid === '2' || systemid === '4') {
                    if (temp === true) {
                        $divAtcDocType.find('table input[id *= _txt_Text]').val(agent.FormTablesByName.FRM036.Rows[0]['DocTypeName']);
                        $divAtcDocType.find('table input[id *= _txt_Value]').val(agent.FormTablesByName.FRM036.Rows[0]['DocType']);
                        $divAtcDocType.find('table input[id *= _txt_Text]').attr('disabled', true);
                        $divAtcDocType.find('table').css('background-color', '#e9ecef');
                    }
                }
                //退件後WEB-ERP表單類別鎖定
                if (systemid === '1' && isReject) {
                    $divAtcDocType.find('table input[id *= _txt_Text]').attr('disabled', true);
                }

                $('#divD1').removeClass('d-none');

                var arr = ['', '1', '2', '3', '4'];
                //ERP、TT、POS系統(暫存重開會出現移除鈕列，做隱藏)
                if (systemid === '0' || systemid === '6' || arr.indexOf(systemid) === -1) {
                    $('#divChangeInfo').addClass('d-none');
                }

                $('[id=tableD2]').each(function () {
                    $(this).find('tr:eq(0) td:last').addClass('d-none'); //標題列
                    $(this).find('tr:eq(1) td:last').addClass('d-none'); //第一筆
                })
                for (var i = 0; i < ChangeColumnType.length; i++) {
                    $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').empty();
                    $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').append($('<option>').val('').text(validateMsg['Choose']));
                    $.each(data, function (k, v) {
                        $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').append($('<option>').val(v.ChangeColumnType).text(v.ChangeColumnNameN).attr('source', v.SourceControlType).attr('change', v.ChangeControlType).attr('key', v.ChangeColumnKey));
                    });
                    var ChangeColumnTypeCount = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').children('option').length - 1;
                    if (ChangeColumnTypeCount > 1) {
                        $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').removeClass('d-none');
                        if (ChangeColumnType[i] !== '0')
                            $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ')').addClass('d-none');
                        else
                            $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ') input').val(ChangeColumnName[i]);
                        $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').val(ChangeColumnType[i]);
                    }
                    else {
                        $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') option[value=""]').remove();
                        if (ChangeColumnType[i] === '0') {
                            $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').addClass('d-none');
                            $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ')').removeClass('d-none');
                            $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ')').removeClass('pt-3');
                        }
                        else {
                            $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').removeClass('d-none');
                            $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ')').addClass('d-none');
                            $('#tableD1').find('tr #tradd:eq(' + i + ')').addClass('d-none');
                        }
                        $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select').val(ChangeColumnType[i]);
                        $('#tableD1').find('tr #txtChangeColumnName:eq(' + i + ') input').val(ChangeColumnName[i]);

                        //暫存重開後週數顯示的欄位及原資料帶入
                        if (SystemId === '3' && SystemsubId === '2') {
                            $('#divNoData').addClass('d-none');
                            $('#divFormData').removeClass('d-none');
                            $('#tableD1').removeClass('d-none');
                            GetFormData('', '', true);
                        }
                    }

                    var source = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select option:selected').attr('source');
                    var change = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ') select option:selected').attr('change');
                    var sourcedata3 = SourceData3[i] !== undefined && SourceData3[i] !== '' ? parseFloat(SourceData3[i]).toFixed(1) : SourceData3[i];
                    if (source === 'TextBox') {
                        $('#tableD1').find('tr #txtSource:eq(' + i + ')').show();
                        $('#tableD1').find('tr #txtSource:eq(' + i + ') textarea').val(SourceData1[i]);
                    }
                    else if (source === 'Label') {
                        $('#tableD1').find('tr #lblSource:eq(' + i + ')').show();
                        $('#tableD1').find('tr #lblSource:eq(' + i + ') span').text(SourceData1[i]);
                        if (SystemId === '3' && SystemsubId === '4' && ChangeColumnType[i] === '2') {
                            SourceValueChange('', OldWorkType[i], '', $('#tableD1').find('tr #ddlOldWorkType:eq(' + i + ')'), ReportSeq[i]);
                            $('#tableD1').find('tr #ddlSourceData3:eq(' + i + ')').find('select').empty();
                            $('#tableD1').find('tr #ddlSourceData3:eq(' + i + ')').find('select').append($('<option>').val(SourceData3[i]).text(sourcedata3));
                        }                   
                    }
                    else if (source === 'DropDownList') {
                        $('#tableD1').find('tr #ddlSourceData:eq(' + i + ')').show();
                        GetWorkItemData(ChangeColumnType[i], SourceData1[i], OldJobType[i], OldWorkType[i], ReportSeriNo[i], ReportSeq[i], $('#tableD1').find('tr #ddlSourceData:eq(' + i + ')'), $('#tableD1').find('tr #lblSource:eq(' + i + ')'));
                        if (SystemId === '3' && SystemsubId === '3' && ChangeColumnType[i] === '3') {                            
                            SourceValueChange(OldJobType[i], OldWorkType[i], '', $('#tableD1').find('tr #ddlOldWorkType:eq(' + i + ')'));
                            $('#tableD1').find('tr #ddlSourceData3:eq(' + i + ')').find('select').empty();
                            $('#tableD1').find('tr #ddlSourceData3:eq(' + i + ')').find('select').append($('<option>').val(SourceData3[i]).text(sourcedata3));
                        }
                        if (ChangeColumnType[i] === '6' || ChangeColumnType[i] === '7')
                            ToHtmlbr(TOPCO.toHtmlText(SourceData1[i]), '', $('#tableD1').find('tr #lblData:eq(' + i + ')'));
                    }
                    else if (source == 'CalendarPicker') {
                        $('#tableD1').find('tr .DateSource:eq(' + i + ')').removeClass('d-none');
                        $('#tableD1').find('tr #dtpSource:eq(' + i + ')').val(formatInputDate(new Date(SourceData1[i]), 'Y'));
                    }
                    else if (source === 'AutoComplete') {
                        var $tr = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').parent().parent();
                        var $table = $tr.find('div#divAtcSourceData table');
                        var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
                        var rowd2Num = $tr.find('#gnoD2 span').html();
                        var rowNum = rowd1Num + '-' + rowd2Num;
                        var realId = TOPCO.resetAutoComplete($table, rowNum);
                        if (realId != '') $tr.find('div#divAtcSourceData #' + realId).removeClass('d-none');

                        $('#tableD1').find('tr #divAtcSourceData:eq(' + i + ') input[id *= _txt_Text]').val(SourceData1[i]);
                    }
                    $('#tableD1').find('tr #hidSourceData1:eq(' + i + ') textarea').val(SourceData1[i]);
                    $('#tableD1').find('tr #hidSourceData2:eq(' + i + ') input').val(SourceData2[i]);
                    $('#tableD1').find('tr #hidOldJobType:eq(' + i + ') input').val(OldJobType[i]);

                    if (change === 'TextBox') {
                        $('#tableD1').find('tr #txtChange:eq(' + i + ')').show();
                        $('#tableD1').find('tr #txtChange:eq(' + i + ') textarea').val(ChangeData1[i]);
                    }
                    else if (change === 'DropDownList') {
                        $('#tableD1').find('tr #ddlChangeData:eq(' + i + ')').show();
                        if (SystemId === '3') {
                            if (SystemsubId === '2')
                                GetReportNo($('#tableD1').find('tr #ddlChangeData:eq(' + i + ')'), NewWeek[i]);
                            if ((SystemsubId === '3' || SystemsubId === '4') && ChangeColumnType[i] === '2') {
                                var $div = $.trim($('#tableD1').find('tr #ddlChangeData:eq(' + i + ')').parent().parent().parent().parent().parent().find('#lblChangeInfo span').text());
                                var docdate = $div.split(' ')[$div.split(' ').length - 1].replace(/\//g, '');
                                GetProjects($('#tableD1').find('tr #ddlChangeData:eq(' + i + ')'), docdate, NewProj[i]);
                                if (SystemsubId === '4') {
                                    $('#tableD1').find('tr #ddlNewWorkType0:eq(' + i + ')').show();
                                    GetWorkTypes('', $('#tableD1').find('tr #ddlNewWorkType0:eq(' + i + ')'), NewWorkType[i], NewSetNo[i]);
                                    $('#tableD1').find('tr #ddlChangeData3:eq(' + i + ')').removeClass('d-none');
                                    GetWorkHour($('#tableD1').find('tr #ddlChangeData3:eq(' + i + ')'), ChangeData3[i]);
                                }
                            }
                            if (SystemsubId === '3' && ChangeColumnType[i] === '3') {
                                GetWorkItems($('#tableD1').find('tr #ddlChangeData:eq(' + i + ')'), NewJobType[i]);
                                $('#tableD1').find('tr #ddlNewWorkType0:eq(' + i + ')').show();
                                GetWorkTypes(NewJobType[i], $('#tableD1').find('tr #ddlNewWorkType0:eq(' + i + ')'), NewWorkType[i]);
                                $('#tableD1').find('tr #ddlChangeData3:eq(' + i + ')').removeClass('d-none');
                                GetWorkHour($('#tableD1').find('tr #ddlChangeData3:eq(' + i + ')'), ChangeData3[i]);
                            }
                        }
                    }
                    else if (change == 'CalendarPicker') {
                        $('#tableD1').find('tr .DateChange:eq(' + i + ')').removeClass('d-none');
                        $('#tableD1').find('tr #dtpChange:eq(' + i + ')').val(formatInputDate(new Date(ChangeData1[i]),'Y'));
                    }
                    else if (change === 'AutoComplete') {
                        var $tr = $('#tableD1').find('tr #ddlChangeColumnType:eq(' + i + ')').parent().parent();
                        var $table = $tr.find('div#divAtcChangeData table');
                        var rowd1Num = $tr.parent().parent().parent().parent().find('#gnoD1 span').html();
                        var rowd2Num = $tr.find('#gnoD2 span').html();
                        var rowNum = rowd1Num + '-' + rowd2Num;
                        var realId = TOPCO.resetAutoComplete($table, rowNum);
                        if (realId != '') $tr.find('div#divAtcChangeData #' + realId).removeClass('d-none');

                        $('#tableD1').find('tr #divAtcChangeData:eq(' + i + ') input[id *= _txt_Text]').val(ChangeData1[i]);
                    }
                    $('#tableD1').find('tr #hidChangeData1:eq(' + i + ') textarea').val(ChangeData1[i]);
                    $('#tableD1').find('tr #hidNewJobType:eq(' + i + ') input').val(NewJobType[i]);
                    $('#tableD1').find('tr #hidNewProjectNo:eq(' + i + ') input').val(NewProj[i]);
                    $('#tableD1').find('tr #hidNewWeek:eq(' + i + ') input').val(NewWeek[i]);
                    $('#tableD1').find('tr #hidNewSetNo:eq(' + i + ') input').val(NewSetNo[i]);
                }
            }

            $('#tableD1').find('div:not(#lblChangeInfo,#gnoD2,#lblSource) .yz-xform-field-wrap').addClass('bg-white'); //控件底色處理
            $('#tableD1').find('#lblChangeInfo .yz-xform-field-wrap').removeClass('bg-white');

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//選擇鈕事件增加外層明細
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM036_D1');//取得BPM明細物件
    var length = grid.getBlockCountDom();//獲取當前明細表總行數
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();

    if ($('#ddlFormInstID').find('select option:selected').text().indexOf('請選擇') != -1) {
        alert(validateMsg['NoChoose']);
        return;
    }
    for (var i = 0; i < length; i++) {
        if ($("div[id=lblChangeInfo]").eq(i).find('span').text() === $('#ddlFormInstID').find('select option:selected').text()) {
            alert(validateMsg['FormSameValue']);
            if ($('#ddlSystemId select').val() === '3') {
                if (systemsubid === '1' || systemsubid === '3' || systemsubid === '4') {
                    alert(validateMsg['ReportSameValue']);
                    return;
                }
                else if (systemsubid === '2') {
                    alert(validateMsg['WeekReportSameValue']);
                    return;
                }
            }                
            return;
        }
    }
    grid.appendBlock(0);//增加一行明細
    $("div[id=lblChangeInfo]").eq(length).find('span').text($('#ddlFormInstID').find('select option:selected').text());

    //取得建越、蘇州工程日誌選項資料，在這邊做只會取一次資料
    if ($('#ddlSystemId select').val() === '3') {
        $("div[id=hidReportNo]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').val()); //日報編號
        $("div[id=hidReportDesc]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').text());
        if (systemsubid === '2')
            $("div[id=hidOldWeekNo]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').attr('weekno'));
        else if (systemsubid === '1' || systemsubid === '3' || systemsubid === '4') {
            var $div = $("div[id=lblChangeInfo]").eq(length).find('span').text();
            var projdate = $div.split(' ')[$div.split(' ').length - 1].replace(/\//g, '');
            $("div[id=hidOldDocDate]").eq(length).find('input').val(projdate); //原日報日期
            if (systemsubid === '3' || systemsubid === '4') {
                var projno = $('#ddlFormInstID').find('select option:selected').attr('projno');
                $("div[id=hidProjectNo]").eq(length).find('input').val(projno); //專案編號
                GetWorkData(projdate, projno, $("div[id=divdata]").eq(length), $('#ddlFormInstID').find('select option:selected').val());
                GetProjData(projdate, '選擇', true);
            }
        }
    }

    if ($('#ddlSystemId select').val() === '2' || $('#ddlSystemId select').val() === '1' || $('#ddlSystemId select').val() === '4') {
        $("div[id=hidFormCoCode]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').attr('cocode'));
        $("div[id=hidFormDocNo]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').attr('docno'));
        $("div[id=hidFormFolio]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').attr('folio'));
        $("div[id=hidFormUrl]").eq(length).find('input').val($('#ddlFormInstID').find('select option:selected').attr('url'));
        $("div[id=hidDocType]").eq(length).find('input').val($('#atcDocType_txt_Value').val());
        $("div[id=hidDocTypeName]").eq(length).find('input').val($('#atcDocType_txt_Text').val());
    }
    $('[id=tableD2]').each(function () {
        $(this).find('tr:eq(0) td:last').addClass('d-none'); //標題列
        $(this).find('tr:eq(1) td:last').addClass('d-none'); //第一筆
    })
    if ($('#ddlSystemId select').val() === '2' || $('#ddlSystemId select').val() === '4') {
        $('#atcDocType_txt_Text').attr('disabled', true);
        $('#atcDocType').css('background-color', '#e9ecef');
    }

    $('input[name="btnAddD2"]').attr('onclick', 'GetControl(this)');

    var table = $('#tableD1').find('tr #tableD2:eq(' + length + ')');
    GetControl(table);
}
//外層明細移除鈕事件
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM036_D1');
    var length = grid.getBlockCountDom();//獲取當前明細表總行數
    if (length === 1) {
        $('#atcDocType_txt_Text').attr('disabled', false);
        $('#atcDocType').css('background-color', '#fff');
    }
    grid.deleteBlocks(index - 1, 1);
}
//電子表單、WEB-ERP-表單類別資料
function GetDocType(val, status) {
    var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
    var empno = YZSoft.LoginUser.Account;
    var systemid = val;
    if (cocode == "" || empno == "" || systemid == "") return;
/*    if (temp === undefined || temp === '')*/
        TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm036.ashx?DateFormat=text&method=GetDocType&CoCode=' + cocode + '&Empno=' + empno + '&SystemId=' + systemid,
        success: function (result) {
            try {
                if (result.indexOf('errorMessage') < 0) {
                    var $divAtcDocType = $('#divAtcDocType');
                    $divAtcDocType.html(TOPCO.convertToHTML(result));
                    if (status === '')
                        TOPCO.showLoading(false);
                    return;
                }

                //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                var data = JSON.parse(result);
                if (typeof (JSON.parse(result)) == 'object') {
                    alert(data.errorMessage);
                    if (status === '')
                        TOPCO.showLoading(false);
                    return;
                }

            } catch (e) {
                console.log(result);
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date,type) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();
    if (type === 'Y')
        return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
    else
        return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
//明細內事件
function SourceTextValueChange(val, e, target) {
    var source = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').attr('source');
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    var hasdnone = $(target).parent().find('#ddlSourceData').is('.d-none');
    if (source === 'Label' || hasdnone === true) {
        if ($(target).parent().find('#lblSource span').text() === '')
            $(target).find('textarea').val('');
        else
            $(target).find('textarea').val($(target).parent().find('#lblSource span').text());
    }
    else if (source === 'DropDownList') {
        //工作內容說明有選項過長進行縮短為...，所以必須撈取詳細的title
        if (systemid === '3' && (systemsubid === '3' || systemsubid === '4') && (changecolumntype === '6' || changecolumntype === '7')) {
            if ($(target).parent().find('#ddlSourceData select option:selected').text().indexOf(validateMsg['ddlNoDataValue']) !== -1)
                $(target).find('textarea').val('');
            else
                $(target).find('textarea').val($(target).parent().find('#ddlSourceData select option:selected').attr('title'));
        }
        else
            $(target).find('textarea').val($(target).parent().find('#ddlSourceData select option:selected').text());    
    }
    else
        $(target).find('textarea').val(val);

    return true;
}
function SourceTextValueChange1(val, e, target) {
    var hasdnone = $(target).parent().find('#ddlSourceData').is('.d-none');
    if (hasdnone === true) {
        if ($(target).parent().find('#lblSource span').text() === '')
            $(target).find('textarea').val('');
        else
            $(target).find('textarea').val(TOPCO.toHtmlText($(target).parent().find('#lblSource span').text()));
    }
    return true;
}
function ChangeTextValueChange(val, e, target) {
    var change = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').attr('change');
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (change === 'DropDownList')
        $(target).find('textarea').val($(target).parent().find('#ddlChangeData select option:selected').text());
    else
        $(target).find('textarea').val(val);

    return true;
}
//為了防止表單類別選完後查詢沒按選擇，又再選其他表單類別，鑽漏洞
function atcDocTypeOnChange(e, row, text) {
    $('#ddlFormInstID select').empty();
    $('#ddlFormInstID select').append($('<option>').val('').text(validateMsg['Choose']));
}
//明細內自動完成事件
function atcCostCentreOnChange(e, row, text) {
    var dept;
    if (text === undefined) return;
    dept = text.split(' ');
    var deptno = dept[0];
    var deptname = dept[1];
    if (e.target.id.indexOf('Source') != -1) {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidSourceData1 textarea').val(text);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidOldCDeptNo input').val(deptno);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().find('#hidOldCDeptAbbv input').val(deptname);
    }
    else if (e.target.id.indexOf('Change') != -1) {
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidChangeData1 textarea').val(text);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().find('#hidNewCDeptNo input').val(deptno);
        $('#' + e.target.id).parent().parent().parent().parent().parent().parent().parent().find('#hidNewCDeptAbbv input').val(deptname);
    }
}
//建越、蘇州工程日誌取得資料
function GetWorkItemData(val, sourcedata, oldjobtype, oldworktype, reportserino,reportseq, target, labelsource) {
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var resultjobtype = new Set();
    var resultworktype = new Set();
    var resultmemojob = new Set();
    var resultmemomate = new Set();
    var resultserino = new Set();

    $(target).find('select').empty();

    var workdata = $(target).parent().parent().parent().parent().parent().find('#divdata').text();
    if (workdata != '')
        var data = JSON.parse(workdata);
    else
        return;

    $.each(data, function (k, v) {
        var workitemdata = v.JOB_TYPE;
        var worktypedata = v.WK_TYPE;
        resultjobtype.add({ workitemdata : workitemdata , serino : v.SERINO , seq : v.SEQ });
        resultmemojob.add({ workmemojobdata: v.MEMO_JOB, serino: v.SERINO });
        resultmemomate.add({ workmemomatedata: v.MEMO_MATE, serino: v.SERINO });
        resultworktype.add({ worktypedata: worktypedata, serino: v.SERINO, seq: v.SEQ });
        resultserino.add(v.SERINO);
    });
    if (val == '3') {
        $(target).removeClass('d-none');
        $(target).find('select').append($('<option>').val('0').text(validateMsg['Choose']));
        if (systemsubid === '3') {
            resultjobtype.forEach(function (value) {
                $(target).find('select').append($('<option>').val(value.workitemdata).text('(' + value.seq + ') ' + value.workitemdata + '-' + GetWorkItemName(value.workitemdata)).attr('serino', value.serino).attr('seq', value.seq));
            });
            if (oldjobtype !== undefined && oldjobtype !== '')
                $(target).find('select').find('option[seq=' + reportseq + ']').attr('selected', true);
            else
                $(target).find('select').val('0');
        }
        else {
            resultworktype.forEach(function (value) {
                var resultworktypedata = value.worktypedata.split('-');
                $(target).find('select').append($('<option>').val(resultworktypedata[0]).text(value.worktypedata).attr('serino', value.serino).attr('seq', value.seq));
            });
            if (oldworktype === undefined || oldworktype === '')
                $(target).find('select').val('0');
            else
                $(target).find('select').val(oldworktype);
        }
    }         
    if (val == '6') {
        var size = resultserino.size;
        if (parseInt(size) > 1) {
            $(target).removeClass('d-none');
            $(target).find('select').append($('<option>').val('0').text(validateMsg['Choose']));
            $(labelsource).hide();
            resultmemojob.forEach(function (value) {
                var resultmemojobdata = value.workmemojobdata;
                if (resultmemojobdata !== null)
                    datatext = resultmemojobdata;
                else
                    datatext = '(' + value.serino + ') ' + validateMsg['ddlNoDataValue'];
                $(target).find('select').append($('<option>').val(value.serino).text(datatext).attr('serino', value.serino));
            });
            if (reportserino === undefined || reportserino === '')
                $(target).find('select').val('0');
            else
                $(target).find('select').val(reportserino);
        }
        else {
            $(target).addClass('d-none');
            //$(labelsource).show();
            if (sourcedata === undefined || sourcedata === '') {
                var resultmemojobdata = resultmemojob.values().next().value.workmemojobdata;
                if (resultmemojobdata !== null)
                    datatext = resultmemojobdata;
                else
                    datatext = '';
                $(labelsource).find('span').text(datatext);
            }
            else
                $(labelsource).find('span').text(sourcedata);
            $(target).find('select').append($('<option>').val(resultmemojob.values().next().value.serino).text(resultmemojob.values().next().value.workmemojobdata).attr('serino', resultmemojob.values().next().value.serino));
            $(target).parent().find('#hidReportSeriNo input').val(resultmemojob.values().next().value.serino);
        }
    }
    if (val == '7') {
        var size = resultserino.size;
        var datatext = '';
        if (parseInt(size) > 0) {
            if (parseInt(size) > 1) {
                $(target).removeClass('d-none');
                $(target).find('select').append($('<option>').val('0').text(validateMsg['Choose']));
                $(labelsource).hide();
                resultmemomate.forEach(function (value) {
                    var resultmemomatedata = value.workmemomatedata;
                    if (resultmemomatedata !== null)
                        datatext = resultmemomatedata;
                    else
                        datatext = '(' + value.serino + ') ' + validateMsg['ddlNoDataValue'];
                    $(target).find('select').append($('<option>').val(value.serino).text(datatext).attr('serino', value.serino));
                });
                if (reportserino === undefined || reportserino === '')
                    $(target).find('select').val('0');
                else
                    $(target).find('select').val(reportserino);
            }
            else {
                $(target).addClass('d-none');
                //$(labelsource).show();
                if (sourcedata === undefined || sourcedata === '') {
                    var resultmemomatedata = resultmemomate.values().next().value.workmemomatedata;
                    if (resultmemomatedata !== null)
                        datatext = resultmemomatedata;
                    else
                        datatext = '';
                    $(labelsource).find('span').text(datatext);
                }
                else
                    $(labelsource).find('span').text(sourcedata);
                $(target).find('select').append($('<option>').val(resultmemomate.values().next().value.serino).text(resultmemomate.values().next().value.workmemomatedata).attr('serino', resultmemomate.values().next().value.serino));
                $(target).parent().find('#hidReportSeriNo input').val(resultmemomate.values().next().value.serino);
            }
        }        
    }   
}
function ToHtmlbr(val, e, target) {
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    $(target).parent().parent().find('#txtChange textarea').removeAttr('style');
    if (changecolumntype === '6' || changecolumntype === '7') {
        $(target).html(val);
        return false;
    }
    return true;
}
//取得異動資料週數
function GetReportNo(target,val) {
    $(target).find('select').empty();
    /*TOPCO.showLoading();*/
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm036.ashx?method=GetReportNo',
        success: function (result) {
            var data = JSON.parse(result);

            $.each(data, function (k, v) {
                $(target).find('select').append($('<option>').val(v.WEEK_NO).text(v.ORIDATA));
            });
            TOPCO.showLoading(false);
            $(target).find('select').val(val);
            $(target).parent().find('#hidChangeData1 textarea').val($(target).find('select option:selected').text());
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//取得工作資料
function GetWorkData(date, projno, target, reportno, temp) {
    var cocode = YZSoft.LoginUser.CoCode;
    var empno = YZSoft.LoginUser.Account;

    if (temp === undefined || temp === '')
        TOPCO.showLoading();
    var params = { CoCode: cocode, EmpNo: empno, DocDate: date, ProjNo: projno, ReportNo: reportno };
    $.ajax({
        type: 'POST',
        url: '../../Handlers/eForm036.ashx?method=GetWorkData',
        data: JSON.stringify(params),
        async: false,
        success: function (result) {
            var div = $(target);
            jQuery.data(div, {
                resultdata: result
            });
            $(target).text(jQuery.data(div).resultdata);
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
function GetProjData(querydate, type , temp) {
    var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
    var empno = YZSoft.LoginUser.Account;
    var postData = { CoCode: cocode, EmpNo: empno, QueryDate: querydate };
    var apiName = postData.CoCode == 'Z' ? 'GetZProjects' : 'GetProjects';
    var postUrl = location.origin + '/CommonApi/EIP/' + apiName;
    if ($('#' + querydate).text() === undefined || $('#' + querydate).text() === '') {
        if (temp === undefined || temp === '')
            TOPCO.showLoading();
        $.ajax({
            type: 'Post',
            url: postUrl,
            async: false,
            data: postData,
            success: function (result) {
                try {
                    if (result.ResponseNo === '0000') {
                        if (result.ResponseData !== null) {
                            $("<div/>", {
                                "id": querydate,
                                "text": JSON.stringify(result.ResponseData)
                            }).appendTo("#divprojdata");
                        }
                        else
                            TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);
                    }
                    else
                        TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);
                } catch (e) {
                    return false;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {

            }
        });
    }
}
//取得專案名稱
function GetProjects(target, querydate, val) {
    $(target).find('select').empty();
    $(target).find('select').append($('<option>').val('').text(validateMsg['Choose']));
    var data = $('#' + querydate).text();
    if (data != '')
        var projdata = JSON.parse(data);
    else
        return;
    $.each(projdata, function (k, v) {
        $(target).find('select').append($('<option>').val(v.PROJNO).text(v.PROJNO + '-' + v.DSC).attr('setno', v.SETNO));
    });
    if (val === undefined || val === '')
        $(target).find('select').val('0');
    else
        $(target).find('select').val(val);
}
function GetAllWorkItemData() {
    var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
    var postData = { CoCode: cocode };
    var apiName = 'GetWorkItems';
    var postUrl = location.origin + '/CommonApi/EIP/' + apiName;

    $.ajax({
        type: 'Post',
        url: postUrl,
        async: false,
        data: postData,
        success: function (result) {
            try {
                if (result.ResponseNo === '0000') {
                    if (result.ResponseData !== null) {
                        $('#divworkitem').text(JSON.stringify(result.ResponseData));    
                    }
                    else
                        TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);
                }
                else
                    TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);   
            } catch (e) {
                return false;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {

        }
    });
}
function GetWorkItems(target, val) {
    $(target).find('select').empty();
    $(target).find('select').append($('<option>').val('').text(validateMsg['Choose']));
    var data = $('#divworkitem').text();
    if (data != '')
        var workitemdata = JSON.parse(data);
    else
        return;
    $.each(workitemdata, function (k, v) {
        $(target).find('select').append($('<option>').val(v.LAYER_NO1).text(v.LAYER_NO1 + '-' + v.LAYER_DESC1));
    });
    if (val === undefined || val === '')
        $(target).find('select').val('0');
    else
        $(target).find('select').val(val);       
}
function GetWorkItemName(workitemno) {
    var result;
    var data = $('#divworkitem').text();
    if (data != '')
        var workitemdata = JSON.parse(data);
    else
        return;    
    $.each(workitemdata, function (k, v) {
        if (workitemno === v.LAYER_NO1)
            result = v.LAYER_DESC1;
    });
    return result;
}
//原始資料工作類別連動
function SourceValueChange(val, worktype, e, target,reportseq) {
    $(target).parent().find('br').remove();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    var seq = $(target).parent().find('#ddlSourceData select option:selected').attr('seq');
    if ((val != '0' && systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2'))
    {
        var workdata = $(target).parent().parent().parent().parent().parent().find('#divdata').text();
        if (workdata != '')
            var data = JSON.parse(workdata);
        var resultworktype = new Set();
        $(target).find('select').empty();
        $.each(data, function (k, v) {
            var worktypedata = '';
            if (systemsubid === '3') {
                if (v.JOB_TYPE == val && val != '' && v.SEQ === seq) {
                    var worktypename = GetWorkTypeName(v.WK_TYPE, $(target));
                    worktypedata = v.WK_TYPE + '-' + worktypename;
                }
            }
            else {
                var worktypename = GetWorkTypeName(v.WK_TYPE, $(target), v.JOB_TYPE);
                worktypedata = v.WK_TYPE + '-' + worktypename;
                $(target).parent().find('#hidReportSeriNo input').val(v.SERINO);
            }
            if (worktypedata !== '' && worktypedata !== undefined)
                resultworktype.add({ worktypedata: worktypedata, seq: v.SEQ });
            if (resultworktype.has(undefined)) resultworktype.delete(undefined);
        });
        resultworktype.forEach(function (value) {
            var resultworktypedata = value.worktypedata.split('-');
            $(target).find('select').append($('<option>').val(resultworktypedata[0]).text('(' + value.seq + ') ' + value.worktypedata).attr('seq', value.seq));
        });
        if ((systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2')) {
            if (systemsubid === '4' && changecolumntype === '2')
                $(target).find('select').find('option[seq=' + reportseq + ']').attr('selected', true);
            $(target).before('<br>');
            $(target).after('<br><br>');
            return false;
        }          
    }        
    return true;
}
//原始資料工時連動
function SourceValueChange1(val, e, target) {
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    var seq = $(target).parent().find('#ddlSourceData select option:selected').attr('seq');
    var seq1 = $(target).parent().find('#ddlOldWorkType select option:selected').attr('seq');
    if (val != '0' && (systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2'))
    {
        var workdata = $(target).parent().parent().parent().parent().parent().find('#divdata').text();
        if (workdata != '')
            var data = JSON.parse(workdata);
        var resultworkhour = new Set();
        $(target).find('select').empty();
        $.each(data, function (k, v) {
            if (systemsubid === '3') {
                if (v.JOB_TYPE == val && val != '' && v.SEQ === seq)
                    resultworkhour.add(v.WK_HOUR);
            }
            else {
                if (v.WK_TYPE === val && val != '' && v.SEQ === seq1) {
                    resultworkhour.add(v.WK_HOUR);
                    $(target).parent().find('#hidReportSeq input').val(v.SEQ);
                }
            }
            if (resultworkhour.has(undefined)) resultworkhour.delete(undefined);
        });
        resultworkhour.forEach(function (value) {
            $(target).find('select').append($('<option>').val(value.toFixed(1)).text(value.toFixed(1)));
        });
        return false;
    }
    return true;
}
//異動資料工作類別連動(異動資料工作項目(建越)、專案編號(蘇州)控制)
function ChangeValueChange(val, e, target) {
    $(target).parent().find('br').remove();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    var projno = val;
    if ((systemsubid === '3' && changecolumntype == '3') || (systemsubid === '4' && changecolumntype == '2')) 
    {      
        $(target).before('<br>');
        $(target).after('<br><br>');
        GetWorkTypes(val, target);
        return false;
    }
    return true;
}
function JobTypeValueChange(val, e, target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemid === '3' && systemsubid === '3' && changecolumntype === '3')
        $(target).find('input').val(val);
    else
        $(target).find('input').val('');
    return true;
}
function OldWorkTypeValueChange(val, e, target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemid === '3' && ((systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2')))
        $(target).find('input').val($(target).parent().find('#ddlOldWorkType select option:selected').text());
    else
        $(target).find('input').val('');
    return true;
}
function NewWeekValueChange(val, e, target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemid === '3' && systemsubid === '2' && changecolumntype === '2')
        $(target).find('input').val(val);
    else
        $(target).find('input').val('');
    return true;
}
function NewProjectValueChange(val, e, target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemid === '3' && (systemsubid === '3' || systemsubid === '4') && changecolumntype === '2')
        $(target).find('input').val(val);
    else
        $(target).find('input').val('');
    return true;
}
function GetWorkTypeName(worktypeno, target, setno) {
    var result;
    var data = $('#divworktype').text();
    if (data != '')
        var worktypedata = JSON.parse(data);
    else
        return;
    $.each(worktypedata, function (k, v) {
        if (setno === undefined || setno === '') {
            if (worktypeno === v.LAYER_NO2)
                result = v.LAYER_DESC2;
        }
        else {
            if (worktypeno === v.NO && setno === v.SETNO)
                result = v.DSC;
        }
    });
    return result;
}
function GetAllWorkTypeData() {
    var no = "";
    var cocode = YZSoft.LoginUser.CoCode != undefined ? YZSoft.LoginUser.CoCode : $('#hidCoCode').val();
    var postData = cocode == 'Z' ? { CoCode: cocode, projno: no } : { CoCode: cocode, WorkItemNo: no };
    var apiName = postData.CoCode == 'Z' ? 'GetZWorkTypes' : 'GetWorkTypes';
    var postUrl = location.origin + '/CommonApi/EIP/' + apiName;

    $.ajax({
        type: 'Post',
        url: postUrl,
        contentType: 'application/json',
        async: false,
        data: JSON.stringify(postData),
        success: function (result) {
            try {
                if (result.ResponseNo === '0000') {
                    if (result.ResponseData !== null) {
                        $('#divworktype').text(JSON.stringify(result.ResponseData));
                    }
                    else
                        TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);
                }
                else
                    TOPCO.log(TOPCO.LogLevel.Information, FORM_NO + " " + apiName + "  " + result.ResponseNa);   
            } catch (e) {
                return false;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {

        }
    });
}
//取得異動資料工作類別
function GetWorkTypes(workitem, target, val, newsetno) {
    var projsetno = $(target).parent().find('#ddlChangeData select option:selected').attr('setno') === undefined ? newsetno : $(target).parent().find('#ddlChangeData select option:selected').attr('setno');
    var cocode = YZSoft.LoginUser.CoCode;
    $(target).find('select').empty();
    $(target).find('select').append($('<option>').val('0').text(validateMsg['Choose']));

    var data = $('#divworktype').text();
    if (data != '')
        var worktypedata = JSON.parse(data);
    else
        return;

    $.each(worktypedata, function (k, v) {
        if (cocode === 'Z') {
            if (v.NO !== undefined && v.NO !== '' && projsetno === v.SETNO)
                $(target).find('select').append($('<option>').val(v.NO).text(v.NO + '-' + v.DSC).attr('setno', v.SETNO));
        }
        else {
            //工作類別代碼移除數字就可以跟工作項目代碼做比對
            if (v.LAYER_NO2 !== undefined && v.LAYER_NO2 !== '' && workitem !== '' && workitem === v.LAYER_NO2.replace(/\d/g, ''))
                $(target).find('select').append($('<option>').val(v.LAYER_NO2).text(v.LAYER_NO2 + '-' + v.LAYER_DESC2));
        }
    });
    if (val === undefined || val === '')
        $(target).find('select').val('0');
    else
        $(target).find('select').val(val);
}
//取得異動資料工時
function GetWorkHour(target, val) {
    $(target).find('select').empty();
    $(target).find('select').append($('<option>').val('').text(validateMsg['Choose']));
    for (var i = 0.5; i <= 8.0; i = i + 0.5) {
        $(target).find('select').append($('<option>').val(i.toFixed(1)).text(i.toFixed(1)));
    }
    if (val === undefined || val === '')
        $(target).find('select').val('');
    else
        $(target).find('select').val(val);
}

function SetNewWTValue(target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (systemid === '3' && ((systemsubid === '3' && changecolumntype === '3') || (systemsubid === '4' && changecolumntype === '2')))
    {
        $(target).parent().find('#hidNewWorkType input').val($(target).find('select option:selected').val());
        $(target).parent().find('#hidChangeData2 input').val($(target).find('select option:selected').text());
    }
    else {
        $(target).parent().find('#hidNewWorkType input').val('');
        $(target).parent().find('#hidChangeData2 input').val('');
    }
    if (systemid === '3' && systemsubid === '4' && changecolumntype === '2')
    {      
        $(target).parent().find('#hidNewSetNo input').val($(target).parent().find('#ddlNewWorkType0 select option:selected').attr('setno'));
    }
    else
        $(target).parent().find('#hidNewSetNo input').val('')
}
function SetChangeColumnName(target) {
    $(target).parent().find('#hidChangeColumnName input').val($(target).find('input').val());
}
function SetSourceData(target) {
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (changecolumntype === '0') {
        $(target).parent().find('#hidSourceData1 textarea').val($(target).find('textarea').val());
    }
    else {
        $(target).parent().find('#hidSourceData1 textarea').val('');
    }
}
function SetChangeData(target) {
    var systemid = $('#ddlSystemId select').val();
    var systemsubid = $("input:radio[name='rblReportClass']:checked").val();
    var changecolumntype = $(target).parent().parent().find('#ddlChangeColumnType select option:selected').val();
    if (changecolumntype === '0' || (systemid === '3' && (systemsubid === '3' || systemsubid === '4') && (changecolumntype === '6' || changecolumntype === '7'))) {
        $(target).parent().find('#hidChangeData1 textarea').val($(target).find('textarea').val());
    }
    else {
        $(target).parent().find('#hidChangeData1 textarea').val('');
    }
}
function SetPlatFormName(target) {
    var systemid = $('#ddlSystemId select').val();
    if ((systemid === '0' || systemid === '6') && $('#ddlPlatFormId select').val() === '0') {
        $(target).parent().find('#hidPlatFormName input').val($(target).find('input').val());
    }
    else {
        $(target).parent().find('#hidPlatFormName input').val('');
    }
}
function SetDate(target) {
    var val = $(target).val();
    $(target).parent().parent().parent().find('#hidFinishDate input').val(formatInputDate(new Date(val)));
}
function SetOldDate(target) {
    var val = $(target).val();
    if (val !== '' && val !== undefined)
        val = formatInputDate(new Date(val));
    $(target).parent().parent().parent().find('#hidSourceData1 textarea').val(val);
    var docdate = val.replace(/\//g, '');
    $(target).parent().parent().parent().parent().parent().parent().parent().find('#hidOldDocDate input').val(docdate); //原始日期
}
function SetNewDate(target) {
    var val = $(target).val();
    if (val !== '' && val !== undefined)
        val = formatInputDate(new Date(val));
    $(target).parent().parent().parent().find('#hidChangeData1 textarea').val(val);
    var docdate = val.replace(/\//g, '');
    $(target).parent().parent().parent().parent().parent().parent().parent().find('#hidNewDocDate input').val(docdate); //異動後日期
}

function PlagFormValue(val, e, target) {
    $(target).find('span').text(val);
    return false;
}


//-------------------------------------------------簽核頁的部分---------------------------------------------------------------
function SourceDataValue(val, reportclass, type, e, target) {
    $(target).parent().find('#uctSourceData_lblData').addClass('d-none');
    $(target).parent().find('#uctSourceDataA_lblData').addClass('d-none');
    if ((reportclass === '3' && type === '3') || (reportclass === '4' && type === '2')) {        
        $(target).parent().find('#uctSourceData_lblData').text($(target).parent().find('#hidSourceData2 input').val());
        $(target).parent().find('#uctSourceDataA_lblData').text($(target).parent().find('#hidSourceData3 input').val());
        $(target).parent().parent().removeClass('d-none');
    }
    if ($(target).parent().find('#uctSourceData_lblData').text() !== '')
        $(target).parent().find('#uctSourceData_lblData').removeClass('d-none');
    if ($(target).parent().find('#uctSourceDataA_lblData').text() !== '')
        $(target).parent().find('#uctSourceDataA_lblData').removeClass('d-none');

    return true;
}

function ChangeDataValue(val, reportclass, type, e, target) {
    $(target).parent().find('#uctChangeData_lblData').addClass('d-none');
    $(target).parent().find('#uctChangeDataA_lblData').addClass('d-none');
    if ((reportclass === '3' && type === '3') || (reportclass === '4' && type === '2')) {
        $(target).parent().find('#uctChangeData_lblData').text($(target).parent().find('#hidChangeData2 input').val());
        $(target).parent().find('#uctChangeDataA_lblData').text($(target).parent().find('#hidChangeData3 input').val());
    }
    if ($(target).parent().find('#uctChangeData_lblData').text() !== '')
        $(target).parent().find('#uctChangeData_lblData').removeClass('d-none');
    if ($(target).parent().find('#uctChangeDataA_lblData').text() !== '')
        $(target).parent().find('#uctChangeDataA_lblData').removeClass('d-none');

    return true;
}

function UrlValue(val, e, target) {
    var formname = $(target).parent().find('#hidChangeInfo input').val();
    var systemid = $('#hidSystemId input').val();
    var userid = YZSoft.LoginUser.Account;
    var easyflowid = $(target).parent().find('#hidEasyFlowId input').val();
    if (val !== '') {
        if (systemid === '4')
            $(target).parent().find('#lblChangeInfo span').append('<a target=_blank href=' + val + '&UserId=' + userid + '&Key=' + easyflowid + '' + '>' + formname + '</a>');
        else
            $(target).parent().find('#lblChangeInfo span').append('<a target=_blank href=' + val + '>' + formname + '</a>');
    }
    else {
        $(target).parent().find('#lblChangeInfo span').text(formname);
    }
    return true;
}

//系統類別為日週報確認異動資料
function ChangeReportData() {
    TOPCO.showLoading();
    setTimeout(function () { ChangeReportStatisticDate(); }, 1000);    
    var frm036 = agent.FormTablesByName.FRM036.Rows[0];
    var cocode = frm036["CoCode"];
    var forminstid = frm036["FormInstID"];
    var systemid = frm036["SystemId"];
    var reportclass = frm036["ReportClass"];
    var postData = $('#hidPostData').val();
    var apiName = cocode === 'Z' ? 'ChangeZReportMerge' : 'ChangeReportMerge';
    var postUrl = location.origin + '/CommonApi/EIP/' + apiName;
    var myresult = "";
    var success = '';
    var resultmsg = [];

    if (systemid === '3' && (reportclass === '1' || reportclass === '3' || reportclass === '4')) {
        $.ajax({
            type: 'Post',
            url: postUrl,
            contentType: 'application/json',
            async: false,
            data: postData,
            success: function (result) {
                try {
                    //蘇州崇越
                    if (cocode === 'Z') {
                        for (var p = 0; p < result["changeZReportMergeInputsOutputs"].length; p++) {
                            myresult = result["changeZReportMergeInputsOutputs"][p];
                            //異動日期
                            if (myresult["ChangeZReportDateOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeZReportDateOutput"]["ResponseNo"] === '0000') {
                                    setTimeout(function () {
                                        if ($('#hidIsSuccess').val() === 'Y') {
                                            success = 'Y';
                                            resultmsg.push('ChangeZReportDate');
                                            resultmsg.push('ChangeReportStatisticDate');
                                        }
                                    }, 2500);
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeZReportDate " + myresult["ChangeZReportDateOutput"]["ResponseNa"]);
                            }
                            //異動工作項目(含專案編號)
                            if (myresult["ChangeZReportProjectOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeZReportProjectOutput"]["ResponseNo"] === '0000') {
                                    for (var q = 0; q < myresult["ChangeZReportItemOutputs"].length; q++) {
                                        if (myresult["ChangeZReportItemOutputs"][q]["ResponseNo"] !== null) {
                                            if (myresult["ChangeZReportItemOutputs"][q]["ResponseNo"] === '0000') {
                                                success = 'Y';
                                                resultmsg.push('ChangeZReportProject');
                                                resultmsg.push('ChangeZReportItem');
                                            }
                                            else {
                                                TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeZReportItem " + myresult["ChangeZReportItemOutputs"][q]["ResponseNa"]);
                                            }
                                        }
                                    }
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeZReportProject " + myresult["ChangeZReportProjectOutput"]["ResponseNa"]);
                            }
                            //異動工作內容說明
                            if (myresult["ChangeZReportContentOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeZReportContentOutput"]["ResponseNo"] === '0000') {
                                    success = 'Y';
                                    resultmsg.push('ChangeZReportContent');
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeZReportContent " + myresult["ChangeZReportContentOutput"]["ResponseNa"]);
                            }
                            //異動建議或改善事項說明
                            if (myresult["ChangeZReportSuggestOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeZReportSuggestOutput"]["ResponseNo"] === '0000') {
                                    success = 'Y';
                                    resultmsg.push('ChangeZReportSuggest');
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeZReportSuggest " + myresult["ChangeZReportSuggestOutput"]["ResponseNa"]);
                            }
                        }                       
                    }
                    //建越和其他公司
                    else {                      
                        for (var i = 0; i < result["changeReportMergeInputsOutputs"].length; i++) {
                            myresult = result["changeReportMergeInputsOutputs"][i];
                            //異動日期
                            if (myresult["ChangeReportDateOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeReportDateOutput"]["ResponseNo"] === '0000') {
                                    setTimeout(function () {
                                        if ($('#hidIsSuccess').val() === 'Y') {
                                            success = 'Y';
                                            resultmsg.push('ChangeReportDate');
                                            resultmsg.push('ChangeReportStatisticDate');
                                        }
                                    }, 2500);
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeReportDate " + myresult["ChangeReportDateOutput"]["ResponseNa"]);
                            }
                            //異動專案編號
                            if (myresult["ChangeReportProjectOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeReportProjectOutput"]["ResponseNo"] === '0000') {
                                    success = 'Y';
                                    resultmsg.push('ChangeReportProject');
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeReportProject " + myresult["ChangeReportProjectOutput"]["ResponseNa"]);
                            }
                            //異動工作項目
                            for (var j = 0; j < myresult["ChangeReportItemOutputs"].length; j++) {
                                if (myresult["ChangeReportItemOutputs"][j]["ResponseNo"] !== null) {
                                    if (myresult["ChangeReportItemOutputs"][j]["ResponseNo"] === '0000') {
                                        success = 'Y';
                                        resultmsg.push('ChangeReportItem');
                                    }
                                    else
                                        TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeReportItem " + myresult["ChangeReportItemOutputs"][j]["ResponseNa"]);
                                }
                            }
                            //異動工作內容說明
                            if (myresult["ChangeReportContentOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeReportContentOutput"]["ResponseNo"] === '0000') {
                                    success = 'Y';
                                    resultmsg.push('ChangeReportContent');
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeReportContent " + myresult["ChangeReportContentOutput"]["ResponseNa"]);
                            }
                            //異動建議或改善事項說明
                            if (myresult["ChangeReportSuggestOutput"]["ResponseNo"] !== null) {
                                if (myresult["ChangeReportSuggestOutput"]["ResponseNo"] === '0000') {
                                    success = 'Y';
                                    resultmsg.push('ChangeReportSuggest');
                                }
                                else
                                    TOPCO.log(TOPCO.LogLevel.Information, forminstid + " ChangeReportSuggest " + myresult["ChangeReportSuggestOutput"]["ResponseNa"]);
                            }
                        }                        
                    }
                } catch (e) {
                    return false;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {

            }
        });
    }


    //var resultData = TOPCO.ajax('../../Handlers/eForm036.ashx?method=ChangeReportData');
    var resultstr = '';
    var logstr = '';
    setTimeout(function () {
        if
            (success == 'Y') {
            resultmsg = resultmsg.filter(onlyUnique);
            if (resultmsg.length > 0) {
                for (var i = 0; i < resultmsg.length; i++) {
                    resultstr += forminstid + '  ' + resultmsg[i] + validateMsg['ExecSucceed'] + '<br />';
                    logstr += forminstid + '  ' + resultmsg[i] + validateMsg['ExecSucceed'] + '\n';
                }
            }
            $('#lblResult span').html(resultstr);
            TOPCO.log(TOPCO.LogLevel.Information, logstr);
        }
        else
            $('#lblResult span').text(validateMsg['ExecFailed']);
    }, 3000);   

    $('#btnChange').attr('disabled', true);
    $('#btnChange').removeClass('btn-secondary');
    $('#btnChange').addClass('btn-light');

    setTimeout(function () {
        TOPCO.showLoading(false);
    }, 3500);
}
function ChangeReportStatisticDate() {
    var sourcedataarr = $('#hidSourceDataArr').val().split(',');
    var changedataarr = $('#hidChangeDataArr').val().split(',');
    var common = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0];
    var forminstid = common["FormInstID"];
    var empno = common["ApplyEmpNo"];
    if ($('#hidSourceDataArr').val() === '')
        return;
    for (var i = 0; i < sourcedataarr.length; i++) {
        var postData = { EmpNo: empno, OrgDate: sourcedataarr[i], ChangedDate: changedataarr[i] };
        var apiName = 'ChangeReportStatisticDate';
        var postUrl = location.origin + '/CommonApi/EIP/' + apiName;
        $.ajax({
            type: 'Post',
            url: postUrl,
            async: false,
            data: postData,
            success: function (result) {
                try {
                    if (result.ResponseNo === '0000') {
                        $('#hidIsSuccess').val('Y');
                    }
                    else {
                        TOPCO.log(TOPCO.LogLevel.Information, forminstid + " " + apiName + "  " + result.ResponseNa);
                        return false;
                    }
                } catch (e) {
                    return false;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {

            }
        });     
    }
}
//組好建越異動資料參數
function GetChangeReportData() {
    var d1length = agent.FormTablesByName.FRM036_D1.Rows.length;
    var d2length = agent.FormTablesByName.FRM036_D2.Rows.length;
    var postdata = { changeReportMergeInputs: [] };
    var changeReportMergeInputs = [];
    var sourcedata = [];
    var changedata = [];

    TOPCO.showLoading();
    for (var i = 0; i < d1length; i++) {
        var ChangeReportDate = { ChangeReportDate: { DailyNo: "", ChangedDate: "" } };
        var ChangeReportProject = { ChangeReportProject: { DailyNo: "", ChangedProjectNo: "", ChangedProjectName: "" } };
        var reportitems = { DocDate: "", SeriNo: "", Seq: "", ChangedWorkItem: "", ChangedSetNo: "", ChangedWorkType: "", ChangedWorkHour: "" };
        var ChangeReportContent = { ChangeReportContent: { SeriNo: "", CoCode: "", FormInstId: "", DocSeq: "", Tablename: "" } };
        var ChangeReportSuggest = { ChangeReportSuggest: { SeriNo: "", CoCode: "", FormInstId: "", DocSeq: "", Tablename: "" } };
        var ChangeReportItems = [];
        var d1 = agent.FormTablesByName.FRM036_D1.Rows[i];
        for (var j = 0; j < d2length; j++) {
            var d2 = agent.FormTablesByName.FRM036_D2.Rows[j];
            if (d1["DocSeq"] === d2["ItemDocSeq"]) {
                var docdate = d1["NewDocDate"] !== undefined && d1["NewDocDate"] !== '' ? d1["NewDocDate"] : d1["OldDocDate"];
                switch (d2["ChangeColumnType"]) {
                    case '1':
                        ChangeReportDate = {
                            ChangeReportDate:
                            {
                                DailyNo: d1["ReportNo"],
                                ChangedDate: d1["NewDocDate"]
                            }
                        };
                        sourcedata.push(d2["SourceData1"]);
                        changedata.push(d2["ChangeData1"]);
                        break;
                    case '2':
                        ChangeReportProject = {
                            ChangeReportProject: {
                                DailyNo: d1["ReportNo"],
                                ChangedProjectNo: d2["NewProjectNo"],
                                ChangedProjectName: d2["ChangeData1"].substring(d2["ChangeData1"].lastIndexOf("-") + 1, d2["ChangeData1"].length)
                            }
                        }
                        break;
                    case '3':
                        reportitems = {
                            CoCode: d1["CoCode"],
                            DocDate: docdate,
                            SeriNo: d2["ReportSeriNo"],
                            Seq: d2["ReportSeq"],
                            ChangedWorkItem: d2["NewJobType"],
                            ChangedSetNo: "",
                            ChangedWorkType: d2["NewWorkType"],
                            ChangedWorkHour: d2["ChangeData3"]
                        }
                        ChangeReportItems.push(reportitems);
                        break;
                    case '6':
                        ChangeReportContent = {
                            ChangeReportContent: {
                                SeriNo: d2["ReportSeriNo"],
                                CoCode: d1["CoCode"],
                                FormInstId: d1["FormInstID"],
                                DocSeq: d2["DocSeq"],
                                Tablename: "FRM036_D2"
                            }
                        }
                        break;
                    case '7':
                        ChangeReportSuggest = {
                            ChangeReportSuggest: {
                                SeriNo: d2["ReportSeriNo"],
                                CoCode: d1["CoCode"],
                                FormInstId: d1["FormInstID"],
                                DocSeq: d2["DocSeq"],
                                Tablename: "FRM036_D2"
                            }
                        }
                        break;
                }
            }
        }
        if (ChangeReportItems.length === 0)
            ChangeReportItems.push(reportitems);
        ChangeReportProject.ChangeReportItems = ChangeReportItems;
        Object.entries(ChangeReportProject).forEach(([key, value]) => { ChangeReportDate[key] = value });
        Object.entries(ChangeReportContent).forEach(([key, value]) => { ChangeReportDate[key] = value });
        Object.entries(ChangeReportSuggest).forEach(([key, value]) => { ChangeReportDate[key] = value });
        changeReportMergeInputs.push(ChangeReportDate);
    }
    postdata.changeReportMergeInputs = changeReportMergeInputs;
    $('#hidPostData').val(JSON.stringify(postdata));
    $('#hidSourceDataArr').val(sourcedata);
    $('#hidChangeDataArr').val(changedata);
    TOPCO.showLoading(false);
}
//組好蘇州異動資料參數
function GetChangeZReportData() {
    var d1length = agent.FormTablesByName.FRM036_D1.Rows.length;
    var d2length = agent.FormTablesByName.FRM036_D2.Rows.length;
    var postdata = { changeZReportMergeInputs: [] };
    var changeZReportMergeInputs = [];
    var sourcedata = [];
    var changedata = [];

    TOPCO.showLoading();
    for (var i = 0; i < d1length; i++) {
        var ChangeReportDate = { ChangeReportDate: { DailyNo: "", ChangedDate: "" } };
        var ChangeReportProject = { ChangeReportProject: { DailyNo: "", ChangedProjectNo: "", ChangedProjectName: "" }, ChangeReportItems: [] };
        var reportitems = { DocDate: "", SeriNo: "", Seq: "", ChangedWorkItem: "", ChangedSetNo: "", ChangedWorkType: "", ChangedWorkHour: "" };
        var ChangeReportContent = { ChangeReportContent: { SeriNo: "", CoCode: "", FormInstId: "", DocSeq: "", Tablename: "" } };
        var ChangeReportSuggest = { ChangeReportSuggest: { SeriNo: "", CoCode: "", FormInstId: "", DocSeq: "", Tablename: "" } };
        var ChangeReportItems = [];
        var d1 = agent.FormTablesByName.FRM036_D1.Rows[i];
        for (var j = 0; j < d2length; j++) {
            var d2 = agent.FormTablesByName.FRM036_D2.Rows[j];
            if (d1["DocSeq"] === d2["ItemDocSeq"]) {
                var docdate = d1["NewDocDate"] !== undefined && d1["NewDocDate"] !== '' ? d1["NewDocDate"] : d1["OldDocDate"];
                switch (d2["ChangeColumnType"]) {
                    case '1':
                        ChangeReportDate = {
                            ChangeReportDate:
                            {
                                DailyNo: d1["ReportNo"],
                                ChangedDate: d1["NewDocDate"]
                            }
                        };
                        sourcedata.push(d2["SourceData1"]);
                        changedata.push(d2["ChangeData1"]);
                        break;
                    case '2':
                        ChangeReportProject = {
                            ChangeReportProject: {
                                DailyNo: d1["ReportNo"],
                                ChangedProjectNo: d2["NewProjectNo"],
                                ChangedProjectName: d2["ChangeData1"].substring(d2["ChangeData1"].lastIndexOf("-") + 1, d2["ChangeData1"].length)
                            }
                        }
                        reportitems = {
                            DocDate: docdate,
                            SeriNo: d2["ReportSeriNo"],
                            Seq: d2["ReportSeq"],
                            ChangedWorkItem: "",
                            ChangedSetNo: d2["NewSetNo"],
                            ChangedWorkType: d2["NewWorkType"],
                            ChangedWorkHour: d2["ChangeData3"]
                        }
                        ChangeReportItems.push(reportitems);
                        break;
                    case '6':
                        ChangeReportContent = {
                            ChangeReportContent: {
                                SeriNo: d2["ReportSeriNo"],
                                CoCode: d1["CoCode"],
                                FormInstId: d1["FormInstID"],
                                DocSeq: d2["DocSeq"],
                                Tablename: "FRM036_D2"
                            }
                        }
                        break;
                    case '7':
                        ChangeReportSuggest = {
                            ChangeReportSuggest: {
                                SeriNo: d2["ReportSeriNo"],
                                CoCode: d1["CoCode"],
                                FormInstId: d1["FormInstID"],
                                DocSeq: d2["DocSeq"],
                                Tablename: "FRM036_D2"
                            }
                        }
                        break;
                }
            }
        }
        if (ChangeReportItems.length === 0)
            ChangeReportItems.push(reportitems);
        ChangeReportProject.ChangeReportItems = ChangeReportItems;
        Object.entries(ChangeReportProject).forEach(([key, value]) => { ChangeReportDate[key] = value });
        Object.entries(ChangeReportContent).forEach(([key, value]) => { ChangeReportDate[key] = value });
        Object.entries(ChangeReportSuggest).forEach(([key, value]) => { ChangeReportDate[key] = value });
        changeZReportMergeInputs.push(ChangeReportDate);
    }
    postdata.changeZReportMergeInputs = changeZReportMergeInputs;
    $('#hidPostData').val(JSON.stringify(postdata));
    $('#hidSourceDataArr').val(sourcedata);
    $('#hidChangeDataArr').val(changedata);
    TOPCO.showLoading(false);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
//簽核頁表單明細顯示隱藏(適用系統類別為電子表單、WEBERP、EF)
function CheckIsSignUsers() {
    var rows = agent.FormTablesByName['FRM036_D1'].Rows;
    var tid = TOPCO.getUrlParams().tid;
    if (tid === undefined) return;
    var isFromBackEnd = window.parent.location.href.indexOf('.aspx') < 0
    if (isFromBackEnd === true) {
        $('#tableD1').removeClass('d-none');
        return;
    }
    var postData = { taskid: tid };
    TOPCO.showLoading();
    //撈取簽核歷程資料
    $.ajax({
        type: 'Post',
        url: '../../Handlers/Shared.ashx?method=SignHistory',
        async: true,
        data: JSON.stringify(postData),
        success: function (result) {
            try {
                var data = TOPCO.jsonStringToObj(result);
                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    return;
                }
                $.each(data, function (k, v) {
                    //登入者工號為表單原簽核人或代理人
                    if (YZSoft.LoginUser.Account === v.OwnerAccount || YZSoft.LoginUser.Account === v.AgentAccount) {
                        //將原表單簽核人工號帶入036判斷是否隱藏明細的方法
                        var resultData = TOPCO.ajax('../../Handlers/eForm036.ashx?method=CheckIsSignUsers&EmpNo=' + v.OwnerAccount + '');
                        var docseq = "";
                        if (resultData != null) {
                            docseq = resultData.D1DocSeq;
                            //for (var i = 0; i < rows.length; i++) {
                            //    if (docseq.indexOf($('#tableD1').find('tr #hidDocSeq:eq(' + i + ') input').val()) != -1) {
                            //        //原表單簽核人關卡就將取回的對應docseq明細隱藏
                            //        if (v.NodeName.indexOf('原表單簽核人員') !== -1) 
                            //            $('#tableD1').find('tr #hidDocSeq:eq(' + i + ')').parent().parent().parent().parent().addClass('d-none');
                            //        //其他關卡相同工號就顯示對應docseq明細
                            //        else
                            //            $('#tableD1').find('tr #hidDocSeq:eq(' + i + ')').parent().parent().parent().parent().removeClass('d-none');
                            //    }                           
                            //}
                            $('#tableD1').removeClass('d-none');
                            if (v.NodeName.indexOf('原表單簽核人員') !== -1) {
                                for (var i = 0; i < rows.length; i++) {
                                    if (docseq.indexOf($('#tableD1').find('tr #hidDocSeq:eq(' + i + ') input').val()) != -1) {
                                        $('#tableD1').find('tr #hidDocSeq:eq(' + i + ')').parent().parent().parent().parent().addClass('d-none');
                                    }
                                }
                            }

                        }
                    }
                });
                TOPCO.showLoading(false);

            } catch (e) {
                console.log(e);
                return;
            }
        },
        error: function (jqXHR, textStatus, errorThrown) {
            returnData = null;
            return;
        }
    });
}
function onlyUnique(value, index, array) {
    return array.indexOf(value) === index;
}