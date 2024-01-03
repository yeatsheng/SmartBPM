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
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());
        var AsTypeArray = $.map(data['FormData']['FRM022_D1'], function (item) { return item.AsType; })//取得物件的每個陣列值

        TOPCO.setFormValue('FRM022', 'HasClassA', AsTypeArray.indexOf('A') != -1 ? 'Y' : 'N');
        TOPCO.setFormValue('FRM022', 'HasClassB', AsTypeArray.indexOf('B') != -1 ? 'Y' : 'N');
        TOPCO.setFormValue('FRM022', 'HasClassC', AsTypeArray.indexOf('C') != -1 ? 'Y' : 'N');
        //若申請類別為“報廢(1)”且資產細目中有資產類別為“A類 – 固定資產(A)”，提示「需提供報廢前之照片給會計承辦人員向國稅局申請報備！」，按下確定後，仍可送單
        if (Array("1").indexOf(frm022['ApplyType']) != -1 && AsTypeArray.indexOf('A') != -1) {
            TOPCO.OrigAlert(validateMsg['D1Error3Value']);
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
    $('#divSelectCoSign .Title').removeClass('font-red');
    $("div[id=gnoD1]").find('span').removeClass('font-red');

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
                msg += (validateMsg['atcAsNoTitleValue'] + '\n');
                $($("div[id=lblAsNoTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
            if (frm022_D1[i]['AsType'].length == 0) {//資產類別
                msg += (validateMsg['ddlAsTypeValue'] + '\n');
                $($("div[id=lblAsTypeTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
        }

        if ($('#hidBpStation').val() == '' && Array("5").indexOf(frm022['ApplyType']) != -1 && cosignusers.length == 0) {
            msg += (validateMsg['D1Error2Value'] + '\n');
            $($('#divSelectCoSign .Title')[i]).addClass('font-red');
            if (msg != '') return msg;
        } else if (IsNaN(frm022_D1[i]['Leeamt'])) {
            msg += (validateMsg['txtLeeamtIsNaNValue'] + '\n');
            $($('#lblLeeamtTitle .Title')[i]).addClass('font-red');
            if (msg != '') return msg;
        } else if (frm022_D1[i]['Leeamt'].length > 9) {
            msg += (validateMsg['txtLeeamtValue'] + '\n');
            $($('#lblLeeamtTitle .Title')[i]).addClass('font-red');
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
    return true;
}

function AsTypeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

//資產編號明細表 AutoComplete
function AsNoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcAsNoData table');
    var rowd1Num = $tr.parent().parent().parent().find('#gnoD1 span').html();
    var rowNum = parseInt(rowd1Num) + delCount;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcAsNoData #' + realId).removeClass('d-none');
}

//資產編號明細表-填值

function atcAsNoValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#ddlAsType select').val(row.ASTYPE);
        var text = $($this).parent().parent().find('#ddlAsType select').find('option[value=' + row.ASTYPE + ']').text();
        $($this).parent().parent().find('#hidAsTypeName input').val(text);

        $($this).parent().parent().find('#txtAsNo input').val(row.ASNO);
        $($this).parent().parent().find('#txtAsDesc input').val(row.ASDESC);
        $($this).parent().parent().find('#txtLeeamt input').val(row.LEEAMT);
        var getdate = '';
        if (row.GETDATE.length == 8) getdate = formatDate(row.GETDATE);
        if (row.GETDATE.length >= 9) getdate = formatDate(row.GETDATE.substring(0, 9).trim());
        $($this).parent().parent().find('#dtpGetDate input').val(getdate);

        $($this).parent().parent().find('#txtKeepUser input').val(row.KEEPUSER);
        $($this).parent().parent().find('#txtKeepUserName input').val(row.KEEPUSERNAME);
        $($this).parent().parent().find('#txtKeepUserInfo input').val(row.KEEPUSER + ' ' + row.KEEPUSERNAME);

        $($this).parent().parent().find('#txtStorage input').val(row.STORAGE);
        $($this).parent().find('#txtAsNo input').val('');

    } else {
        $($this).parent().parent().find('#ddlAsType select').val('');
        $($this).parent().parent().find('#txtAsNo input').val('');
        $($this).parent().parent().find('#txtAsDesc input').val('');
        $($this).parent().parent().find('#txtLeeamt input').val('');
        $($this).parent().parent().find('#dtpGetDate input').val('');
        $($this).parent().parent().find('#txtKeepUser input').val('');
        $($this).parent().parent().find('#txtKeepUserName input').val('');
        $($this).parent().parent().find('#txtKeepUserInfo input').val('');
        $($this).parent().parent().find('#txtStorage input').val('');
    }
    UIChange();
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
        }
        UIChange();
    }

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
        $($target).find('#txtAsNo input').val('');
        $($target).find('#txtAsDesc input').val('');
        $($target).find('#txtLeeamt input').val('');
        $($target).find('#dtpGetDate input').val('');
        $($target).find('#txtKeepUser input').val('');
        $($target).find('#txtKeepUserName input').val('');
        $($target).find('#txtKeepUserInfo input').val('');
        $($target).find('#txtStorage input').val('');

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
    }
}
//明細表-新增
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM022_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
    $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
    $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    $('#tableD1').find('div[id=txtAsNo] input').prop('disabled', true);
    $('#tableD1').find('div[id=txtAsNo]').addClass('bg-light');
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