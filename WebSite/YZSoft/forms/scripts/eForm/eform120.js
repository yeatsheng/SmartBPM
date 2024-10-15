var Proj_Name = 'FRM120';
var logData = [];
function applyDoTransaction(data, action) {
    var frm120 = data['FormData']['FRM120'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + '-' + frm120['YM'] + ' ' + data['FormData']['APP_EFORM_COMMON'].CoAbbv);
        //var msg = Proj_Name + ':' + '計算有效天數' + ':' + JSON.stringify(logData);
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm120.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM120', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm120 = data['FormData']['FRM120'];
    var frm120_D1 = data['FormData']['FRM120_D1'];
    var $frm120_D1Count = frm120_D1.length;

    $("div[id=lblYMTitle]").removeClass('font-red');

    if ([''].some(value => $('#hidBpStation').val() == value) && frm120['YM'] == '') {//計薪年月為必填！
        msg += (validateMsg['txtYMValue'] + '\n');
        result = false;
        $('#lblYMTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $frm120_D1Count == 0) {//請新增需申請的兒童資料！
        msg += (validateMsg['D1Error1Value'] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return result;
    } else if (validationD1(data) != '') {//檢核彙總資料
        result = false;
        alert(validationD1(data));
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

//明細表檢核
function validationD1(data) {
    var msg = '';
    var result = true;
    //初始化
    var frm120_D1 = data['FormData']['FRM120_D1'];

    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblMonthsTitle]").find('span').removeClass('font-red');
    $("div[id=lblAmountTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocDateTitle]").find('span').removeClass('font-red');

    for (var i = 0; i < frm120_D1.length; i++) {
        var $EmpNo = '', $Months = '', $AssiEmpNo = '', $Amount = '', $DocNo = '', $DocDate = '';

        $EmpNo = frm120_D1[i]['EmpNo'].toString();
        $Months = frm120_D1[i]['Months'].toString();
        $AssiEmpNo = frm120_D1[i]['AssiEmpNo'].toString();
        $Amount = frm120_D1[i]['Amount'].toString();
        $DocNo = frm120_D1[i]['DocNo'].toString();
        $DocDate = frm120_D1[i]['DocDate'].toString();

        if ([''].some(value => $('#hidBpStation').val() == value) && $EmpNo == '') {//員工編號為必填！
            msg += (validateMsg['lblEmpNoTitleValue'] + '\n');
            $("div[id=lblEmpNoTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $Months == '') {//輔導月數為必填！
            msg += (validateMsg['lblMonthsTitleError1Value'] + '\n');
            $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Months)) {//輔導月數需為數字 ！
            msg += (validateMsg['lblMonthsTitleError2Value'] + '\n');
            $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $Amount == '') {//輔導獎金為必填！
            msg += (validateMsg['lblAmountTitleValue'] + '\n');
            $("div[id=lblAmountTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Amount)) {//輔導獎金需為數字 ！
            msg += (validateMsg['lblAmountTitleError2Value'] + '\n');
            $("div[id=lblAmountTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocNo == '') {//輔導表單為必填！
            msg += (validateMsg['lblDocNoTitleValue'] + '\n');
            $("div[id=lblDocNoTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocDate == '') {//繳表日期為必填！
            msg += (validateMsg['lblDocDateTitleValue'] + '\n');
            $("div[id=lblDocDateTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        }
    }
    return msg;
}

//新增D1檢核
function validationByAddD1Row(data) {
    var msg = '';
    var result = true;
    //初始化
    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblMonthsTitle]").find('span').removeClass('font-red');
    $("div[id=lblAmountTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocDateTitle]").find('span').removeClass('font-red');

    var $EmpNo = '', $Months = '', $AssiEmpNo = '', $Amount = '', $DocNo = '', $DocDate = '';

    $EmpNo = $('#atcEmpNoInfo input').val();
    $Months = $('#txtMonthsInfo input').val();
    $AssiEmpNo = $('#atcAssiEmpNoInfo input').val();
    $Amount = $('#txtAmountInfo input').val();
    $DocNo = $('#txtDocNoInfo input').val();
    $DocDate = $('#dtpDocDateInfo input').val();

    if ([''].some(value => $('#hidBpStation').val() == value) && $EmpNo == '') {//員工編號為必填！
        msg += (validateMsg['lblEmpNoTitleValue'] + '\n');
        $("div[id=lblEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $Months == '') {//輔導月數為必填！
        msg += (validateMsg['lblMonthsTitleError1Value'] + '\n');
        $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Months)) {//輔導月數需為數字 ！
        msg += (validateMsg['lblMonthsTitleError2Value'] + '\n');
        $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $Amount == '') {//輔導獎金為必填！
        msg += (validateMsg['lblAmountTitleValue'] + '\n');
        $("div[id=lblAmountTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Amount)) {//輔導獎金需為數字 ！
        msg += (validateMsg['lblAmountTitleError2Value'] + '\n');
        $("div[id=lblAmountTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocNo == '') {//輔導表單為必填！
        msg += (validateMsg['lblDocNoTitleValue'] + '\n');
        $("div[id=lblDocNoTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocDate == '') {//繳表日期為必填！
        msg += (validateMsg['lblDocDateTitleValue'] + '\n');
        $("div[id=lblDocDateTitle]").find('span').addClass('font-red');
        if (msg != '') return msg;
    }

    if (msg != '') alert(msg);

    return result;

}

//FINISH-資料更新
function FinishHandle(d, topcoData) {
    var type = false;
    try {
        if (['H', 'H01'].some(value => topcoData['FormData']['APP_EFORM_COMMON'].Cocode == value)) {
            var data = TOPCO.ajax('../../Handlers/eForm120.ashx?method=FinishHandle', topcoData['FormData']);
            //var msg = Proj_Name + ':' + 'FinishHandle(測試JS接收資料)' + ':' + JSON.stringify(data);
            //TOPCO.log(TOPCO.LogLevel.Information, msg);
            if (data == null) return false;//其他錯誤回傳null
            var OKdataCount = data.filter(function (item) { return item['Status'] == 'Y' }).length;
            var NGdataCount = data.filter(function (item) { return item['Status'] == 'N' }).length;

            if (OKdataCount > 0 && NGdataCount == 0) type = true;
            if (NGdataCount > 0) {//顯示錯誤訊息
                var NGList = data.filter(function (item) { return item['Status'] == 'N' }).map(function (item) { return item['EmpNo'] + ':' + item.MSG + validateMsg['FinishError1Value'] })
                alert(NGList.join('\n'));
                type = false;
            }
        } else {
            type = true;
        }
    } catch (e) {
        type = false;
        var msg = Proj_Name + ':' + 'FinishHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}

/// 自動完成-取得員工
function atcEmpNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblEmpNameInfo span').text(row.EMPNAMEC);
        $($this).parent().parent().find('#lblHireDateInfo span').text(row.HIREDATE);
    } else {
        $($this).parent().parent().find('#lblEmpNameInfo span').text('');
        $($this).parent().parent().find('#lblHireDateInfo span').text('');

    }
}
/// 自動完成-取得輔導員資料
function atcAssiEmpNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblAssiEmpNameInfo span').text(row.EMPNAMEC);

        //$('#txtSubTotalInfo input').val('0');
        //if ($('#atcChildNameInfo input').val() != '' && $('#txtEffectDaysInfo input').val() > 0 && $('#hidAllowance input').val() > 0) {
        //    var subTotal = ($('#txtEffectDaysInfo input').val() / 30) * $('#hidAllowance input').val();
        //    $('#txtSubTotalInfo input').val(subTotal);
        //}
    } else {
        $($this).parent().parent().find('#lblAssiEmpNameInfo span').text('');
    }
}

//格式化千分位
function formatNum(number) {
    return numeral(number).format('0,0');
}
function GetFormatNumber(val, stre, el) {
    $(el).find('span').append(formatNum(val));
    return false;
}

//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(str + '\n');
        $(el).find('input').val('');
    }
    return false;
}

////格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}

//填入明細表資料
function setValueDetail() {
    var Total = 0;//合計
    logData = [];

    var PostData = {
        CoCode: YZSoft.LoginUser.CoCode
    };

    TOPCO.showLoading();
    var dbData = TOPCO.ajax('../../Handlers/eForm120.ashx?method=GetAssiAmountData', PostData);
    agent.findGridFromTableName('', 'FRM120_D1').clearBlocks();

    if (dbData != null && dbData.length > 0) {
        for (var i = 0; i < dbData.length; i++) {

            //初始化
            var EmpNo = dbData[i].EmpNo, EmpName = dbData[i].EmpName, HireDate = dbData[i].HireDate, Months = dbData[i].Months;
            var AssiEmpNo = dbData[i].AssiEmpNo, AssiEmpName = dbData[i].AssiEmpName, Amount = dbData[i].Amount;
            var DocNo = dbData[i].DocNo, DocDate = dbData[i].DocDate, FormSource = dbData[i].FormSource;


            var subTotal = 1; //GetSubTotal(resultEffectDays, Allowance);//取得計算後小計

            if (!isNaN(subTotal) && subTotal > 0) {
                //填充數據
                var grid = agent.findGridFromTableName('', 'FRM120_D1');//取得BPM明細物件
                grid.appendBlock(0);//增加1行明細
                var $trCount = $($('tr[name=trD1]')).length - 1;

                var targetID = $($('tr[name=trD1]')[$trCount]);
                $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
                $(targetID).find('#hidItemDocSeq input').val(($trCount + 1).toString().padStart(2, '0'));
                $(targetID).find('#lblEmpNo span').text(EmpNo);
                $(targetID).find('#lblEmpName span').text(EmpName);
                $(targetID).find('#lblHireDate span').text(HireDate);
                $(targetID).find('#lblMonths span').text(Months);

                $(targetID).find('#lblAssiEmpNo span').text(AssiEmpNo);
                $(targetID).find('#lblAssiEmpName span').text(AssiEmpName);
                $(targetID).find('#lblAmount span').text(Amount);
                $(targetID).find('#lblDocNo span').text(DocNo);
                $(targetID).find('#lblDocDate span').text(DocDate);
                $(targetID).find('#lblFormSource span').text(FormSource);

                Total += subTotal;
            }
        }

    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
    TOPCO.showLoading(false);

}

//明細表-新增
function addD1Row() {

    if (validationByAddD1Row()) {
        var Total = 0;

        var grid = agent.findGridFromTableName('', 'FRM120_D1');//取得BPM明細物件
        grid.appendBlock(0);//增加1行明細
        var $trCount = $($('tr[name=trD1]')).length - 1;

        var targetID = $($('tr[name=trD1]')[$trCount]);
        $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
        $(targetID).find('#hidItemDocSeq input').val(($trCount + 1).toString().padStart(2, '0'));
        $(targetID).find('#lblEmpNo span').text($('#atcEmpNoInfo input').val());
        $(targetID).find('#lblEmpName span').text($('#lblEmpNameInfo span').text());
        $(targetID).find('#lblHireDate span').text($('#lblHireDateInfo span').text());
        $(targetID).find('#lblMonths span').text($('#txtMonthsInfo input').val());
        $(targetID).find('#lblAssiEmpNo span').text($('#atcAssiEmpNoInfo input').val());
        $(targetID).find('#lblAssiEmpName span').text($('#lblAssiEmpNameInfo span').text());

        $(targetID).find('#lblAmount span').text($('#txtAmountInfo input').val());
        $(targetID).find('#lblDocNo span').text($('#txtDocNoInfo input').val());
        $(targetID).find('#lblDocDate span').text($('#dtpDocDateInfo input').val());

        $(targetID).find('#lblFormSource span').text('BPM');


        //$(targetID).find('#hidSubTotal input').val($('#txtSubTotalInfo input').val());
        //$(targetID).find('#lblSubTotalInfo span').text(formatNum($('#txtSubTotalInfo input').val()));

        //Total = $.map($($('tr[name=trD1]')), function (item) { return parseFloat($(item).find('#hidSubTotal input').val()) }).reduce((a, b) => a + b);

        $('#hidTotal input').val(Total);
        $('#lblTotalInto span').text(formatNum(Total));

        $('#atcEmpNoInfo input').val('');
        $('#lblEmpNameInfo span').text('');
        $('#lblHireDateInfo span').text('');
        $('#txtMonthsInfo input').val('');
        $('#atcAssiEmpNoInfo input').val('');
        $('#lblAssiEmpNameInfo span').text('');
        $('#txtDocNoInfo input').val('');
        $('#dtpDocDateInfo input').val('');

    }
}

//明細表-刪除
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM120_D1');
    grid.deleteBlocks(index - 1, 1);
    var gonCount = agent.findGridFromTableName('', 'FRM120_D1').getBlockCountDom();

    //更新編號和合計
    var Total = 0;
    for (var i = 0; i < gonCount; i++) {
        var targetID = $($('tr[name=trD1]')[i]);
        $(targetID).find('#lblItemDocSeq span').text((i + 1).toString().padStart(2, '0'));
        $(targetID).find('#hidItemDocSeq input').val((i + 1).toString().padStart(2, '0'));
        //var $subTotal = $(targetID).find('#hidSubTotal input').val();
        //if (!isNaN($subTotal)) Total += parseFloat($subTotal);
    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
}

//檢核輔導月數欄位
function checkMonthsData() {
    $("div[id=lblMonthsTitle]").find('span').removeClass('font-red');

    var $Months = $('#txtMonthsInfo input').val();
    if ($Months == undefined) return;

    if ($Months.length > 0 && isNaN($Months)) {
        alert(validateMsg['lblMonthsTitleError3Value'] + '\n');
        $("div[id=lblMonthsTitle]").find('span').addClass('font-red');

    }
    //else if ($SubTotal.length > 0 && $SubTotal == '0') {
    //    alert(validateMsg['lblSubTotalTitleError2Value'] + '\n');
    //    $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
    //}  
}
//檢核輔導獎金欄位
function checkAmountData() {
    $("div[id=lblAmountTitle]").find('span').removeClass('font-red');


    var $Amount = $('#txtAmountInfo input').val();
    if ($Amount == undefined) return;

    if ($Amount.length > 0 && isNaN($Amount)) {
        $("div[id=lblAmountTitle]").find('span').addClass('font-red');
        alert(validateMsg['lblAmountTitleError3Value'] + '\n')
    }  
    //else if ($Amount.length > 0 && $Amount == '0') {
    //    alert(validateMsg['lblSubTotalTitleError2Value'] + '\n');
    //    $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
    //}  
}

//計算小計
function GetSubTotal(effectDays, allowance) {
    var subTotal = (effectDays / 30) * allowance
    return subTotal;
}


//彙整有效天數的Log紀錄
function SetLog(funName, dbData, queryYM, childBirthday, quitDate, filingDate, allowanceDate, parseDate, resultDay) {

    var inputDate = {};
    if (queryYM != '') inputDate['YM'] = queryYM;
    if (childBirthday != '') inputDate['ChildBirthday'] = childBirthday;
    if (quitDate != '') inputDate['QuitDate'] = quitDate;
    if (filingDate != '') inputDate['FilingDate'] = filingDate;
    if (allowanceDate != '') inputDate['AllowanceDate'] = allowanceDate;

    var resultData = {};
    resultData['funName'] = funName;
    resultData['EmpNo'] = dbData['EmpNo'];
    if (Object.keys(inputDate).length > 0) resultData['inputDate'] = inputDate;
    if (Object.keys(parseDate).length > 0) resultData['parseDate'] = parseDate;
    resultData['resultDay'] = resultDay;
    logData.push(resultData);
}