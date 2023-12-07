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
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val()); 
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
    var msg = '';
    var result = true;
    var frm025 = data['FormData']['FRM025'];

    if ($('#hidBpStation').val() == '' && frm025['ApplyType'] == '1' && validationD1(data) != '') {//使用帳號申請單 檢核 B2B帳號
        result = false;
        alert(validationD1(data));
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['ApplyType'] == '1' && validationD2(data) != '') {//使用帳號申請單 檢核 窗口申請執行之作業範圍(可複選)
        result = false;
        alert(validationD2(data));
        return result;
    } else if ($('#hidBpStation').val() == '' && frm025['ApplyType'] == '2' && validationD3(data) != '') {//異動作業
        result = false;
        alert(validationD3(data));
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//使用帳號功能-B2B帳號是否有選取
function validationD1(data) {
    var msg = '';
    var frm025_D1 = data['FormData']['FRM025_D1'];
    $("div[id=lblB2BTitle1]").find('span').removeClass('font-red');
    $("div[id=lblB2BTitle2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm025_D1.length == 0) {
        msg += (validateMsg['lblB2BTitleValue'] + '\n');
        result = false;
        $("div[id=lblB2BTitle1]").find('span').addClass('font-red');
        $("div[id=lblB2BTitle2]").find('span').addClass('font-red');
        if (msg != '')
            return msg;
    }
    return msg;
}

 

//申請項目-UI控制
function ApplyTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (val == '1') {//控制申請項目UI-新增使用人員
        $('#dviApplyType1').removeClass('d-none');
        $('#dviApplyType2').addClass('d-none');
        $('#divApplyTypeUI').addClass('d-none');
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');
    } else if (val == '2') {//控制申請項目UI-異動窗口人員
        var BlockCount = 0;
        if (agent['FormTablesByName']['FRM025_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom()
            BlockCount = agent['FormTablesByName']['FRM025_D3'].Rows.length;
        } else {//發單、暫存夾
            BlockCount = agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom();
        }
        //if (agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom() == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位 //待刪除
        if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
            $('#divTDGon1').addClass('d-none');
            $('#divTDGon3').addClass('d-none');
        } else {
            $('#divTDGon1').removeClass('d-none');
            $('#divTDGon3').removeClass('d-none');
        }
        $('#dviApplyType1').addClass('d-none');
        $('#dviApplyType2').removeClass('d-none');
        $('#divApplyTypeUI').removeClass('d-none');
    }
    //清除切換申請項目時控件變數與狀態
    //if ($('#hidBpStation').val() == '') {
    if ($('#hidDataTid').val() == undefined) {
        $("input:checkbox[name^='cbxB2BAccount_']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScope1']").prop('checked', false);
        $("input:checkbox[name^='cbxWorkScope2']").prop('checked', false);
        $('#txtRemarks input').val('');
        if (val == '1') {//新增使用人員
            agent.findGridFromTableName('', 'FRM025_D3').clearBlocks();
        } else if (val == '2') {//異動窗口人員
            agent.findGridFromTableName('', 'FRM025_D1').clearBlocks();
            agent.findGridFromTableName('', 'FRM025_D2').clearBlocks();
            if (agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom() == 0) {
                addD3Row();
            }
        }
    }

    return true;
}
//異動作業-UI控制
function ChangeTypeChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var $this = $(target).parent().parent().parent();
    if ($('#hidDataTid').val() == undefined) {
        //清除非必要參數(公司/網域名稱)
        $($this).find('#lblB2BUrl span').text('');
        $($this).find('#lblAccountName span').text('');
        $($this).find('#lblSubAccountName span').text('');
        $($this).find('#lblContactEmpName span').text('');
        $($this).find('#lblContactEmpName span').text('');
        $($this).find('#hidSeqNo input').val('');
        //清除非必要參數(異動窗口人員)
        $($this).find('#hidContactCoCode input').val('');
        $($this).find('#hidContactDeptNo input').val('');
        $($this).find('#hidContactDeptName input').val('');
        $($this).find('#hidContactEmpNo input').val('');
        $($this).find('#hidContactEmpName input').val('');
        $($this).find('#lblContactEmail span').text('');
        //清除非必要參數(異動後窗口人員)
        $($this).find('#hidChangeContactCoCode input').val('');
        $($this).find('#hidChangeContactDeptNo input').val('');
        $($this).find('#hidChangeContactEmpNo input').val('');
        //$($this).find('#hidChangeContactEmpName input').val('');
        $($this).find('#hidChangeContactDeptName input').val('');
        $($this).find('#lblChangeContactEmail span').text('');
        //清除非必要參數(異動B2B網址儲存欄位)
        $($this).find('#txtChangeB2BUrl input').val('');
        //清除非必要參數(異動帳號儲存欄位)
        $($this).find('#txtChangeAccountName input').val('');
        $($this).find('#txtChangeSubAccountName input').val('');
        //清除非必要參數(異動原因儲存欄位)
        $($this).find('#txtChangeReason input').val('');
        $($this).find('input[name^=UcAtcB2BNameInfo]').val('');
        $($this).find('input[name^=UcAtcChangeContact]').val('');
        //清除紅色提示字
        $("div[id=lblB2BNameTitle]").removeClass('font-red');
        $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
        $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
        $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

        $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
        $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


        $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
        $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

        $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
        $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');
    }
    var BlockCount = 0;
    if (agent['FormTablesByName']['FRM025_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom()
        BlockCount = agent['FormTablesByName']['FRM025_D3'].Rows.length;
    } else {//發單、暫存夾
        BlockCount = agent.findGridFromTableName('', 'FRM025_D3').getBlockCountDom();
    }
    if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
        $('#divTDGon1').addClass('d-none');
        $('#divTDGon3').addClass('d-none');
        $('#tableD3').find('#divGno').addClass('d-none');
        $('#tableD3').find('#divDel').addClass('d-none');
    } else {
        $('#divTDGon1').removeClass('d-none');
        $('#divTDGon3').removeClass('d-none');
        $('#tableD3').find('#divGno').removeClass('d-none');
        $('#tableD3').find('#divDel').removeClass('d-none');
    }
    //UI控制
    $('#lblGon1 span').text(BlockCount);
    if (BlockCount.toString().length == 1) {
        $('#lblGon1 span').text('0');
    } else if (BlockCount.toString().length == 2) {
        $('#lblGon1 span').text('99');
    } else {
        $('#lblGon1 span').text(BlockCount.length);
    }
    //清除切換異動作業時的控件變數與狀態
    if (val == '1') {//異動窗口人員
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').removeClass('d-none');
        $($this).find('#divChangeContactEmp').removeClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
    } else if (val == '2') {//刪除帳號
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
    } else if (val == '3') {//異動B2B網址
        $($this).find('#lblB2BUrlTitle1').removeClass('d-none');
        $($this).find('#lblB2BUrlTitle2').addClass('fw-bold');
        $($this).find('#divChangeB2BUrl').removeClass('d-none');

        $($this).find('#lblAccountNameTitle1').addClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').addClass('d-none');

        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeB2BUrl'));
    } else if (val == '4') {//異動帳號
        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
        $($this).find('#divChangeB2BUrl').addClass('d-none');

        $($this).find('#lblAccountNameTitle1').removeClass('d-none');
        $($this).find('#lblSubAccountNameTitle1').removeClass('d-none');
        $($this).find('#lblAccountNameTitle2').addClass('fw-bold');
        $($this).find('#lblSubAccountNameTitle2').addClass('fw-bold');

        $($this).find('#dviContactEmpName').addClass('d-none');
        $($this).find('#divChangeContactEmp').addClass('d-none');
        $($this).find('#divChangeAccountName').removeClass('d-none');
        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
    }

    return true;
}


//公司/網域名稱-初始化-切換帶出原始資料控件 AutoComplete
function B2BNameInfoValueChange(val, e, target) {
    //明細內自動完成特殊寫法
    var $tr = $(target).parent().parent();
    var $table = $tr.find('div#divAtcB2BNameData table');
    var rowd3Num = $tr.parent().parent().find('#gnoD3 span').html();
    var rowNum = parseInt(rowd3Num) + delCount;
    var realId = TOPCO.resetAutoComplete($table, rowNum);
    if (realId != '') $tr.find('div#divAtcB2BNameData #' + realId).removeClass('d-none');
    $tr.find('#hidChangeContactEmpNo').addClass('d-none');
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}
 