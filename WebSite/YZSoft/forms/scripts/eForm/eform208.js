function applyDoTransaction(data, action) {

    var frm208 = data['FormData']['FRM208'];

    TOPCO.tempData = data;


    //取得會簽人員
    var cosignusers = TOPCO.getCosignUsers().map(function (cos) {
        return cos.CosignUser;
    })

    //if (!validation(data)) return false;

    //將要寫入的資料補充進去
    if ($('#hidBpStation').val() == '') {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'IsCosignByAdd', true);//依照當前順序簽核
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val());

        //取得checkbox
        TOPCO.setFormValue('APP_EFORM_COMMON', 'PurchasingValue', getCheckBoxValues('chkPurchasing').join(','));
        TOPCO.setFormValue('APP_EFORM_COMMON', 'PurchasingName', getCheckBoxTexts('chkPurchasing').join(','));


    }

    var resultData = TOPCO.ajax('../../Handlers/eForm208.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM208', key, val);
        }
    }

    return true;
}


function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 7).replace(/-/g, '/'));
    return false;
}
function atcQAValueChange(e, row, text) {
    if (row != null) {
        $('#hidDivisionHandler input').val(row.EMPNO);
        $('#hidDivisionHandlerName input').val(row.EMPNAMEC);
        //$('#loadingModal').on('hidden.bs.modal', function (e) {
        //    $('#atcQA input').focus();
        //})
    }
}
function atcGlobalUserValueChange(e, row, text) {
    if (row != null) {
        $('#hidUnitDirector input').val(row.EMPNO);
        $('#hidUnitDirectorName input').val(row.EMPNAMEC);
    }

}
//取得B2B帳號資訊勾選的清單(input版本) 
function GetB2BAccountList() {
    //var dt = null;
    //agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
    var dt = $("input:checkbox[name^='chkPurchasing']:checked").map(function () {
        var $target = $(this).closest('tr').find('label');
        var B2BNameValue = $($target[0]).text();
        var B2BUrlValue = $($target[1]).text();
        var AccountNameValue = $($target[2]).text();
        var SubAccountNameValue = $($target[3]).text();
        var temp = '';
        temp = { 'B2BName': B2BNameValue, 'B2BUrl': B2BUrlValue, 'AccountName': AccountNameValue, 'SubAccountName': SubAccountNameValue }
        return temp;
    })

    if (dt.length > 0) {
        for (var i = 0; i < dt.length; i++) {
            if (agent.findGridFromTableName('', 'FRM119_D1') != undefined) {
                agent.findGridFromTableName('', 'FRM119_D1').appendBlock(0);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[1].setValue(dt[i].B2BName);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[2].setValue(dt[i].B2BUrl);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[3].setValue(dt[i].AccountName);
                agent.findGridFromTableName('', 'FRM119_D1').Blocks[i].Eles[4].setValue(dt[i].SubAccountName);
            }
        }
    }

}
///取得窗口申請執行之作業範圍勾選的清單(input版本)
function GetCheckBoxListInput() {
    var dt = null;
    //agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
    var dt1 = $("input:checkbox[name^='chkPurchasing']:checked").map(function () {
        var PurchasingValue = this.value;
        var PurchasingName = $(this).siblings().text().trim();
        var temp = '';
        //if (this.value == '10') {//選項為其他時,需取得後放的textBox的值
        //    $('#txtWorkScopeItemName1').prop('disabled', false);
        //    WorkScopeItemNameValue = $('#txtWorkScopeItemName1').val();
        //    WorkScopeItemKeyValue = $('#txtWorkScopeItemName1').val();
        //}
        temp = { 'PurchasingValue': PurchasingValue, 'PurchasingName': PurchasingName }
        return temp;
    })

    //if (agent.urlParams.tid != undefined) {
    //    $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
    //    $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
    //}
    ////退件鎖定
    //if (agent.urlParams.pid != undefined && agent.urlParams.tid != undefined) {//非發單和暫存
    //    var lockType = true;//鎖定
    //    $('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
    //    $('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
    //}

}


function getPurchasing() {
    var checkboxValues = $("input[name='chkPurchasing']").map(function () {
        return {
            PurchasingValue: this.value,
            PurchasingName: $(this).next('label').text().trim()
        };
    }).get();
    checkboxValues.join(',');
    console.log(checkboxValues);
}

