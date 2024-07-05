function applyDoTransaction(data, action) {
    var frm214 = data['FormData']['FRM214'];
    var frm214_D1 = data['FormData']['FRM214_D1'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去

    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + '-' + data['FormData']['APP_EFORM_COMMON'].CoAbbv + ' ' + data['FormData']['APP_EFORM_COMMON'].ApplyEmpName);
        //TOPCO.setFormValue('FRM214', 'ActuallyHireDate', $('#hidActuallyHireDate').val());
        TOPCO.setFormValue('FRM214', 'ActuallyHireDate', '2022/04/14');//2024 test
        
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('FRM214', 'IsToG', 'N');
        var Allowance = frm214_D1.filter(function (item) { return item.Allowance !== '' && item.Allowance != null && item.Allowance > 5000; }) //排除全部空白與null
        if (Allowance.length > 0) TOPCO.setFormValue('FRM214', 'IsToG', 'Y');
        TOPCO.setFormValue('FRM214', 'IsToC', 'N');
    }

    //if (!validation(data)) return false
 

    //取得到職日後已發過的表單資料SQL語法
    var resultApproveData = TOPCO.ajax('../../Handlers/eForm214.ashx?method=GetActuallyHireDateSendForm', data['FormData']);


    if (resultApproveData != null && resultApproveData.length > 0) {
        var ChildNameList = '';
        ChildNameList = $.map(resultApproveData, function (item) { return item.ChildName }).join();
        alert(ChildNameList + validateMsg['D1ApprovedValue'] + '\n'); return false;
    }


    var resultData = TOPCO.ajax('../../Handlers/eForm214.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //更新各節點簽核人員
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null && typeof (val) == 'string') {
            TOPCO.setFormValue('FRM214', key, val);
        }
    }

    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildBirthdayTitle]").find('span').removeClass('font-red');

    $("div[id=lblAllowanceDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblAllowanceTitle]").find('span').removeClass('font-red');

    if ([''].some(value => $('#hidBpStation').val() == value) && frm214['ChildName'] == '') {//兒童姓名不可為空！
        msg += (validateMsg['lblChildNameTitle'] + '\n');
        result = false;
        $("div[id=lblChildNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm214['ChildID'] == '') {//身分證字號不可為空！
        msg += (validateMsg['txtChildIDValue'] + '\n');
        result = false;
        $("div[id=lblChildIDTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm214['ChildBirthday'] == '') {//出生年月日不可為空！
        msg += (validateMsg['lblChildBirthdayTitle'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
        //B,C
    } else if ([''].some(value => $('#hidBpStation').val() == value) && frm214['AllowanceDate'] == '') {//津貼起算日不可為空！
        msg += (validateMsg['dtpChildBirthdayValue'] + '\n');
        result = false;
        $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && frm214['Allowance'] == '') {//津貼起算日不可為空！
        msg += (validateMsg['txtAllowanceError1Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && frm214['Allowance'] == '') {//建議補助金額只允許輸入數字！ 2024 test
        msg += (validateMsg['txtAllowanceError2Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && ValidateID(frm214['ChildID'].replace("/^\s+|\s+$/gm", ''))) {//驗證台灣身分證字號 2024 test
        msg += (validateMsg['txtAllowanceError2Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && getChildAge(frm214['ChildBirthday'].replace("/^\s+|\s+$/gm", ''), new Date())) {//兒童歲數未符合未滿6歲資格！ 2024 test
        msg += (validateMsg['txtAllowanceError2Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

    if (msg != '') alert(msg);

    return result;
}

function validationV2(data) {
    //datat!=null =>doTransaction  addD1Row
    var msg = '';
    var result = true;
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    });

    var $ChildName = '';
    var $ChildID = '';
    var $ChildBirthday = '';
    var $AllowanceDate = '';
    var $Allowance = '';

    var $ApplyDate = '';
    var $frm214_D1Count = 0;
    //doTransaction
    if (data != null && [''].some(value => $('#hidBpStation').val() == value)) {
        var frm214 = data['FormData']['FRM214'];
        $frm214_D1Count = data['FormData']['FRM214_D1'].length;
        $ChildName = frm214['ChildName'];
        $ChildID = frm214['ChildID'].replace("/^\s+|\s+$/gm", '');
        $ChildBirthday = frm214['ChildBirthday'].replace("/^\s+|\s+$/gm", '');
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value)) {
        $AllowanceDate = frm214['AllowanceDate'];
        $Allowance = frm214['Allowance'];
        $ApplyDate = data['FormData']['APP_EFORM_COMMON'].ApplyDate
        //addD1Row
    } else if (data == null && [''].some(value => $('#hidBpStation').val() == value)) {
        $ChildName = $('#txtChildName input').val();
        $ChildID = $('#txtChildID input').val().replace("/^\s+|\s+$/gm", '');
        $ChildBirthday = $('#dtpChildBirthday input').val().replace("/^\s+|\s+$/gm", '');

    } else if (data == null && ['B', 'C'].some(value => $('#hidBpStation').val() == value)) {
        $AllowanceDate = $('#dtpAllowanceDate input').val();
        $Allowance = $('#txtAllowance input').val();
    }

    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildBirthdayTitle]").find('span').removeClass('font-red');

    $("div[id=lblAllowanceDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblAllowanceTitle]").find('span').removeClass('font-red');

    if ([''].some(value => $('#hidBpStation').val() == value) && $ChildName == '') {//兒童姓名為必填！
        msg += (validateMsg['txtChildNameValue'] + '\n');
        result = false;
        $("div[id=lblChildNameTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildID == '') {//身分證字號為必填！
        msg += (validateMsg['txtChildIDValue'] + '\n');
        result = false;
        $("div[id=lblChildIDTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildBirthday == '') {//出生年月日為必填！
        msg += (validateMsg['dtpChildBirthdayValue'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && !ValidateID($ChildID)) {//驗證台灣身分證字號 2024 test
        msg += (validateMsg['txtChildIDErrorValue'] + '\n');
        result = false;
        $("div[id=lblChildIDTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && getChildAge(new Date($ChildBirthday), new Date()) > 6) {//兒童歲數未符合未滿6歲資格！ 2024 test 需確認<0的部分
        msg += (validateMsg['ChildAgeErrorValue'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (data != null && [''].some(value => $('#hidBpStation').val() == value) && $frm214_D1Count == 0) {//請新增需申請的兒童資料！
        msg += (validateMsg['uceFormFileUploadValue'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (data != null && [''].some(value => $('#hidBpStation').val() == value) && file.length == 0) {//請附件提供戶口名簿影本！
        msg += (validateMsg['uceFormFileUploadValue'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;

        //B,C
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $AllowanceDate == '') {//津貼起算日為必填！
        msg += (validateMsg['dtpAllowanceDateValue'] + '\n');
        result = false;
        $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $AllowanceDate < '2022/05/01') {//津貼起算日不得小於2022/05/01！ 2024 test
        msg += (validateMsg['dtpAllowanceDateError1Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $AllowanceDate < '2022/05/01') {//新生兒已逾60天申請，津貼起算日應於當月1日後起算！ 2024 test
        msg += (validateMsg['dtpAllowanceDateError2Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $Allowance == '') {//建議補助金額為必填！
        msg += (validateMsg['txtAllowanceError1Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && isNaN($Allowance)) {//建議補助金額只允許輸入數字！ 2024 test
        msg += (validateMsg['txtAllowanceError2Value'] + '\n');
        result = false;
        $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }
    //new Date($AllowanceDate).getMonth()+2
    //$ApplyDate

    if (msg != '') alert(msg);

    return result;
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

function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

//初始化
function init() {

    ////控制RadioButton-退件鎖定
    //if (agent.urlParams.pid == undefined && agent.urlParams.tid == undefined) {//發單、暫存解鎖
    //    disabledType = false;
    //}
    //else if (['E'].some(value => $('#hidBpStation').val() == value)) {//特殊關卡解鎖
    //    disabledType_E = false;
    //}

    //載入表單資料
    if (agent.FormTablesByName['FRM214'].Rows.length > 0) {


    }

    if (YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00281') {
        alert(validateMsg['txtChildIDValue'] + '\n')
    }



    //agent.findGridFromTableName('', 'FRM214_D1').clearBlocks();
    //if (agent.findGridFromTableName('', 'FRM118_D1') != undefined) agent.findGridFromTableName('', 'FRM118_D1').clearBlocks();
    var APIPostData = { CoCode: YZSoft.LoginUser.CoCode, ApplyEmpNo: YZSoft.LoginUser.Account };
    var dbData = TOPCO.ajax('../../Handlers/eForm214.ashx?method=GetActuallyHireDate', APIPostData);
    if (dbData.length > 0) {
        var ActuallyHireDate = dbData[0]['ACTUALLYHIREDATE'];
        var DClass = dbData[0]['DCLASS'];
        $('#hidActuallyHireDate').val(ActuallyHireDate);
    }
}

//明細表-新增
function addD1Row() {
    var $ChildName = $('#txtChildName input').val();
    var $ChildID = $('#txtChildID input').val();
    var $ChildBirthday = $('#dtpChildBirthday input').val();
    var $AllowanceDate = $('#dtpAllowanceDate input').val();
    var $Allowance = $('#txtAllowance input').val();
    if (validationV2()) {
        var grid = agent.findGridFromTableName('', 'FRM214_D1');//取得BPM明細物件
        grid.appendBlock(0);//增加1行明細
        var $trCount = $($('tr[name=trD1]')).length;
        var targetID = $($('tr[name=trD1]')[$trCount - 1]);

        $(targetID).find('#lblChildName span').text($ChildName);
        $(targetID).find('#lblChildID span').text($ChildID);
        $(targetID).find('#lblChildBirthday span').text(formatInputDate(new Date($ChildBirthday)));
        $(targetID).find('#lblAllowanceDate span').text(formatInputDate(new Date($AllowanceDate)));
        $(targetID).find('#lblAllowance span').text($Allowance);
        //清除輸入資料
        $('#txtChildName input').val('');
        $('#txtChildID input').val('');
        $('#dtpChildBirthday input').val('');
        $('#dtpAllowanceDate input').val('');
        $('#txtAllowance input').val('');
    }

    //$('#btnAdd')[$trCount].addClass('d-none');

    //if ($trCount > 1) {
    //    $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    //} else {
    //    $('#tableD1').find('td[name="divGno"]').addClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    //}

    //$("div[id=txtAsNo] ").find('input').last().prop('disabled', true);
    //$("div[id=txtAsNo] ").last().addClass('bg-light');
    //if ($('#ddlApplyType option:selected').val() == '5') $('#tableD1').find('div[name="divNewKeepUser"]').removeClass('d-none');
    //initAutocomplete();
    //$('#txtLeeamt input').on('blur', function () {
    //    checkLeeamt(this);
    //})


    //for (var i = 1; i < $trCount; i++) {// 1為編輯模式，大於1為唯讀模式
    //    var targetID = $($('tr[name=trD1]')[i]);
    //    //console.log($(targetID).find('#txtChildName input').val());
    //    //console.log($(targetID).find('#txtChildID input').val());
    //    //console.log($(targetID).find('#dtpChildBirthday input').val());
    //    //console.log($(targetID).find('#dtpAllowanceDate input').val());
    //    //console.log($(targetID).find('#txtAllowance input').val());
    //}
}

//明細表-刪除
var delCount = 0;//紀錄目前刪除數量
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM214_D1');
    grid.deleteBlocks(index - 1, 1);
    delCount++;
    //var gonCount = agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom();

    //if (agent.findGridFromTableName('', 'FRM022_D1').getBlockCountDom() == '1') {//UI控制
    //    $('#tableD1').find('td[name="divGno"]').addClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').addClass('d-none');
    //} else {
    //    $('#tableD1').find('td[name="divGno"]').removeClass('d-none');
    //    $('#tableD1').find('td[name="divDel"]').removeClass('d-none');
    //}
}

// 驗證台灣身份證
function ValidateID(ID) {
    if (ID == "") {
        return false;
    }

    num = ID;
    num = num.toLowerCase();
    patten = /^[a-z][1289][0-9]{8}$/;

    if (patten.test(num)) {
        h = "abcdefghjklmnpqrstuvxywzio";
        x = 10 + h.indexOf(num.substring(0, 1));
        chksum = (x - (x % 10)) / 10 + (x % 10) * 9;
        for (i = 1; i < 9; i++) {
            chksum += num.substring(i, i + 1) * (9 - i);
        }

        chksum = (10 - chksum % 10) % 10;

        if (chksum == num.substring(9, 10)) {
            return true;
        }
    }

    return false;
}

//計算兒童歲數的JS函式
function getChildAge(date1, date2) {
    const date1utc = Date.UTC(date1.getFullYear(), date1.getMonth(), date1.getDate());
    const date2utc = Date.UTC(date2.getFullYear(), date2.getMonth(), date2.getDate());
    day = 1000 * 60 * 60 * 24;
    var differenceDay = (date2utc - date1utc) / day;
    console.log(differenceDay / 365);
    return differenceDay / 365;
}

function checkDate(date1, date2) {
    const date1utc = Date.UTC(date1.getFullYear(), date1.getMonth(), date1.getDate());
    const date2utc = Date.UTC(date2.getFullYear(), date2.getMonth(), date2.getDate());
    day = 1000 * 60 * 60 * 24;
    var differenceDay = (date2utc - date1utc) / day;
    console.log(differenceDay / 365);
    return differenceDay / 365;
}


//function setValueDetail(dbType, dbRow, i) {
//    var targetID = $($('tr[name=trD1]')[i]);
//}