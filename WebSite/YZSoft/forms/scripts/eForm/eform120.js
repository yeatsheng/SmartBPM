var Proj_Name = 'FRM120';
var logData = [];
function applyDoTransaction(data, action) {
    var frm120 = data['FormData']['FRM120'];
    var frm120_D1 = data['FormData']['FRM120_D1'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + '-' + frm120['YM'] + ' ' + data['FormData']['APP_EFORM_COMMON'].CoAbbv);

        //補足輔導員到職日與AssiQty(輔導人數)
        for (var i = 0; i < frm120_D1.length; i++) {
            data['FormData']['FRM120_D1'][i]['AssiHireDate'] = $($('#hidAssiHireDate input')[i]).val();
        }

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
    var yyyyMM = new RegExp("^\\d{4}(0[1-9]|1[0-2])$");//yyyyMM

    if ([''].some(value => $('#hidBpStation').val() == value) && frm120['YM'] == '') {//結算年月為必填！
        msg += (validateMsg['lblYMTitleError1Value'] + '\n');
        result = false;
        $('#lblYMTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && !yyyyMM.test(frm120['YM'])) {//結算年月輸入格式錯誤！
        msg += (validateMsg['lblYMTitleError2Value'] + '\n');
        result = false;
        $('#lblYMTitle').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $frm120_D1Count == 0) {//沒生活輔導津貼記錄，請先添加！
        msg += (validateMsg['D1Error1Value'] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && validationD1(data) != '') {//檢核彙總資料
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

    $("div[id=lblYMTitle]").removeClass('font-red');
    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblMonthsTitle]").find('span').removeClass('font-red');
    $("div[id=lblAssiEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblAmountTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblItemDocSeq]").find('span').removeClass('font-red');

    for (var i = 0; i < frm120_D1.length; i++) {
        var $EmpNo = '', $EmpName = '', $Months = '', $AssiEmpNo = '', $AssiEmpName = '', $Amount = '', $DocNo = '', $DocDate = '', $HireDate = '', $AssiHireDate = '';
        var thisAssiAmount = 0, dbAssiAmount = 0;
        $EmpNo = frm120_D1[i]['EmpNo'].toString();
        $EmpName = frm120_D1[i]['EmpName'].toString();
        $Months = frm120_D1[i]['Months'].toString();
        $AssiEmpNo = frm120_D1[i]['AssiEmpNo'].toString();
        $AssiEmpName = frm120_D1[i]['AssiEmpName'].toString();
        $Amount = frm120_D1[i]['Amount'].toString();
        $DocNo = frm120_D1[i]['DocNo'].toString();
        $DocDate = frm120_D1[i]['DocDate'].toString();

        $HireDate = frm120_D1[i]['HireDate'].toString();
        $AssiHireDate = frm120_D1[i]['AssiHireDate'].toString();
        //當前輔導人員，"加總明細表內所有輔導津貼金額""
        var AssiEmpNoData = frm120_D1.filter(function (item) { return item.AssiEmpNo == $AssiEmpNo });//當前輔導人員全部資料
        var AssiEmpNpGroupData = GetAssiEmpAmountGroupData(AssiEmpNoData);//GroupBy排除輔導人員與員工重複資料
        sumAssiAmount = $.map(AssiEmpNpGroupData, function (item) { return parseInt(item.Amount); }).reduce((a, b) => a + b);

        //當前輔導人員，取得目前明細表內"最大的輔導人數人數"(計算輔導津貼)
        dbAssiQty = $.map(frm120_D1.filter(function (item) { return item.AssiEmpNo == $AssiEmpNo }), function (item) { return { AssiEmpNo: item.AssiEmpNo, EmpNo: item.EmpNo } });
        //排除重複
        var AssiQty = GetAssiEmpGroupData(dbAssiQty);
        checkAssiAmount = GetAmount(AssiQty.length);//取得依照最大輔導人數,推算正確輔導津貼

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
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $AssiEmpNo == '') {//輔導員編號為必填！
            msg += (validateMsg['lblAssiEmpNoTitleValue'] + '\n');
            $("div[id=lblAssiEmpNoTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $Amount == '') {//輔導獎金為必填！
            msg += (validateMsg['lblAmountTitleError1Value'] + '\n');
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
        } else if ([''].some(value => $('#hidBpStation').val() == value) && moment($HireDate).isBefore($AssiHireDate)) {//員工{員工姓名(empname)}到職日不能比輔導員到職日早！
            msg += (validateMsg['HireDateError1Value'] + $EmpName + validateMsg['HireDateError2Value'] + '\n');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && sumAssiAmount != checkAssiAmount) {//輔導員({輔導員姓名(assiempname)})的津貼不正確, 請修正！
            msg += (validateMsg['AssiEmpNameError1Value'] + $AssiEmpName + validateMsg['AssiEmpNameError2Value'] + '\n');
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
    $("div[id=lblYMTitle]").removeClass('font-red');
    $("div[id=lblEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblMonthsTitle]").find('span').removeClass('font-red');
    $("div[id=lblAssiEmpNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblAmountTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocNoTitle]").find('span').removeClass('font-red');
    $("div[id=lblDocDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblItemDocSeq]").find('span').removeClass('font-red');

    var $EmpNo = '', $Months = '', $AssiEmpNo = '', $Amount = '', $DocNo = '', $DocDate = '';

    $EmpNo = $('#atcEmpNoInfo input').val();
    $Months = $('#txtMonthsInfo input').val();
    $AssiEmpNo = $('#atcAssiEmpNoInfo input').val();
    $Amount = $('#txtAmountInfo input').val();
    $DocNo = $('#txtDocNoInfo input').val();
    $DocDate = $('#dtpDocDateInfo input').val();

    if ([''].some(value => $('#hidBpStation').val() == value) && $EmpNo == '') {//員工編號為必填！
        msg += (validateMsg['lblEmpNoTitleValue'] + '\n');
        result = false;
        $("div[id=lblEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $Months == '') {//輔導月數為必填！
        msg += (validateMsg['lblMonthsTitleError1Value'] + '\n');
        result = false;
        $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Months)) {//輔導月數需為數字 ！
        msg += (validateMsg['lblMonthsTitleError2Value'] + '\n');
        result = false;
        $("div[id=lblMonthsTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $AssiEmpNo == '') {//輔導員編號為必填！
        msg += (validateMsg['lblAssiEmpNoTitleValue'] + '\n');
        result = false;
        $("div[id=lblAssiEmpNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $Amount == '') {//輔導獎金為必填！
        msg += (validateMsg['lblAmountTitleError1Value'] + '\n');
        result = false;
        $("div[id=lblAmountTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && isNaN($Amount)) {//輔導獎金需為數字 ！
        msg += (validateMsg['lblAmountTitleError2Value'] + '\n');
        result = false;
        $("div[id=lblAmountTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocNo == '') {//輔導表單為必填！
        msg += (validateMsg['lblDocNoTitleValue'] + '\n');
        result = false;
        $("div[id=lblDocNoTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $DocDate == '') {//繳表日期為必填！
        msg += (validateMsg['lblDocDateTitleValue'] + '\n');
        result = false;
        $("div[id=lblDocDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;

}

//FINISH-資料更新    
function FinishHandle(d, topcoData) {
    var type = false;
    try {
        //H或H01則寫回HRM
        if (['H', 'H01'].some(value => topcoData['FormData']['APP_EFORM_COMMON'].Cocode == value)) {
            var data = TOPCO.ajax('../../Handlers/eForm120.ashx?method=InsertHRM', topcoData['FormData']);
            if (data == null) return false;//其他錯誤回傳null
            var OKdataCount = data.filter(function (item) { return item.string[0] == 'Y'; }).length;

            var NGdataCount = data.filter(function (item) { return item.string[0] == 'N'; }).length;

            if (OKdataCount > 0 && NGdataCount == 0) type = true;
            if (NGdataCount > 0) {//顯示錯誤訊息
                var NGList = data.filter(function (item) { return item.string[0] == 'N' }).map(function (item) { return item.string[1] + validateMsg['FinishError1Value'] })
                var msg = Proj_Name + ':' + 'FinishHandle' + ':' + 'InsertHRM' + ':' + JSON.stringify(data);
                TOPCO.log(TOPCO.LogLevel.Information, msg);
                alert(NGList.join('\n'));
                type = false;
            }
        } else {
            var data = TOPCO.ajax('../../Handlers/eForm120.ashx?method=InsertHRMByOther', topcoData['FormData']);
            if (data == null) return false;//其他錯誤回傳null
            var OKdataCount = data.filter(function (item) { return item.string[0] == 'Y'; }).length;
            var NGdataCount = data.filter(function (item) { return item.string[0] == 'N'; }).length;
            if (OKdataCount > 0 && NGdataCount == 0) type = true;
            if (NGdataCount > 0) {//顯示錯誤訊息
                var NGList = data.filter(function (item) { return item.string[0] == 'N' }).map(function (item) { return item.string[1] + validateMsg['FinishError1Value'] })
                var msg = Proj_Name + ':' + 'FinishHandle' + ':' +'InsertHRMByOther'+':'+JSON.stringify(data);
                TOPCO.log(TOPCO.LogLevel.Information, msg);
                alert(NGList.join('\n'));
                type = false;
            }
        }
    } catch (e) {
        type = false;
        var msg = Proj_Name + ':' + 'FinishHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}
//退件-資料更新  
function RecedeApplyHandle() {
    var type = false;
    try {
        var PostData = {
            FRM120_D1: agent.FormTablesByName['FRM120_D1'].Rows
        };
        var data = TOPCO.ajax('../../Handlers/eForm120.ashx?method=RecedeApplyHandle', PostData);
        if (data == null) return false;//其他錯誤回傳null
        type = data.result;
    } catch (e) {
        type = false;
        var msg = Proj_Name + ':' + 'RecedeApplyHandle' + ':' + e.toString();
        TOPCO.log(TOPCO.LogLevel.Information, msg);
    }
    return type;
}

/// 自動完成-取得員工
function atcEmpNoInfoValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#lblEmpNameInfo span').text(row.EMPNAMEC);
        $($this).parent().parent().find('#lblHireDateInfo span').text(moment(row.HIREDATE).format('YYYY/MM/DD'));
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
        $($this).parent().parent().find('#hidAssiDeptNoInfo input').val(row.DEPTNO);
        $($this).parent().parent().find('#hidAssiHireDateInfo input').val(moment(row.HIREDATE).add(-row.STARTYEAR, 'd').format('YYYY/MM/DD'));
    } else {
        $($this).parent().parent().find('#lblAssiEmpNameInfo span').text('');
        $($this).parent().parent().find('#hidAssiDeptNoInfo input').val('');
        $($this).parent().parent().find('#hidAssiHireDateInfo input').val('');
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

//填入明細表資料(起單、暫存)
function setValueDetail(type) {
    var Total = 0;//合計
    logData = [];

    var ApplyPostData = {
        CoCode: YZSoft.LoginUser.CoCode
    };
    var DraftPostData = {
        CoCode: YZSoft.LoginUser.CoCode,
        FRM120_D1: agent.FormTablesByName['FRM120_D1'].Rows
    };
    TOPCO.showLoading();

    var dbData = null;
    if (type == '') dbData = TOPCO.ajax('../../Handlers/eForm120.ashx?method=GetAssiAmountData', ApplyPostData);
    if (type == 'Draft') dbData = TOPCO.ajax('../../Handlers/eForm120.ashx?method=GetDraftAssiAmountData', DraftPostData);//暫存使用FRM120_D1重新彙整資料
    agent.findGridFromTableName('', 'FRM120_D1').clearBlocks();

    if (dbData != null && dbData.length > 0) {
        for (var i = 0; i < dbData.length; i++) {

            //初始化
            var EmpNo = dbData[i].EmpNo, EmpName = dbData[i].EmpName, HireDate = dbData[i].HireDate, Months = dbData[i].Months;
            var AssiEmpNo = dbData[i].AssiEmpNo, AssiEmpName = dbData[i].AssiEmpName, Amount = dbData[i].Amount;
            var DocNo = dbData[i].DocNo, DocDate = dbData[i].DocDate, FormSource = dbData[i].FormSource;
            var AssiQty = dbData[i].AssiQty;//輔導人員人數
            var AssiHireDate = dbData[i].AssiHireDate;//輔導人員到職日
            var AssiDeptNo = dbData[i].AssiDeptNo;//輔導人員DeptNo

            var subTotal = parseInt(Amount);
            //填充數據
            var grid = agent.findGridFromTableName('', 'FRM120_D1');//取得BPM明細物件
            grid.appendBlock(0);//增加1行明細
            var $trCount = $($('tr[name=trD1]')).length - 1;

            var targetID = $($('tr[name=trD1]')[$trCount]);
            $(targetID).find('#lblItemDocSeq span').text(($trCount + 1).toString().padStart(2, '0'));
            $(targetID).find('#hidItemDocSeq input').val(($trCount + 1).toString().padStart(2, '0'));
            $(targetID).find('#lblEmpNo span').text(EmpNo);
            $(targetID).find('#lblEmpName span').text(EmpName);
            $(targetID).find('#lblHireDate span').text(moment(HireDate).format('YYYY/MM/DD'));
            $(targetID).find('#lblMonths span').text(Months);

            $(targetID).find('#lblAssiEmpNo span').text(AssiEmpNo);
            $(targetID).find('#lblAssiEmpName span').text(AssiEmpName);
            $(targetID).find('#lblAmountInfo span').text(formatNum(Amount));
            $(targetID).find('#hidAmount input').val(Amount);
            $(targetID).find('#lblDocNo span').text(DocNo);
            $(targetID).find('#lblDocDate span').text(DocDate);
            $(targetID).find('#lblFormSource span').text(FormSource);
            $(targetID).find('#hidAssiQty input').val(AssiQty);
            $(targetID).find('#hidAssiHireDate input').val(AssiHireDate);
            $(targetID).find('#hidAssiDeptNo input').val(AssiDeptNo);

            Total += subTotal;
        }

    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
    TOPCO.showLoading(false);

}

//group by   
function GetAssiEmpAmountGroupData(data) {
    var resultData = [];//回傳陣列
    var objData = {};
    for (var i = 0; i < data.length; i++) {
        var key = data[i]['AssiEmpNo'] + '-' + data[i]['EmpNo'];
        if (!objData[key]) {
            objData[key] = {
                AssiEmpNo: data[i].AssiEmpNo,
                EmpNo: data[i].EmpNo,
                Amount: data[i].Amount,
            }
            resultData.push(objData[key]);
        }
    }
    return resultData;
}
//group by  
function GetAssiEmpGroupData(data) {
    var resultData = [];//回傳陣列
    var objData = {};
    for (var i = 0; i < data.length; i++) {
        var key = data[i]['AssiEmpNo'] + '-' + data[i]['EmpNo'];
        if (!objData[key]) {
            objData[key] = {
                AssiEmpNo: data[i].AssiEmpNo,
                EmpNo: data[i].EmpNo
            }
            resultData.push(objData[key]);
        }
    }
    return resultData;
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

        $(targetID).find('#lblAmountInfo span').text($('#txtAmountInfo input').val());
        $(targetID).find('#lblDocNo span').text($('#txtDocNoInfo input').val());
        $(targetID).find('#lblDocDate span').text($('#dtpDocDateInfo input').val());

        $(targetID).find('#lblFormSource span').text('');


        $(targetID).find('#hidAmount input').val($('#txtAmountInfo input').val());
        $(targetID).find('#lblAmountInfo span').text(formatNum($('#txtAmountInfo input').val()));
         
        $(targetID).find('#hidAssiHireDate input').val($('#hidAssiHireDateInfo input').val());
        $(targetID).find('#hidAssiDeptNo input').val($('#hidAssiDeptNoInfo input').val());


        Total = $.map($($('tr[name=trD1]')), function (item) { return parseInt($(item).find('#hidAmount input').val()) }).reduce((a, b) => a + b);

        $('#hidTotal input').val(Total);
        $('#lblTotalInto span').text(formatNum(Total));

        $('#atcEmpNoInfo input').val('');
        $('#lblEmpNameInfo span').text('');
        $('#lblHireDateInfo span').text('');
        $('#txtMonthsInfo input').val('');
        $('#atcAssiEmpNoInfo input').val('');
        $('#lblAssiEmpNameInfo span').text('');
        $('#txtAmountInfo input').val('');
        $('#txtDocNoInfo input').val('');
        $('#dtpDocDateInfo input').val('');

        $('#hidAssiHireDateInfo input').val('');
        $('#hidAssiDeptNoInfo input').val('');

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
        var $Amount = $(targetID).find('#hidAmount input').val();
        if (!isNaN($Amount)) Total += parseInt($Amount);
    }
    $('#hidTotal input').val(Total);
    $('#lblTotalInto span').text(formatNum(Total));
}

//計算輔導津貼(輔導人數)
function GetAmount(n) {
    if (n == 1)
        return 1000;
    else if (n == 2)
        return 1000;
    else if (n > 2 && n < 8) {
        var sum = 1000;
        sum += ((n - 2) * 500)
        return sum;
    } else if (n > 7)
        return 3500;
    else
        return 0;
}