function getCheckBoxValues(name) {
    var checkboxValues = $("input[name=" + name + "]").map(function () {
        return this.value;
    }).get();
    checkboxValues.join(',');
    console.log(checkboxValues);
}

function getCheckBoxTexts(name) {
    var checkboxTexts = $("input[name=" + name + "]").map(function () {
        return $(this).next('label').text().trim();
    }).get();
    checkboxTexts.join(',');
    console.log(checkboxTexts);
}


//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}

console.log('待刪除')
//帶刪除


////申請項目-UI控制
//function ApplyTypeChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    if (val == '1') {//控制申請項目UI-新增使用人員
//        $('#dviApplyType1').removeClass('d-none');
//        $('#dviApplyType2').addClass('d-none');
//        $('#divApplyTypeUI').addClass('d-none');
//        $('#divTDGon1').addClass('d-none');
//        $('#divTDGon3').addClass('d-none');
//    } else if (val == '2') {//控制申請項目UI-異動窗口人員
//        var BlockCount = 0;
//        if (agent['FormTablesByName']['FRM208_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom()
//            BlockCount = agent['FormTablesByName']['FRM208_D3'].Rows.length;
//        } else {//發單、暫存夾
//            BlockCount = agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom();
//        }
//        //if (agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom() == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位 //待刪除
//        if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
//            $('#divTDGon1').addClass('d-none');
//            $('#divTDGon3').addClass('d-none');
//        } else {
//            $('#divTDGon1').removeClass('d-none');
//            $('#divTDGon3').removeClass('d-none');
//        }
//        $('#dviApplyType1').addClass('d-none');
//        $('#dviApplyType2').removeClass('d-none');
//        $('#divApplyTypeUI').removeClass('d-none');
//    }
//    //清除切換申請項目時控件變數與狀態
//    //if ($('#hidBpStation').val() == '') {
//    if ($('#hidDataTid').val() == undefined) {
//        $("input:checkbox[name^='cbxB2BAccount_']").prop('checked', false);
//        $("input:checkbox[name^='cbxWorkScope1']").prop('checked', false);
//        $("input:checkbox[name^='cbxWorkScope2']").prop('checked', false);
//        $('#txtRemarks input').val('');
//        if (val == '1') {//新增使用人員
//            agent.findGridFromTableName('', 'FRM208_D3').clearBlocks();
//        } else if (val == '2') {//異動窗口人員
//            agent.findGridFromTableName('', 'FRM208_D1').clearBlocks();
//            agent.findGridFromTableName('', 'FRM208_D2').clearBlocks();
//            if (agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom() == 0) {
//                addD3Row();
//            }
//        }
//    }

//    return true;
//}
////異動作業-UI控制
//function ChangeTypeChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    var $this = $(target).parent().parent().parent();
//    if ($('#hidDataTid').val() == undefined) {
//        //清除非必要參數(公司/網域名稱)
//        $($this).find('#lblB2BUrl span').text('');
//        $($this).find('#lblAccountName span').text('');
//        $($this).find('#lblSubAccountName span').text('');
//        $($this).find('#lblContactEmpName span').text('');
//        $($this).find('#lblContactEmpName span').text('');
//        $($this).find('#hidSeqNo input').val('');
//        //清除非必要參數(異動窗口人員)
//        $($this).find('#hidContactCoCode input').val('');
//        $($this).find('#hidContactDeptNo input').val('');
//        $($this).find('#hidContactDeptName input').val('');
//        $($this).find('#hidContactEmpNo input').val('');
//        $($this).find('#hidContactEmpName input').val('');
//        $($this).find('#lblContactEmail span').text('');
//        //清除非必要參數(異動後窗口人員)
//        $($this).find('#hidChangeContactCoCode input').val('');
//        $($this).find('#hidChangeContactDeptNo input').val('');
//        $($this).find('#hidChangeContactEmpNo input').val('');
//        //$($this).find('#hidChangeContactEmpName input').val('');
//        $($this).find('#hidChangeContactDeptName input').val('');
//        $($this).find('#lblChangeContactEmail span').text('');
//        //清除非必要參數(異動B2B網址儲存欄位)
//        $($this).find('#txtChangeB2BUrl input').val('');
//        //清除非必要參數(異動帳號儲存欄位)
//        $($this).find('#txtChangeAccountName input').val('');
//        $($this).find('#txtChangeSubAccountName input').val('');
//        //清除非必要參數(異動原因儲存欄位)
//        $($this).find('#txtChangeReason input').val('');
//        $($this).find('input[name^=UcAtcB2BNameInfo]').val('');
//        $($this).find('input[name^=UcAtcChangeContact]').val('');
//        //清除紅色提示字
//        $("div[id=lblB2BNameTitle]").removeClass('font-red');
//        $("span[id=lblChangeAccountNameTitle1]").removeClass('font-red');
//        $("span[id=lblChangeAccountNameTitle2]").removeClass('font-red');
//        $("div[id=lblChangeReasonTitle]").find('span').removeClass('font-red');

