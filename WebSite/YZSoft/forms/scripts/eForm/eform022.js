var Proj_Name = 'FRM022';
function applyDoTransaction(data, action) {

    var frm022 = data['FormData']['FRM022'];
    var frm022_D1 = data['FormData']['FRM022_D1'];

    for (var i = 0; i < frm022_D1.length; i++) {
        var KeepUser = frm022_D1[i]['KeepUser'] + ' ' + frm022_D1[i]['KeepUserName'];
        var changeKeepUser = $($('#txtKeepUserInfo input')[i]).val();
        if (KeepUser == changeKeepUser) frm022_D1[i]['ChangedKeepUser'] = null;
        if (KeepUser != changeKeepUser) frm022_D1[i]['ChangedKeepUser'] = changeKeepUser;
        if ($($("input[name=chkCheckNoAsNo] ")[i]).prop('checked')) {
            data['FormData']['FRM022_D1'][i]['AsNo'] = $($('#txtAsNo input')[i]).val();
        } else {
            data['FormData']['FRM022_D1'][i]['AsNo'] = $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val();//避免自動完成值消失
        }
        data['FormData']['FRM022_D1'][i]['CheckNoAsNo'] = $($("input[name=chkCheckNoAsNo] ")[i]).prop('checked');

    }


    TOPCO.tempData = data;
    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })


    if (!validation(data)) return false;

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());
        var AsTypeArray = $.map(data['FormData']['FRM022_D1'], function (item) { return item.AsType; })//取得物件的每個陣列值

        TOPCO.setFormValue('FRM022', 'HasClassA', AsTypeArray.indexOf('A') != -1 ? 'Y' : 'N');
        TOPCO.setFormValue('FRM022', 'HasClassB', AsTypeArray.indexOf('B') != -1 ? 'Y' : 'N');
        TOPCO.setFormValue('FRM022', 'HasClassC', AsTypeArray.indexOf('C') != -1 ? 'Y' : 'N');
        //若申請類別為“報廢(1)”且資產細目中有資產類別為“A類 – 固定資產(A)”，提示「需提供報廢前之照片給會計承辦人員向國稅局申請報備！」，按下確定後，仍可送單
        if (Array("1").indexOf(frm022['ApplyType']) != -1 && AsTypeArray.indexOf('A') != -1) {
            TOPCO.OrigAlert(validateMsg['D1Error3Value']);
        }
        //原管理人與新管理人，自動加會簽功能
        if (frm022['ApplyType'] == '5') {
            addCosign(data, frm022_D1, 'KeepUser', 'KeepUserName', 'NewKeepUser', 'NewKeepUserName');
        } else {//如果前次選取 調撥移轉且這次暫存切換為非 調撥移轉，則清除加簽人員
            if (agent.FormTablesByName['FRM022'].Rows.length > 0 && agent.FormTablesByName['FRM022_D1'].Rows.length > 0) {
                if (agent.FormTablesByName['FRM022'].Rows[0].ApplyType == '5') RemoveApplyType5Cosign(agent.FormTablesByName['FRM022_D1'].Rows, 'KeepUser', 'NewKeepUser');
            }
        }
    } else if (Array("1").indexOf(frm022['ApplyType']) != -1 && $('#hidBpStation').val() == 'C') {
        //若申請類別為“報廢(1)”且資產細目中有資產類別為“A類 – 固定資產(A)”，顯示確認 / 取消視窗「是否有收到報廢前照片，是否已向國稅局申請報備！」；確定，送出表單；取消，回到表單
        checkType = confirm(validateMsg['D1Error4Value']);
        if (!checkType) return false;
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm022.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM022', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm022 = data['FormData']['FRM022'];
    $("div[id=lblApplyTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblTopicTitle]").find('span').removeClass('font-red');
    $("div[id=lblContentTitle]").find('span').removeClass('font-red');
    $("div[id=lblAsNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblAsTypeTitle]").find('span').removeClass('font-red');
    $("div[id=gnoD1]").find('span').removeClass('font-red');
    $("div[id=lblNewKeepUserTitle]").find('span').removeClass('font-red');
    $("div[id=lblNewStorageTitle]").find('span').removeClass('font-red');

    if (frm022['ApplyType'] == '') {
        msg += (validateMsg['ddlApplyTypeValue'] + '\n');
        result = false;
        $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm022['Topic'] == '') {
        msg += (validateMsg['txtTopicValue'] + '\n');
        result = false;
        $("div[id=lblTopicTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (frm022['Content'] == '') {
        msg += (validateMsg['txtContentValue'] + '\n');
        result = false;
        $("div[id=lblContentTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ($('#hidBpStation').val() == '' && frm022['ApplyType'] != '' && validationD1(data) != '') {//檢核資產細目
        result = false;
        alert(validationD1(data));
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

function validationD1(data) {
    var msg = '';
    var frm022 = data['FormData']['FRM022'];
    var frm022_D1 = data['FormData']['FRM022_D1'];

    //取的附加檔案
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    })
    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })

    //檢查項目是否重複
    var checkIndexAsType = -1;
    var checkIndexAsNo = -1;
    checkIndexAsType = checkRepeatAsType(frm022_D1);
    checkIndexAsNo = checkRepeatAsNo(frm022_D1);

    for (var i = 0; i < frm022_D1.length; i++) {

        if ($('#hidBpStation').val() == '' && Array("1", "2", "7").indexOf(frm022['ApplyType']) != -1 && files.length > 0) {
            if (frm022_D1[i]['AsType'].length == 0) {
                msg += (validateMsg['D1Error1_3Value'] + '\n');
                $($("div[id=lblAsTypeTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
        } else {
            if (frm022_D1[i]['AsNo'].length == 0) {//資產編號為必填！
                msg += (validateMsg['D1Error1_1Value'] + (i + 1) + validateMsg['atcAsNoTitleValue'] + '\n');
                $($("div[id=lblAsNoTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
            if (frm022_D1[i]['AsType'].length == 0) {//資產類別
                msg += (validateMsg['D1Error1_1Value'] + (i + 1) + validateMsg['ddlAsTypeValue'] + '\n');
                $($("div[id=lblAsTypeTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
        }

        if (IsNaN(frm022_D1[i]['Leeamt'])) {
            msg += (validateMsg['txtLeeamtIsNaNValue'] + '\n');
            $($("div[id=lblLeeamtTitle]")[i]).find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (frm022_D1[i]['Leeamt'].length > 9) {
            msg += (validateMsg['txtLeeamtValue'] + '\n');
            $($("div[id=lblLeeamtTitle]")[i]).find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ($('#hidBpStation').val() == '' && Array("5").indexOf(frm022['ApplyType']) != -1 && frm022_D1[i]['NewKeepUser'].length == 0) {
            msg += (validateMsg['D1Error1_1Value'] + (i + 1) + validateMsg['atcNewKeepUserValue'] + '\n');
            $($("div[id=lblNewKeepUserTitle]")[i]).find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ($('#hidBpStation').val() == '' && Array("5").indexOf(frm022['ApplyType']) != -1 && frm022_D1[i]['NewStorage'].length == 0) {
            msg += (validateMsg['D1Error1_1Value'] + (i + 1) + validateMsg['txtNewStorageValue'] + '\n');
            $($("div[id=lblNewStorageTitle]")[i]).find('span').addClass('font-red');
            if (msg != '') return msg;
        }
    }
    //申請類別(1、2、7)檢查資產類別是否重複
    if ($('#hidBpStation').val() == '' && Array("1", "2", "7").indexOf(frm022['ApplyType']) != -1 && files.length > 0 && checkIndexAsType != -1) {
        msg += (validateMsg['D1Error1_1Value'] + (checkIndexAsType + 1) + validateMsg['D1Error1_2_1Value'] + '\n');
        $($("div[id=gnoD1]")[checkIndexAsType]).find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ($('#hidBpStation').val() == '' && checkIndexAsNo != -1) {//其他申請類別，檢查資產編號是否重複
        msg += (validateMsg['D1Error1_1Value'] + (checkIndexAsNo + 1) + validateMsg['D1Error1_2_2Value'] + '\n');
        $($("div[id=gnoD1]")[checkIndexAsNo]).find('span').addClass('font-red');
        if (msg != '') return msg;
    }

    return msg;
}

function ApplyTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    $("div[name='divNewKeepUser']").addClass('d-none');
    if (val == '5') $("div[name='divNewKeepUser']").removeClass('d-none');

    $('#tableD1').find('tr #divAtcNewKeepUserData input[id *= _txt_Text]').val('');
    $('#hidNewKeepUser input').val('');
    $('#hidNewKeepUserName input').val('');
    $('#txtNewStorage input').val('');
    return true;
}

function AsTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//資產編號明細表-填值

function atcAsNoValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#ddlAsType select').val(row.ASTYPE);
        $($this).parent().parent().find('#ddlAsType select').prop('disabled', true);
        var text = $($this).parent().parent().find('#ddlAsType select').find('option[value=' + row.ASTYPE + ']').text();
        $($this).parent().parent().find('#hidAsTypeName input').val(text);

        $($this).parent().parent().find('#txtAsNo input').val(row.ASNO);
        $($this).parent().parent().find('#txtAsDesc input').val(row.ASDESC);
        $($this).parent().parent().find('#txtAsDesc input').prop('disabled', true);

        if (row.ASNO.indexOf('A') == 0) {
            $($this).parent().parent().find('#txtLeeamt input').val(row.LEEAMT2);
        } else {
            $($this).parent().parent().find('#txtLeeamt input').val(row.LEEAMT);
        }
        $($this).parent().parent().find('#txtLeeamt input').prop('disabled', true);
        var getdate = '';
        if (row.GETDATE != null && row.GETDATE.length == 8) getdate = formatDate(row.GETDATE);
        if (row.GETDATE != null && row.GETDATE.length >= 9) getdate = formatDate(row.GETDATE.substring(0, 9).trim());
        $($this).parent().parent().find('#dtpGetDate input').val(getdate);
        $($this).parent().parent().find('#dtpGetDate input').prop('disabled', true);
        $($this).parent().parent().find('#dtpGetDate').addClass('yz-xform-field-disabled')
        if (row.KEEPUSER == null || row.KEEPUSER == '*') row.KEEPUSER = '';
        if (row.KEEPUSERNAME == null || row.KEEPUSERNAME == '*') row.KEEPUSERNAME = '';
        $($this).parent().parent().find('#txtKeepUser input').val(row.KEEPUSER);
        $($this).parent().parent().find('#txtKeepUserName input').val(row.KEEPUSERNAME);
        $($this).parent().parent().find('#txtKeepUserInfo input').val(row.KEEPUSER + ' ' + row.KEEPUSERNAME);
        $($this).parent().parent().find('#txtKeepUserInfo input').prop('disabled', true);
        if (row.STORAGE == null ) row.STORAGE = '';

        $($this).parent().parent().find('#txtStorage input').val(row.STORAGE);
        $($this).parent().parent().find('#txtStorage input').prop('disabled', true);
        $($this).parent().find('#txtAsNo input').val('');
    } else {
        $($this).parent().parent().find('#ddlAsType select').val('');
        $($this).parent().parent().find('#ddlAsType select').prop('disabled', false);
        $($this).parent().parent().find('#txtAsNo input').val('');
        $($this).parent().parent().find('#txtAsDesc input').val('');
        $($this).parent().parent().find('#txtAsDesc input').prop('disabled', false);
        $($this).parent().parent().find('#txtLeeamt input').val('');
        $($this).parent().parent().find('#txtLeeamt input').prop('disabled', false);
        $($this).parent().parent().find('#dtpGetDate input').val('');
        $($this).parent().parent().find('#dtpGetDate').removeClass('yz-xform-field-disabled')
        $($this).parent().parent().find('#txtKeepUser input').val('');
        $($this).parent().parent().find('#txtKeepUserName input').val('');
        $($this).parent().parent().find('#txtKeepUserInfo input').val('');
        $($this).parent().parent().find('#txtKeepUserInfo input').prop('disabled', false);
        $($this).parent().parent().find('#txtStorage input').val('');
        $($this).parent().parent().find('#txtStorage input').prop('disabled', false);
    }
    UIChange();
}
//異動後窗口人員-初始化-切換帶出原始資料控件 AutoComplete

//新管理人明細表-填值

function atcNewKeepUserValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#hidNewKeepUser input').val(row.EMPNO);
        $($this).parent().parent().find('#hidNewKeepUserName input').val(row.EMPNAMEC);
        //$($this).parent().parent().find('#txtKeepUserInfo input').val(row.EMPNO + ' ' + row.EMPNAMEC);
    } else {
        $($this).parent().parent().find('#hidNewKeepUser input').val('');
        $($this).parent().parent().find('#hidNewKeepUserName input').val('');
    }
    //UIChange();
}
//異動後窗口人員-初始化-切換帶出原始資料控件 AutoComplete

//暫存頁面autoComplete填值
function initD1AutoComplete(data) {
    for (var i = 0; i < data.length; i++) {
        var $tr = $('#tableD1').find('tr #lblAsNoTitle:eq(' + i + ')').parent().parent().parent();
        var $table = $tr.find('div#divAtcAsNoData table');
        var rowd1num = $tr.parent().find('#gnoD1 span').html();
        var rownum = rowd1num;
        var realId = TOPCO.resetAutoComplete($table, rownum);
        if (realId != '') $tr.find('div#divAtcAsNoData #' + realId).removeClass('d-none');

        var CheckNoAsNo = data[i].CheckNoAsNo;
        $($("div[id=txtAsNo] ")[i]).find('input').prop('disabled', true);
        if (CheckNoAsNo) {
            $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').prop('disabled', true);
            $($("input[name=chkCheckNoAsNo] ")[i]).prop('checked', CheckNoAsNo);
            $($("div[id=txtAsNo] ")[i]).find('input').prop('disabled', false);
            $($("div[id=txtAsNo] ")[i]).find('input').val(data[i].AsNo);
            $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val('');
        } else {
            $($("div[id=txtAsNo] ")[i]).find('input').val('');
            $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].AsNo);
            $tr.find('#ddlAsType select').prop('disabled', true);
            $tr.find('#txtAsDesc input').prop('disabled', true);
            $tr.find('#txtLeeamt input').prop('disabled', true);
            $tr.find('#dtpGetDate').addClass('yz-xform-field-disabled')
            $tr.find('#dtpGetDate input').prop('disabled', true);
            $tr.find('#txtKeepUserInfo input').prop('disabled', true);
            $tr.find('#txtStorage input').prop('disabled', true);
        }

        var $tableNewKeepUserData = $tr.find('div#divAtcNewKeepUserData table');
        var realIdNewKeepUser = TOPCO.resetAutoComplete($tableNewKeepUserData, rownum);
        if (realIdNewKeepUser != '') $tr.find('div#divAtcNewKeepUserData #' + realIdNewKeepUser).removeClass('d-none');
        $('#tableD1').find('tr #divAtcNewKeepUserData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].NewKeepUser + ' ' + data[i].NewKeepUserName);

    }
    UIChange();
    if (agent['FormTablesByName']['FRM022'].Rows[0].ApplyType == '5') $('#tableD1').find('div[name="divNewKeepUser"]').removeClass('d-none');


}

function GetCheckNoAsNo(e) {
    var chkVal = $(e).prop('checked');
    $(e).parent().parent().parent().find('input[id *= _txt_Text]').prop('disabled', chkVal);
    $(e).parent().parent().find('div[id=txtAsNo] input').prop('disabled', !chkVal);
    if (chkVal) {
        $(e).parent().parent().parent().find('input[id *= _txt_Text]').val('');
        $(e).parent().parent().parent().find('input[id *= UcAtcAsNoInfo_atcAsNo]').parent().parent().parent().parent().addClass('bg-light');
        $(e).parent().parent().find('div[id=txtAsNo]').removeClass('bg-light');
        var $target = $(e).closest('#trD1');
        $($target).find('#ddlAsType select').val('');
        $($target).find('#ddlAsType select').prop('disabled', false);
        $($target).find('#txtAsNo input').val('');
        $($target).find('#txtAsDesc input').val('');
        $($target).find('#txtAsDesc input').prop('disabled', false);
        $($target).find('#txtLeeamt input').val('');
        $($target).find('#txtLeeamt input').prop('disabled', false);
        $($target).find('#dtpGetDate input').val('');
        $($target).find('#dtpGetDate').removeClass('yz-xform-field-disabled')
        $($target).find('#txtKeepUser input').val('');
        $($target).find('#txtKeepUserName input').val('');
        $($target).find('#txtKeepUserInfo input').val('');
        $($target).find('#txtKeepUserInfo input').prop('disabled', false);
        $($target).find('#txtStorage input').val('');
        $($target).find('#txtStorage input').prop('disabled', false);

    } else {
        $(e).parent().parent().find('div[id=txtAsNo] input').val('');
        $(e).parent().parent().parent().find('input[id *= UcAtcAsNoInfo_atcAsNo]').parent().parent().parent().parent().removeClass('bg-light');
        $(e).parent().parent().find('div[id=txtAsNo]').addClass('bg-light');
    }
}
function initD1KeepUser(data) {
    for (var i = 0; i < data.length; i++) {
        var KeepUser = data[i].KeepUser + ' ' + data[i].KeepUserName;
        if (data[i].ChangedKeepUser == '' || KeepUser == data[i].ChangedKeepUser) {
            $($("div [id=txtKeepUserInfo]")[i]).find('input').val(data[i].KeepUser + ' ' + data[i].KeepUserName);
            $($("div [id=lblKeepUserInfo]")[i]).find('span').text(data[i].KeepUser + ' ' + data[i].KeepUserName);
        } else {
            $($("div [id=txtKeepUserInfo]")[i]).find('input').val(data[i].ChangedKeepUser);
            $($("div [id=lblKeepUserInfo]")[i]).find('span').text(data[i].ChangedKeepUser);
        }
        if (data[i].NewKeepUser != '') {
            var NewKeepUser = data[i].NewKeepUser + ' ' + data[i].NewKeepUserName;
            $($("div [id=lblNewKeepUserInfo]")[i]).find('span').text(NewKeepUser);
        }
    }
    if ($('#hidApplyType input').val() == '5') $('#tableD1').find('div[name="divNewKeepUser"]').removeClass('d-none');


}
//明細表-新增
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM022_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
    var $trCount = $($('tr[name=trD1]')).length;
    if ($trCount > 1) {
        $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
        $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    } else {
        $('#tableD1').find('td[name="divGno"]').addClass('d-none');
        $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    }

    $("div[id=txtAsNo] ").find('input').last().prop('disabled', true);
    $("div[id=txtAsNo] ").last().addClass('bg-light');
    if ($('#ddlApplyType option:selected').val() == '5') $('#tableD1').find('div[name="divNewKeepUser"]').removeClass('d-none');
    initAutocomplete();
    $('#txtLeeamt input').on('blur', function () {
        checkLeeamt(this);
    })
}
//明細表-刪除
var delCount = 0;//紀錄目前刪除數量
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM022_D1');
    grid.deleteBlocks(index - 1, 1);
    delCount++;
    var gonCount = agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom();

    if (agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom() == '1') {//UI控制
        $('#tableD1').find('td[name="divGno"]').addClass('d-none');
        $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    } else {
        $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
        $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    }
}

function UIChange() {
    var BlockCount = 0;
    if (agent['FormTablesByName']['FRM022_D1'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom()
        BlockCount = agent['FormTablesByName']['FRM022_D1'].Rows.length;
    } else {//發單、暫存夾
        BlockCount = agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom();
    }
    if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
        $('#tableD1').find('td[name="divGno"]').addClass('d-none');
        $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    } else {
        $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
        $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    }
}
//檢查殘值-數值與總碼數
function checkLeeamt(target) {
    var LeeamtValue = $(target).parent().parent().parent().parent().parent().parent().find('#txtLeeamt input').val()
    if (IsNaN(LeeamtValue)) return;
    if (LeeamtValue.length > 9) {
        alert(validateMsg['txtLeeamtValue'] + '\n');
    }
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['txtLeeamtIsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

//格式化日期字串為yyyy/MM/dd
function formatDate(inputDate) {

    var date = new Date(inputDate.replace(/(\d{4})(\d{2})(\d{2})/, '$1-$2-$3'));

    var year = date.getFullYear();
    var month = ('0' + (date.getMonth() + 1)).slice(-2);
    var day = ('0' + date.getDate()).slice(-2);

    var formattedDate = year + '/' + month + '/' + day;
    return formattedDate;
}
function GetNewKeepUserInfo(val, stre, el) {

    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}
//千分位(含小數點)
function GetThousands(val, stre, el) {
    $(el).find('span').append(Thousands(val));
    return false;
}
function Thousands(value) {

    if (value || value == 0) {
        value += "";
        var arr = value.split(".");
        var re = /(\d{1,3})(?=(\d{3})+$)/g;

        return arr[0].replace(re, "$1,") + (arr.length == 2 ? "." + arr[1] : "");
    } else {
        return ''
    }
}
//檢查資產類別是否重複
function checkRepeatAsType(d) {
    var array = [];
    for (let i = 0; i < d.length; i++) {
        var checkCount = 0;
        for (let j = 0; j < d.length; j++) {
            if (d[i].AsNo.length == 0 && d[j].AsNo.length == 0 && d[i].AsType == d[j].AsType) {
                checkCount++;
            }
        }
        if (checkCount > 1) {
            array[i] = true;
        } else {
            array[i] = false;
        }
    }
    return array.lastIndexOf(true);
}
//檢查資產編號是否重複
function checkRepeatAsNo(d) {
    var array = [];
    for (let i = 0; i < d.length; i++) {
        var checkCount = 0;
        for (let j = 0; j < d.length; j++) {
            if (d[i].AsNo.length > 0 && d[i].AsNo == d[j].AsNo) {
                checkCount++;
            }
        }
        if (checkCount > 1) {
            array[i] = true;
        } else {
            array[i] = false;
        }
    }
    return array.lastIndexOf(true);
}

//取得連線至API或資料庫資訊(避免暫存時登入者cocode與表單有差異)
function initGetTTtype(data) {
    var formCoCode = data[0].Cocode;
    var TTResult = TOPCO.ajax('../../Handlers/eForm022.ashx?method=GetTTType&CoCode=' + formCoCode);
    if (TTResult['Result'] != null && TTResult['Result'] == 'True') {
        $('#hidTTType').val('True');
    }
}
//呼叫API取得資料並變更autoComplete資料來源
function initAtcAsNoSource() {
    initAutocomplete();
    try {
        var checkTTDB = $('#hidTTType').val();
        var Proj_Name = 'FRM022'
        var atcAsNoCacheName = UcAtcAsNoInfo_atcAsNo_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
        if (checkTTDB == 'True') {
            var dbData = null;
            var APIcocode = YZSoft.LoginUser.CoCode.padEnd(3, 'X');
            var APIPostData = { CoCode: APIcocode };
            var targetUrl = $('#hidPreSiteURL').val();
            var APIResultData = getAPIData(targetUrl + '/CommonApi/EIP/GetClassABCAssets?', APIPostData);
            if (APIResultData != null) dbData = APIResultData.ResponseData;

            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,
                cacheName: atcAsNoCacheName,
                AsNoData: dbData
            };
            TOPCO.ajax('../../Handlers/eForm022.ashx?method=initAtcAsNoAPI', AtcPostData);//更換autoComplete data 
        } else {
            var AtcPostData = {
                CoCode: YZSoft.LoginUser.CoCode,
                cacheName: atcAsNoCacheName,
                AsNoData: null
            };
            TOPCO.ajax('../../Handlers/eForm022.ashx?method=initAtcAsNo', AtcPostData);//更換autoComplete data
        }
    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcAsNoSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

}

//檔案上傳區塊  
function uploadExcel() {
    var checkTTDB = $('#hidTTType').val();
    var targetUrl = $('#hidPreSiteURL').val();
    var form_data = new FormData();
    var file = $('#fileUpload')[0].files[0];
    if (file == undefined) {
        alert(validateMsg['fileNullValue']);
        //console.log('file null');
        return;
    }
    var fileName = file.name;
    var fileExt = '';
    if (fileName.indexOf('.') != -1) {
        fileExt = fileName.toLowerCase().split('.').pop();
    }
    if (Array("xls", "xlsx").indexOf(fileExt) == -1) {
        alert(validateMsg['fileExtValue']);
        return;
    }


    //傳入檔案與參數
    form_data.append("CoCode", YZSoft.LoginUser.CoCode);
    form_data.append("Proj_Name", Proj_Name);
    form_data.append("fileToUpload", file);

    var fileName = file.name;
    TOPCO.showLoading();
    $.ajax({
        type: 'POST',
        url: '../../Handlers/FileUploadHandler.ashx',
        data: form_data,
        cache: false,
        processData: false,
        contentType: false,
    }).done(function (data) {//上傳成功
        //console.log(JSON.parse(data)); 
        var result = JSON.parse(data);

        if (result['MSG'] == '') {
            //取得資料後開始進行明細表清理
            //agent.findGridFromTableName('', 'FRM022_D1').clearBlocks();//取代模式
            //累加模式
            var thisMaxTr = $($('tr[name=trD1]')).length;
            for (var i = 0; i < thisMaxTr; i++) {
                var dataIndex = thisMaxTr - 1 - i;//當前最後一筆
                if (checkD1Data(dataIndex) == false) {
                    delD1Row($($('button[name=btnDel]')[dataIndex]))
                }
            }

            var excelSheetName = Object.keys(result['rawData'])[0];//取第一個sheetName
            //呼叫API參數
            var aryAsNoList = $.map(result['rawData'][excelSheetName], function (item) { return item.A; })//取得物件的每個陣列值
            aryAsNoListFilter = aryAsNoList.filter(function (item) { return item != '' && item != null; }) //排除空白
            //紀錄解析後的excel資訊
            var msg = Proj_Name + ':' + YZSoft.LoginUser.CoCode + ',' + YZSoft.LoginUser.Account + ',匯入Excel內容-' + JSON.stringify(aryAsNoList) + ',過濾後Excel內容-' + JSON.stringify(aryAsNoListFilter);
            TOPCO.log(TOPCO.LogLevel.Information, msg);
            if (
                (result['schema'][excelSheetName]['A'] == undefined)
                || (result['schema'][excelSheetName]['A'].length == 0)
                || (result['schema'][excelSheetName]['A'].length > 0 && result['schema'][excelSheetName]['A'].toUpperCase() != '資產編號')
            ) {//上傳檔案無短缺A欄位或格式錯誤
                if ($($('tr[name=trD1]')).length == 0) addD1Row();//如果上傳資料都為null或空白則補預設的一筆
                alert(validateMsg['fileUploadValue']);
                return;
            }
            var APIAsNoList = aryAsNoListFilter.join(",");
            result['dbData'] = null;
            if (checkTTDB == 'True') {
                var APIcocode = YZSoft.LoginUser.CoCode.padEnd(3, 'X');
                var APIPostData = { CoCode: APIcocode, AsNoList: APIAsNoList };
                var dbData = getAPIData(targetUrl + '/CommonApi/EIP/GetClassABCAssets?', APIPostData);
                if (dbData != null) {
                    result['dbData'] = dbData.ResponseData;
                }
                initBPMDetail(result);
            } else {// call service 
                var APIcocode = YZSoft.LoginUser.CoCode;
                var APIPostData = { CoCode: APIcocode, AsNoList: APIAsNoList };
                var dbData = TOPCO.ajax('../../Handlers/eForm022.ashx?method=GetAsNo', APIPostData);
                if (dbData != null) {
                    result['dbData'] = dbData;
                }
                initBPMDetail(result)
            }
        } else if (result['MSG'] == 'FileNull') {
            alert(validateMsg['fileNullValue']);
            //console.log('file null');
            return;
        } else {
            alert(validateMsg['fileUploadValue']);
            return;
        }

    }).fail(function (xhr, status, error) {
        //$($('#fileUpload')[0]).val('')
        return;
    });
    TOPCO.showLoading(false);
}
//重新初始化BPM明細表控件與事件
function initBPMDetail(sourceData) {
    var excelSheetName = Object.keys(sourceData['rawData'])[0];//取第一個sheetName
    var rawData = sourceData['rawData'][excelSheetName];
    var dbData = sourceData['dbData'];
    rawData = rawData.filter(function (item) { return item.A !== '' && item.A != null; }) //排除全部空白與null

    //var rawDataIndex = $.map(rawData, function (item) { return item.A != null && item.A != ''; }).lastIndexOf(true);//取得最後一筆有資料的位置
    //rawData = rawData.slice(0, rawDataIndex + 1);//最後一筆有資料之後的空白與null都移除

    var thisMaxTr = $($('tr[name=trD1]')).length;
    if (thisMaxTr == 0 && rawData.length == 0) addD1Row();//如果上傳資料都為null或空白則補預設的一筆
    //console.log(rawData);
    for (var i = 0; i < rawData.length; i++) {

        //依照上傳筆數新增BPM畫面上的明細表與事件
        var $trCount = $($('tr[name=trD1]')).length
        //var rowCount = rawData.length;//取代模式
        var rowCount = $trCount + rawData.length;//累加模式

        if ($trCount < rowCount) {
            addD1Row();
        }

        var thisRow = null;//當次db資料
        var checkCount = 0;
        for (var j = 0; j < dbData.length; j++) {
            if (i == 0) {//避免多種回傳資料大小寫不一致問題
                //強制轉大寫
                dbData[j] = objConvertToUpper(dbData[j]);
            }
            if (rawData[i]['A'] == dbData[j]['ASNO']) {
                checkCount++;
                thisRow = dbData[j];
            }
        }
        //console.log(dbData);
        //填入BPM明細表畫面
        var dbType = false;
        //判斷是否有資料庫資料,如果為否則使用填入上傳的資產編號
        if (checkCount > 0) {
            dbType = true;
        } else {
            thisRow = rawData[i];
        }
        //setValueDetail(dbType, thisRow, i);//取代模式
        setValueDetail(dbType, thisRow, $trCount);//累加模式
    }

}

//填入BPM明細表畫面
//dbType: true(將資料填入各欄位) ，false(僅填入資產編號)
//dbRow:當前資料
//i:當前位置
function setValueDetail(dbType, dbRow, i) {
    var targetID = $($('tr[name=trD1]')[i]);
    if (dbType) {
        //console.log(dbRow);

        $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val(dbRow.ASNO);
        $(targetID).find('#ddlAsType select').val(dbRow.ASTYPE);
        $(targetID).find('#ddlAsType select').prop('disabled', true);
        var text = $(targetID).find('#ddlAsType select').find('option[value=' + dbRow.ASTYPE + ']').text();
        $(targetID).find('#hidAsTypeName input').val(text);

        $(targetID).find('#txtAsNo input').val(dbRow.ASNO);
        $(targetID).find('#txtAsNo input').prop('disabled', true);
        $(targetID).find('#txtAsNo').addClass('bg-light');
        $(targetID).find('#txtAsDesc input').val(dbRow.ASDESC);
        $(targetID).find('#txtAsDesc input').prop('disabled', true);

        if (dbRow.ASNO.indexOf('A') == 0) {
            $(targetID).find('#txtLeeamt input').val(dbRow.LEEAMT2);
        } else {
            $(targetID).find('#txtLeeamt input').val(dbRow.LEEAMT);
        }
        $(targetID).find('#txtLeeamt input').prop('disabled', true);
        var getdate = '';
        if (dbRow.GETDATE != null && dbRow.GETDATE.length == 8) getdate = formatDate(dbRow.GETDATE);
        if (dbRow.GETDATE != null && dbRow.GETDATE.length >= 9) getdate = formatDate(dbRow.GETDATE.substring(0, 9).trim());
        $(targetID).find('#dtpGetDate input').val(getdate);
        $(targetID).find('#dtpGetDate input').prop('disabled', true);
        $(targetID).find('#dtpGetDate').addClass('yz-xform-field-disabled')
        if (row.KEEPUSER == null || row.KEEPUSER == '*') row.KEEPUSER = '';
        if (row.KEEPUSERNAME == null || row.KEEPUSERNAME == '*') row.KEEPUSERNAME = '';
        $(targetID).find('#txtKeepUser input').val(dbRow.KEEPUSER);
        $(targetID).find('#txtKeepUserName input').val(dbRow.KEEPUSERNAME);
        $(targetID).find('#txtKeepUserInfo input').val(dbRow.KEEPUSER + ' ' + dbRow.KEEPUSERNAME);
        $(targetID).find('#txtKeepUserInfo input').prop('disabled', true);
        if (row.STORAGE == null) row.STORAGE = '';

        $(targetID).find('#txtStorage input').val(dbRow.STORAGE);
        $(targetID).find('#txtStorage input').prop('disabled', true);
        $(targetID).find('#txtAsNo input').val('');

    } else {
        $($("input[name=chkCheckNoAsNo] ")[i]).prop('checked', true);
        GetCheckNoAsNo($($("input[name=chkCheckNoAsNo] ")[i]));
        $(targetID).find('#txtAsNo input').prop('disabled', false);
        $(targetID).find('#txtAsNo input').val(dbRow.A);
        $(targetID).find('#dtpGetDate').removeClass('yz-xform-field-disabled');
    }
}

//資料表轉大寫,並處理資料內容
function objConvertToUpper(obj) {
    var newobj = null;
    var keys = Object.keys(obj);
    for (var i = 0; i < keys.length; i++) {
        var oldKey = keys[i];
        if (obj.hasOwnProperty(oldKey) && oldKey != oldKey.toString().toUpperCase()) {
            var Value = obj[oldKey];//如果無資料則預設空白;
            if (obj[oldKey] == null) Value = '';
            obj[oldKey.toString().toUpperCase()] = Value;
            delete obj[oldKey];
        }
    }
    return obj;
}

///呼叫API共用JS
function getAPIData(url, APIPostData) {
    try {
        APIResultData = null;
        var async = false;
        $.ajax({
            type: 'POST',
            url: url,
            async: async,
            contentType: 'application/json',
            data: JSON.stringify(APIPostData),
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }
                    if (data.ResponseNo == '0000') {
                        if (data.ResponseData != null) {
                            APIResultData = data;
                        } else {//API錯誤
                            APIResultData = null;
                            var msgResult = data.ResponseNa;
                            var msg = Proj_Name + ': ' + 'GetClassABCAssets' + ': ' + msgResult;
                            TOPCO.log(TOPCO.LogLevel.Information, msg);
                        }
                    } else {//連線錯誤
                        APIResultData = null;
                        var msgResult = JSON.stringify(data);
                        var msg = Proj_Name + ': ' + 'GetClassABCAssets' + ': ' + msgResult;
                        TOPCO.log(TOPCO.LogLevel.Information, msg);
                    }
                } catch (e) {
                    APIResultData = null;
                    var msg = Proj_Name + ': ' + 'GetClassABCAssets' + ': ' + e.ErrorMessage + '\r\n' + e.stack;
                    TOPCO.log(TOPCO.LogLevel.Information, msg);
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                APIResultData = null;
                //var msg = Proj_Name + ': ' + 'GetClassABCAssets' + ': ' + textStatus + '\r\n' + errorThrown;
                //TOPCO.log(TOPCO.LogLevel.Information, msg);
                return;
            }
        });
    } catch (ex) {
        APIResultData = null;
        var msg = Proj_Name + ': ' + 'GetClassABCAssets' + ': ' + ex.ErrorMessage + '\r\n' + ex.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return APIResultData;
}

//自動完成初始化
function initAutocomplete() {
    var i = agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom();
    i = i - 1;
    var $tr = $('#tableD1').find('tr #lblAsNoTitle:eq(' + i + ')').parent().parent().parent();
    var $table = $tr.find('div#divAtcAsNoData table');
    var rowd1num = $tr.parent().find('#gnoD1 span').html();
    var rownum = rowd1num + delCount;
    var realId = TOPCO.resetAutoComplete($table, rownum);
    if (realId != '') $tr.find('div#divAtcAsNoData #' + realId).removeClass('d-none');

    var $tableNewKeepUserData = $tr.find('div#divAtcNewKeepUserData table');
    var realIdNewKeepUser = TOPCO.resetAutoComplete($tableNewKeepUserData, rownum);
    if (realIdNewKeepUser != '') $tr.find('div#divAtcNewKeepUserData #' + realIdNewKeepUser).removeClass('d-none');
}

//檢查是否填寫資料 人員有輸出資料則回傳true,否則false
function checkD1Data(i) {
    var checkType = false;
    var targetID = $($('tr[name=trD1]')[i]);
    var data = [];
    var $atcAsNoVal = $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val();
    data.push($atcAsNoVal);
    var $asTypeVal = $(targetID).find('#ddlAsType select').find('option:selected').val();
    data.push($asTypeVal);

    var $txtAsNoVal = $(targetID).find('#txtAsNo input').val();
    data.push($txtAsNoVal);
    var $asDescVal = $(targetID).find('#txtAsDesc input').val();
    data.push($asDescVal);

    var $leeamtVal = $(targetID).find('#txtLeeamt input').val();
    data.push($leeamtVal);

    var $getDateVal = $(targetID).find('#dtpGetDate input').val();
    data.push($getDateVal);

    var $keepUserInfoVal = $(targetID).find('#txtKeepUserInfo input').val();
    data.push($keepUserInfoVal);

    var $storageVal = $(targetID).find('#txtStorage input').val();
    data.push($storageVal);

    var $atcNewKeepUserVal = $('#tableD1').find('tr #divAtcNewKeepUserData:eq(' + i + ') input[id *= _txt_Text]').val();
    data.push($atcAsNoVal);

    var $newStorageVal = $(targetID).find('#txtNewStorage input').val();
    data.push($newStorageVal);

    var $contentVal = $(targetID).find('#tx1Content textarea').val();
    data.push($contentVal);

    //console.log(data);
    var dataList = data.filter(function (item) { return item !== ''; }) //排除空白
    //console.log(dataList);
    if (dataList.length > 0) checkType = true;
    return checkType;
}

//自動加入會簽人員
//EmpNo
//EmpName
function addCosign(data, frm022_D1, EmpNo, EmpName, removeEmpNo, removeEmpName) {
    if (frm022_D1.length > 0) {
        var tempCosign = TOPCO.tempData.FormData.APP_EFORM_COSIGN;
        var oldFRM022_D1 = frm022_D1;//取得當前的原管理人清單
        var oldUser1Array = $.map(oldFRM022_D1, function (item) { return item[EmpNo]; })//取得物件的每個陣列值
        var oldUser2Array = $.map(oldFRM022_D1, function (item) { return item[removeEmpNo]; })//取得物件的每個陣列值

        if (tempCosign.length > 0) {//移除暫存時的原管理人,避免暫存前原管理人與暫存後原管理人不一樣
            TOPCO.tempData.FormData.APP_EFORM_COSIGN = tempCosign.filter(function (item) {//排除前次的原管理人，並取出額外加簽的會簽人員名單
                return !oldUser1Array.includes(item.CosignUser) && !oldUser2Array.includes(item.CosignUser);
            });
        }
        //取得暫存時的原管理人員、新管理人員，避免明細表異動導致無法正確判斷手動加入的人有誰
        if (agent.FormTablesByName['FRM022_D1'].Rows.length > 0) {
            var tempFRM022_D1 = agent.FormTablesByName['FRM022_D1'].Rows;
            var tempUser1Array = $.map(tempFRM022_D1, function (item) { return item[EmpNo]; })
            var tempUser2Array = $.map(tempFRM022_D1, function (item) { return item[removeEmpNo]; })
            TOPCO.tempData.FormData.APP_EFORM_COSIGN = tempCosign.filter(function (item) {//排除前次的原管理人，並取出額外加簽的會簽人員名單
                return !tempUser1Array.includes(item.CosignUser) && !tempUser2Array.includes(item.CosignUser);
            });

        }
        var resultDistinctArray = Array.from(new Set(oldUser1Array.concat(oldUser2Array)));//排除重複的值
        var resultNullArray = resultDistinctArray.filter(function (item) { return item !== ''; }) //排除空白
        //resultNullArray.push('04936');//離職測試
        //排除離職人員
        var dataUser = { CoCode: YZSoft.LoginUser.CoCode, UserList: resultNullArray.toString() };
        var resultDataEmpQuit = TOPCO.ajax('../../Handlers/eForm022.ashx?method=GetIsEmployeeQuit', dataUser);
        if (resultDataEmpQuit == null) {
            return false;
        }
        //排除A-階層主管、E-權責主管
        var resultDataStationA_E = TOPCO.ajax('../../Handlers/eForm022.ashx?method=GetStationAE', data['FormData']);
        if (resultDataStationA_E == null) {
            return false;
        }
        var pos = 0;//避免額外加簽人員陣列位置<原管理人(i)的陣列位置，導致額外加簽人員順序>原管理人順序
        var CosignUserArray = $.map(TOPCO.tempData.FormData.APP_EFORM_COSIGN, function (item) { return item.CosignUser; });//取得額外加簽人員
        for (var i = 0; i < frm022_D1.length; i++) {
            var thisUserArray = $.map(TOPCO.tempData.FormData.APP_EFORM_COSIGN, function (item) { return item.CosignUser; });//取得tempDataCosign清單
            if (resultDataEmpQuit.indexOf(frm022_D1[i][EmpNo]) != -1//加入未離職
                && thisUserArray.indexOf(frm022_D1[i][EmpNo]) == -1   //排除已經加入的簽核人員重複
                && CosignUserArray.indexOf(frm022_D1[i][EmpNo]) == -1   //排除取得額外加簽人員
                && resultDataStationA_E.indexOf(frm022_D1[i][EmpNo]) == -1//排除A-階層主管、E-權責主管
                && data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm022_D1[i][EmpNo]) {//排除發單者
                //將原管理人(排除空白、離職、重複)及排除額外加簽人員
                //TOPCO.tempData.FormData.APP_EFORM_COSIGN.push({
                TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(pos, 0, {
                    CosignUser: frm022_D1[i][EmpNo],
                    CosignUserName: frm022_D1[i][EmpName]
                });
                pos++;
            }
            thisUserArray = $.map(TOPCO.tempData.FormData.APP_EFORM_COSIGN, function (item) { return item.CosignUser; });//取得tempDataCosign清單

            if (resultDataEmpQuit.indexOf(frm022_D1[i][removeEmpNo]) != -1 //加入未離職
                && thisUserArray.indexOf(frm022_D1[i][removeEmpNo]) == -1  //排除已經加入的簽核人員重複
                && CosignUserArray.indexOf(frm022_D1[i][removeEmpNo]) == -1  //排除取得額外加簽人員
                && resultDataStationA_E.indexOf(frm022_D1[i][removeEmpNo]) == -1//排除A-階層主管、E-權責主管
                && data['FormData']['APP_EFORM_COMMON']['ApplyEmpNo'] != frm022_D1[i][removeEmpNo]) { //排除發單者
                //將原管理人(排除空白、離職、重複)及排除額外加簽人員
                //TOPCO.tempData.FormData.APP_EFORM_COSIGN.push({
                TOPCO.tempData.FormData.APP_EFORM_COSIGN.splice(pos, 0, {
                    CosignUser: frm022_D1[i][removeEmpNo],
                    CosignUserName: frm022_D1[i][removeEmpName]
                });
                pos++;
            }
        }
    }
}

//解決暫存後由調撥移轉切換為其他類別，清除調撥移轉自動加簽人員
function RemoveApplyType5Cosign(frm022_D1, EmpNo, removeEmpNo) {
    if (frm022_D1.length > 0) {

        var tempCosign = TOPCO.tempData.FormData.APP_EFORM_COSIGN;
        var oldFRM022_D1 = frm022_D1;//取得當前的原管理人清單
        var oldUser1Array = $.map(oldFRM022_D1, function (item) { return item[EmpNo]; })//取得物件的每個陣列值
        var oldUser2Array = $.map(oldFRM022_D1, function (item) { return item[removeEmpNo]; })//取得物件的每個陣列值

        if (tempCosign.length > 0) {//移除暫存時的原管理人,避免暫存前原管理人與暫存後原管理人不一樣
            TOPCO.tempData.FormData.APP_EFORM_COSIGN = tempCosign.filter(function (item) {//排除前次的原管理人，並取出額外加簽的會簽人員名單
                return !oldUser1Array.includes(item.CosignUser) && !oldUser2Array.includes(item.CosignUser);
            });
        }

    }
}