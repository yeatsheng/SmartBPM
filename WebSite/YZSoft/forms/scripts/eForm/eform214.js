function applyDoTransaction(data, action) {
    var frm214 = data['FormData']['FRM214'];
    var frm214_D1 = data['FormData']['FRM214_D1'];

    TOPCO.tempData = data;

    //將要寫入的資料補充進去

    if ([''].some(value => $('#hidBpStation').val() == value)) {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#hidFormName').val() + '-' + data['FormData']['APP_EFORM_COMMON'].CoAbbv + ' ' + data['FormData']['APP_EFORM_COMMON'].ApplyEmpName);
        TOPCO.setFormValue('FRM214', 'ActuallyHireDate', $('#hidActuallyHireDate').val());

        for (var i = 0; i < frm214_D1.length; i++) {
            data['FormData']['FRM214_D1'][i].ChildBirthday = $('#tableD1').find('tr #lblChildBirthday:eq(' + i + ') span').text();
        }
    } else if (['B'].some(value => $('#hidBpStation').val() == value)) {//預設值為“N”；若兒童資料明細中的任一建議補助金額不等於5000，則值為“Y”
        TOPCO.setFormValue('FRM214', 'IsToG', 'N');
        var Allowance = frm214_D1.filter(function (item) { return item.Allowance !== '' && item.Allowance != null && item.Allowance > 5000; }) //排除全部空白與null
        if (Allowance.length > 0) TOPCO.setFormValue('FRM214', 'IsToG', 'Y');
    } else if (['G'].some(value => $('#hidBpStation').val() == value)) {//預設值為“N”；若該關卡意見欄位有填寫內容，則值為“Y”
        TOPCO.setFormValue('FRM214', 'IsToC', 'N');
        if ($('#uceFormComment_txtComment').val() != '') TOPCO.setFormValue('FRM214', 'IsToC', 'Y');
    }

    if (!validation(data)) return false


    //取得到職日後已發過的表單資料SQL語法
    if ([''].some(value => $('#hidBpStation').val() == value)) {
        var formState = 'apply';
        var formInstID = '';
        if (TOPCO.RecedeStep != '') {
            formState = 'reject';
            if (agent.FormTablesByName['FRM214'].Rows[0].FormInstID != null) formInstID = agent.FormTablesByName['FRM214'].Rows[0].FormInstID;
            TOPCO.setFormValue('FRM214', 'BPMFormState', formState);
            TOPCO.setFormValue('FRM214', 'FormInstID', formInstID);

        }
        var resultApproveData = TOPCO.ajax('../../Handlers/eForm214.ashx?method=GetActuallyHireDateSendForm', data['FormData']);

        if (resultApproveData != null && resultApproveData.length > 0) {
            var ChildNameList = '';
            ChildNameList = $.map(resultApproveData, function (item) { return item.ChildName }).join();
            alert(ChildNameList + validateMsg['D1ApprovedValue'] + '\n'); return false;
        }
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
//檢核
function validation(data) {
    var msg = '';
    var result = true;
    //初始化
    var frm214_D1 = data['FormData']['FRM214_D1'];
    var $frm214_D1Count = frm214_D1.length;

    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildBirthdayTitle]").find('span').removeClass('font-red');

    $("div[id=lblAllowanceDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblAllowanceTitle]").find('span').removeClass('font-red');
    $('#divFormFileUpload .Title').removeClass('font-red');
    var files = TOPCO.getUploadFiles().map(function (file) {
        return file.fileid;
    });

    if ([''].some(value => $('#hidBpStation').val() == value) && $frm214_D1Count == 0) {//請新增需申請的兒童資料！
        msg += (validateMsg['D1NullValue'] + '\n');
        result = false;
        if (msg != '') alert(msg);
        return result;
    } else if (validationD1(data) != '') {//檢核資產細目
        result = false;
        alert(validationD1(data));
        return result;
    } else if ([''].some(value => $('#hidBpStation').val() == value) && files.length == 0) {//請附件提供戶口名簿影本！
        msg += (validateMsg['uceFormFileUploadValue'] + '\n');
        result = false;
        $('#divFormFileUpload .Title').addClass('font-red');
        if (msg != '') alert(msg);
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
    var frm214_D1 = data['FormData']['FRM214_D1'];


    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildBirthdayTitle]").find('span').removeClass('font-red');

    $("div[id=lblAllowanceDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblAllowanceTitle]").find('span').removeClass('font-red');
    $('#divFormFileUpload .Title').removeClass('font-red');

    for (var i = 0; i < frm214_D1.length; i++) {
        var $ChildName = '', $ChildID = '', $ChildBirthday = '', $AllowanceDate = '', $Allowance = '', $ApplyDate = '';

        if ([''].some(value => $('#hidBpStation').val() == value)) {
            $ChildName = frm214_D1[i]['ChildName'];
            $ChildID = frm214_D1[i]['ChildID'].replace("/^\s+|\s+$/gm", '');
            $ChildBirthday = frm214_D1[i]['ChildBirthday'].replace("/^\s+|\s+$/gm", '');
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value)) {
            $AllowanceDate = frm214_D1[i]['AllowanceDate'];
            $Allowance = frm214_D1[i]['Allowance'];
            $ChildBirthday = frm214_D1[i]['ChildBirthday'].replace("/^\s+|\s+$/gm", '');
            $ApplyDate = data['FormData']['APP_EFORM_COMMON'].ApplyDate
        }
        var $maxChildBirthday = getMaxChildBirthday($ChildBirthday);
        var $nowDate = new Date();
        var $minMonthDay = $nowDate.getFullYear() + '/' + ($nowDate.getMonth() + 1) + '/' + '1';

        if ([''].some(value => $('#hidBpStation').val() == value) && $ChildName == '') {//兒童姓名為必填！
            msg += (validateMsg['txtChildNameValue'] + '\n');
            $("div[id=lblChildNameTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;

        } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildID == '') {//身分證字號為必填！
            msg += (validateMsg['txtChildIDValue'] + '\n');
            $("div[id=lblChildIDTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && !ValidateID($ChildID)) {//驗證台灣身分證字號 2024 test
            msg += (validateMsg['txtChildIDErrorValue'] + '\n');
            $("div[id=lblChildIDTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && $ChildBirthday == '') {//出生年月日為必填！
            msg += (validateMsg['dtpChildBirthdayValue'] + '\n');
            $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if ([''].some(value => $('#hidBpStation').val() == value) && getChildAge(ConvertYYYYMMDD($ChildBirthday), ConvertYYYYMMDD(new Date())) > 6) {//兒童歲數未符合未滿6歲資格！ 2024 test 需確認<0的部分
            msg += (validateMsg['ChildAgeErrorValue'] + '\n');
            $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $AllowanceDate == '') {//津貼起算日為必填！
            msg += (validateMsg['dtpAllowanceDateValue'] + '\n');
            $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && (getCompareDate(ConvertYYYYMMDD($AllowanceDate), ConvertYYYYMMDD('2022/05/01')))) {//津貼起算日不得小於2022/05/01！ 2024 test
            msg += (validateMsg['dtpAllowanceDateError1Value'] + '\n');
            $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) &&
            getCompareDate(ConvertYYYYMMDD($maxChildBirthday), ConvertYYYYMMDD($ApplyDate)//+2birthday< appplyDate 	兒童出生日+2個月小於申請日
            ) &&
            getCompareDate(ConvertYYYYMMDD($AllowanceDate), ConvertYYYYMMDD($minMonthDay))//津貼起算日小於當月1號
        ) {//新生兒已逾60天申請，津貼起算日應於當月1日後起算！ 2024 test
            msg += (validateMsg['dtpAllowanceDateError2Value'] + '\n');
            $("div[id=lblAllowanceDateTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && $Allowance == '') {//建議補助金額為必填！
            msg += (validateMsg['txtAllowanceError1Value'] + '\n');
            $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        } else if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && isNaN($Allowance)) {//建議補助金額只允許輸入數字！ 2024 test
            msg += (validateMsg['txtAllowanceError2Value'] + '\n');
            $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
            if (msg != '') return msg;
        }
    }
    return msg;
}

//新增D1檢核
function validationByAddD1Row(data) {
    var msg = '';
    var result = true;
    $("div[id=lblChildNameTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildIDTitle]").find('span').removeClass('font-red');
    $("div[id=lblChildBirthdayTitle]").find('span').removeClass('font-red');

    var $ChildName = '', $ChildID = '', $ChildBirthday = '', $AllowanceDate = '', $Allowance = '';

    if (data == null && [''].some(value => $('#hidBpStation').val() == value)) {
        $ChildName = $('#txtChildName input').val();
        $ChildID = $('#txtChildID input').val().replace("/^\s+|\s+$/gm", '');
        $ChildBirthday = $('#dtpChildBirthday input').val().replace("/^\s+|\s+$/gm", '');

    } else if (data == null && ['B', 'C'].some(value => $('#hidBpStation').val() == value)) {
        $AllowanceDate = $('#dtpAllowanceDate input').val();
        $Allowance = $('#txtAllowance input').val();
    }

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
    } else if ([''].some(value => $('#hidBpStation').val() == value) && !ValidateID($ChildID)) {//驗證台灣身分證字號 2024 test
        msg += (validateMsg['txtChildIDErrorValue'] + '\n');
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
    } else if ([''].some(value => $('#hidBpStation').val() == value) && getChildAge(ConvertYYYYMMDD($ChildBirthday), ConvertYYYYMMDD(new Date())) > 6) {//兒童歲數未符合未滿6歲資格！ 2024 test 需確認<0的部分
        msg += (validateMsg['ChildAgeErrorValue'] + '\n');
        result = false;
        $("div[id=lblChildBirthdayTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        return result;
    }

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



function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}

//初始化
function init() {
    if ([''].some(value => $('#hidBpStation').val() == value)) {

        if (YZSoft.LoginUser.CoCode == 'A' && YZSoft.LoginUser.DeptNo == '00281') {
            console.log(validateMsg['PermissionsError1Value']);//棒球隊請洽人事處理！
            TOPCO.OrigAlert(validateMsg['PermissionsError1Value']);//棒球隊請洽人事處理！
            window.open('', '_self').close();
            window.close();
        } else {
            var APIPostData = { CoCode: YZSoft.LoginUser.CoCode, ApplyEmpNo: YZSoft.LoginUser.Account };
            var dbData = TOPCO.ajax('../../Handlers/eForm214.ashx?method=GetActuallyHireDate', APIPostData);
            if (dbData.length > 0) {
                var ActuallyHireDate = dbData[0]['ACTUALLYHIREDATE'];
                var DClass = dbData[0]['DCLASS'];
                $('#hidActuallyHireDate').val(ActuallyHireDate);//您申請資格未符合年資滿一年且4職等以上

                console.log('年資(天):' + getSeniority(ConvertYYYYMMDD(ActuallyHireDate), ConvertYYYYMMDD(new Date())))
                console.log('職等:' + DClass)
                console.log(ConvertYYYYMMDD(new Date()));
                if (!((getSeniority(ConvertYYYYMMDD(ActuallyHireDate), ConvertYYYYMMDD(new Date())) > 364) && (DClass >= 4))) {

                    console.log(validateMsg['PermissionsError2Value']);
                    TOPCO.OrigAlert(validateMsg['PermissionsError2Value']);//您申請資格未符合年資滿一年且4職等以上
                    window.open('', '_self').close();
                    window.close();
                }

            }
        }

    }
    //載入表單資料
    if (agent.FormTablesByName['FRM214_D1'].Rows.length > 0) {
        if (['B', 'C'].some(value => $('#hidBpStation').val() == value) && agent.FormTablesByName['FRM214_D1'].Rows[0].ChildBirthday != null && agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].ApplyDate != null) {
            var frm214_D1 = agent.FormTablesByName['FRM214_D1'];
            var $ApplyDate = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].ApplyDate;

            var $nowDate = new Date();
            var $minMonthDay = new Date($nowDate.getFullYear() + '/' + ($nowDate.getMonth() + 1) + '/' + '1');
            for (var i = 0; i < frm214_D1.Rows.length; i++) {
                if (frm214_D1.Rows[i].ChildBirthday != null) {
                    var $ChildBirthday = new Date(frm214_D1.Rows[i].ChildBirthday);
                    //	兒童出生日 + 2個月小於申請日時，預設為當月1日, 否則預設同出生年月日
                    $($('#dtpAllowanceDate input')[i]).val(formatInputDate($ChildBirthday));
                    if (getCompareDate(ConvertYYYYMMDD(getMaxChildBirthday($ChildBirthday)), ConvertYYYYMMDD($ApplyDate))) $($('#dtpAllowanceDate input')[i]).val(formatInputDate($minMonthDay));

                    //	B - 人事承辦關卡 / C - 人事承辦關卡：顯示可供輸入，TextBox，預設值為5,000
                    if (frm214_D1.Rows[i].Allowance != null && frm214_D1.Rows[i].Allowance == '') $($('#txtAllowance input')[i]).val(5000);
                }

            }
        }
    }
}

