function applyDoTransaction(data, action) {

    var frm022 = data['FormData']['FRM022'];
    var frm022_D1 = data['FormData']['FRM022_D1'];
    //追加判斷使否有更換 原管理人員
    for (var i = 0; i < frm022_D1.length; i++) {
        var KeepUser = frm022_D1[i]['KeepUser'] + ' ' + frm022_D1[i]['KeepUserName'];
        var changeKeepUser = $($('#txtKeepUserInfo input')[i]).val();
        if (KeepUser == changeKeepUser) frm022_D1[i]['ChangedKeepUser'] = null;
        if (KeepUser != changeKeepUser) frm022_D1[i]['ChangedKeepUser'] = changeKeepUser;
    }
    //追加判斷使否有更換 原管理人員 End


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
        if (AsTypeArray.indexOf('A') != -1) {
            TOPCO.OrigAlert(validateMsg['D1Error3Value']);
        }
    } else if ($('#hidBpStation').val() == 'C') {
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

//資產異動明細表檢核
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
    $("div[id=lblAsNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblAsTypeTitle]").find('span').removeClass('font-red');
    $('#divSelectCoSign .Title').removeClass('font-red');
    $("div[id=gnoD1]").find('span').removeClass('font-red');
    //var AstcAsNoCount = 0;
    //var AsTypeCount = 0;
    //for (var i = 0; i < frm022_D1.length; i++) {
    //    if (frm022_D1[i]['AstcAsNo'] == '') { AstcAsNoCount++; }
    //    if (frm022_D1[i]['AsDesc'] == '') { AsTypeCount++; }
    //}
    //檢查項目是否重複
    var checkIndex = -1;
    checkIndex = checkRepeatApply(frm022_D1);


    //若資產細目輸入區塊資料筆數為0，提示「請至少填選一組項目！」
    if ($('#hidBpStation').val() == '' && frm022_D1.length == 0) {
        msg += (validateMsg['D1LengthErrValue'] + '\n');
        //$("div[id=lblAsNoTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    }


    for (var i = 0; i < frm022_D1.length; i++) {

        ////若申請類別為“報廢(1)”、“出售(2)”及“租賃到期退回/買回(7)”且 有附加檔案，資產細目的必填檢核，不檢核資產編號，只檢核 資產類別 是否選取。
        ////若無選取，提示「請將附加檔案裡的資產類別加入至資產細目！」以及
        ////若已加入，檢核每一個項目是否有重複。若有重複，提示「第{ 編號數 } 編號已重複！」
        if ($('#hidBpStation').val() == '' && Array("1", "2", "7").indexOf(frm022['ApplyType']) != -1 && files.length > 0) {
            if (frm022_D1[i]['AsType'].length == 0) {
                msg += (validateMsg['D1Error1_3Value'] + '\n');
                $($("div[id=lblAsTypeTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
            if ($('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Value]').val().length == 0) {//資產編號非必填，確保存至資料庫資料正確
                data['FormData']['FRM022_D1'][i]['AsNo'] = $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Value]').val()
            }
        } else {
            //必填全檢
            if (frm022_D1[i]['AsNo'].length == 0) {//資產編號
                msg += (validateMsg['atcAsNoTitleValue'] + '\n');
                $($("div[id=lblAsNoTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
            else if ($('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val().length == 0) {//資產編號為必填！
                msg += (validateMsg['atcAsNoTitleValue'] + '\n');
                $($("div[id=lblAsNoTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
            if (frm022_D1[i]['AsType'].length == 0) {//資產類別
                msg += (validateMsg['ddlAsTypeValue'] + '\n');
                //result = false;
                $($("div[id=lblAsTypeTitle]")[i]).find('span').addClass('font-red');
                if (msg != '') return msg;
            }
        }

        //	若申請類別為“報廢(1)”、“出售(2)”及“租賃到期退回/買回(7)”且 有附加檔案，則不檢核資產細目的必填欄位 
        //	若申請類別為“調撥移轉(5)” 且 會簽人員為空，提示「請選擇會簽資產新保管者！」
        if ($('#hidBpStation').val() == '' && Array("5").indexOf(frm022['ApplyType']) != -1 && cosignusers.length == 0) {
            msg += (validateMsg['D1Error2Value'] + '\n');
            $($('#divSelectCoSign .Title')[i]).addClass('font-red');
            if (msg != '') return msg;
        }
    }

    if ($('#hidBpStation').val() == '' && Array("1", "2", "7").indexOf(frm022['ApplyType']) != -1 && files.length > 0 && checkIndex != -1) {
        msg += (validateMsg['D1Error1_1Value'] + (checkIndex + 1) + validateMsg['D1Error1_2Value'] + '\n');
        $($("div[id=gnoD1]")[checkIndex]).find('span').addClass('font-red');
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
    var rowd1Num = $tr.parent().parent().find('#gnoD1 span').html();
    var rowNum = parseInt(rowd1Num) + delCount;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcAsNoData #' + realId).removeClass('d-none');

}

//資產編號明細表-填值

function atcAsNoValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#ddlAsType select').val(row.ASTYPE);//資產類別
        var text = $($this).parent().parent().find('#ddlAsType select').find('option[value=' + row.ASTYPE + ']').text();//資產類別
        $($this).parent().parent().find('#hidAsTypeName input').val(text);//資產類別名稱

        $($this).parent().parent().find('#hidAsNo input').val(row.ASNO);//資產編號
        $($this).parent().parent().find('#txtAsDesc input').val(row.ASDESC);//資產名稱
        $($this).parent().parent().find('#txtLeeamt input').val(row.LEEAMT); //殘值
        var getdate = '';
        if (row.GETDATE.length == 8) getdate = formatDate(row.GETDATE);
        if (row.GETDATE.length >= 9) getdate = formatDate(row.GETDATE.substring(0, 9).trim());
        $($this).parent().parent().find('#dtpGetDate input').val(getdate);//取得日期

        $($this).parent().parent().find('#txtKeepUser input').val(row.KEEPUSER);//原管理人
        $($this).parent().parent().find('#txtKeepUserName input').val(row.KEEPUSERNAME);//原管理人姓名
        $($this).parent().parent().find('#txtKeepUserInfo input').val(row.KEEPUSER + ' ' + row.KEEPUSERNAME);//原管理人

        $($this).parent().parent().find('#txtStorage input').val(row.STORAGE);//原存放地點

    } else {
        $($this).parent().parent().find('#ddlAsType select').val('');//資產類別
        $($this).parent().parent().find('#hidAsNo input').val('');//資產編號
        $($this).parent().parent().find('#txtAsDesc input').val('');//—	資產名稱
        $($this).parent().parent().find('#txtLeeamt input').val(''); //—	殘值
        $($this).parent().parent().find('#dtpGetDate input').val('');//—	取得日期
        $($this).parent().parent().find('#txtKeepUser input').val('');//—	原管理人
        $($this).parent().parent().find('#txtKeepUserName input').val('');//—	原管理人
        $($this).parent().parent().find('#txtKeepUserInfo input').val('');//原管理人
        $($this).parent().parent().find('#txtStorage input').val('');//—	原存放地點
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

        $('#tableD1').find('tr #divAtcAsNoData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].AsNo);
        UIChange();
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
function checkRepeatApply(d) {
    var array = [];
    for (let i = 0; i < d.length; i++) {
        var checkCount = 0;
        for (let j = 0; j < d.length; j++) {
            if (d[i].AsType == d[j].AsType) {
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