//        $("span[id=lblChangeContactEmpTitle1]").removeClass('font-red');
//        $("span[id=lblChangeContactEmpTitle2]").removeClass('font-red');


//        $("span[id=lblChangeB2BUrlTitle1]").removeClass('font-red');
//        $("span[id=lblChangeB2BUrlTitle2]").removeClass('font-red');

//        $("span[id=lblChangeSubAccountNameTitle1]").removeClass('font-red');
//        $("span[id=lblChangeSubAccountNameTitle2]").removeClass('font-red');
//    }
//    var BlockCount = 0;
//    if (agent['FormTablesByName']['FRM208_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom()
//        BlockCount = agent['FormTablesByName']['FRM208_D3'].Rows.length;
//    } else {//發單、暫存夾
//        BlockCount = agent.findGridFromTableName('', 'FRM208_D3').getBlockCountDom();
//    }
//    if (BlockCount == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位
//        $('#divTDGon1').addClass('d-none');
//        $('#divTDGon3').addClass('d-none');
//        $('#tableD3').find('#divGno').addClass('d-none');
//        $('#tableD3').find('#divDel').addClass('d-none');
//    } else {
//        $('#divTDGon1').removeClass('d-none');
//        $('#divTDGon3').removeClass('d-none');
//        $('#tableD3').find('#divGno').removeClass('d-none');
//        $('#tableD3').find('#divDel').removeClass('d-none');
//    }
//    //UI控制
//    $('#lblGon1 span').text(BlockCount);
//    if (BlockCount.toString().length == 1) {
//        $('#lblGon1 span').text('0');
//    } else if (BlockCount.toString().length == 2) {
//        $('#lblGon1 span').text('99');
//    } else {
//        $('#lblGon1 span').text(BlockCount.length);
//    }
//    //清除切換異動作業時的控件變數與狀態
//    if (val == '1') {//異動窗口人員
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').removeClass('d-none');
//        $($this).find('#divChangeContactEmp').removeClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    } else if (val == '2') {//刪除帳號
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    } else if (val == '3') {//異動B2B網址
//        $($this).find('#lblB2BUrlTitle1').removeClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').addClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').removeClass('d-none');

//        $($this).find('#lblAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').addClass('d-none');
//        $($this).find('#lblAccountNameTitle2').removeClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').removeClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').addClass('d-none');

//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeB2BUrl'));
//    } else if (val == '4') {//異動帳號
//        $($this).find('#lblB2BUrlTitle1').addClass('d-none');
//        $($this).find('#lblB2BUrlTitle2').removeClass('fw-bold');
//        $($this).find('#divChangeB2BUrl').addClass('d-none');

//        $($this).find('#lblAccountNameTitle1').removeClass('d-none');
//        $($this).find('#lblSubAccountNameTitle1').removeClass('d-none');
//        $($this).find('#lblAccountNameTitle2').addClass('fw-bold');
//        $($this).find('#lblSubAccountNameTitle2').addClass('fw-bold');

//        $($this).find('#dviContactEmpName').addClass('d-none');
//        $($this).find('#divChangeContactEmp').addClass('d-none');
//        $($this).find('#divChangeAccountName').removeClass('d-none');
//        $($this).find('#divChangeReason').insertAfter($($this).find('#divChangeContactEmp'));
//    }

//    return true;
//}