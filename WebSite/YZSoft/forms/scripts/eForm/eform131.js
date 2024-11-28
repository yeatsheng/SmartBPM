class Person {
    constructor(data) {
        this.cocode = data.cocode;
        this.empno = data.empno;
        this.empname = data.empname;
        this.deptno = data.deptno;
        this.deptname = data.deptname;
        this.Amt = data.Amt;
    }
}
function applyDoTransaction(data) {
    debugger;
    TrainAmtUpdate(data);
    AreaRadioUpdate(data);


    if (!validation(data)) return false;

    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm131.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM131', key, val);
        }
    }
    return true;
}
function approveDoTransaction(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();

   
    UpdateScore(data);
//    ClassAmtUpdate(data);
//    ClassAttributeRadioUpdate(data);
 //   if (!Confirm(data, bpStation)) return false;
    if (!validationApprove(data, bpStation)) return false;

    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm131.ashx?method=DoTransaction', data['FormData']);
    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM131', key, val);
        }
    }
    return true;
}
function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm130.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}
function validation(data) {
    var msg = '';
    var frm131 = data['FormData']['FRM131'];
    var TableTitle = $("label[id=lblTableTitle]");
    var ClassDateTitle = $("label[id=lblClassDateTitle]")
    var ClassEmpnoTitle = $("label[id=lblClassEmpnoTitle]");
    var TeacherTitle = $("label[id=lblTeacherTitle]"); 
    var UnitTitle = $("label[id=lblUnitTitle]");
    var AreaTitle = $("label[id=lblAreaTitle]")
    var AreaDescTitle = $("label[id=lblAreaDescTitle]");   
    var ClassAmtTitle = $("label[id=lblClassAmtTitle]");
    var ClassTimeTitle = $("label[id=lblClassTimeTitle]");
    var QuitScriptTitle = $("label[id=lblQuitScriptTitle]");
    TableTitle.removeClass('font-red');
    ClassDateTitle.removeClass('font-red');
    ClassEmpnoTitle.removeClass('font-red');
    TeacherTitle.removeClass('font-red');
    UnitTitle.removeClass('font-red');
    AreaTitle.removeClass('font-red');
    AreaDescTitle.removeClass('font-red');  
    ClassAmtTitle.removeClass('font-red');
    ClassTimeTitle.removeClass('font-red');
    QuitScriptTitle.removeClass('font-red');
    if (frm131['FormName'] == '' || frm131['FormName'].trim().length == 0 || frm131['FormUrl'] == '' || frm131['FormUrl'].trim().length == 0) {
        msg += validateMsg['NoTableValue'] + '\n';
        TableTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['SClassDate'] == '' || frm131['SClassDate'].trim().length == 0 || frm131['EClassDate'] == '' || frm131['EClassDate'].trim().length == 0) {
        msg += validateMsg['NoClassDateValue'] + '\n';
        ClassDateTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    var SClassDate = new Date(frm131['SClassDate']);
    var EClassDate = new Date(frm131['EClassDate']);
    SClassDate.setHours(0, 0, 0, 0);
    EClassDate.setHours(0, 0, 0, 0);
    if (Date.parse(frm131['SClassDate']).valueOf() > Date.parse(frm131['EClassDate']).valueOf()) {
        msg += validateMsg['DateLateValue'] + '\n';
        ClassDateTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['TotalEmpno'] == '' || frm131['TotalEmpno'] == '0' || frm131['TotalEmpno'].trim().length == 0) {
        msg += validateMsg['NoTotalEmpnoValue'] + '\n';
        ClassEmpnoTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['Teacher'] == '' || frm131['Teacher'].trim().length == 0) {
        msg += validateMsg['NoTeacherValue'] + '\n';
        TeacherTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['Unit'] == '' || frm131['Unit'].trim().length == 0) {
        msg += validateMsg['NoUnitValue'] + '\n';
        UnitTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['Area'] == '' || frm131['Area'].trim().length == 0) {
        msg += validateMsg['NoAreaValue'] + '\n';
        AreaTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['AreaDesc'] == '' || frm131['AreaDesc'].trim().length == 0) {
        msg += validateMsg['NoAreaDescValue'] + '\n';
        AreaDescTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['ClassAmt'] == '' || frm131['ClassAmt'].trim().length == 0) {
        msg += validateMsg['NoClassAmtValue'] + '\n';
        ClassAmtTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['ClassTime'] == '' || frm131['ClassTime'].trim().length == 0) {
        msg += validateMsg['NoClassTimeNumberValue'] + '\n';
        ClassTimeTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm131['QuitScript'] == '' || frm131['QuitScript'].trim().length == 0) {
        msg += validateMsg['NoQuitScriptValue'] + '\n';
        QuitScriptTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    return true;
}
function validationApprove(data, bpStation) {
    var msg = '';
    var frm131 = data['FormData']['FRM131'];
    $("label[id=lblScoreTitle]").removeClass('font-red');
    $("label[id=lblQuitScriptTitle]").removeClass('font-red');


    if (bpStation == "A" || bpStation == "C") {
        if (frm131['Score'] == '' || frm131['Score'].trim().length == 0) {
            msg += validateMsg['NoScoreValue'] + '\n';
            $("label[id=lblScoreTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }      
    }   
    if (bpStation == "FINISH") {
        if (frm131['BackDateFirst'] == '' || frm131['BackDateFirst'].trim().length == 0
            || frm131['BackDateSecond'] == '' || frm131['BackDateSecond'].trim().length == 0
            || frm131['BackPercentageFirst'] == '' || frm131['BackPercentageFirst'].trim().length == 0
            || frm131['BackPercentageSecond'] == '' || frm131['BackPercentageSecond'].trim().length == 0) {
            msg += validateMsg['NoQuitScriptValue'] + '\n';
            $("label[id=lblQuitScriptTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    return true;
}
function ApplyShowUI() {
    debugger;
    var now = new Date();
    var Today = formatInputDate(now);
    //教育訓練申請表
    if (!IsNullOrEmpty($("#hidFormUrl input").val())) {
        $('#ddlForm option[formurl="' + $("#hidFormUrl input").val() + '"]').prop('selected', true);
    }
    //訓練屬性
    $("#lblClassAttribute span")[0].innerText = validateMsg['ClassAttribute1Value'];
    if ($("#hidClassAttribute input").val() == "1") {
        $("#lblClassAttribute span")[0].innerText = validateMsg['ClassAttribute2Value'];
    }
    //上課日期
    if ($("#dtpSClassDate input").val() == "") {
        $("#dtpSClassDate input").val(Today);
    }
    if ($("#dtpEClassDate input").val() == "") {
        $("#dtpEClassDate input").val(Today);
    }
    //訓練地點
    if ($("#hidArea input").val() == "1") {
        $("#rdoArea1").prop('checked', true);
    }
    else if ($("#hidArea input").val() == "2") {
        $("#rdoArea2").prop('checked', true);
    }
    //實際受訓學員名單
    var grid = agent.findGridFromTableName('', 'FRM131_D1');
    var count = grid.Blocks.length;
    agent.findGridFromTableName('', 'FRM131_D1').clearBlocks();
    if (count >= 1 && grid.Blocks[0].Eles[1].getValue() != '') {
        
        var Aaron = new Person({
            cocode: $("#uceFormApplyInfoHR_hidCoCode input").val(),
            empno: $("#uceFormApplyInfoHR_hidXUser input").val(),
            empname: $("#uceFormApplyInfoHR_hidXUserName input").val(),
            deptno: $("#uceFormApplyInfoHR_hidApplyDeptNO input").val(),
            deptname: $("#uceFormApplyInfoHR_divSignleDept span")[0].innerText
        });
        AddD1Data(Aaron);
    }
    //計算受訓總人數
    CalNumberOfPeople();
    //注意事項
    IsShowDeferNote();

    if (TOPCO.RecedeStep != '') {//針對退件
        $("a[name='DelD1Link']").removeAttr('onclick');       
    }
}
function ApproveShowUI() {
    var bpStation = $("#hidBpStation").val();
    $("#CaseFinish").hide();
    $("#lblAttach").attr("href", $("#hidFormUrl input").val());
    $("#lblAttach").text($("#hidFormName input").val());
    $("#lblClassAttribute span")[0].innerText = validateMsg['ClassAttribute1Value'];
    if ($("#hidClassAttribute input").val() == "1") {
        $("#lblClassAttribute span")[0].innerText = validateMsg['ClassAttribute1Value'];
    }
    var SClassDateTemp = new Date(agent.FormTablesByName.FRM131.Rows[0].SClassDate);
    var SClassDate = formatInputDate(SClassDateTemp);
    $("div[id=lblSClassDate]").find('span')[0].innerText = SClassDate;
    var EClassDateTemp = new Date(agent.FormTablesByName.FRM131.Rows[0].EClassDate);
    var EClassDate = formatInputDate(EClassDateTemp);
    $("div[id=lblEClassDate]").find('span')[0].innerText = EClassDate;

    $("#lblTempTotalEmpno span")[0].innerText = $("#hidTotalEmpno input").val() + " " + validateMsg['NumberOfPeopleValue'];
    if ($("#hidArea input").val() == "1") {
        $("#rdoArea1").prop('checked', true);
    }
    else if ($("#hidArea input").val() == "2") {
        $("#rdoArea2").prop('checked', true);
    }
    var d1length = agent.FormTablesByName.FRM131_D1.Rows.length;
    for (var i = 0; i < d1length; i++) {
        $("div[name='lblTrainAmt']").find('span')[i].innerText = numeral(agent.FormTablesByName.FRM131.Rows[0].Subsidy).format('0,0');
    }
    $("#lblClassAmt span")[0].innerText = numeral($("#lblClassAmt span")[0].innerText).format('0,0');
    $("#lblSubsidy span")[0].innerText = numeral($("#lblSubsidy span")[0].innerText).format('0,0');

    if (bpStation == 'A' || bpStation == 'C') {
        $("#ScoreStar").removeClass('d-none');
        $("div[name ='CaseAC']").removeClass('d-none');
        $("div[name ='CaseOther']").addClass('d-none');
    }
    if (bpStation == '' || bpStation == 'Finish') {
        $("#CaseFinish").show();
    }
    if (bpStation == 'Finish') {     
        if ($("#hidClassType input").val() == '1') {//一般短期外訓
            let ThreeMonth = addMonths($("#lblEClassDate span")[0].innerText, 3);
            let SixMonth = addMonths($("#lblEClassDate span")[0].innerText, 6);
            $("#dtpBackDateFirst input").val(formatInputDate(ThreeMonth));
            $("#dtpBackDateSecond input").val(formatInputDate(SixMonth));
            $("#txtBackPercentageFirst input").val('100');
            $("#txtBackPercentageSecond input").val('50');
        }
    }
    IsShowDeferNote();
    //var bpStation = $("#hidBpStation").val();
    //if ($("#hidArea input").val() == "1") {
    //    $("#rdoArea1").prop('checked', true);
    //}
    //else if ($("#hidArea input").val() == "2") {
    //    $("#rdoArea2").prop('checked', true);
    //}
   
    //$("#lblTempTotalEmpno span")[0].innerText = $("#hidTotalEmpno input").val() + " " + validateMsg['NumberOfPeopleValue'];

    //var d1length = agent.FormTablesByName.FRM131_D1.Rows.length;
    //for (var i = 0; i < d1length; i++) {
    //    $("div[name='lblTrainAmt']").find('span')[i].innerText = agent.FormTablesByName.FRM131.Rows[0].Subsidy;
    //}
    //$("#lblClassAmt span")[0].innerText = numeral($("#lblClassAmt span")[0].innerText).format('0,0');
    //$("input[name='rdoClassAttribute']").removeAttr("disabled");

    //if (bpStation != 'G') {
    //    $("#lblClassAttributeTitle").prev()[0].innerText = '';
    //    $("#lblClassTypeTitle").prev()[0].innerText = '';
    //    $("#lblQuitScriptTitle").prev()[0].innerText = '';
    //    if ($("#hidClassAttribute input").val() == "0") {
    //        $("#rdoClassAttribute1").prop('checked', true);
    //    }
    //    else if ($("#hidClassAttribute input").val() == "1") {
    //        $("#rdoClassAttribute2").prop('checked', true);
    //    }
    //    $("input[name ='rdoClassAttribute']").attr("disabled", "disabled");
    //    $("div[name ='CaseG']").addClass('d-none');
    //    $("div[name ='CaseOther']").removeClass('d-none');
    //}
    //IsShowDeferNote();
    //ProcessQuitScript();
}
function IsShowDeferNote() {
    if ($("#uceFormApplyInfoHR_hidCoCode input").val().startsWith('T')) {
        $("#DeferNote").hide();
    }
}
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();
    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}

function atcUserTempValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).find('#hidcocode input').val(row.COCODE);
        $($this).find('#hidempno input').val(row.EMPNO);
        $($this).find('#hidempnamec input').val(row.EMPNAMEC);
        $($this).find('#hiddeptno input').val(row.DEPTNO);
        $($this).find('#hiddeptabbv input').val(row.DEPTABBV);
    } else {
        $($this).find('#hidcocode input').val('');
        $($this).find('#hidempno input').val('');
        $($this).find('#hidempnamec input').val('');
        $($this).find('#hiddeptno input').val('');
        $($this).find('#hiddeptabbv input').val('');
    }
}

function CalNumberOfPeople() {
    var grid = agent.findGridFromTableName('', 'FRM131_D1');
    var count = grid.Blocks.length;
    $("#lblTempTotalEmpno span")[0].innerText = count.toString() + " " + validateMsg['NumberOfPeopleValue'];
    $("#hidTotalEmpno input").val(count.toString());
}
function ClassAmtChange(val, str, el) {
    calSubsidy();
}
function calSubsidy() {
    if ($("#txtClassAmt input").val() != '') {
        var realval = Number($("#txtClassAmt input").val());
        if (isNaN(realval) == true || realval < 0 ) {          
            alert(validateMsg['NanNumberValue'] + '\n');                  
            $("#txtClassAmt input").val('');
            $("#lblSubsidy span")[0].innerText = '';
            return;
        }
        if (realval > 9999999999) {
            alert(validateMsg['MaxNumberValue'] + '\n');
            $("#txtClassAmt input").val('');
            $("#lblSubsidy span")[0].innerText = '';
        } 
    }
    var grid = agent.findGridFromTableName('', 'FRM131_D1');
    var count = grid.Blocks.length;
    var ClassAmt = $("#txtClassAmt input").val();
    $("#lblSubsidy span")[0].innerText = '';
    if (!IsNullOrEmpty(ClassAmt) && count > 0) {
        var Total = numeral(ClassAmt).divide(count);
        $("#lblSubsidy span")[0].innerText = Math.round(Total.value());
    }
    for (var i = 0; i < count; i++) {
       
        $("div[name='lblTrainAmt']").find('span')[i].innerText =$("#lblSubsidy span")[0].innerText;

    }
}
function IsNullOrEmpty(val) {
    if (val === null || val === undefined) return true;
    if ((val + '').length === 0) return true;
    return false;
}
function AreaRadioUpdate(data) {
    if ($("#rdoArea1").prop("checked")) {
        data.FormData.FRM131.Area = '1';
    }
    if ($("#rdoArea2").prop("checked")) {
        data.FormData.FRM131.Area = '2';
    }  
}
function ClassAttributeRadioUpdate(data) {
    if ($("#rdoClassAttribute1").prop("checked")) {
        data.FormData.FRM131.ClassAttribute = '0';
    }
    if ($("#rdoClassAttribute2").prop("checked")) {
        data.FormData.FRM131.ClassAttribute = '1';
    }
}
function ClassAmtUpdate(data) {
    data.FormData.FRM131.ClassAmt = numeral($("#lblClassAmt span")[0].innerText).value();
}
function ClassTypeChange(val, str, el) {
    ProcessQuitScript();
    $("#hidClassTypeDesc").removeClass('d-none');
    if (val != '5') {
        $("#hidClassTypeDesc").addClass('d-none');     
        $("#hidClassTypeDesc input").val($("#ddlClassType").find('select option:selected').text());
    }     
    return $("#ddlClassType").find('select option:selected').val();
}
function ProcessQuitScript() {
    if ($("#lblClassAmt span")[0].innerText == '0') {
        $("#txtQuitScript textarea")[0].value = validateMsg['FreeValue']; 
    }
    else {
        if ($("#ddlClassType").find('select option:selected').val() == '1') {
            let ThreeMonth = addMonths($("#lblEClassDate span")[0].innerText, 3);
            let SixMonth = addMonths($("#lblEClassDate span")[0].innerText, 6);
            let languageState = false;
            if (validateMsg['Pay100PValue'].includes("扣回")) {//中文語系
                languageState = true;
            }          
            $("#txtQuitScript textarea")[0].value = formatDate(ThreeMonth, languageState) + validateMsg['Pay100PValue'] + "\r\n" + formatDate(SixMonth, languageState) + validateMsg['Pay50PValue'];
        }
        else {
            $("#txtQuitScript textarea")[0].value = "";
        }
    }
}
function addMonths(date, months) {
    let DateTemp = new Date(date);
    let result = new Date(date);
    result.setMonth(result.getMonth() + months);
    if (result.getDate() < DateTemp.getDate()) {
        result.setDate(0);
    }
    return result;
}
function formatDate(date, languageState) {
    let year = date.getFullYear();
    let month = (date.getMonth() + 1).toString().padStart(2, '0'); 
    let day = date.getDate().toString().padStart(2, '0'); 
    if (languageState)
        return `${year}年${month}月${day}日`;
    return `${year}/${month}/${day} `;
}
function Confirm(data, bpStation) {
    if (bpStation == "FINISH") {
        var CocodeReminder = validateMsg['Reminders'];
        if (data['FormData']['APP_EFORM_COMMON']['Cocode'].startsWith('T')) {
            CocodeReminder = validateMsg['TReminders'];
        }
        var isConfirm = confirm(CocodeReminder);
        if (!isConfirm) return false;     
    }
    return true;
}
//載入教育訓練申請表相關資料
function FormIDValueChange(val, e, target) {
    debugger;
    var formid = $(target).parent().find('select option:selected').attr('value');
    if (formid != '') {
        var ClassDataInfo = {
            cocode: $("#uceFormHeader_hidCoCode input").val(),
            formid: formid
        };
        TOPCO.showLoading(true);
        var resultData = TOPCO.ajax('../../Handlers/eForm131.ashx?method=GetClassData', ClassDataInfo);
        TOPCO.showLoading(false);
        if (resultData['Table1'].length > 0) {
            //訓練屬性
            $("#hidClassAttribute input").val(resultData['Table1'][0]['ClassAttribute'].toString());
            $("#lblClassAttribute span")[0].innerText=validateMsg['ClassAttribute1Value'];
            if (resultData['Table1'][0]['ClassAttribute'].toString() == "1") {
                $("#lblClassAttribute span")[0].innerText=validateMsg['ClassAttribute2Value'];
            }
            //訓練類別

            $("#lblClassTypeDesc span")[0].innerText = resultData['Table1'][0]['ClassType'].toString();
            $("#lblClassName span")[0].innerText = resultData['Table1'][0]['ClassName'].toString();
            $("#hidTotalEmpno input").val(resultData['Table1'][0]['TotalEmpno'].toString());
            $("#lblTempTotalEmpno span")[0].innerText = resultData['Table1'][0]['TotalEmpno'].toString() + " " + validateMsg['NumberOfPeopleValue'];
            $("#txtTeacher input").val(resultData['Table1'][0]['Teacher'].toString());
            $("#txtUnit input").val(resultData['Table1'][0]['Unit'].toString());
            if (resultData['Table1'][0]['Area'].toString() == "1") {
                $("#rdoArea1").prop('checked', true);
            }
            else if (resultData['Table1'][0]['Area'].toString() == "2") {
                $("#rdoArea2").prop('checked', true);
            }
            $("#txtAreaDesc input").val(resultData['Table1'][0]['AreaDesc'].toString());
            $("#txtClassAmt input").val(resultData['Table1'][0]['ClassAmt'].toString());
            $("#lblSubsidy span")[0].innerText = resultData['Table1'][0]['Subsidy'].toString();
            $("#txtClassTime input").val(resultData['Table1'][0]['ClassTime'].toString());
            $("#txtQuitScript textarea").val(resultData['Table1'][0]['QuitScript'].toString());
            $("#lblScore span")[0].innerText = calScore(resultData['Table1'][0]['ClassTime'].toString());
        }
        if (resultData['Table2'].length > 0) {
            $('#tableTemp').find('tr').remove();//清除預設130D1資料
            agent.findGridFromTableName('', 'FRM131_D1').clearBlocks();//清除預設131D1資料
            for (var i = 0; i < resultData['Table2'].length; i++) {
                var Aaron = new Person({
                    cocode: IsNullOrEmpty(resultData['Table2'][i]['TrainCocode']) === true ? "" : resultData['Table2'][i]['TrainCocode'].toString(),
                    empno: IsNullOrEmpty(resultData['Table2'][i]['TrainEmpno']) === true ? "" : resultData['Table2'][i]['TrainEmpno'].toString(),
                    empname: IsNullOrEmpty(resultData['Table2'][i]['TrainEmpname']) === true ? "" : resultData['Table2'][i]['TrainEmpname'].toString(),
                    deptno: IsNullOrEmpty(resultData['Table2'][i]['TrainDeptno']) === true ? "" : resultData['Table2'][i]['TrainDeptno'].toString(),
                    deptname: IsNullOrEmpty(resultData['Table2'][i]['TrainDeptname']) === true ? "" : resultData['Table2'][i]['TrainDeptname'].toString(),
                    Amt: IsNullOrEmpty(resultData['Table2'][i]['TrainAmt']) === true ? "" : resultData['Table2'][i]['TrainAmt'].toString()
                });
                AddDetailsData(Aaron);
            }
        }
    }
    


    return $(target).parent().find('select option:selected').attr('value');
}
function FormNameValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').attr('FormName');
}
function FormUrlValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').attr('FormUrl');
}


function calScore(totalHours) {
    let quotient = Math.floor(totalHours/3);//商數
    let remainder = totalHours % 3;//餘數

    //計算學分
    let credits;
    if (quotient < 6 && remainder < 1) {
        credits = numeral(numeral(totalHours).divide(3)).format('0');
    } else if (quotient < 6 && remainder >= 1 && remainder < 3) {
        credits = numeral(numeral(numeral(totalHours).divide(3)).format('0')).add(0.5).value();
    } else {
        credits = 0;
    }
    if (numeral(credits).value() == '0') {
        return 0;
    }
    else {
        return numeral(credits).format('0.0');
    }
}

//使用人員名單列表新增人員
function addD1Row() {
    var empno = $("#hidempno input").val();
    var star = "";
    if (empno != null) {
        if ($("#tableD1 td:contains('" + empno + "')").length > 0) {
            alert(validateMsg["EmpnoExistsValue"]);
            return;
        }
        if (checkIfNewEntry($("#hidempno input").val())) {
            star = "*";
        }
        var User = new Person({
            cocode: $("#hidcocode input").val(),
            empno: $("#hidempno input").val(),
            empname: star+$("#hidempnamec input").val(),
            deptno: $("#hiddeptno input").val(),
            deptname: $("#hiddeptabbv input").val()
        });
        AddD1Data(User);
        CalNumberOfPeople();//計算受訓總人數
        calSubsidy();
    }

}
//使用人員名單列表移除人員
function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM131_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    grid.deleteBlocks(index - 1, 1);
    CalNumberOfPeople();//計算受訓總人數
    calSubsidy();
}
function AddDetailsData(Aaron) {
    AddTempData(Aaron);
    AddD1Data(Aaron);
}
function AddD1Data(classData) {
    var grid = agent.findGridFromTableName('', 'FRM131_D1');
    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length - 1;

    var lblCocode = $("div[name=lblTrainCocode] span");
    var lblEmpno = $("div[name=lblTrainEmpno] span");
    var lblEmpname = $("div[name=lblTrainEmpname] span");
    var lblDeptno = $("div[name=lblTrainDeptno] span");
    var lblDeptname = $("div[name=lblTrainDeptname] span");
    var lblAmt = $("div[name=lblTrainAmt] span");

    lblCocode[count].innerText = classData["cocode"];
    lblEmpno[count].innerText = classData["empno"];
    lblEmpname[count].innerText = classData["empname"];
    lblDeptno[count].innerText = classData["deptno"];
    lblDeptname[count].innerText = classData["deptname"];
    lblAmt[count].innerText = classData["Amt"];
}
function AddTempData(classData) {
    var newRow = $('<tr></tr>');
    newRow.append('<td>' + classData["cocode"] + '</td>');
    newRow.append('<td>' + classData["empno"] + '</td>');
    newRow.append('<td>' + classData["empname"] + '</td>');
    newRow.append('<td>' + classData["deptno"] + '</td>');
    newRow.append('<td>' + classData["deptname"] + '</td>');
    newRow.append('<td>' + classData["Amt"] + '</td>');
    $('#tableTemp').append(newRow);
}

