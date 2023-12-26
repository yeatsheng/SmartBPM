function applyDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    if (!validation(data, bpStation)) return false;

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm095.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM095', key, val);
        }
    }

    return true;
}

function validation(data, bpStation) {
    var result = true;
    var msg = '';
    var frm095 = data['FormData']['FRM095'];

    if (bpStation != "") {
        return result;
    }
    $("div[id=lblApplyTypeTitle]").find('span').removeClass('font-red');
    $("div[id=lblReportClassTitle]").find('span').removeClass('font-red');
    $("div[id=lblWriteDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblDeferDateTitle]").find('span').removeClass('font-red');
    $("div[id=lblApplyScriptTitle]").find('span').removeClass('font-red');


    if (frm095['ApplyType'] == '' || frm095['ApplyType'].trim().length == 0) {
        msg += validateMsg['NoApplyTypeValue'] + '\n';
        $("div[id=lblApplyTypeTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#rdoApplyType1').focus();
        return false;
    }
    if (frm095['ReportClass'] == '' || frm095['ReportClass'].trim().length == 0) {
        msg += validateMsg['NoReportClassValue'] + '\n';
        $("div[id=lblReportClassTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#rdoReportClass2').focus();
        return false;
    }
    if (frm095['ApplyType'] == '1' && (frm095['WriteDate'] == '' || frm095['WriteDate'].trim().length == 0)) {
        msg += validateMsg['NoWriteDateValue'] + '\n';
        $("div[id=lblWriteDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpWriteDate').focus();
        return false;
    }
    if (frm095['ApplyType'] == '1') {
        var specificDate = new Date(frm095['WriteDate']);
        var currentDate = new Date();
        specificDate.setHours(0, 0, 0, 0);
        currentDate.setHours(0, 0, 0, 0);

        if (specificDate < currentDate) {
            msg += validateMsg['EarlyWriteDateValue'] + '\n';
            $("div[id=lblWriteDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#dtpWriteDate').focus();
            return false;
        } 
    }
    if (frm095['ApplyType'] == '2' && (frm095['DeferDateS'] == '' || frm095['DeferDateE'] == '' || frm095['DeferDateS'].trim().length == 0 || frm095['DeferDateE'].trim().length == 0)) {

        msg += validateMsg['NoDeferDateValue'] + '\n';
        $("div[id=lblDeferDateTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpDeferDateS').focus();
        return false;
    }
    if (frm095['ApplyType'] == '2') {
        var specificDateS = new Date(frm095['DeferDateS']);
        var specificDateE = new Date(frm095['DeferDateE']);
        var currentDate = new Date();
        specificDateS.setHours(0, 0, 0, 0);
        specificDateE.setHours(0, 0, 0, 0);
        currentDate.setHours(0, 0, 0, 0);

        if (specificDateS < currentDate || specificDateE < currentDate) {//小於系統日
            msg += validateMsg['EarlyDeferDateValue'] + '\n';
            $("div[id=lblDeferDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#dtpDeferDateS').focus();
            return false;
        }
        if (specificDateS > specificDateE) {//截止日小於起始日
            msg += validateMsg['GreaterDeferESDateValue'] + '\n';
            $("div[id=lblDeferDateTitle]").find('span').addClass('font-red');
            if (msg != '') alert(msg);
            $('#dtpDeferDateE').focus();
            return false;
        }
      
    }
    if (frm095['ApplyScript'] == '' || frm095['ApplyScript'].trim().length == 0) {
        msg += validateMsg['NoApplyScriptValue'] + '\n';
        $("div[id=lblApplyScriptTitle]").find('span').addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtApplyScript').focus();
        return false;
    }
    
    return result;
}

function FinishHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm095.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}

function ApplyShowUI() {
    $("input[name='rdoApplyType1']").next().css("vertical-align", "bottom");
    $("input[name='rdoApplyType2']").next().css("vertical-align", "bottom");
    $("input[name='rdoReportClass1']").next().css("vertical-align", "bottom");
    $("input[name='rdoReportClass2']").next().css("vertical-align", "bottom");

    var ApplyType = $("div[id=txtApplyType]").find('input').val();
    var ReportClass = $("div[id=txtReportClass]").find('input').val();
    if (ApplyType == '1') {
        $("input[name='rdoApplyType1']").prop('checked', true);
        if (ReportClass == '1') {
            $("input[name='rdoReportClass1']").prop('checked', true);
            $("#WriteDateWeek").show();
            $("#WriteDateInterval").show();
            $("#WriteDate").show();
        }
        else if (ReportClass == '2') {
            $("input[name='rdoReportClass2']").prop('checked', true);
            $("#ReportClass2").show();
            $("#WriteDate").show();
        }

    }
    else if (ApplyType == '2') {
        $("input[name='rdoApplyType2']").prop('checked', true);
       
        if (ReportClass == '2') {
            $("input[name='rdoReportClass2']").prop('checked', true);
            $("#DeferDate").show();
            $("#ReportClass2").hide();
        }
    }
   
}
function ApplyTypeChange(val, str, el) {

    $("#ReportClass2").hide();
    $("#WriteDate").hide();
    $("#WriteDateWeek").hide();
    $("#WriteDateInterval").hide();
    $("#DeferDate").hide();
    $("#Note").hide();
    $("input[name='rdoReportClass1']").prop('checked', false);
    $("input[name='rdoReportClass2']").prop('checked', false);
    $("div[id=txtReportClass]").find('input').val('');
    $("div[id=txtReportClassName]").find('input').val('');
    $("#dtpWriteDate input").val('');
    $("#dtpDeferDateS input").val('');
    $("#dtpDeferDateE input").val('');
    $("div[id=txtWriteDateWeek]").find('input').val('');
    $("div[id=txtWriteDateInterval]").find('input').val('');
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            if (i == 1) {
                $("input[name='rdoApplyType2']").prop('checked', false);
                $("#ReportClass2").show();
                $("#WriteDate").show();   
                if ($("#dtpWriteDate input").val() == "") {
                    var now = new Date();
                    var Today = formatInputDate(now);
                    $("#dtpWriteDate input").val(Today);
                }
            }
            if (i == 2) {
                $("input[name='rdoApplyType1']").prop('checked', false);                              
            }
            var ApplyTypeName = $("input[name='rdoApplyType" + i.toString() + "']")[0].nextSibling.outerText;
            $("div[id=txtApplyType]").find('input').val(i.toString());
            $("div[id=txtApplyTypeName]").find('input').val(ApplyTypeName);
            break;
        }
    }
    //預防申請類型全部都取消勾選,將申請種類恢復原狀
    if (val == "") {      
        $("div[id=txtApplyType]").find('input').val('');
        $("div[id=txtApplyTypeName]").find('input').val('');
        $("#ReportClass2").show();
    }
    $("div[id=txtApplyScript]").find('textarea').val('');
    return val;
} 
function ReportClassChange(val, str, el) {

    $("#WriteDate").hide();
    $("#WriteDateWeek").hide();
    $("#WriteDateInterval").hide();
    $("#DeferDate").hide();
    $("#Note").hide();

    $("#dtpDeferDateS input").val('');
    $("#dtpDeferDateE input").val('');
    $("div[id=txtWriteDateWeek]").find('input').val('');
    $("div[id=txtWriteDateInterval]").find('input').val('');
    var ApplyType1 = $("input[name='rdoApplyType1']")[0].checked;
    var ApplyType2 = $("input[name='rdoApplyType2']")[0].checked;
    for (var i = 1; i <= 2; i++) {
        if (val.indexOf(i.toString()) >= 0) {
            //週報
            if (i == 1) {
                $("input[name='rdoReportClass2']").prop('checked', false);
                if (ApplyType1 == true) {//提前
                    $("#WriteDate").show();
                    $("#WriteDateWeek").show();
                    $("#WriteDateInterval").show();
                    if($("#dtpWriteDate input").val() == "") {
                        var now = new Date();
                        var Today = formatInputDate(now);
                        $("#dtpWriteDate input").val(Today);                        
                    }
                    CalWriteDate();
                }
               
            }
            //日報
            if (i == 2) {
                $("input[name='rdoReportClass1']").prop('checked', false);
                if (ApplyType1 == true) {//提前
                    $("#WriteDate").show();
                    if ($("#dtpWriteDate input").val() == "") {
                        var now = new Date();
                        var Today = formatInputDate(now);
                        $("#dtpWriteDate input").val(Today);
                    }

                }
                if (ApplyType2 == true) {//遞延
                    var now = new Date();
                    var Today = formatInputDate(now);
                    $("#dtpDeferDateS input").val(Today);
                    $("#dtpDeferDateE input").val(Today);
                    $("#DeferDate").show();
                    $("#Note").show();
                }            
            }
            var ApplyTypeName = $("input[name='rdoReportClass" + i.toString() + "']")[0].nextSibling.outerText;

            $("div[id=txtReportClass]").find('input').val(i.toString());
            $("div[id=txtReportClassName]").find('input').val(ApplyTypeName);
            break;
        }
    }
    //預防申請類型全部都取消勾選,將申請種類恢復原狀
    if (val == "") {
        $("div[id=txtReportClass]").find('input').val('');
        $("div[id=txtReportClassName]").find('input').val('');
    }
    $("div[id=txtApplyScript]").find('textarea').val('');
    return val;
}
function CalWriteDate() {
    currentDate = new Date($("#dtpWriteDate input").val());
    var currentYear = currentDate.getFullYear();
    firstDayOfYear = new Date(currentYear, 0, 1);
    firstDayOfWeek = firstDayOfYear.getDay();
    daysPassed = Math.floor((currentDate - firstDayOfYear) / (24 * 60 * 60 * 1000)) + 1;
    currentWeek = Math.ceil((daysPassed + firstDayOfWeek) / 7);
    $("div[id=lblWriteDateWeek]").find('span')[0].innerText = currentWeek.toString();
    $("div[id=txtWriteDateWeek]").find('input').val(currentWeek.toString());

    var currentDay = currentDate.getDay();

    var daysToSubtract = currentDay === 0 ? 0 : currentDay;
    var firstSunday = new Date(currentDate);
    firstSunday.setDate(currentDate.getDate() - daysToSubtract);

    var year = firstSunday.getFullYear();
    var month = firstSunday.getMonth() + 1;
    var day = firstSunday.getDate();
    $("div[id=lblWriteDateInterval]").find('span')[0].innerText = year + "/" + month + "/" + day;

    var daysToAdd = currentDay === 6 ? 0 : 6 - currentDay;
    var lastSaturday = new Date(currentDate);
    lastSaturday.setDate(currentDate.getDate() + daysToAdd);

    var year = lastSaturday.getFullYear();
    var month = lastSaturday.getMonth() + 1;
    var day = lastSaturday.getDate();
    $("div[id=lblWriteDateInterval]").find('span')[0].innerText = $("div[id=lblWriteDateInterval]").find('span')[0].innerText + " ~ " + year + "/" + month + "/" + day;
    $("div[id=txtWriteDateInterval]").find('input').val($("div[id=lblWriteDateInterval]").find('span')[0].innerText);
}
function WriteDateChange(val, str, el) {

    if (val == "") {
        var now = new Date();
        var Today = formatInputDate(now);
        $("#dtpWriteDate input").val(Today);
        currentDate = now;
    }
    else {
        currentDate = new Date(val);
    }
    if ($("input[name='rdoReportClass1']")[0].checked == true || $("div[id=txtReportClass]").find('input').val()=='1') {
        var currentYear = currentDate.getFullYear();
        firstDayOfYear = new Date(currentYear, 0, 1);
        firstDayOfWeek = firstDayOfYear.getDay();
        daysPassed = Math.floor((currentDate - firstDayOfYear) / (24 * 60 * 60 * 1000)) + 1;
        currentWeek = Math.ceil((daysPassed + firstDayOfWeek) / 7);
        $("div[id=lblWriteDateWeek]").find('span')[0].innerText = currentWeek.toString();
        $("div[id=txtWriteDateWeek]").find('input').val(currentWeek.toString());

        var currentDay = currentDate.getDay();

        var daysToSubtract = currentDay === 0 ? 0 : currentDay;
        var firstSunday = new Date(currentDate);
        firstSunday.setDate(currentDate.getDate() - daysToSubtract);

        var year = firstSunday.getFullYear();
        var month = firstSunday.getMonth() + 1;
        var day = firstSunday.getDate();
        $("div[id=lblWriteDateInterval]").find('span')[0].innerText = year + "/" + month + "/" + day;

        var daysToAdd = currentDay === 6 ? 0 : 6 - currentDay;
        var lastSaturday = new Date(currentDate);
        lastSaturday.setDate(currentDate.getDate() + daysToAdd);

        var year = lastSaturday.getFullYear();
        var month = lastSaturday.getMonth() + 1;
        var day = lastSaturday.getDate();
        $("div[id=lblWriteDateInterval]").find('span')[0].innerText = $("div[id=lblWriteDateInterval]").find('span')[0].innerText + " ~ " + year + "/" + month + "/" + day;
        $("div[id=txtWriteDateInterval]").find('input').val($("div[id=lblWriteDateInterval]").find('span')[0].innerText);
    }
}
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
function ApproveShowUI() {
    $("input[name='rdoApplyType1']").next().css("vertical-align", "bottom");
    $("input[name='rdoApplyType2']").next().css("vertical-align", "bottom");
    $("input[name='rdoReportClass1']").next().css("vertical-align", "bottom");
    $("input[name='rdoReportClass2']").next().css("vertical-align", "bottom");

    var ApplyType = agent.FormTablesByName.FRM095.Rows[0].ApplyType;
    var ReportClass = agent.FormTablesByName.FRM095.Rows[0].ReportClass;
    var WriteDateTemp = agent.FormTablesByName.FRM095.Rows[0].WriteDate;
    var DeferDateSTemp = agent.FormTablesByName.FRM095.Rows[0].DeferDateS;
    var DeferDateETemp = agent.FormTablesByName.FRM095.Rows[0].DeferDateE;
    var specificDate = new Date(WriteDateTemp);
    var WriteDate = formatInputDate(specificDate);

    var DeferS = new Date(DeferDateSTemp);
    var DeferDateS = formatInputDate(DeferS);
    var DeferE = new Date(DeferDateETemp);
    var DeferDateE = formatInputDate(DeferE);
    $("#WriteDate").hide();
    $("#WriteDateWeek").hide();
    $("#WriteDateInterval").hide();
    $("#DeferDate").hide();
    if (ApplyType == '1') {
        $("input[name='rdoApplyType1']").prop('checked', true);
        $("#WriteDate").show();

        if (ReportClass == '1') {

        $("#WriteDateWeek").show();
        $("#WriteDateInterval").show();
        }

        $("div[id=lblWriteDate]").find('span')[0].innerText = WriteDate;
    }
    else {
        $("input[name='rdoApplyType2']").prop('checked', true);

        if (ReportClass == '2') {
            $("#Note").show();
            $("#DeferDate").show();
            $("#ReportClass2").hide();
            $("div[id=lblDeferDate]").find('span')[0].innerText = DeferDateS + " ~ " + DeferDateE;
        }
        else {

        }
    }
    if (ReportClass == '1') {
        $("input[name='rdoReportClass1']").prop('checked', true);
    }
    else {
        $("input[name='rdoReportClass2']").prop('checked', true);
    }

}






