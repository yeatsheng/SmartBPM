
function applyDoTransaction(data) {

    TimeUpdate();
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
    var result = true;
    var msg = '';
    var frm195 = data['FormData']['FRM130'];
    $("div[id=lblEvalCateTitle]").removeClass('font-red');
    $("div[id=lblSupplierNameTitle]").removeClass('font-red');
    $("div[id=lblProductBrandNameTitle]").removeClass('font-red');
    $("div[id=lblProductAttributeTitle]").removeClass('font-red');

    if (frm195['EvalCate'] == '' || frm195['EvalCate'].trim().length == 0) {
        msg += validateMsg['NoEvalCateValue'] + '\n';
        $("div[id=lblEvalCateTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm195['SupplierName'] == '' || frm195['SupplierName'].trim().length == 0) {
        msg += validateMsg['NoSupplierNameValue'] + '\n';
        $("div[id=lblSupplierNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }

    if (frm195['ProductBrandName'] == '' || frm195['ProductBrandName'].trim().length == 0) {
        msg += validateMsg['NoProductBrandNameValue'] + '\n';
        $("div[id=lblProductBrandNameTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm195['ProductAttribute'] == '' || frm195['ProductAttribute'].trim().length == 0) {
        msg += validateMsg['NoProductAttributeValue'] + '\n';
        $("div[id=lblProductAttributeTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   
    return result;
}
function validationApprove(data, bpStation) {

    var result = true;
    var msg = '';
    var frm195 = data['FormData']['FRM130'];
    $("div[id=lblAssignEmpNoTitle]").removeClass('font-red');
    $("div[id=lblEvalExpTitle]").removeClass('font-red');
    $("div[id=lblDataSubmitExpTitle]").removeClass('font-red');
    $("div[id=lblEvalResultExpTitle]").removeClass('font-red');

    if (bpStation == "C") {
        if (frm195['AssignEmpNo'] == '' || frm195['AssignEmpNo'].trim().length == 0) {
            msg += validateMsg['NoAssignEmpNoValue'] + '\n';
            $("div[id=lblAssignEmpNoTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "D") {
        if (frm195['EvalExp'] == '' || frm195['EvalExp'].trim().length == 0) {
            msg += validateMsg['NoEvalExpValue'] + '\n';
            $("div[id=lblEvalExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "E") {
        if (frm195['DataSubmitExp'] == '' || frm195['DataSubmitExp'].trim().length == 0) {
            msg += validateMsg['NoDataSubmitExpValue'] + '\n';
            $("div[id=lblDataSubmitExpTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    if (bpStation == "G") {
        if (frm195['EvalResultExp'] == '' || frm195['EvalResultExp'].trim().length == 0) {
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
    if ($("#dtpSClassDate input").val() == "") {
        $("#dtpSClassDate input").val(Today);
    }
    if ($("#dtpEClassDate input").val() == "") {
        $("#dtpEClassDate input").val(Today);
    }
    let lblCocode = $("div[name=lblTrainCocode] span");
    let lblEmpno = $("div[name=lblTrainEmpno] span");
    let lblEmpname = $("div[name=lblTrainEmpname]");
    let lblDeptno = $("div[name=lblTrainDeptno] span");
    let lblDeptname = $("div[name=lblTrainDeptname] span");

    lblCocode[0].innerText = $("#uceFormApplyInfoHR_hidCoCode input").val();
    lblEmpno[0].innerText = $("#uceFormApplyInfoHR_hidXUser input").val();
    lblEmpname[0].innerText = $("#uceFormApplyInfoHR_hidXUserName input").val();
    lblDeptno[0].innerText = $("#uceFormApplyInfoHR_hidApplyDeptNO input").val();
    lblDeptname[0].innerText = $("#uceFormApplyInfoHR_divSignleDept span")[0].innerText;

    CalNumberOfPeople();//計算受訓總人數
    if (lblCocode[0].innerText.startsWith('T')) {
        $("DeferNote").hide();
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
    var SexpectTime = "";
    var EexpectTime = "";
    txt2SexpectTimeH = $("#txt2SexpectTimeH").find('select option:selected').text();
    txt2SexpectTimeM = $("#txt2SexpectTimeM").find('select option:selected').text();
    if (txt2SexpectTimeH != '' && txt2SexpectTimeM != '') {
        SexpectTime = txt2SexpectTimeH + ":" + txt2SexpectTimeM;
    }
    txt2EexpectTimeH = $("#txt2EexpectTimeH").find('select option:selected').text();
    txt2EexpectTimeM = $("#txt2EexpectTimeM").find('select option:selected').text();
    if (txt2EexpectTimeH != '' && txt2EexpectTimeM != '') {
        EexpectTime = txt2EexpectTimeH + ":" + txt2EexpectTimeM;
    }

    data.FormData.FRM079.SexpectTime = SexpectTime;
    data.FormData.FRM079.EexpectTime = EexpectTime;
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
    let empno = $("#hidempno input").val();
    if (empno != null) {
        if ($("#tableD1 td:contains('" + empno + "')").length > 0) {
            alert(validateMsg["RepeatValue"]);
            return;
        }
        
        var grid = agent.findGridFromTableName('', 'FRM130_D1');
        grid.appendBlock(0);//增加一行明細
        var count = grid.Blocks.length-1;
    
        let lblCocode = $("div[name=lblTrainCocode] span");
        let lblEmpno = $("div[name=lblTrainEmpno] span");
        let lblEmpname = $("div[name=lblTrainEmpname]");
        let lblDeptno = $("div[name=lblTrainDeptno] span");
        let lblDeptname = $("div[name=lblTrainDeptname] span");
       


        lblCocode[count].innerText = $("#hidcocode input").val();
        lblEmpno[count].innerText = $("#hidempno input").val();
        lblEmpname[count].innerText = $("#hidempnamec input").val();
        lblDeptno[count].innerText = $("#hiddeptno input").val();
        lblDeptname[count].innerText = $("#hiddeptabbv input").val();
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


function AreaChange(val, str, el) {

    if (val == '') {
        $("#hidArea input").val('');
        return;
    }
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoArea2']").prop('checked', false);
                $("#hidProdDvptStatus input").val('1');
            }
            if (i == 2) {
                $("input[name='rdoArea1']").prop('checked', false);
                $("#hidProdDvptStatus input").val('2');
            }
        }
    }

}
function CalNumberOfPeople() {
    var grid = agent.findGridFromTableName('', 'FRM130_D1');
    var count = grid.Blocks.length;
    $("#lblTotalEmpno span")[0].innerText = count.toString()+" " + validateMsg['NumberOfPeopleValue'];
}
//numeral(0);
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