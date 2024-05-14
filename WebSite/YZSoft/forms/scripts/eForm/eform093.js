function applyDoTransaction(data, idx) {
    if (idx == 1) {
        TimeUpdate(data);
        if (!validation(data)) return false;
    }
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm093.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM093', key, val);
        }
    }

    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm093 = data['FormData']['FRM093'];

    $("label[id=lblClassTitle]").removeClass('font-red');
    $("label[id=lblAbsTitle]").removeClass('font-red');
    $("label[id=lblSleaveDateTitle]").removeClass('font-red');
    $("label[id=lblEleaveDateTitle]").removeClass('font-red');
    $("label[id=lblReasonTitle]").removeClass('font-red');


    if (frm093['ClassNo'] == '' || frm093['ClassNo'].trim().length == 0) {
        msg += validateMsg['NoClassValue'] + '\n';
        $("label[id=lblClassTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#atcClassNo').focus();
        return false;
    }
    if (frm093['AbsCode'] == '' || frm093['AbsCode'].trim().length == 0) {
        msg += validateMsg['NoAbsValue'] + '\n';
        $("label[id=lblAbsTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#ddlAbsCode').focus();
        return false;
    }
   
    if (frm093['SleaveDate'] == '' || frm093['SleaveDate'].trim().length == 0) {
        msg += validateMsg['NoSleaveDateValue'] + '\n';
        $("label[id=lblSleaveDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpSleaveDate').focus();
        return false;
    }
    if (frm093['EleaveDate'] == '' || frm093['EleaveDate'].trim().length == 0) {
        msg += validateMsg['NoEleaveDateValue'] + '\n';
        $("label[id=lblEleaveDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpEleaveDate').focus();
        return false;
    }
    var Sleavedate = $("#dtpSleaveDate input").val();
    txtSleaveTimeH = $("#txtSleaveTimeH").find('select option:selected').text();
    txtSleaveTimeM = $("#txtSleaveTimeM").find('select option:selected').text();
    if (Sleavedate =='' ||txtSleaveTimeH == '' || txtSleaveTimeM == '') {
        msg += validateMsg['NoSleaveDateValue'] + '\n';
        $("label[id=lblSleaveDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpSleaveDate').focus();
        return false;
    }
    var Eleavedate = $("#dtpEleaveDate input").val();
    txtEleaveTimeH = $("#txtEleaveTimeH").find('select option:selected').text();
    txtEleaveTimeM = $("#txtEleaveTimeM").find('select option:selected').text();
    if (Eleavedate=='' ||txtEleaveTimeH == '' || txtEleaveTimeM == '') {
        msg += validateMsg['NoEleaveDateValue'] + '\n';
        $("label[id=lblEleaveDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#dtpEleaveDate').focus();
        return false;
    }
     
        var specificDateS = new Date(Sleavedate);
        var specificDateE = new Date(Eleavedate);
        specificDateS.setHours(0, 0, 0, 0);
        specificDateE.setHours(0, 0, 0, 0);

        if (specificDateS.getTime() > specificDateE.getTime()) {//起始小於截止
            msg += validateMsg['DateLateValue'] + '\n';
            $("label[id=lblSleaveDateTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            $('#dtpSleaveDate').focus();
            return false;
        }
        else if (specificDateS.getTime() == specificDateE.getTime()) {
            var Sleave = Number(txtSleaveTimeH) * 60 + Number(txtSleaveTimeM);
            var Eleave = Number(txtEleaveTimeH) * 60 + Number(txtEleaveTimeM);
            if (Sleave >= Eleave) {
                msg += validateMsg['TimeLateValue'] + '\n';
                $("label[id=lblEleaveDateTitle]").addClass('font-red');
                if (msg != '') alert(msg);
                $('#dtpEleaveDate').focus();
                return false;
            }
           
        }
      
    
   
    if (frm093['Reason'] == '' || frm093['Reason'].trim().length == 0) {
        msg += validateMsg['NoReasonValue'] + '\n';
        $("label[id=lblReasonTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        $('#txtReason').focus();
        return false;
    }
    return result;
}
function ApplyShowUI() {
    var now = new Date();
    var Today = formatInputDate(now);
    //if ($("#dtpSleaveDate input").val() == "") {
    //    $("#dtpSleaveDate input").val(Today);
    //}
    //if ($("#dtpEleaveDate input").val() == "") {
    //    $("#dtpEleaveDate input").val(Today);
    //}
    //if ($("#txtSleaveTimeH select").val() == "") {
    //    $("#txtSleaveTimeH select").val('8');
    //}
    //if ($("#txtSleaveTimeM select").val() == "") {
    //    $("#txtSleaveTimeM select").val('0');
    //}
    //if ($("#txtEleaveTimeH select").val() == "") {
    //    $("#txtEleaveTimeH select").val('8');
    //}
    //if ($("#txtEleaveTimeM select").val() == "") {
    //    $("#txtEleaveTimeM select").val('0');
    //}

    var SleaveDate = agent.FormTablesByName.FRM093.Rows[0].SleaveDate;
    if (typeof (SleaveDate) != "undefined") {
        var SleaveDateTemp = SleaveDate.split(" ");
        $("#dtpSleaveDate input").val(SleaveDateTemp[0].replaceAll('-','/'));
        var SleaveTimeTemp = SleaveDateTemp[1].split(":");
        var countH = $("#txtSleaveTimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txtSleaveTimeH select").get(0).options[i].text == SleaveTimeTemp[0]) {
                $("#txtSleaveTimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txtSleaveTimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txtSleaveTimeM select").get(0).options[i].text == SleaveTimeTemp[1]) {
                $("#txtSleaveTimeM select").get(0).options[i].selected = true;
            }
        }

    }

    var EleaveDate = agent.FormTablesByName.FRM093.Rows[0].EleaveDate;
    if (typeof (EleaveDate) != "undefined") {
        var EleaveDateTemp = EleaveDate.split(" ");
        $("#dtpEleaveDate input").val(EleaveDateTemp[0].replaceAll('-', '/'));
        var EleaveTimeTemp = EleaveDateTemp[1].split(":");

        var countH = $("#txtEleaveTimeH select")[0].length;
        for (var i = 0; i < countH; i++) {
            if ($("#txtEleaveTimeH select").get(0).options[i].text == EleaveTimeTemp[0]) {
                $("#txtEleaveTimeH select").get(0).options[i].selected = true;
            }
        }
        var countM = $("#txtEleaveTimeM select")[0].length;
        for (var i = 0; i < countM; i++) {
            if ($("#txtEleaveTimeM select").get(0).options[i].text == EleaveTimeTemp[1]) {
                $("#txtEleaveTimeM select").get(0).options[i].selected = true;
            }
        }

    }
    var IsReportToChairman=$('#hidIsReportToChairman input').val();
    if (IsReportToChairman == '1') {
        $('#lblClassNo').text(validateMsg['IsReportToChairman']);
        $('#ClassStyle').css('margin', '0 0 1% 0');
    }
   
}
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function ApproveShowUI() {

    var SleaveDate = agent.FormTablesByName.FRM093.Rows[0].SleaveDate;
    if (typeof (SleaveDate) != "undefined") {
        var SleaveDateTemp = SleaveDate.split(" ");
        var SleaveTimeTemp = SleaveDateTemp[1].split(":");
        $("div[id=lblSleaveDate]").find('span')[0].innerText = SleaveDateTemp[0].replaceAll('-', '/') + " " + SleaveTimeTemp[0] + ":" + SleaveTimeTemp[1];
    }

    var EleaveDate = agent.FormTablesByName.FRM093.Rows[0].EleaveDate;
    if (typeof (EleaveDate) != "undefined") {
        var EleaveDateTemp = EleaveDate.split(" ");
        var EleaveTimeTemp = EleaveDateTemp[1].split(":");
        $("div[id=lblEleaveDate]").find('span')[0].innerText = EleaveDateTemp[0].replaceAll('-', '/') + " " + EleaveTimeTemp[0] + ":" + EleaveTimeTemp[1];

    }
    

}
function TimeUpdate(data) {
    var Sleavetime = "";
    var Eleavetime = "";
    var Sleavedate = $("#dtpSleaveDate input").val();
    var Eleavedate = $("#dtpEleaveDate input").val();
    txtSleaveTimeH = $("#txtSleaveTimeH").find('select option:selected').text();
    txtSleaveTimeM = $("#txtSleaveTimeM").find('select option:selected').text();
    if (txtSleaveTimeH != '' && txtSleaveTimeM != '') {
        Sleavetime = Sleavedate+" "+txtSleaveTimeH + ":" + txtSleaveTimeM + ":00";
    }
    txtEleaveTimeH = $("#txtEleaveTimeH").find('select option:selected').text();
    txtEleaveTimeM = $("#txtEleaveTimeM").find('select option:selected').text();
    if (txtEleaveTimeH != '' && txtEleaveTimeM != '') {
        Eleavetime = Eleavedate+" "+txtEleaveTimeH + ":" + txtEleaveTimeM + ":00";
    }

    data.FormData.FRM093.SleaveDate = Sleavetime;
    data.FormData.FRM093.EleaveDate = Eleavetime;
}
function AbsChange(val, str, el) {
    var selecttext = $(el).parent().find('select option:selected').text();
    return selecttext;
}
function atcClassNoChange(e, row, text) {
    if (row != null) {
        $('#ClassStyle').css('margin', '0 0 0 0');
        $('#lblClassNo').text('');
        $('#hidIsReportToChairman input').val('0');
        if (row.ISREPORTTOCHAIRMAN.toString().toLowerCase() == 'true') {
            $('#lblClassNo').text(validateMsg['IsReportToChairman']);
            $('#ClassStyle').css('margin', '0 0 1% 0');
            $('#hidIsReportToChairman input').val('1');
        }        

        var SdateTimeArray = row.CLASSDATES.split(" ");
        if (SdateTimeArray.length > 0) {
            $('#dtpSleaveDate input').val(SdateTimeArray[0].replace(/-/g, "/"));
            var SleaveTime = DateTrans24H(SdateTimeArray[1], SdateTimeArray[2]).split(":");
            $('#txtSleaveTimeH select').val(parseInt(SleaveTime[0]));
            $('#txtSleaveTimeM select').val(parseInt(SleaveTime[1]));
        }
        var EdateTimeArray = row.CLASSDATEE.split(" ");
        if (EdateTimeArray.length > 0) {
            $('#dtpEleaveDate input').val(EdateTimeArray[0].replace(/-/g, "/"));
            var EleaveTime = DateTrans24H(EdateTimeArray[1], EdateTimeArray[2]).split(":");
            $('#txtEleaveTimeH select').val(parseInt(EleaveTime[0]));
            $('#txtEleaveTimeM select').val(parseInt(EleaveTime[1]));
        }
    }

}
function IsReportToChairmanTransfer(val, str, el) {
    var IsReportToChairman = $(el).find('input').val();
    $(el).find('input').val("0");
    if (IsReportToChairman == "true") {
        $(el).find('input').val("1");
    } 
    return true;
}
function DateTrans24H(dateStr1, dateStr2) {//格式為"下午" "05:00:00" 轉成24小時制
    var timeArray = dateStr2.split(":");
    var hours = parseInt(timeArray[0]);
    var minutes = parseInt(timeArray[1]);
    if (dateStr1 === "下午") {       
        if (hours !== 12) {
            hours += 12;
        }
    }
    return hours.toString() + ":" + minutes.toString();
}
