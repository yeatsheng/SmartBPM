function applyDoTransaction(data,idx) {
    /* if (!validation(data)) return false;*/
    debugger;
    if (!validation(data)) return false;
    if (idx == 1) {

    DoingUserNameDeleteNO(data);
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm116.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM116', key, val);
        }
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM116.QuitUserName.split(' ')[1] +" "+$('#uceFormHeader_lblFolio')[0].innerHTML);
    return true;
}
function approveDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    if (!validationApprove(data, bpStation)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm116.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM195', key, val);
        }
    }

    return true;
}

function validation(data) {
    var result = true;
    var msg = '';
    var frm116 = data['FormData']['FRM116'];
    var frm116_D1 = data['FormData']['FRM116_D1'];
    $("div[id=lblQuitUserTitle]").removeClass('font-red');

    if (frm116['QuitUser'] == '' || frm116['QuitUser'].trim().length == 0) {
        msg += validateMsg['NoQuitUserValue'] + '\n';
        $("div[id=lblQuitUserTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    $("div[id=lblReceriverTitle]").removeClass('font-red');
    for (var i = 0; i < frm116_D1.length; i++) {
        if (frm116_D1[i].Receriver == '' || frm116_D1[i].Receriver.trim().length == 0) {
            result = false;
            msg += validateMsg['NoReceriverValue'] + '\n';
            $("div[id=lblReceriverTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    return result;
}
function validationApprove(data, bpStation) {

    var result = true;
    var msg = '';
    var frm195 = data['FormData']['FRM195'];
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

function ApplyShowUI() {
    var Station = ['C', 'D', 'E', 'G'];
    if (!(agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined && TOPCO.RecedeStep != '')) {
        for (var i = 0; i < Station.length; i++) {
            $("div[id=Case" + Station[i] + "]").hide();
        }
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

function atcReceriverValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    debugger;
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).parent().parent().find('#hidReceriver input').val(row.EMPNO);
        $($this).parent().parent().find('#hidReceriverName input').val(row.EMPNAMEC);
        //$($this).parent().parent().find('#txtKeepUserInfo input').val(row.EMPNO + ' ' + row.EMPNAMEC);
    } else {
        $($this).parent().parent().find('#hidReceriver input').val('');
        $($this).parent().parent().find('#hidReceriverName input').val('');
    }
    //UIChange();
}
function atcQuitUserValueChange(e, row, text) {//atcAsNoValueChange擴充套件裡會呼叫 
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm116.ashx?method=Assets&COCODE=' + row.COCODE + '&EMPNO=' + row.EMPNO + '&EMPNAMEC=' + row.EMPNAMEC);
    var grid = agent.findGridFromTableName('', 'FRM116_D1');  
    grid.clearBlocks();//清空
    $("#rowD1NoData").show();
    //var count = grid.Blocks.length;
    if (resultData.length > 0) {
        $("#rowD1NoData").hide();
        
        for (var i = 0; i < resultData.length; i++) {

            grid.appendBlock(0);//增加一行明細

            let lblAsno = $("div[name=lblAsno] span");
            let lblAsdesc = $("div[name=lblAsdesc] span");
            let lblCoabbv = $("div[name=lblCoabbv] span");
            let lblKeepdeptnon = $("div[name=lblKeepdeptnon] span");
            let lblKeepusern = $("div[name=lblKeepusern] span");
            let lblStorage = $("div[name=lblStorage] span");

            lblAsno[i].innerText = resultData[i].ASNO;
            lblAsdesc[i].innerText = resultData[i].ASDESC;
            lblCoabbv[i].innerText = resultData[i].COABBV;
            lblKeepdeptnon[i].innerText = resultData[i].KEEPDEPTNON;
            lblKeepusern[i].innerText = resultData[i].KEEPUSERN;
            lblStorage[i].innerText = resultData[i].STORAGE;
            var $table = $('#tableD1').find('div#Receriver table').eq(i);
            TOPCO.resetAutoComplete($table, (i + 1).toString());

        }
    }
    
    //if (resultData.DestinationFinish == "") {
    //    return false;
    //}
    return true;
    //var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    //if (row != null) {
    //    $($this).parent().parent().find('#hidReceriver input').val(row.EMPNO);
    //    $($this).parent().parent().find('#hidReceriverName input').val(row.EMPNAMEC);
    //    //$($this).parent().parent().find('#txtKeepUserInfo input').val(row.EMPNO + ' ' + row.EMPNAMEC);
    //} else {
    //    $($this).parent().parent().find('#hidReceriver input').val('');
    //    $($this).parent().parent().find('#hidReceriverName input').val('');
    //}
    //UIChange();
}
function initD1AutoComplete() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM116_D1');  
    var count = grid.Blocks.length;
    if (count > 0) {
        if ($("div[name=lblAsno] span")[0].innerText != "" && $("div[name=lblAsdesc] span")[0].innerText != "" && $("div[name=lblCoabbv] span")[0].innerText != "" && $("div[name=lblKeepdeptnon] span")[0].innerText != "" && $("div[name=lblKeepusern] span")[0].innerText != "" && $("div[name=lblStorage] span")[0].innerText != "") {
            $("#rowD1NoData").hide();
            for (var i = 0; i < count; i++) {
                var $table = $('#tableD1').find('div#Receriver table').eq(i);
                TOPCO.resetAutoComplete($table, (i + 1).toString());
                var tableid = $('#tableD1').find('div#Receriver table').eq(i)[0].id;
                var receriver = grid.rows[i]['bpmformdbconnstring:frm116_d1.receriver'];
                var recerivername = grid.rows[i]['bpmformdbconnstring:frm116_d1.recerivername'];
                if (recerivername.indexOf(receriver) == -1) {
                    recerivername = receriver + " " + recerivername;
                }
                TOPCO.setAutoComplete(tableid, recerivername, receriver);
            }
        }
        else {
            grid.clearBlocks();//清空
        }
       
    }
    
   // var $tr = $('#tableD1').find('tr #lblAsNoTitle:eq(0)').parent().parent().parent();
    //var $table = $('#tableD1').find('div#divTest table');//autocomplete table
    //var rowd1num = $('#tableD1').parent().find('#gnoD1 span').html();
    //var realId = TOPCO.resetAutoComplete($table, rowd1num);

}
function DoingSendUser() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM116_D1');
    var count = grid.Blocks.length;
    if (count > 0) {
        if ($("div[name=lblAsno] span")[0].innerText != "" && $("div[name=lblAsdesc] span")[0].innerText != "" && $("div[name=lblCoabbv] span")[0].innerText != "" && $("div[name=lblKeepdeptnon] span")[0].innerText != "" && $("div[name=lblKeepusern] span")[0].innerText != "" && $("div[name=lblStorage] span")[0].innerText != "") {
           
            var userName = $("#atcQPointSendUser input")[0].value;
            if (userName != "") {
                for (var i = 0; i < count; i++) {
                    var user = $("#atcQPointSendUser input")[0].value.split(' ');
                    var tableid = $('#tableD1').find('div#Receriver table').eq(i)[0].id;
                    TOPCO.setAutoComplete(tableid, userName, user[0]);
                }
                
            }
        }
    }
}
function DoingUserNameDeleteNO(data) {
    var QuitUserName = data.FormData.FRM116.QuitUserName.split(' ');
    data.FormData.FRM116.QuitUserName = QuitUserName[1];
    for (var i = 0; i < data.FormData.FRM116_D1.length; i++) {
        var D1_ReceriverName = data.FormData.FRM116_D1[i].ReceriverName.split(' ');
        data.FormData.FRM116_D1[i].ReceriverName = D1_ReceriverName[1];
    }
    
}