//明細表-新增
function addD1Row() {
    var $ChildName = $('#txtChildName input').val();
    var $ChildID = $('#txtChildID input').val();
    var $ChildBirthday = $('#dtpChildBirthday input').val();

    if (validationByAddD1Row()) {
        var grid = agent.findGridFromTableName('', 'FRM214_D1');//取得BPM明細物件
        grid.appendBlock(0);//增加1行明細
        var $trCount = $($('tr[name=trD1]')).length;
        var targetID = $($('tr[name=trD1]')[$trCount - 1]);
        $(targetID).find('#lblChildName span').text($ChildName);
        $(targetID).find('#lblChildID span').text($ChildID);
        if ($ChildBirthday != '') $(targetID).find('#lblChildBirthday span').text(formatInputDate(new Date($ChildBirthday)));
        //清除輸入資料
        $('#txtChildName input').val('');
        $('#txtChildID input').val('');
        $('#dtpChildBirthday input').val('');
    }
}

//明細表-刪除
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM214_D1');
    grid.deleteBlocks(index - 1, 1);
    //delCount++;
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

//計算年資的JS函式
function getSeniority(date1, date2) {
    const date1utc = Date.UTC(date1.getFullYear(), date1.getMonth(), date1.getDate());
    const date2utc = Date.UTC(date2.getFullYear(), date2.getMonth(), date2.getDate());
    day = 1000 * 60 * 60 * 24;
    var differenceDay = (date2utc - date1utc) / day;
    return differenceDay;// 365;
}

////格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
//轉換日期yyyyMMdd
//return yyyy/MM/dd Date
function ConvertYYYYMMDD(date) {
    date = new Date(date);
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return new Date(year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day));

}

//取得生日+2個月
function getMaxChildBirthday(date) {
    var d1 = new Date(date)
    const date1utc = Date.UTC(d1.getFullYear(), (d1.getMonth() + 2), d1.getDate());
    return date1utc;
}

//比較日期
function getCompareDate(date1, date2) {
    const date1utc = Date.UTC(date1.getFullYear(), date1.getMonth(), date1.getDate());
    const date2utc = Date.UTC(date2.getFullYear(), date2.getMonth(), date2.getDate());
    var result = false;
    if (date1utc < date2utc) result = true;
    return result;
}

//檢查建議補助金額
function checkAllowance(target) {
    var AllowanceList = $('tr[name="trD1"').find('#txtAllowance input');
    if (AllowanceList != null) {
        for (var i = 0; i < AllowanceList.length; i++) {
            if (isNaN($(AllowanceList[i]).val())) {
                alert(validateMsg['txtAllowanceError2Value'] + '\n');
                $("div[id=lblAllowanceTitle]").find('span').addClass('font-red');
                return;
            }
        }
    }
}