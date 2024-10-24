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
    debugger;
    TimeUpdate(data);
    RadioUpdate(data);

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
   
    return true;
}
function approveDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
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

    var result = true;
    var msg = '';
    var frm130 = data['FormData']['FRM130'];
    $("div[id=lblAssignEmpNoTitle]").removeClass('font-red');
    $("div[id=lblEvalExpTitle]").removeClass('font-red');
    $("div[id=lblDataSubmitExpTitle]").removeClass('font-red');
    $("div[id=lblEvalResultExpTitle]").removeClass('font-red');

    if (bpStation == "C") {
        if (frm130['AssignEmpNo'] == '' || frm130['AssignEmpNo'].trim().length == 0) {
            msg += validateMsg['NoAssignEmpNoValue'] + '\n';
            $("div[id=lblAssignEmpNoTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "D") {
        if (frm130['EvalExp'] == '' || frm130['EvalExp'].trim().length == 0) {
            msg += validateMsg['NoEvalExpValue'] + '\n';
            $("div[id=lblEvalExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "E") {
        if (frm130['DataSubmitExp'] == '' || frm130['DataSubmitExp'].trim().length == 0) {
            msg += validateMsg['NoDataSubmitExpValue'] + '\n';
            $("div[id=lblDataSubmitExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "G") {
        if (frm130['EvalResultExp'] == '' || frm130['EvalResultExp'].trim().length == 0) {
            msg += validateMsg['NoEvalResultExpValue'] + '\n';
            $("div[id=lblEvalResultExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }

    return result;
}
function EvalCateChange(val, str, el) {
    return $("#ddlEvalCate").find('select option:selected').text();
}
function ProductAttributeChange(val, str, el) {
    return $("#ddlProductAttribute").find('select option:selected').text();
}

function ApplyShowUI() {
    debugger;
    var now = new Date();
    var Today = formatInputDate(now);
    //for (var i = 1; i <= 2; i++) {
    //    $("input[name='rdoArea" + i.toString() + "']").next().removeAttr('for');
    //    $("input[name='rdoArea" + i.toString() + "']").next().removeAttr('id');
    //}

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
    if (lblCocode[0].innerText.startsWith('T')) {
        $("#DeferNote").hide();
    }
}
function ApproveShowUI() {
    var bpStation = $("#hidBpStation").val();
    var Station = ['C', 'D', 'E', 'G'];
    var StationC = "C";
    var StationD = "D";
    var StationE = "E";
    var StationG = "G";
    var ReturnState = "";
    if (agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined && TOPCO.RecedeStep != '') {
        ReturnState = TOPCO.RecedeStep;//退件狀態(RecedeStep呈現關卡名稱)
    }

    if (bpStation == "0" || bpStation == "FINISH") {//歸檔//FINISH
        bpStation = "Z";
    }
    
    if (bpStation != StationC) {        
        $("span[id=caseCstar]").hide();
        if (ReturnState == '') {
            $("#atcAssignEmpNo").hide();
            if (bpStation < StationC) {//非退件及小於C關卡不顯示C關卡欄位
                $("div[id=CaseC]").hide();
            }
        }
        else {
            $("#lblAssignEmpName").hide();//不管退件或非退件~C關卡都是呈現編輯狀態
            $('#atcAssignEmpNo input').attr('disabled', true);
        }
    }
    else {      
            $("#lblAssignEmpName").hide();//不管退件或非退件~C關卡都是呈現編輯狀態   
    }

    if (bpStation != StationD) {       
        $("span[id=caseDstar]").hide();
        if (ReturnState == '') {
            $("#txtEvalExp").hide();
            if (bpStation < StationD) {//非退件及小於D關卡不顯示D關卡欄位
                $("div[id=CaseD]").hide();
            }
        }
        else {
            $("div[id=uctEvalExp_lblData]").hide();//不管退件或非退件~D關卡都是呈現編輯狀態
            $('#txtEvalExp textarea').attr('disabled', true);
        }
    }
    else {
        $("div[id=uctEvalExp_lblData]").hide();//不管退件或非退件~D關卡都是呈現編輯狀態
    }

    if (bpStation != StationE) {      
        $("span[id=caseEstar]").hide();
        if (ReturnState == '') {
            $("#txtDataSubmitExp").hide();
            if (bpStation < StationE) {//非退件及小於E關卡不顯示E關卡欄位
                $("div[id=CaseE]").hide();
            }
        }
        else {
            $("div[id=uctDataSubmitExp_lblData]").hide();//不管退件或非退件~E關卡都是呈現編輯狀態
            $('#txtDataSubmitExp textarea').attr('disabled', true);
        }
    }
    else {
        $("div[id=uctDataSubmitExp_lblData]").hide();//不管退件或非退件~E關卡都是呈現編輯狀態
    }

    if (bpStation != StationG) {       
        $("span[id=caseGstar]").hide();
        if (ReturnState == '') {
            $("#txtEvalResultExp").hide();
            if (bpStation < StationG) {//非退件及小於G關卡不顯示G關卡欄位
                $("div[id=CaseG]").hide();
            }
        }
        else {
            $("div[id=uctEvalResultExp_lblData]").hide();//不管退件或非退件~G關卡都是呈現編輯狀態
            $('#txtEvalResultExp textarea').attr('disabled', true);
        }
    }
    else {
        $("div[id=uctEvalResultExp_lblData]").hide();//不管退件或非退件~G關卡都是呈現編輯狀態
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
    debugger;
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
    debugger;
    var empno = $("#hidempno input").val();
    if (empno != null) {
        if ($("#tableD1 td:contains('" + empno + "')").length > 0) {
            alert(validateMsg["RepeatValue"]);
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
        CalNumberOfPeople();//計算受訓總人數
        calSubsidy();
    }
   
}
function delD1Row(obj) {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    grid.deleteBlocks(index - 1, 1);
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

    lblCocode[count].innerText = classData.cocode;
    lblEmpno[count].innerText = classData.empno;
    lblEmpname[count].innerText = classData.empname;
    lblDeptno[count].innerText = classData.deptno;
    lblDeptname[count].innerText = classData.deptname;
}

function AreaChange() {
    debugger;
    //if (val == '') {
    //    $("#hidArea input").val('');
    //    return;
    //}
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoArea2']").prop('checked', false);
                $("#hidArea input").val('1');
            }
            if (i == 2) {
                $("input[name='rdoArea1']").prop('checked', false);
                $("#hidArea input").val('2');
            }
        }
    }

}
function CalNumberOfPeople() {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var count = grid.Blocks.length;
    $("#lblTempTotalEmpno span")[0].innerText = count.toString() + " " + validateMsg['NumberOfPeopleValue'];
    $("#hidTotalEmpno input").val(count.toString());
}
function ClassAmtChange(val, str, el) {
    debugger;
    calSubsidy();
}
function calSubsidy() {
    debugger;
    if ($("#txtClassAmt input").val() != '') {
        var realval = Number($("#txtClassAmt input").val());
        if (isNaN(realval) == true || realval < 0 ) {          
            alert(validateMsg['NanValue'] + '\n');                  
            $("#txtClassAmt input").val('');
            $("#lblSubsidy span")[0].innerText = '';
            return;
        }
        if (realval > 9999999999) {
            alert(validateMsg['MaxValue'] + '\n');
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
function RadioUpdate(data) {
    if ($("#rdoArea1").prop("checked")) {
        data.FormData.FRM130.Area = '1';
    }
    if ($("#rdoArea2").prop("checked")) {
        data.FormData.FRM130.Area = '2';
    }  
}