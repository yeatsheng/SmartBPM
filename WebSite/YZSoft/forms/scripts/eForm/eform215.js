var Proj_Name = 'FRM215';
var logData = [];
function applyDoTransaction(data, action) {
    var frm215 = data['FormData']['FRM215'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + '-' + frm215['YM'] + ' ' + data['FormData']['APP_EFORM_COMMON'].CoAbbv);
    }

    if (!validation(data)) return false

    var resultData = TOPCO.ajax('../../Handlers/eForm215.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM215', key, val);
        }
    }

    return true;
}

function validation(data) {
    var msg = '';
    var result = true;
    var frm215 = data['FormData']['FRM215'];
    var frm215_D1 = data['FormData']['FRM215_D1'];
    var $frm215_D1Count = frm215_D1.length;

    $("div[id=lblYMTitle]").find('span').removeClass('font-red');

    if ([''].some(value => $('#hidBpStation').val() == value) && frm215['YM'] == '') {//計薪年月為必填！
        msg += (validateMsg['txtYMValue'] + '\n');
        result = false;
        $('#lblYMTitle .Title').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $frm215_D1Count == 0) {//請新增需申請的兒童資料！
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
    var frm215_D1 = data['FormData']['FRM215_D1'];

    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblSubTotalTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblEffectDaysTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsPreMonthTitle]").find('span').removeClass('font-red');

    for (var i = 0; i < frm215_D1.length; i++) {
        var $EmpNo = '', $SubTotal = '', $ChildName = '', $EffectDays = '', $IsPreMonth = '';

        $EmpNo = frm215_D1[i]['EmpNo'].toString();
        $SubTotal = frm215_D1[i]['SubTotal'].toString();
        $ChildName = frm215_D1[i]['ChildName'].toString();
        $EffectDays = frm215_D1[i]['EffectDays'].toString();
        $IsPreMonth = frm215_D1[i]['IsPreMonth'].toString();

        if ([''].some(value => $('#hidBpStation').val() == value) && $EmpNo == '') {//員工編號為必填！
            msg += (validateMsg['lblEmpNoTitleValue'] + '\n');
            $("div[id=lblEmpNoTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $SubTotal == '') {//小計為必填！
            msg += (validateMsg['lblSubTotalTitleValue'] + '\n');
            $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($SubTotal)) {//小計只允許輸入數字 
            msg += (validateMsg['lblSubTotalTitleError1Value'] + '\n');
            $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $SubTotal == '0') {//小計不可為0！
            msg += (validateMsg['lblSubTotalTitleError2Value'] + '\n');
            $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildName == '') {//兒童姓名為必填！
            msg += (validateMsg['lblChildNameTitleValue'] + '\n');
            $("div[id=lblChildNameTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $EffectDays == '') {//有效天數為必填！
            msg += (validateMsg['lblEffectDaysTitleValue'] + '\n');
            $("div[id=lblEffectDaysTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($EffectDays)) {//有效天數只允許輸入數字！
            msg += (validateMsg['lblEffectDaysTitleError1Value'] + '\n');
            $("div[id=lblEffectDaysTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $IsPreMonth == '') {//是否為補上月為必填！
            msg += (validateMsg['lblIsPreMonthTitleValue'] + '\n');
            $("div[id=lblIsPreMonthTitle]").find('span').addClass('font-red');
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
    $("div[id=lblSubTotalTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblEffectDaysTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsPreMonthTitle]").find('span').removeClass('font-red');

    var $EmpNo = '', $SubTotal = '', $ChildName = '', $EffectDays = '', $IsPreMonth = '';

    $EmpNo = $('#atcEmpNoInfo input').val();
    $SubTotal = $('#txtSubTotalInfo input').val();
    $ChildName = $('#atcChildNameInfo input').val();
    $EffectDays = $('#txtEffectDaysInfo input').val();
    $IsPreMonth = $('#txtIsPreMonthInfo input').val();

    if ([''].some(value => $('#hidBpStation').val() == value) && $EmpNo == '') {//員工編號為必填！
        msg += (validateMsg['lblEmpNoTitleValue'] + '\n');
        result = false;
        $("div[id=lblEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildName == '') {//兒童姓名為必填！
        msg += (validateMsg['lblChildNameTitleValue'] + '\n');
        result = false;
        $("div[id=lblChildNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $EffectDays == '') {//有效天數為必填！
        msg += (validateMsg['lblEffectDaysTitleValue'] + '\n');
        result = false;
        $("div[id=lblEffectDaysTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($EffectDays)) {//有效天數只允許輸入數字！
        msg += (validateMsg['lblEffectDaysTitleError1Value'] + '\n');
        result = false;
        $("div[id=lblEffectDaysTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $IsPreMonth == '') {//是否為補上月為必填！
        msg += (validateMsg['lblIsPreMonthTitleValue'] + '\n');
        result = false;
        $("div[id=lblIsPreMonthTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $SubTotal == '') {//小計為必填！
        msg += (validateMsg['lblSubTotalTitleValue'] + '\n');
        result = false;
        $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($SubTotal)) {//小計只允許輸入數字 
        msg += (validateMsg['lblSubTotalTitleError1Value'] + '\n');
        result = false;
        $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $SubTotal == '0') {//小計不可為0！
        msg += (validateMsg['lblSubTotalTitleError2Value'] + '\n');
        result = false;
        $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;

}

//FINISH-薪資負責人，送件後
//	若表單公司別為H或H01，將明細BY員工的小計加總後，逐一寫入HRM
function FinishHandle(d, topcoData) {
    var type = false;
    try {
        if (['H', 'H01', 'A'].some(value => topcoData['FormData']['APP_EFORM_COMMON'].Cocode == value)) {//2024 test
            var data = TOPCO.ajax('../../Handlers/eForm215.ashx?method=FinishHandle', topcoData['FormData']);
            console.log(data);
            var msg = Proj_Name + ':' + 'FinishHandle(測試JS接收資料)' + ':' + JSON.stringify(data);
            TOPCO.log(TOPCO.LogLevel.Information, msg);
            if (data == null) return false;//其他錯誤回傳null
            var OKdataCount = data.filter(function (item) { return item['Status'] == 'Y' }).length; //正常為Y
            var NGdataCount = data.filter(function (item) { return item['Status'] == 'N' }).length; //正常為N

            if (OKdataCount > 0 && NGdataCount == 0) type = true;
            if (NGdataCount > 0) {//顯示錯誤訊息
                var NGList = data.filter(function (item) { return item['Status'] == 'N' }).map(function (item) { return item['ItemDocSeq'] + ':' + item.MSG['EmployeeData']['EmployeeName'] + validateMsg['FinishError1Value'] })
                alert(NGList.join('\n'));
                type = false;
            }
        }
    } catch (e) {
        type = false;
        var msg = Proj_Name + ':' + 'FinishHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }

    console.log('result:' + type);
    return type;
}

/// 自動完成-取得員工資料
function atcEmpNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblEmpNameInfo span').text(row.EMPNAMEC);
        $($this).parent().parent().find('#lblDeptNoInfo span').text(row.DEPTNO);
        $($this).parent().parent().find('#lblDeptNameInfo span').text(row.DEPTABBV);
        $($this).parent().parent().find('#lblHireDateInfo span').text(row.HIREDATE);
        $($this).parent().parent().find('#lblQuitDateInfo span').text(row.QUITDATE);
    } else {
        $($this).parent().parent().find('#lblEmpNameInfo span').text('');
        $($this).parent().parent().find('#lblDeptNoInfo span').text('');
        $($this).parent().parent().find('#lblDeptNameInfo span').text('');
        $($this).parent().parent().find('#lblHireDateInfo span').text('');
        $($this).parent().parent().find('#lblQuitDateInfo span').text('');

    }
    initAtcChildNameSource();
}
/// 自動完成-取得兒童資料
function atcChildNameValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblChildIDInfo span').text(row.CHILDID);
        $($this).parent().parent().find('#lblChildBirthdayInfo span').text(row.CHILDBIRTHDAY);
        $($this).parent().parent().find('#lblAllowanceDateInfo span').text(row.ALLOWANCEDATE);
        $($this).parent().parent().find('#lblFilingDateInfo span').text(row.FILINGDATE);
        $($this).parent().parent().find('#hidAllowance input').val(row.ALLOWANCE);

        $('#txtSubTotalInfo input').val('0');
        if ($('#atcChildNameInfo input').val() != '' && $('#txtEffectDaysInfo input').val() > 0 && $('#hidAllowance input').val() > 0) {
            var subTotal = ($('#txtEffectDaysInfo input').val() / 30) * $('#hidAllowance input').val();
            $('#txtSubTotalInfo input').val(subTotal);
        }
    } else {
        $($this).parent().parent().find('#lblChildIDInfo span').text('');
        $($this).parent().parent().find('#lblChildBirthdayInfo span').text('');
        $($this).parent().parent().find('#lblAllowanceDateInfo span').text('');
        $($this).parent().parent().find('#lblFilingDateInfo span').text('');
    }
}

//呼叫API取得資料並變更autoComplete資料來源
function initAtcChildNameSource() {
    try {
        var Proj_Name = 'FRM215';
        var applyEmpNo = $('#atcEmpNoInfo input').val();
        var atcChildNameCacheName = atcChildNameInfo_txt_Text_parameter.extraParams.cacheName;//取得autoComplete Session
        var AtcPostData = {
            CoCode: YZSoft.LoginUser.CoCode,
            cacheName: atcChildNameCacheName,
            ApplyEmpNo: applyEmpNo,
            AsNoData: null
        };
        TOPCO.ajax('../../Handlers/eForm215.ashx?method=initAtcChildName', AtcPostData);//更換autoComplete data
    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcChildNameSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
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
    logData = [];//2024 test
    var $YM = $('#txtYM input').val();
    if ($YM.toString() == '') { alert(validateMsg['txtYMValue'] + '\n'); return false; }
    else if (isNaN($YM)) { alert(validateMsg['txtAllowanceError2Value'] + '\n'); return false; }

    var year = moment.utc($YM).year().toString();
    var month = (moment.utc($YM).month() + 1).toString().padStart(2, '0');

    var PostData = {
        CoCode: YZSoft.LoginUser.CoCode,
        CurrentYear: year,
        CurrentMonth: month
    };

    TOPCO.showLoading();
    var dbData = TOPCO.ajax('../../Handlers/eForm215.ashx?method=GetChildAllwanceData', PostData);
    agent.findGridFromTableName('', 'FRM215_D1').clearBlocks();

    if (dbData != null && dbData.length > 0) {
        console.log(dbData);
        for (var i = 0; i < dbData.length; i++) {
            var resultEffectDays = 0;

            //初始化
            var $NowMonth01 = moment.utc([$YM, '1'], 'YYYYMM');//查詢月1號
            var ChildBirthday = dbData[i].ChildBirthday, FilingDate = dbData[i].FilingDate, AllowanceDate = dbData[i].AllowanceDate;
            var IsPreMonth = dbData[i].IsPreMonth, estatus = dbData[i].estatus, QuitDate = dbData[i].QuitDate != null ? moment.utc(dbData[i].QuitDate) : '', HireDate = dbData[i].HireDate;
            var EmpNo = dbData[i].EmpNo;
            var Allowance = dbData[i].Allowance;//建議補助金額 

            //計算當月在職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[在職，quitdate = 空白]
            if (IsPreMonth == 'N' && estatus == '1' && QuitDate == '') {
                resultEffectDays = GetEffectDaysByWorking(dbData[i], $YM, ChildBirthday, FilingDate, AllowanceDate);
                console.log(dbData[i]);//2024 test 
            }
            //計算當月離職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[離職日，quitdate]> 當月1號
            else if (IsPreMonth == 'N' && estatus == '1' && QuitDate > $NowMonth01) {
                resultEffectDays = GetEffectDaysByResign(dbData[i], $YM, ChildBirthday, QuitDate);
                console.log(dbData[i]);//2024 test
            }
            //計算當月轉調新公司：
            //若[計算當月，IsPreMonth = N]且[虛擬，estatus = 3]且[在職，quitdate = 空白]
            //且[當月轉調調出(即到職日已變新公司到職日)，到職日期，hiredate]>= 當月1號
            else if (IsPreMonth == 'N' && estatus == '3' && QuitDate == '' && HireDate >= $NowMonth01) {
                var result = GetEffectDaysByTranspose(dbData[i], $YM, EmpNo);
                if (result != null) {
                    resultEffectDays = result.resultDay;
                    dbData[i].QuitDate = result.QuitDate;
                    console.log(dbData[i]);//2024 test
                }
            }
            //補算上月：若[計算當月，IsPreMonth = Y]且[正職，estatus = 1]且[在職，quitdate = 空白]
            else if (IsPreMonth == 'Y' && estatus == '1' && QuitDate == '') {
                resultEffectDays = GetEffectDaysByCompensate(dbData[i], $YM, ChildBirthday, FilingDate, AllowanceDate);
                console.log(dbData[i]);//2024 test
            } else {
                resultEffectDays = GetEffectDaysByOther(dbData[i]);
                console.log(dbData[i]);//2024 test
            }
            console.log('resultEffectDays:' + resultEffectDays)//2024 test
            console.log('-------------------------------------' + '[' + (i + 1) + ']' + '-------------------------------------');//2024 test


            //console.log('test_計算小計和合計');//2024 test

            var subTotal = GetSubTotal(resultEffectDays, Allowance);//取得計算後小計

            if (!isNaN(subTotal) && subTotal > 0) {
                //填充數據
                var grid = agent.findGridFromTableName('', 'FRM215_D1');//取得BPM明細物件
                grid.appendBlock(0);//增加1行明細
                var $trCount = $($('tr[name=trD1]')).length - 1;

                var targetID = $($('tr[name=trD1]')[$trCount]);
                $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
                $(targetID).find('#lblEmpNo span').text(dbData[i].EmpNo);
                $(targetID).find('#lblEmpName span').text(dbData[i].EmpName);
                $(targetID).find('#lblDeptNo span').text(dbData[i].DeptNo);
                $(targetID).find('#lblDeptName span').text(dbData[i].DeptName);
                $(targetID).find('#lblHireDate span').text(dbData[i].HireDate);

                $(targetID).find('#lblChildName span').text(dbData[i].ChildName);
                $(targetID).find('#lblChildID span').text(dbData[i].ChildID);
                $(targetID).find('#lblChildBirthday span').text(dbData[i].ChildBirthday);
                $(targetID).find('#lblAllowanceDate span').text(dbData[i].AllowanceDate);
                $(targetID).find('#lblFilingDate span').text(dbData[i].FilingDate);
                $(targetID).find('#lblIsPreMonth span').text(dbData[i].IsPreMonth);
                $(targetID).find('#lblFormSource span').text(dbData[i].FormSource);
                $(targetID).find('#lblEffectDays span').text(resultEffectDays);
                $(targetID).find('#lblQuitDate span').text(dbData[i].QuitDate);

                $(targetID).find('#hidSubTotal input').val(subTotal);
                $(targetID).find('#lblSubTotalInfo span').text(formatNum(subTotal));
                Total += subTotal;
            }
            //console.log('test_計算小計和合計End');//2024 test
        }
        //2024 test
        var msg = Proj_Name + ':' + '計算有效天數' + ':' + JSON.stringify(logData);//2024 test
        TOPCO.log(TOPCO.LogLevel.Information, msg);//2024 test
        //2024 test end
    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
    TOPCO.showLoading(false);

}

//明細表-新增
function addD1Row() {

    if (validationByAddD1Row()) {
        var Total = 0;

        var grid = agent.findGridFromTableName('', 'FRM215_D1');//取得BPM明細物件
        grid.appendBlock(0);//增加1行明細
        var $trCount = $($('tr[name=trD1]')).length - 1;

        var targetID = $($('tr[name=trD1]')[$trCount]);
        $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
        $(targetID).find('#lblEmpNo span').text($('#atcEmpNoInfo input').val());
        $(targetID).find('#lblEmpName span').text($('#lblEmpNameInfo span').text());
        $(targetID).find('#lblDeptNo span').text($('#lblDeptNoInfo span').text());
        $(targetID).find('#lblDeptName span').text($('#lblDeptNameInfo span').text());
        $(targetID).find('#lblHireDate span').text($('#lblHireDateInfo span').text());
        $(targetID).find('#lblQuitDate span').text($('#lblQuitDateInfo span').text());

        $(targetID).find('#lblChildName span').text($('#atcChildNameInfo input').val());
        $(targetID).find('#lblChildID span').text($('#lblChildIDInfo span').text());
        $(targetID).find('#lblChildBirthday span').text($('#lblChildBirthdayInfo span').text());
        $(targetID).find('#lblAllowanceDate span').text($('#lblAllowanceDateInfo span').text());
        $(targetID).find('#lblFilingDate span').text($('#lblFilingDateInfo span').text());

        $(targetID).find('#lblEffectDays span').text($('#txtEffectDaysInfo input').val());
        $(targetID).find('#lblIsPreMonth span').text($('#txtIsPreMonthInfo input').val().toUpperCase());
        $(targetID).find('#lblFormSource span').text('BPM');


        $(targetID).find('#hidSubTotal input').val($('#txtSubTotalInfo input').val());
        $(targetID).find('#lblSubTotalInfo span').text(formatNum($('#txtSubTotalInfo input').val()));

        Total = $.map($($('tr[name=trD1]')), function (item) { return parseFloat($(item).find('#hidSubTotal input').val()) }).reduce((a, b) => a + b);

        $('#hidTotal input').val(Total);
        $('#lblTotalInto span').text(formatNum(Total));

        $('#atcEmpNoInfo input').val('');
        $('#lblEmpNameInfo span').text('');
        $('#lblDeptNoInfo span').text('');
        $('#lblDeptNameInfo span').text('');
        $('#lblHireDateInfo span').text('');
        $('#lblQuitDateInfo span').text('');

        $('#atcChildNameInfo input').val('');
        $('#hidAllowance input').val('');
        $('#lblChildIDInfo span').text('');
        $('#lblChildBirthdayInfo span').text('');
        $('#lblAllowanceDateInfo span').text('');
        $('#lblFilingDateInfo span').text('');

        $('#txtEffectDaysInfo input').val('');
        $('#txtIsPreMonthInfo input').val('');

        $('#txtSubTotalInfo input').val('');
    }
}

//明細表-刪除
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM215_D1');
    grid.deleteBlocks(index - 1, 1);
    var gonCount = agent.findGridFromTableName('', 'FRM215_D1').getBlockCountDom();

    //更新編號和合計
    var Total = 0;
    for (var i = 0; i < gonCount; i++) {
        var targetID = $($('tr[name=trD1]')[i]);
        $(targetID).find('#lblItemDocSeq span').text((i + 1).toString().padStart(2, '0'));
        var $subTotal = $(targetID).find('#hidSubTotal input').val();
        if (!isNaN($subTotal)) Total += parseFloat($subTotal);
    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
}

//檢核小計欄位
function checkSubTotalData() {
    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblSubTotalTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblEffectDaysTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsPreMonthTitle]").find('span').removeClass('font-red');

    var $EffectDays = $('#txtEffectDaysInfo input').val();
    var $Allowance = $('#hidAllowance input').val();
    var $SubTotal = $('#txtSubTotalInfo input').val();
    if ($SubTotal == undefined) return;

    if ($SubTotal.length > 0 && isNaN($SubTotal)) {
        alert(validateMsg['lblSubTotalTitleError1Value'] + '\n');
        $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
    } else if ($SubTotal.length > 0 && $SubTotal == '0') {
        alert(validateMsg['lblSubTotalTitleError2Value'] + '\n');
        $("div[id=lblSubTotalTitle]").find('span').addClass('font-red');
    } else if ($EffectDays != null && !isNaN($EffectDays) && $Allowance != null) {
        var subTotal = GetSubTotal($EffectDays, $Allowance);
        $('#txtSubTotalInfo input').val(subTotal);
    }
}
//檢核有效天數欄位
function checkEffectDaysData() {
    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblSubTotalTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblEffectDaysTitle]").find('span').removeClass('font-red');
    $("div[id=lblIsPreMonthTitle]").find('span').removeClass('font-red');

    var $EffectDays = $('#txtEffectDaysInfo input').val();
    var $Allowance = $('#hidAllowance input').val();
    if ($EffectDays == undefined) return;

    if ($EffectDays.length > 0 && isNaN($EffectDays)) {
        $("div[id=lblEffectDaysTitle]").find('span').addClass('font-red');
        alert(validateMsg['lblEffectDaysTitleError1Value'] + '\n')
    } else if ($EffectDays > 0 && $Allowance != null) {
        var subTotal = GetSubTotal($EffectDays, $Allowance);
        $('#txtSubTotalInfo input').val(subTotal);
    }
}

//計算小計
function GetSubTotal(effectDays, allowance) {
    var subTotal = (effectDays / 30) * allowance
    return subTotal;
}

//	計算當月在職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[在職，quitdate = 空白]
function GetEffectDaysByWorking(dbData, queryYM, childBirthday, filingDate, allowanceDate) {
    var conditionName = '';
    var $FilingDate = moment.utc(filingDate);//歸檔日
    var $AllowanceDate = moment.utc(allowanceDate);//津貼起算日

    var $ChildBirthday = moment.utc(childBirthday);//兒童生日
    var $ChildBirthdayAdd6Year = moment.utc(childBirthday).add(6, 'Y');//兒童生日+6年

    var $NowMonth01 = moment.utc([queryYM, '1'], 'YYYYMM');//查詢月1號
    var $NextMonth01 = moment.utc([queryYM, '1'], 'YYYYMM').add(1, 'M');//查詢下月1號

    var resultDay = 0;//計算後的有效天數

    //-	當月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 當月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 下月1號
    if ($ChildBirthdayAdd6Year >= $NowMonth01 && $ChildBirthdayAdd6Year < $NextMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        //	例：2016 / 4 / 3出生，2022 / 4 / 3滿6歲 => 2022年4月有效天數 = 3 - 1=2
        conditionName = '計算當月在職-當月滿6歲';//console.log('[a1]計算當月在職-當月滿6歲');
        resultDay = moment.utc($ChildBirthday).date() - 1;
    }
    //-	已滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 < 當月1號
    else if ($ChildBirthdayAdd6Year < $NowMonth01) {
        //	有效天數：0
        conditionName = '計算當月在職-已滿6歲';//console.log('[a1]計算當月在職-已滿6歲');
        resultDay = 0;
    }
    //-	當月出生：若[兒童出生年月，ChildBirthday]>= 當月1號
    else if ($ChildBirthday >= $NowMonth01) {
        //	有效天數：30 - [兒童出生年月，ChildBirthday]的日期 + 1
        //	例：2022 /04 / 10出生 => 有效天數 = 30 - 10 + 1=21
        conditionName = '計算當月在職-當月出生';//console.log('[a1]計算當月在職-當月出生');
        resultDay = 30 - moment.utc($ChildBirthday).date() + 1;
    }
    //-	追溯起算日：若[歸檔日，FilingDate]>= 當月1號 且[津貼起算日，AllowanceDate]>= [兒童出生年月，ChildBirthday]
    else if ($FilingDate >= $NowMonth01 && $AllowanceDate >= $ChildBirthday) {
        //	有效天數：津貼起算日按月計算天數，有效總月數 * 30 + 有效總天數
        //	有效總月數：((([歸檔日，FilingDate]的年份 - [津貼起算日，AllowanceDate]的年份)* 12) +[歸檔日，FilingDate]的月份 - [津貼起算日，AllowanceDate]的月份)
        var totalMonth = (((moment.utc($FilingDate).year() - moment.utc($AllowanceDate).year()) * 12) + moment.utc($FilingDate).month() - moment.utc($AllowanceDate).month());
        //	津貼起算的有效總天數：30 - [津貼起算日，AllowanceDate]的日期 + 1
        var allowanceDay = 30 - moment.utc($AllowanceDate).date() + 1;
        //	例：4 / 14歸檔，津貼起算日2 / 10 => 有效天數 = 21天(2月) + 30天(3月) + 30天(4月) = 81
        conditionName = '計算當月在職-追溯起算日';//console.log('[a1]計算當月在職-追溯起算日');
        resultDay = totalMonth * 30 + allowanceDay;
    }
    else {
        conditionName = '計算當月在職-其他';//console.log('[a1]計算當月在職-其他');
        resultDay = 30;
    }
    //2024 test
    var parseDate = {};
    //parseDate['$FilingDate'] = $FilingDate.format();//歸檔日
    //parseDate['$AllowanceDate'] = $AllowanceDate.format();//津貼起算日
    //parseDate['$ChildBirthday'] = $ChildBirthday.format();//兒童生日
    parseDate['$ChildBirthdayAdd6Year'] = $ChildBirthdayAdd6Year.format();//兒童生日+6年
    parseDate['$NowMonth01'] = $NowMonth01.format();//查詢月1號
    parseDate['$NextMonth01'] = $NextMonth01.format();//查詢下月1號

    SetLog(conditionName, dbData, queryYM, childBirthday, '', filingDate, allowanceDate, parseDate, resultDay);//2024 test
    //2024 test end
    return resultDay;
}

//	計算當月離職：若[計算當月，IsPreMonth = N]且[正職，estatus = 1]且[離職日，quitdate]> 當月1號
function GetEffectDaysByResign(dbData, queryYM, childBirthday, quitDate) {
    var conditionName = '';
    var resultDay = 0;
    var $QuitDate = moment.utc(quitDate);//離職日期
    var $ChildBirthday = moment.utc(childBirthday);//兒童生日
    var $ChildBirthdayAdd6Year = moment.utc(childBirthday).add(6, 'Y');//兒童生日+6年

    var $NowMonth01 = moment.utc([queryYM, '1'], 'YYYYMM');//查詢月1號
    var $NextMonth01 = moment.utc([queryYM, '1'], 'YYYYMM').add(1, 'M');//查詢下月1號


    var d = [];
    var quitdate = '';
    //- 離職日的有效天數：
    //	有效天數：[離職日，quitdate]的日期
    var a1 = moment.utc($QuitDate).date();
    d.push(a1);
    console.log('[a2]計算當月離職-離職日的有效天數' + a1);//conditionName = '計算當月離職-離職日的有效天數';

    //- 當月出生：若[兒童出生年月，ChildBirthday]>= 當月1號
    if ($ChildBirthday >= $NowMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        var a2 = moment.utc($ChildBirthday).date() - 1;
        d.push(a2);
        conditionName = '計算當月離職-離職日的有效天數';//console.log('[a2]計算當月離職-當月出生' + a2);
    }

    //- 當月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 當月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 下月1號
    if ($ChildBirthdayAdd6Year >= $NowMonth01 && $ChildBirthdayAdd6Year < $NextMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        var a3 = moment.utc($ChildBirthday).date() - 1;
        d.push(a3);
        conditionName = '計算當月離職-當月滿6歲';//console.log('[a2]計算當月離職-當月滿6歲' + a3);
    }
    //    上述3種有效天數取最小
    //    例：2022 /04 / 10離職，兒童4 / 5滿6歲，則有效天數 = 4

    resultDay = Math.min(...d);//array比較方式
    //2024 test
    var parseDate = {};
    parseDate['$QuitDate'] = $QuitDate;//離職日期
    parseDate['$ChildBirthdayAdd6Year'] = $ChildBirthdayAdd6Year.format();//兒童生日+6年
    parseDate['$NowMonth01'] = $NowMonth01.format();//查詢月1號
    parseDate['$NextMonth01'] = $NextMonth01.format();//查詢下月1號

    SetLog(conditionName, dbData, queryYM, childBirthday, quitDate, '', '', parseDate, resultDay);//2024 test
    //2024 test end
    return resultDay;
}

//	計算當月轉調新公司：若[計算當月，IsPreMonth = N]且[虛擬，estatus = 3]且[在職，quitdate = 空白]
//且[當月轉調調出(即到職日已變新公司到職日)，到職日期，hiredate]>= 當月1號
function GetEffectDaysByTranspose(dbData, queryYM, empNo) {
    //-	原公司離職日：取得原公司離職日SQL語法
    //	有效天數：[原公司離職日，valdate]的日期
    //	例：2022 / 4 / 10崇越離職，4 / 11建越到職。則崇越有效天數 = 10；建越有效天數30 - 11 + 1=20
    //        - 更新此筆資料的[離職日，quitdate]，改顯示[原公司離職日，valdate]
    var conditionName = '';
    try {
        var Proj_Name = 'FRM215';
        var $NowMonth01 = moment.utc([queryYM, '1'], 'YYYYMM');//查詢月1號
        var AtcPostData = {
            CoCode: YZSoft.LoginUser.CoCode,
            EmpNo: empNo,
            CurrentMonth01: $NowMonth01
        };
        //var AtcPostData = {//2024 test
        //    CoCode: 'A',
        //    EmpNo: '10710',
        //    CurrentMonth01: '20120907'
        //};
        var result = TOPCO.ajax('../../Handlers/eForm215.ashx?method=GetPreQuitDateData', AtcPostData);
        var ValDate = '';
        if (result != null && result.length > 0) ValDate = result[0].VALDATE;
        var resultDay = moment.utc(ValDate).date();
        //2024 test
        var parseDate = {};
        parseDate['$NowMonth01'] = $NowMonth01.format();//查詢月1號

        SetLog(conditionName, dbData, queryYM, childBirthday, '', '', '', parseDate, resultDay);//2024 test
        //2024 test end
        conditionName = '計算當月轉調新公司-計算當月轉調新公司6歲';//console.log('[a3]計算當月轉調新公司-計算當月轉調新公司');
        return { resultDay: resultDay, QuitDate: ValDate };


    } catch (e) {
        var msg = Proj_Name + ':' + 'initAtcChildNameSource' + ':' + e.ErrorMessage + '\r\n' + e.stack;
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
}

//	補算上月：若[計算當月，IsPreMonth = Y]且[正職，estatus = 1]且[在職，quitdate = 空白]
function GetEffectDaysByCompensate(dbData, queryYM, childBirthday, filingDate, allowanceDate) {
    var conditionName = '';
    var $FilingDate = moment.utc(filingDate);//歸檔日
    var $AllowanceDate = moment.utc(allowanceDate);//津貼起算日

    var $ChildBirthday = moment.utc(childBirthday);//兒童生日
    var $ChildBirthdayAdd6Year = moment.utc(childBirthday).add(6, 'Y');//兒童生日+6年

    var $NowMonth01 = moment.utc([queryYM, '1'], 'YYYYMM');//查詢月1號
    var $PreMonth01 = moment.utc([queryYM, '1'], 'YYYYMM').add(-1, 'M');//查詢上月1號 

    var resultDay = 0;//計算後的有效天數

    //-	上月滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 >= 上月1號 且[兒童出生年月，ChildBirthday]+ 6年 < 當月1號
    if ($ChildBirthdayAdd6Year >= $PreMonth01 && $ChildBirthdayAdd6Year < $NowMonth01) {
        //	有效天數：[兒童出生年月，ChildBirthday]的日期 - 1
        //	例：2022 / 3 / 25歸檔，3 / 28滿6歲，則4月補算3月份 => 有效天數 = 28 - 1=27
        conditionName = '補算上月-上月滿6歲';//console.log('[a4]補算上月-上月滿6歲');
        resultDay = moment.utc($ChildBirthday).date() - 1;
    }
    //    - 已滿6歲：若[兒童出生年月，ChildBirthday]+ 6年 < 上月1號
    else if ($ChildBirthdayAdd6Year < $PreMonth01) {
        //	有效天數：0
        conditionName = '補算上月-已滿6歲';//console.log('[a4]補算上月-已滿6歲');
        resultDay = 0;
    }
    //    - 上月出生：若[兒童出生年月，ChildBirthday]>= 上月1號
    else if ($ChildBirthday >= $PreMonth01) {
        //	有效天數：30 - [兒童出生年月，ChildBirthday]的日期 + 1
        //	例：2022 /03 / 10出生，3 / 25歸檔，4月補算3月份 => 有效天數 = 30 - 10 + 1=21
        conditionName = '補算上月-上月出生';//console.log('[a4]補算上月-上月出生');
        resultDay = 30 - moment.utc($ChildBirthday).date() + 1;
    }
    //    - 追溯起算日：若[歸檔日，FilingDate]>= 上月1號 且[津貼起算日，AllowanceDate]>= [兒童出生年月，ChildBirthday]
    else if ($FilingDate >= $PreMonth01 && $AllowanceDate >= $ChildBirthday) {
        //	有效天數：津貼起算日按月計算天數，有效總月數 * 30 + 有效總天數
        //	有效總月數：((([歸檔日，FilingDate]的年份 - [津貼起算日，AllowanceDate]的年份)* 12) +[歸檔日，FilingDate]的月份 - [津貼起算日，AllowanceDate]的月份)
        var totalMonth = (((moment.utc($FilingDate).year() - moment.utc($AllowanceDate).year()) * 12) + moment.utc($FilingDate).month() - moment.utc($AllowanceDate).month());
        //	津貼起算的有效總天數：30 - [津貼起算日，AllowanceDate]的日期 + 1
        var allowanceDay = 30 - moment.utc($AllowanceDate).date() + 1;
        //	例：3 / 25歸檔，津貼起算日2 / 10 => 有效天數 = 21天(2月) + 30天(3月) = 51
        conditionName = '補算上月-追溯起算日';//console.log('[a4]補算上月-追溯起算日');
        resultDay = totalMonth * 30 + allowanceDay;
    }
    //    - 其他：
    else {
        //	有效天數：30
        conditionName = '補算上月-其他';//console.log('[a4]補算上月-其他');
        resultDay = 30;
    }
    //2024 test
    var parseDate = {};
    parseDate['$ChildBirthdayAdd6Year'] = $ChildBirthdayAdd6Year.format();//兒童生日+6年
    parseDate['$NowMonth01'] = $NowMonth01.format();//查詢月1號
    parseDate['$PreMonth01'] = $PreMonth01.format();//查詢上月1號

    SetLog(conditionName, dbData, queryYM, childBirthday, '', filingDate, allowanceDate, parseDate, resultDay);//2024 test
    //2024 test end
    return resultDay;
}

//	其他：有效天數：0
function GetEffectDaysByOther(dbData) {
    var conditionName = '';
    conditionName = '其他-其他';//console.log('[a5]其他-其他');
    var resultDay = 0;//計算後的有效天數
    var parseDate = {};
    SetLog(conditionName, dbData, '', '', '', '', '', parseDate, resultDay);//2024 test
    return resultDay;
}

//彙整有效天數的Log紀錄
function SetLog(funName, dbData, queryYM, childBirthday, quitDate, filingDate, allowanceDate, parseDate, resultDay) {

    var inputDate = {};
    if (queryYM != '') inputDate['YM'] = queryYM;
    if (childBirthday != '') inputDate['ChildBirthday'] = childBirthday;
    if (filingDate != '') inputDate['FilingDate'] = filingDate;
    if (allowanceDate != '') inputDate['AllowanceDate'] = allowanceDate;

    var resultData = {};
    resultData['funName'] = funName;
    resultData['EmpNo'] = dbData['EmpNo'];
    if (Object.keys(inputDate).length > 0) resultData['inputDate'] = inputDate;
    if (Object.keys(parseDate).length > 0) resultData['parseDate'] = parseDate;
    resultData['resultDay'] = resultDay;
    console.log(resultData);
    logData.push(resultData);
}