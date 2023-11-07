function applyDoTransaction(data, action) {

    var frm022 = data['FormData']['FRM022'];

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
    }

    //使用者帳號申請-顯示提示訊息
    if ($('#hidBpStation').val() == 'FINISH') {
        var checkType = true;
    }

    var resultData = TOPCO.ajax('../../Handlers/eForm119.ashx?method=DoTransaction', data['FormData']);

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
//2023.09.01 追加FINISH抄寫功能
function FinishHandle(d, topcoData) {
    var data = TOPCO.ajax('../../Handlers/eForm119.ashx?method=FinishHandle', topcoData['FormData']);
    return data.checkType;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm119 = data['FormData']['FRM119'];

    if ($('#hidBpStation').val() == '' && frm119['ApplyType'] == '1' && validationD1(data) != '') {//使用帳號申請單 檢核 B2B帳號
        result = false;
        alert(validationD1(data));
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//使用帳號功能-B2B帳號是否有選取
function validationD1(data) {
    var msg = '';
    var frm119_D1 = data['FormData']['FRM119_D1'];
    $("div[id=lblB2BTitle1]").find('span').removeClass('font-red');
    $("div[id=lblB2BTitle2]").find('span').removeClass('font-red');

    //確認是否有選取
    if (frm119_D1.length == 0) {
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
        if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom()
            BlockCount = agent['FormTablesByName']['FRM119_D3'].Rows.length;
        } else {//發單、暫存夾
            BlockCount = agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom();
        }
        //if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == '1') {//UI控制 筆數為一筆時，不需顯示序號欄位 //待刪除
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
            agent.findGridFromTableName('', 'FRM119_D3').clearBlocks();
        } else if (val == '2') {//異動窗口人員
            agent.findGridFromTableName('', 'FRM119_D1').clearBlocks();
            agent.findGridFromTableName('', 'FRM119_D2').clearBlocks();
            if (agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom() == 0) {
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
    if (agent['FormTablesByName']['FRM119_D3'].Rows.length > 0 && $('#hidDataTid').val() != undefined) {//避免經辦夾、代辦夾無法使用 agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom()
        BlockCount = agent['FormTablesByName']['FRM119_D3'].Rows.length;
    } else {//發單、暫存夾
        BlockCount = agent.findGridFromTableName('', 'FRM119_D3').getBlockCountDom();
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
//公司/網域名稱-填值

function atcB2BNameValueChange(e, row, text) {//UcAtcChangeContact擴充套件裡會呼叫 
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#atcB2BName input').val(row.B2BNAME);
        $($this).parent().parent().find('#lblB2BUrl span').text(row.B2BURL).addClass('text-break');
        $($this).parent().parent().find('#lblAccountName span').text(row.ACCOUNTNAME).addClass('text-break');
        $($this).parent().parent().find('#lblSubAccountName span').text(row.SUBACCOUNTNAME).addClass('text-break');
        $($this).find('#hidContactEmpNo input').val(row.CONTACTEMPNO);
        $($this).find('#hidContactEmpName input').val(row.CONTACTEMPNAME);//窗口人員
        if ($($this).parent().parent().find('#ddlChangeType option:selected').val() == '1') {

            $($this).parent().parent().find('#lblContactEmpName span').text(row.CONTACTEMPNAME).addClass('text-break');// 異動前窗口人員
            $($this).parent().parent().find('#lblContactEmail span').text(row.CONTACTEMAIL).addClass('text-break');

            $($this).find('#hidContactCoCode input').val(row.CONTACTCOCODE);
            $($this).find('#hidContactDeptNo input').val(row.CONTACTDEPTNO);
            $($this).find('#hidContactDeptName input').val(row.CONTACTDEPTNAME);

        }
    } else {
        $($this).parent().parent().find('#lblB2BUrl span').text('');
        $($this).parent().parent().find('#lblAccountName span').text('');
        $($this).parent().parent().find('#lblSubAccountName span').text('');
        $($this).parent().parent().find('#lblContactEmpName span').text('');
        $($this).parent().parent().find('#lblContactEmail span').text('');

        $($this).find('#hidContactCoCode input').val('');
        $($this).find('#hidContactDeptNo input').val('');
        $($this).find('#hidContactDeptName input').val('');
        $($this).find('#hidContactEmpNo input').val('');
        $($this).find('#hidContactEmpName input').val('');
    }
}
//異動後窗口人員-初始化-切換帶出原始資料控件 AutoComplete

//暫存頁面autoComplete填值
function initD3AutoComplete(data) {
    for (var i = 0; i < data.length; i++) {
        var $tr = $('#tableD3').find('tr #ddlChangeType:eq(' + i + ')').parent().parent().parent();
        var $table = $tr.find('div#divAtcB2BNameData table');
        var rowd1num = $tr.parent().find('#gnoD3 span').html();
        var rownum = rowd1num;
        var realId = TOPCO.resetAutoComplete($table, rownum);
        if (realId != '') $tr.find('div#divAtcB2BNameData #' + realId).removeClass('d-none');

        $('#tableD3').find('tr #divAtcB2BNameData:eq(' + i + ') input[id *= _txt_Text]').val(data[i].B2BName);
        $('#tableD3').find('tr #lblContactEmpName:eq(' + i + ') span').text(data[i].ContactEmpName);

        var $trAtcSourceData = $('#tableD3').find('tr #ddlChangeType:eq(' + i + ')').parent().parent().parent();
        var $tableAtcSourceData = $trAtcSourceData.find('div#divAtcChangeContact table');
        var rowd1NumAtcSourceData = $trAtcSourceData.parent().find('#gnoD3 span').html();
        var rowNumAtcSourceData = rowd1NumAtcSourceData;
        var realIdAtcSourceData = TOPCO.resetAutoComplete($tableAtcSourceData, rowNumAtcSourceData);
        if (realIdAtcSourceData != '') $trAtcSourceData.find('div#divAtcChangeContact #' + realIdAtcSourceData).removeClass('d-none');
        $('#tableD3').find('tr #divAtcChangeContact:eq(' + i + ') input[id *= _txt_Text]').val(data[i].ChangeContactEmpName);
    }
    if (data.length.toString().length == 1) {
        $('#lblGon1 span').text('0');
    } else if (data.length.toString().length == 2) {
        $('#lblGon1 span').text('99');
    } else {
        $('#lblGon1 span').text(data.length);
    }
}

$('#txtLeeAmt').blur(function () {
    //var regex = new RegExp('')
    var $val = $('#txtLeeAmt input').val()
    var regex = new RegExp("^[A-Za-z\\d]{" + length + "}$");//大小寫英數字（不限制每種都有）

    if (!regex.test($val)) {
        alert('數量需為整數！')
    } else if ($val.length > 9) {
        alert('整數只支援9位數！')
    }
})
//明細表-新增
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM022_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加1行明細
    $('#tableD1').find('#divGno').removeClass('d-none');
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

    //if (gonCount.toString().length == 1) {
    //    $('#lblGon1 span').text('0');
    //} else if (gonCount.toString().length == 2) {
    //    $('#lblGon1 span').text('99');
    //} else {
    //    $('#lblGon1 span').text(gonCount.length);
    //}
    if (agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom() == '1') {//UI控制
        //$('#divTDGon1').addClass('d-none');
        //$('#divTDGon3').addClass('d-none');
        $('#tableD1').find('#divGno').addClass('d-none');
        $('#tableD1').find('#divDel').addClass('d-none');
    } else {
        //$('#divTDGon1').removeClass('d-none');
        //$('#divTDGon3').removeClass('d-none');
        $('#tableD1').find('#divGno').removeClass('d-none');
        $('#tableD1').find('#divDel').removeClass('d-none');

    }
}

function getFRM119_D1() {
    var dt = $("input:checkbox[name^='cbxB2BAccount']:checked").map(function () {
        var $target = $(this).closest('tr').find('label');
        var B2BNameValue = $($target[0]).text();
        var B2BUrlValue = $($target[1]).text();
        var AccountNameValue = $($target[2]).text();
        var SubAccountNameValue = $($target[3]).text();
        var ContactEmpNoValue = $($target[4]).text();
        var ContactEmpNameValue = $($target[5]).text();

        var temp = '';
        temp = { 'B2BName': B2BNameValue, 'B2BUrl': B2BUrlValue, 'AccountName': AccountNameValue, 'SubAccountName': SubAccountNameValue, 'ContactEmpNo': ContactEmpNoValue, 'ContactEmpName': ContactEmpNameValue }
        return temp;
    });
    return dt;
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['IsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}
