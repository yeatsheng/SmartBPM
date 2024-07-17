function applyDoTransaction(data) {
    TimeUpdate(data);

    if (!validation(data)) return false;
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM073', key, val);
        }
    }

    return true;
}
function approveDoTransaction(data) {

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm073.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM073', key, val);
        }
    }

    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm077 = data['FormData']['FRM077'];

    $("label[id=lblTitle1_1]").removeClass('font-red');
    $("label[id=lblTitle1_2]").removeClass('font-red');


    if (frm077['SbookingDate'] == '' || frm077['SbookingDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("label[id=lblTitle1_1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm077['EbookingDate'] == '' || frm077['EbookingDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("label[id=lblTitle1_1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    var SbookingDate = new Date(frm077['SbookingDate']);
    var EbookingDate = new Date(frm077['EbookingDate']);
    SbookingDate.setHours(0, 0, 0, 0);
    EbookingDate.setHours(0, 0, 0, 0);

    if (SbookingDate.getTime() > EbookingDate.getTime()) {
        msg += validateMsg['SbookingDateLateValue'] + '\n';
        $("label[id=lblTitle1_1]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm077['Sbookingtime'] == '' || frm077['Sbookingtime'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTimeValue'] + '\n';
        $("label[id=lblTitle1_2]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm077['Ebookingtime'] == '' || frm077['Ebookingtime'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTimeValue'] + '\n';
        $("label[id=lblTitle1_2]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
   if (SbookingDate.getTime() == EbookingDate.getTime()) {//處理同一天不同時間的大小
        let SbookingtimeArr = frm077['Sbookingtime'].split(':');
        let EbookingtimeArr = frm077['Ebookingtime'].split(':');
        SbookingDate.setHours(SbookingtimeArr[0], SbookingtimeArr[1], 0, 0);
        EbookingDate.setHours(EbookingtimeArr[0], EbookingtimeArr[1], 0, 0);
        if (SbookingDate.getTime() >= EbookingDate.getTime()) {
            msg += validateMsg['TimeLateValue'] + '\n';
            $("label[id=lblTitle1_2]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
       
    }
   
    if (!validationD1(data)) return false;

    return result;
}
function TimeChange(obj, idx) {
 
    if (idx == 1) {
        $("#hidSbookingtime input").val($(obj).val());
    }
    else if (idx == 2) {
        $("#hidEbookingtime input").val($(obj).val());
    }
    
   

}
function validationD1(data) {
    var result = true;
    var msg = '';
    var frm077 = data['FormData']['FRM077'];
    var frm077_D1 = data['FormData']['FRM077_D1'];

    
    for (var i = 0; i < frm077_D1.length; i++) {
        if (frm077_D1[i].ScheduleDate == '' || frm077_D1[i].ScheduleDate.trim().length == 0) {
            result = false;
            msg += validateMsg['NoScheduleDateValue'] + '\n';
            if (msg != '') alert(msg);
            $('#lblTitle2').focus();
            return false;
        }
        var SbookingDate = new Date(frm077['SbookingDate']);
        var EbookingDate = new Date(frm077['EbookingDate']);
        var ScheduleDate = new Date(frm077_D1[i].ScheduleDate);
        SbookingDate.setHours(0, 0, 0, 0);
        EbookingDate.setHours(0, 0, 0, 0);
        ScheduleDate.setHours(0, 0, 0, 0);
        if (SbookingDate.getTime() > ScheduleDate.getTime() || EbookingDate.getTime() < ScheduleDate.getTime()) {
            msg += validateMsg['ScheduleDateOverDateValue'] + '\n';
            if (msg != '') alert(msg);
            return false;
        } 
        if ((frm077_D1[i].Visitor == '' || frm077_D1[i].Visitor.trim().length == 0) && (frm077_D1[i].Telephone == '' || frm077_D1[i].Telephone.trim().length == 0)) {
            result = false;
            msg += validateMsg['NoDataValue'] + '\n';         
            if (msg != '') alert(msg);
            $('#lblTitle2').focus();
            return false;
        }    
       
    }


    return result;
}

function addD1Row() {

    var grid = agent.findGridFromTableName('', 'FRM077_D1');//取得BPM明細物件

    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length;
    if (count > 1) {
        let title = $("th[id=DelD1ItemTitle]");
        title.show();
        let item = $("td[name=DelD1Item]");
        var rows = item.length;
        for (var i = 0; i < rows; i++) {
            item.eq(i).show();
        }
        let additem = $("td[id=AddD1Item]");
        additem.attr("colspan", 4)
    }

}
function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM077_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    grid.deleteBlocks(index - 1, 1);
    var count = grid.Blocks.length;
    if (count == 1) {
        let title = $("th[id=DelD1ItemTitle]");
        title.hide();
        let item = $("td[name=DelD1Item]");
        var rows = item.length;
        for (var i = 0; i < rows; i++) {
            item.eq(i).hide();
        }
        let additem = $("td[id=AddD1Item]");
        additem.attr("colspan", 3)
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

function ApplyShowUI() {
    debugger;
    var now = new Date();
    var Today = formatInputDate(now);
    if ($("#hidEffectDate input").val() == "") {
        $("#hidEffectDate input").val($("#lblEffectDateTemp span")[0].innerText);
    }

    var DeferNote2 = $("#lblDeferNote2")[0].innerText + '〔' + $("#hidNote2Link input").val() + '〕。';
    $("#lblDeferNote2")[0].innerHTML = DeferNote2.replace($("#hidNote2Link input").val(), '<a href=' + $("#hidNote2Url input").val() + '>' + $("#hidNote2Link input").val() + '</a>');
    var DeferNote3 = $("#lblDeferNote3")[0].innerText + '〔' + $("#hidNote3Link input").val() + '〕。';
    $("#lblDeferNote3")[0].innerHTML = DeferNote3.replace($("#hidNote3Link input").val(), '<a href=' + $("#hidNote3Url input").val() + '>' + $("#hidNote3Link input").val() + '</a>');
    var DeferNote4 = $("#lblDeferNote4")[0].innerText + '〔' + $("#hidNote4Link input").val() +'〕。';
    $("#lblDeferNote4")[0].innerHTML = DeferNote4.replace($("#hidNote4Link input").val(), '<a href=' + $("#hidNote4Url input").val() + '>' + $("#hidNote4Link input").val()+ '</a>');

    var DeferNote5 = $("#lblDeferNote5")[0].innerText + '〔' + $("#hidNote5Link input").val() + '〕。';
    $("#lblDeferNote5")[0].innerHTML = DeferNote5.replace($("#hidNote5Link input").val(), '<a href=' + $("#hidNote5Url input").val() + '>' + $("#hidNote5Link input").val() + '</a>');
   // $("#lblDeferNote5sign1 input").val() 
//    $("label[name='lblDeferNoteEnd']")[0].innerText=" 〕。";
    //var grid = agent.findGridFromTableName('', 'FRM077_D1');//取得BPM明細物件
    //var count = grid.Blocks.length;
    //if (count > 1) {
    //    let title = $("th[id=DelD1ItemTitle]");
    //    title.show();
    //    let item = $("td[name=DelD1Item]");
    //    var rows = item.length;
    //    for (var i = 0; i < rows; i++) {
    //        item.eq(i).show();
    //    }
    //    let additem = $("td[id=AddD1Item]");
    //    additem.attr("colspan", 4)
    //}
    //var now = new Date();
    //var Today = formatInputDate(now);
    //if ($("#dtpSbookingDate input").val() == "") {
    //    $("#dtpSbookingDate input").val(Today);
    //}
    //if ($("#dtpEbookingDate input").val() == "") {
    //    $("#dtpEbookingDate input").val(Today);
    //}
    //var Sbookingtime = agent.FormTablesByName.FRM077.Rows[0].Sbookingtime;
    //if (typeof (Sbookingtime) != "undefined") {
    //    var SbookingtimeTemp = Sbookingtime.split(":");
    //    var countH = $("#txt2SbookingtimeH select")[0].length;
    //    for (var i = 0; i < countH; i++) {
    //        if ($("#txt2SbookingtimeH select").get(0).options[i].text == SbookingtimeTemp[0]) {
    //            $("#txt2SbookingtimeH select").get(0).options[i].selected = true;
    //        }
    //    }
    //    var countM = $("#txt2SbookingtimeM select")[0].length;
    //    for (var i = 0; i < countM; i++) {
    //        if ($("#txt2SbookingtimeM select").get(0).options[i].text == SbookingtimeTemp[1]) {
    //            $("#txt2SbookingtimeM select").get(0).options[i].selected = true;
    //        }
    //    }
        
    //}
    
    //var Ebookingtime = agent.FormTablesByName.FRM077.Rows[0].Ebookingtime;
    //if (typeof (Ebookingtime) != "undefined") {
    //    var EbookingtimeTemp = Ebookingtime.split(":");
    //    var countH = $("#txt2EbookingtimeH select")[0].length;
    //    for (var i = 0; i < countH; i++) {
    //        if ($("#txt2EbookingtimeH select").get(0).options[i].text == EbookingtimeTemp[0]) {
    //            $("#txt2EbookingtimeH select").get(0).options[i].selected = true;
    //        }
    //    }
    //    var countM = $("#txt2EbookingtimeM select")[0].length;
    //    for (var i = 0; i < countM; i++) {
    //        if ($("#txt2EbookingtimeM select").get(0).options[i].text == EbookingtimeTemp[1]) {
    //            $("#txt2EbookingtimeM select").get(0).options[i].selected = true;
    //        }
    //    }

    //}
  
}

function ApproveShowUI() {
    var SbookingDateTemp = new Date(agent.FormTablesByName.FRM077.Rows[0].SbookingDate);
    var SbookingDate = formatInputDate(SbookingDateTemp);
    $("div[id=lblSbookingDate]").find('span')[0].innerText = SbookingDate;
    var EbookingDateTemp = new Date(agent.FormTablesByName.FRM077.Rows[0].EbookingDate);
    var EbookingDate = formatInputDate(EbookingDateTemp);
    $("div[id=lblEbookingDate]").find('span')[0].innerText = EbookingDate;

    var d1length = agent.FormTablesByName.FRM077_D1.Rows.length;
    for (var i = 0; i < d1length; i++) {
        var ScheduleDateTemp = new Date(agent.FormTablesByName.FRM077_D1.Rows[i].ScheduleDate);
        var ScheduleDate = formatInputDate(ScheduleDateTemp);
        $("div[id=lblScheduleDate]").eq(i).find('span')[0].innerText = ScheduleDate;
    }
}
function TimeUpdate(data) {
    var Sbookingtime = "";
    var Ebookingtime = "";
    txt2SbookingtimeH = $("#txt2SbookingtimeH").find('select option:selected').text();
    txt2SbookingtimeM = $("#txt2SbookingtimeM").find('select option:selected').text();
    if (txt2SbookingtimeH != '' && txt2SbookingtimeM != '') {
        Sbookingtime = txt2SbookingtimeH + ":" + txt2SbookingtimeM;
    }
    txt2EbookingtimeH = $("#txt2EbookingtimeH").find('select option:selected').text();
    txt2EbookingtimeM = $("#txt2EbookingtimeM").find('select option:selected').text();
    if (txt2EbookingtimeH != '' && txt2EbookingtimeM != '') {
        Ebookingtime = txt2EbookingtimeH + ":" + txt2EbookingtimeM;
    }

    data.FormData.FRM077.Sbookingtime = Sbookingtime;
    data.FormData.FRM077.Ebookingtime = Ebookingtime;
}