function checkIfNewEntry(empno) {
   
    return !$('#tableTemp tr').filter(function () {
        return $(this).find('td').eq(1).text() === empno;
    }).length;
}

function TrainAmtUpdate(data) {
    var count = data.FormData.FRM131_D1.length;
    for (var i = 0; i < count; i++) {
        data.FormData.FRM131_D1[i].TrainAmt = numeral($("#lblSubsidy span")[0].innerText).value();
    }
}
function ScoreChange(val, str, el) {
    if ($("#txtScore input").val() != '') {
        var realval = Number($("#txtScore input").val());
        if (isNaN(realval) == true || realval < 0) {
            alert(validateMsg['NanNumberValue'] + '\n');
            $("#txtScore input").val('');
            return;
        }

        var original = numeral(realval).value();
        var parts = original.toString().split('.');
        var integerPart = parts[0].replace(/\D/g, ''); // 只保留整数部分数字
        var decimalPart = parts[1] ? parts[1].replace(/\D/g, '') : '';
        if (integerPart.length > 5 || decimalPart.length > 1 || integerPart.length + decimalPart.length > 5) {
            alert(validateMsg['MaxNumberValue'] + '\n');
            $("#txtScore input").val('');
            return;
        }
    }
}
function UpdateScore(data){
    var bpStation = $("#hidBpStation").val();
    if (bpStation == 'A' || bpStation == 'C') {
        if ($("#txtScore input").val() != '') {
            var formatted = numeral($("#txtScore input").val()).format('0.0');
            data.FormData.FRM131.Score = formatted;
        }
    }
}
function ClassTimeChange(val, str, el) {
    if ($("#txtClassTime input").val() != '') {
        var realval = Number($("#txtClassTime input").val());
        if (isNaN(realval) == true || realval < 0) {
            alert(validateMsg['NanClassTimeNumberValue'] + '\n');
            $("#txtClassTime input").val('');
            return;
        }
        $("#lblScore span")[0].innerText = calScore($("#txtClassTime input").val());
    }
}
