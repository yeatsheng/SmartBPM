class Person {
    constructor(data) {
        this.cocode = data.cocode;
        this.empno = data.empno;
        this.empname = data.empname;
        this.deptno = data.deptno;
        this.deptname = data.deptname;
    }
}
function applyDoTransaction(data) {   
    TimeUpdate(data);
    AreaRadioUpdate(data);
    debugger;
    var subsidy = numeral($("#lblSubsidy span")[0].innerText).value();
    if (isNaN(subsidy)) subsidy = 0;
    

    TrainAmtUpdate(data);

    if (!validation(data)) return false;
    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm130.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM130', key, val);
        }
    }

    TOPCO.setFormValue('FRM130', 'subsidy', subsidy);

    return true;
}
function approveDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    ClassAmtUpdate(data);
    ClassAttributeRadioUpdate(data);
    if (!Confirm(data, bpStation)) return false;
    if (!validationApprove(data, bpStation)) return false;
    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm130.ashx?method=DoTransaction', data['FormData']);
    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM130', key, val);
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
    var frm130 = data['FormData']['FRM130'];
    var ClassNameTitle = $("label[id=lblClassNameTitle]");
    var UnitTitle = $("label[id=lblUnitTitle]");
    var AreaTitle = $("label[id=lblAreaTitle]")
    var AreaDescTitle = $("label[id=lblAreaDescTitle]");
    var ClassDateTitle = $("label[id=lblClassDateTitle]")
    var ClassTimeTitle = $("label[id=lblClassTimeTitle]");
    var ClassTimeNumberTitle = $("label[id=lblClassTimeNumberTitle]");
    var TeacherTitle = $("label[id=lblTeacherTitle]");
    var ClassEmpnoTitle = $("label[id=lblClassEmpnoTitle]");
    var ClassAmtTitle = $("label[id=lblClassAmtTitle]");
    ClassNameTitle.removeClass('font-red');
    UnitTitle.removeClass('font-red');
    AreaTitle.removeClass('font-red');
    AreaDescTitle.removeClass('font-red');
    ClassDateTitle.removeClass('font-red');
    ClassTimeTitle.removeClass('font-red');
    ClassTimeNumberTitle.removeClass('font-red');
    TeacherTitle.removeClass('font-red');
    ClassEmpnoTitle.removeClass('font-red');
    ClassAmtTitle.removeClass('font-red');

    if (frm130['ClassName'] == '' || frm130['ClassName'].trim().length == 0) {
        msg += validateMsg['NoClassNameValue'] + '\n';
        ClassNameTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['Unit'] == '' || frm130['Unit'].trim().length == 0) {
        msg += validateMsg['NoUnitValue'] + '\n';
        UnitTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['Area'] == '' || frm130['Area'].trim().length == 0) {
        msg += validateMsg['NoAreaValue'] + '\n';
        AreaTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['AreaDesc'] == '' || frm130['AreaDesc'].trim().length == 0) {
        msg += validateMsg['NoAreaDescValue'] + '\n';
        AreaDescTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['SClassDate'] == '' || frm130['SClassDate'].trim().length == 0 || frm130['EClassDate'] == '' || frm130['EClassDate'].trim().length == 0) {
        msg += validateMsg['NoClassDateValue'] + '\n';
        ClassDateTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    var SClassDate = new Date(frm130['SClassDate']);
    var EClassDate = new Date(frm130['EClassDate']);
    SClassDate.setHours(0, 0, 0, 0);
    EClassDate.setHours(0, 0, 0, 0);
    if (Date.parse(frm130['SClassDate']).valueOf() > Date.parse(frm130['EClassDate']).valueOf()) {
        msg += validateMsg['DateLateValue'] + '\n';
        ClassDateTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['SClassTime'] == '' || frm130['SClassTime'].trim().length == 0 || frm130['EClassTime'] == '' || frm130['EClassTime'].trim().length == 0) {
        msg += validateMsg['NoClassTimeValue'] + '\n';
        ClassTimeTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (SClassDate.getTime() == EClassDate.getTime()) {//處理同一天不同時間的大小
        let STimeArr = frm130['SClassTime'].split(':');
        let ETimeArr = frm130['EClassTime'].split(':');
        SClassDate.setHours(STimeArr[0], STimeArr[1], 0, 0);
        EClassDate.setHours(ETimeArr[0], ETimeArr[1], 0, 0);
        if (SClassDate.getTime() >= EClassDate.getTime()) {
            msg += validateMsg['TimeLateValue'] + '\n';
            ClassTimeTitle.addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if (frm130['ClassTime'] == '' || frm130['ClassTime'].trim().length == 0) {
        msg += validateMsg['NoClassTimeNumberValue'] + '\n';
        ClassTimeNumberTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['Teacher'] == '' || frm130['Teacher'].trim().length == 0) {
        msg += validateMsg['NoTeacherValue'] + '\n';
        TeacherTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['TotalEmpno'] == '' || frm130['TotalEmpno'] == '0' || frm130['TotalEmpno'].trim().length == 0) {
        msg += validateMsg['NoTotalEmpnoValue'] + '\n';
        ClassEmpnoTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm130['ClassAmt'] == '' || frm130['ClassAmt'].trim().length == 0) {
        msg += validateMsg['NoClassAmtValue'] + '\n';
        ClassAmtTitle.addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    return true;
}
function validationApprove(data, bpStation) {
    var msg = '';
    var frm130 = data['FormData']['FRM130'];
    $("label[id=lblClassAttributeTitle]").removeClass('font-red');
    $("label[id=lblClassTypeTitle]").removeClass('font-red');
    $("label[id=lblQuitScriptTitle]").removeClass('font-red');

    if (bpStation == "G") {
        if (frm130['ClassAttribute'] == '' || frm130['ClassAttribute'].trim().length == 0) {
            msg += validateMsg['NoClassAttributeValue'] + '\n';
            $("label[id=lblClassAttributeTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm130['ClassType'] == '' || frm130['ClassType'].trim().length == 0 || (frm130['ClassType'] == '5' && frm130['ClassTypeDesc'] == '' )) {
            msg += validateMsg['NoClassTypeValue'] + '\n';
            $("label[id=lblClassTypeTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm130['QuitScript'] == '' || frm130['QuitScript'].trim().length == 0) {
            msg += validateMsg['NoQuitScriptValue'] + '\n';
            $("label[id=lblQuitScriptTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }   
    return true;
}
function ApplyShowUI() {
    var now = new Date();
    var Today = formatInputDate(now);

    if ($("#hidArea input").val() == "1") {
        $("#rdoArea1").prop('checked', true);
    }
    else if ($("#hidArea input").val() == "2") {
        $("#rdoArea2").prop('checked', true);
    }

    if ($("#dtpSClassDate input").val() == "") {
        $("#dtpSClassDate input").val(Today);
    }
    if ($("#dtpEClassDate input").val() == "") {
        $("#dtpEClassDate input").val(Today);
    }

    var SClassTime = agent.FormTablesByName.FRM130.Rows[0].SClassTime;
    if (typeof (SClassTime) != "undefined") {
        var SClassTimeTemp = SClassTime.split(":");
        var countH = $("#txt2STimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2STimeH select").get(0).options[i].text == SClassTimeTemp[0]) {
                $("#txt2STimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2STimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2STimeM select").get(0).options[i].text == SClassTimeTemp[1]) {
                $("#txt2STimeM select").get(0).options[i].selected = true;
            }
        }
    }
    var EClassTime = agent.FormTablesByName.FRM130.Rows[0].EClassTime;
    if (typeof (EClassTime) != "undefined") {
        var EClassTimeTemp = EClassTime.split(":");
        var countH = $("#txt2ETimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txt2ETimeH select").get(0).options[i].text == EClassTimeTemp[0]) {
                $("#txt2ETimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txt2ETimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txt2ETimeM select").get(0).options[i].text == EClassTimeTemp[1]) {
                $("#txt2ETimeM select").get(0).options[i].selected = true;
            }
        }
    }
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var count = grid.Blocks.length;
    if (count == 1 && grid.Blocks[0].Eles[1].getValue() == '') {
        agent.findGridFromTableName('', 'FRM130_D1').clearBlocks();
        var Aaron = new Person({
            cocode: $("#uceFormApplyInfoHR_hidCoCode input").val(),
            empno: $("#uceFormApplyInfoHR_hidXUser input").val(),
            empname: $("#uceFormApplyInfoHR_hidXUserName input").val(),
            deptno: $("#uceFormApplyInfoHR_hidApplyDeptNO input").val(),
            deptname: $("#uceFormApplyInfoHR_divSignleDept span")[0].innerText
        });
        AddD1Data(Aaron);
    }
    CalNumberOfPeople();//計算受訓總人數
    IsShowDeferNote();
    if (TOPCO.RecedeStep != '') {//針對退件
        $("a[name='DelD1Link']").removeAttr('onclick');
    }

    //小數點一位
    const input = $('#txtClassTime input');
    const val = parseFloat(input.val());
    if (!isNaN(val)) {
        input.val(val.toFixed(1));
    }
}
function ApproveShowUI() {
    var bpStation = $("#hidBpStation").val();
    if ($("#hidArea input").val() == "1") {
        $("#rdoArea1").prop('checked', true);
    }
    else if ($("#hidArea input").val() == "2") {
        $("#rdoArea2").prop('checked', true);
    }
    var SClassDateTemp = new Date(agent.FormTablesByName.FRM130.Rows[0].SClassDate);
    var SClassDate = formatInputDate(SClassDateTemp);
    $("div[id=lblSClassDate]").find('span')[0].innerText = SClassDate;
    var EClassDateTemp = new Date(agent.FormTablesByName.FRM130.Rows[0].EClassDate);
    var EClassDate = formatInputDate(EClassDateTemp);
    $("div[id=lblEClassDate]").find('span')[0].innerText = EClassDate;
    $("#lblTempTotalEmpno span")[0].innerText = $("#hidTotalEmpno input").val() + " " + validateMsg['NumberOfPeopleValue'];

    var d1length = agent.FormTablesByName.FRM130_D1.Rows.length;
    for (var i = 0; i < d1length; i++) {
        $("div[name='lblTrainAmt']").find('span')[i].innerText = numeral(agent.FormTablesByName.FRM130.Rows[0].Subsidy).format('0,0');
    }
    debugger;
    $("#lblClassAmt span")[0].innerText = numeral($("#lblClassAmt span")[0].innerText).format('0,0');
    $("#lblSubsidy span")[0].innerText = numeral($("#lblSubsidy span")[0].innerText).format('0,0');
    $("input[name='rdoClassAttribute']").removeAttr("disabled");
    if (bpStation == 'H') {
        $("div[name='CaseH_After']").hide();
    }

    if ($("#hidClassAttribute input").val() == "0") {
        $("#rdoClassAttribute1").prop('checked', true);
    }
    else if ($("#hidClassAttribute input").val() == "1") {
        $("#rdoClassAttribute2").prop('checked', true);
    }
    if (bpStation != 'G') {
        $("#lblClassAttributeTitle").prev()[0].innerText = '';//移除*
        $("#lblClassTypeTitle").prev()[0].innerText = '';//移除*
        $("#lblQuitScriptTitle").prev()[0].innerText = '';//移除*       
        $("input[name ='rdoClassAttribute']").attr("disabled", "disabled");
        $("div[name ='CaseG']").addClass('d-none');
        $("div[name ='CaseOther']").removeClass('d-none');
    }
    else {
        if ($("#hidClassType input").val() == '5') {
            $("#hidClassTypeDesc").removeClass('d-none');
        }
    }
    //小數點一位
    const span = $('#lblClassTime .yz-xform-field-label');
    const num = parseFloat(span.text());
    if (!isNaN(num)) {
        span.text(num.toFixed(1));
    }
    IsShowDeferNote();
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
function TimeUpdate(data) {
    var STime = "";
    var ETime = ""; 
    var txtSTimeH = $("#txt2STimeH").find('select option:selected').text();
    var txtSTimeM = $("#txt2STimeM").find('select option:selected').text();
    if (txtSTimeH != '' && txtSTimeM != '') {
        STime = txtSTimeH + ":" + txtSTimeM;
    }
    var txtETimeH = $("#txt2ETimeH").find('select option:selected').text();
    var txtETimeM = $("#txt2ETimeM").find('select option:selected').text();
    if (txtETimeH != '' && txtETimeM != '') {
        ETime = txtETimeH + ":" + txtETimeM;
    }
    data.FormData.FRM130.SClassTime = STime;
    data.FormData.FRM130.EClassTime = ETime;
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
//附加新增人員至使用人員名單列表
function addD1Row() {
    var empno = $("#hidempno input").val();
    if (empno != null) {
        if ($("#tableD1 td:contains('" + empno + "')").length > 0) {
            alert(validateMsg["EmpnoExistsValue"]);
            return;
        }     
        var User = new Person({
            cocode: $("#hidcocode input").val(),
            empno: $("#hidempno input").val(),
            empname: $("#hidempnamec input").val(),
            deptno: $("#hiddeptno input").val(),
            deptname: $("#hiddeptabbv input").val()
        });
        AddD1Data(User);
        $("#atcUserTemp").find('input').val('');
        $("#D1_UI").show();
        CalNumberOfPeople();//計算受訓總人數
        calSubsidy();
    }
   
}
function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    grid.deleteBlocks(index - 1, 1);
    var count = grid.Blocks.length;
    if (count < 1) {
        $("#D1_UI").hide();
    }
    debugger;
    CalNumberOfPeople();//計算受訓總人數
    calSubsidy();
}
function AddD1Data(classData) {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length - 1;

    var lblCocode = $("div[name=lblTrainCocode] span");
    var lblEmpno = $("div[name=lblTrainEmpno] span");
    var lblEmpname = $("div[name=lblTrainEmpname] span");
    var lblDeptno = $("div[name=lblTrainDeptno] span");
    var lblDeptname = $("div[name=lblTrainDeptname] span");
    var lblTrainAmt = $("div[name=lblTrainAmt] span");

    lblCocode[count].innerText = classData["cocode"];
    lblEmpno[count].innerText = classData["empno"];
    lblEmpname[count].innerText = classData["empname"];
    lblDeptno[count].innerText = classData["deptno"];
    lblDeptname[count].innerText = classData["deptname"];
    lblTrainAmt[count].innerText = '';
}
function CalNumberOfPeople() {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var count = grid.Blocks.length;
    $("#lblTempTotalEmpno span")[0].innerText = count.toString() + " " + validateMsg['NumberOfPeopleValue'];
    $("#hidTotalEmpno input").val(count.toString());
}
function ClassAmtChange(val, str, el) {
    calSubsidy();
}
function calSubsidy() {
    debugger;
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
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var count = grid.Blocks.length;
    var ClassAmt = $("#txtClassAmt input").val();
    $("#lblSubsidy span")[0].innerText = '';
    if (!IsNullOrEmpty(ClassAmt) && count > 0) {
        var Total = numeral(ClassAmt).divide(count);
        $("#lblSubsidy span")[0].innerText = Math.round(Total.value());
    }
}
function IsNullOrEmpty(val) {
    if (val === null || val === undefined) return true;
    if ((val + '').length === 0) return true;
    return false;
}
function AreaRadioUpdate(data) {
    if ($("#rdoArea1").prop("checked")) {
        data.FormData.FRM130.Area = '1';
    }
    if ($("#rdoArea2").prop("checked")) {
        data.FormData.FRM130.Area = '2';
    }  
}
function ClassAttributeRadioUpdate(data) {
    if ($("#rdoClassAttribute1").prop("checked")) {
        data.FormData.FRM130.ClassAttribute = '0';
    }
    if ($("#rdoClassAttribute2").prop("checked")) {
        data.FormData.FRM130.ClassAttribute = '1';
    }
}
function TrainAmtUpdate(data) {
    debugger;
    var count = data.FormData.FRM130_D1.length;
    for (var i = 0; i < count; i++) {
        data.FormData.FRM130_D1[i].TrainAmt = numeral($("#lblSubsidy span")[0].innerText).value();
    }    
}
function ClassAmtUpdate(data) {
    data.FormData.FRM130.ClassAmt = numeral($("#lblClassAmt span")[0].innerText).value();
}
function ClassTypeChange(val, str, el) {
    ProcessQuitScript();
    $("#hidClassTypeDesc").removeClass('d-none');
    $("#hidClassTypeDesc input").val('');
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
            let OneYear = addMonths($("#lblEClassDate span")[0].innerText, 12);
            let ThreeYears = addMonths($("#lblEClassDate span")[0].innerText, 36);
            let languageState = false;
            if (validateMsg['Pay100PValue'].includes("扣回")) {//中文語系
                languageState = true;
            }          
            $("#txtQuitScript textarea")[0].value = formatDate(OneYear, languageState) + validateMsg['Pay100PValue'] + "\r\n" + formatDate(ThreeYears, languageState) + validateMsg['Pay50PValue'];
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
function ClassTimeChange(val, str, el) {
    if ($("#txtClassTime input").val() != '') {
        var realval = Number($("#txtClassTime input").val());
        if (isNaN(realval) == true || realval < 0) {
            alert(validateMsg['NanClassTimeNumberValue'] + '\n');
            $("#txtClassTime input").val('');         
            return;
        }
    }
}
