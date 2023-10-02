function applyDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    debugger;
    if (!applyvalidation(data, bpStation)) return false;

    TOPCO.tempData = data;
   // saveMBOItem(data);
 

    var resultData = TOPCO.ajax('../../Handlers/eForm048.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM048', key, val);
        }
    }
   // TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM206.Topic);
    return true;
}
function approveDoTransaction(data) {
    var bpStation = $("#hidBpStation").val();
    debugger;
    var Station = $("#hidStation input").val();
    if (Station == 2) {
        if (!applyvalidation(data, Station)) return false;
    }
    else {
        if (!approvevalidation(data, Station)) return false;
    }

    TOPCO.tempData = data;


    var resultData = TOPCO.ajax('../../Handlers/eForm048.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM048', key, val);
        }
    }

    return true;
}
function applyvalidation(data, bpStation) {
    var result = true;
    var msg = '';

    let score = $("div[name=score] input");
    var rows = score.length;
    for (var i = 0; i < rows; i++) {

        if (score[i].value == '') {
            msg += validateMsg['NoscoreValue'] + '\n';
            if (msg != '') alert(msg);
            return false;
        }
    }
    if ($("div[id=hidObj_score]").eq(bpStation - 1).find('input').val() == "") {
        msg += validateMsg['NoObj_scoreValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
    }
    return result;
}
function approvevalidation(data, Station) {
    debugger;
    var msg = '';
    var d2length = agent.FormTablesByName.FRM048_D2.Rows.length;
    var Status = false;
    for (var i = 2; i <= d2length; i++) {
        if (i < Station) {//第一主管
            if ($("div[id=txtObj_Comment]").eq(i - 1).find('input').val() == "") {//沒評語
                if (Number($("div[id=hidObj_score]").eq(i - 1).find('input').val()) >= 85) {//有沒有分數>=85
                    //err
                    msg += validateMsg['NoObj_CommentValue'] + '\n';
                    if (msg != '') alert(msg);
                    return false;
                }
            }
            else {//有評語
                Status = true;
            }
        }
        else {
                if (!Status) {//判斷前面主管是否有評語
                    if ($("div[id=txtObj_Comment]").eq(i - 1).find('input').val() == "") {//沒評語
                        if (Number($("div[id=hidObj_score]").eq(i - 1).find('input').val()) >= 85) {//有沒有分數>=85
                            //err
                            msg += validateMsg['NoObj_CommentValue'] + '\n';
                            if (msg != '') alert(msg);
                            return false;
                        }
                    }
                }
            if ($("div[id=hidObj_score]").eq(i - 1).find('input').val() == "") {
                msg += validateMsg['NoObj_scoreValue'] + '\n';
                if (msg != '') alert(msg);
                return false;
            }
        }
    }   
    return true;
}
function AHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm048.ashx?method=AHandle', tempData['FormData']);
    if (resultData.AHandle == "") {
        return false;
    }
    return true;
}
function BHandle(tempData) {
    var resultData = TOPCO.ajax('../../Handlers/eForm048.ashx?method=BHandle', tempData['FormData']);
    if (resultData.BHandle == "") {
        return false;
    }
    return true;
}

function FaceABShow(TEMP) {
    debugger;
    var rowspanValue = $("#id_" + TEMP).attr("rowspan");
    if (rowspanValue == 2) {
        $("#id_" + TEMP).attr("rowspan", "1");

        $('tr[id=' + TEMP + ']').hide();
    }
    else {
        $("#id_" + TEMP).attr("rowspan", "2");

        $('tr[id=' + TEMP + ']').show();
    }
   
}
function FaceShow(Temp) {
    debugger;
    $("div[id=ShowA]").hide();
    $("div[id=ShowB]").hide();
    $("div[id=ShowC]").hide();
    $("div[id=ShowD]").hide();
    $("div[id=ShowE]").hide();
    if (Temp == "A") {
        $("div[id=ShowA]").show();
    }
    else if (Temp == "B") {
        $("div[id=ShowB]").show();
    }
    else if (Temp == "C") {
        $("div[id=ShowC]").show();
    }
    else if (Temp == "D") {
        $("div[id=ShowD]").show();
    }
    else if (Temp == "E") {
        $("div[id=ShowE]").show();
    }
    else {
        $("div[id=ShowA]").show();
        $("div[id=ShowB]").show();
        $("div[id=ShowC]").show();
        $("div[id=ShowD]").show();
        $("div[id=ShowE]").show();
    }
    
}
function CalSelf_Score() {
    debugger;

    let score = $("div[name=score] input");
    let sWeights = $("div[name=weight] span");
    let memo = $("div[name=memo] input");

    var rows = score.length;
    var Total = numeral(0);
         //   $("div[id=txtself_score]").eq(i).find('input')[0].value = score[i].value;
     //   $("div[id=txtself_memo]").eq(i).find('input')[0].value = memo[i].value;
    for (var i = 0; i < rows; i++) {

        var realval = Number(score[i].value);
        if (score[i].value != '') {
            if (isNaN(realval) == true) {
                score[i].value = "";
            }
        }
        else {
            score[i].value = "";
        }
        if (score[i].value != "") {
            $("div[id=txtself_score]").eq(i).find('input')[0].value = score[i].value;

            var finishscore = Math.round(Number(score[i].value) * 100) / 100;
            if (finishscore > 100)
                finishscore = 100;
            score[i].value = finishscore;
            Total.add(finishscore * Number(sWeights[i].innerText) * 0.01);
        }
        $("div[id=txtself_memo]").eq(i).find('input')[0].value = memo[i].value;
    }
    var Totalscore = Math.round(Number(Total.value()) * 100) / 100;
    $("div[id=lblObj_score]").eq(0).find('span')[0].innerText = Totalscore;
    $("div[id=hidObj_score]").eq(0).find('input')[0].value= Totalscore;

    var TotalNumber = Totalscore;
    var lblclass = "丁";
    if (TotalNumber >= 95) {
        lblclass = "優";
    }
    else if (TotalNumber < 95 && TotalNumber >= 90) {
        lblclass = "甲上";
    }
    else if (TotalNumber < 90 && TotalNumber >= 85) {
        lblclass = "甲";
    }
    else if (TotalNumber < 85 && TotalNumber >= 80) {
        lblclass = "甲下";
    }
    else if (TotalNumber < 80 && TotalNumber >= 76) {
        lblclass = "乙上";
    }
    else if (TotalNumber < 76 && TotalNumber >= 72) {
        lblclass = "乙";
    }
    else if (TotalNumber < 72 && TotalNumber >= 68) {
        lblclass = "乙下";
    }
    else if (TotalNumber < 68 && TotalNumber >= 60) {
        lblclass = "丙";
    }

    $("div[id=lblObj_class]").eq(0).find('span')[0].innerText = lblclass;
    $("div[id=hidObj_class]").eq(0).find('input')[0].value = lblclass;
}
function CalManager_Score() {
    debugger;
    var Station = numeral(Number($("#hidStation input").val())).add(-1);
    let score = $("div[name=score] input");
   
    let sWeights = $("div[name=weight] span");
    let memo = $("div[name=memo] input");
    var rows = score.length;
    var Total = numeral(0);
    if (Station.value() > 1) {      
        $("div[name=score]").hide();
        $("div[name=memo]").hide();
    }
    else if (Station.value() < 0) {
        $("div[name=score]").hide();
        $("div[name=memo]").hide();
    }
    else {
        $("label[name=lblscore]").hide();
        $("label[name=lblmemo]").hide();

        for (var i = 0; i < rows; i++) {
            var realval = Number(score[i].value);
            if (score[i].value != '') {
                if (isNaN(realval) == true) {
                    score[i].value = "";
                }
            }
            else {
                score[i].value = "";
            }
            if (score[i].value != "") {
                $("div[id=txtmanager_score]").eq(i).find('input')[0].value = score[i].value;

                var finishscore = Math.round(Number(score[i].value) * 100) / 100;
                if (finishscore > 100)
                    finishscore = 100;
                score[i].value = finishscore;
                Total.add(finishscore * Number(sWeights[i].innerText) * 0.01);
            }
            $("div[id=txtmanager_memo]").eq(i).find('input')[0].value = memo[i].value;
        }
        var Totalscore = Math.round(Number(Total.value()) * 100) / 100;

        $("div[id=lblObj_score]").eq(Station.value()).find('span')[0].innerText = Totalscore;
        $("div[id=hidObj_score]").eq(Station.value()).find('input')[0].value = Totalscore;
        var TotalNumber = Totalscore;
        var lblclass = "丁";
        if (TotalNumber >= 95) {
            lblclass = "優";
        }
        else if (TotalNumber < 95 && TotalNumber >= 90) {
            lblclass = "甲上";
        }
        else if (TotalNumber < 90 && TotalNumber >= 85) {
            lblclass = "甲";
        }
        else if (TotalNumber < 85 && TotalNumber >= 80) {
            lblclass = "甲下";
        }
        else if (TotalNumber < 80 && TotalNumber >= 76) {
            lblclass = "乙上";
        }
        else if (TotalNumber < 76 && TotalNumber >= 72) {
            lblclass = "乙";
        }
        else if (TotalNumber < 72 && TotalNumber >= 68) {
            lblclass = "乙下";
        }
        else if (TotalNumber < 68 && TotalNumber >= 60) {
            lblclass = "丙";
        }

        $("div[id=lblObj_class]").eq(Station.value()).find('span')[0].innerText = lblclass;
        $("div[id=hidObj_class]").eq(Station.value()).find('input')[0].value = lblclass;
    }
}
function ApplyShowETitle() {
    debugger;
    var d2length = agent.FormTablesByName.FRM048_D2.Rows.length;
    var Station = numeral(Number($("#hidStation input").val())).add(-1);
    //var Station = $("#hidStation input").val();

    for (var i = 0; i < d2length; i++) {
        if (i == 0) {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_1]").find('input').val();
        }
        else if (i == 1) {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_2]").find('input').val();
        }
        else {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_3]").find('input').val();
        }

    }
    $("div[id=txtObj_Comment]").eq(1).hide();
    $("div[id=txtObj_Comment]").eq(2).hide();
    //for (var i = 0; i < d2length; i++) {
    //    $("div[id=txtGObj_score]").eq(i).hide();

    //    if (i < Number(Station.value())) {
    //        $("div[id=lblObj_score]").eq(i).find('span')[0].innerText = $("div[id=hidObj_score]").eq(i).find('input').val();
    //        $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = $("div[id=hidObj_class]").eq(i).find('input').val();
    //        $("div[id=lblObj_Comment]").eq(i).find('span')[0].innerText = $("div[id=txtObj_Comment]").eq(i).find('input').val();
    //    }
    //    else if (i == Number(Station.value())) {//該關卡開填寫評語
    //        $("div[id=txtObj_Comment]").eq(i).show();
    //        $("div[id=lblObj_Comment]").eq(i).hide();
    //        if (Number(Station.value()) >= 2) {//間接主管需填分數
    //            $("div[id=txtGObj_score]").eq(i).show();
    //            $("div[id=lblObj_score]").eq(i).hide();

    //        }
    //    }
    //    else if (Number(Station.value()) < 0) {
    //        $("div[id=txtObj_Comment]").eq(i).hide();
    //        $("div[id=lblObj_Comment]").eq(i).show();
    //        $("div[id=lblObj_score]").eq(i).find('span')[0].innerText = $("div[id=hidObj_score]").eq(i).find('input').val();
    //        $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = $("div[id=hidObj_class]").eq(i).find('input').val();
    //        $("div[id=lblObj_Comment]").eq(i).find('span')[0].innerText = $("div[id=txtObj_Comment]").eq(i).find('input').val();
    //    }
    //    else {
    //        $("div[id=txtObj_Comment]").eq(i).hide();
    //        $("div[id=lblObj_Comment]").eq(i).show();
    //    }


    //}

}
function ApproveShowETitle() {
    debugger;
    var d2length = agent.FormTablesByName.FRM048_D2.Rows.length;
    var Station = numeral(Number($("#hidStation input").val())).add(-1);
    //var Station = $("#hidStation input").val();
    
    for (var i = 0; i < d2length; i++) {
        if (i == 0) {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_1]").find('input').val();            
        }
        else if (i == 1) {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_2]").find('input').val();
        }
        else {
            $("div[id=lblFaceTitle]").eq(i).find('span')[0].innerText = $("div[id=txtFaceETitle1_3]").find('input').val();
        }

    }

    for (var i = 0; i < d2length; i++) {
        $("div[id=txtGObj_score]").eq(i).hide();
        $("div[id=txtObj_Comment]").eq(i).hide();
        $("div[id=lblObj_Comment]").eq(i).hide();
        $("div[id=lblObj_score]").eq(i).find('span')[0].innerText = $("div[id=hidObj_score]").eq(i).find('input').val();
        $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = $("div[id=hidObj_class]").eq(i).find('input').val();
        $("div[id=lblObj_Comment]").eq(i).find('span')[0].innerText = $("div[id=txtObj_Comment]").eq(i).find('input').val();
        if (Number(Station.value()) < 0) {//歸檔
            $("div[id=lblObj_Comment]").eq(i).show();

        }
        else if (Number(Station.value()) == 1) {//直屬主管
            $("div[id=lblObj_score]").eq(0).show();
            $("div[id=lblObj_class]").eq(0).show();
            $("div[id=lblObj_Comment]").eq(0).show();
            $("div[id=lblObj_score]").eq(1).show();
            $("div[id=lblObj_class]").eq(1).show();
            $("div[id=txtObj_Comment]").eq(1).show();
        }
        else {//間接主管
                if (i == Number(Station.value())) {
                    $("div[id=txtGObj_score]").eq(i).show();
                    $("div[id=lblObj_score]").eq(i).hide();
                    $("div[id=txtObj_Comment]").eq(i).show();
                }
                else if (i < Number(Station.value())) {
                    $("div[id=lblObj_Comment]").eq(i).show();
                }



            }
    }
    //    if (i < Number(Station.value())) {
    //    if (i < Number(Station.value())) {
    //        $("div[id=lblObj_score]").eq(i).find('span')[0].innerText = $("div[id=hidObj_score]").eq(i).find('input').val();
    //        $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = $("div[id=hidObj_class]").eq(i).find('input').val();
    //        $("div[id=lblObj_Comment]").eq(i).find('span')[0].innerText = $("div[id=txtObj_Comment]").eq(i).find('input').val();
    //    }
    //    else if (i == Number(Station.value())) {//該關卡開填寫評語
    //        $("div[id=txtObj_Comment]").eq(i).show();
    //        $("div[id=lblObj_Comment]").eq(i).hide();
    //        if (Number(Station.value()) >= 2) {//間接主管需填分數
    //            $("div[id=txtGObj_score]").eq(i).show();
    //            $("div[id=lblObj_score]").eq(i).hide();

    //        }
    //    }
    //    else if (Number(Station.value())<0) {
    //        $("div[id=txtObj_Comment]").eq(i).hide();
    //        $("div[id=lblObj_Comment]").eq(i).show();
    //        $("div[id=lblObj_score]").eq(i).find('span')[0].innerText = $("div[id=hidObj_score]").eq(i).find('input').val();
    //        $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = $("div[id=hidObj_class]").eq(i).find('input').val();
    //        $("div[id=lblObj_Comment]").eq(i).find('span')[0].innerText = $("div[id=txtObj_Comment]").eq(i).find('input').val();
    //    }
    //    else {
    //        $("div[id=txtObj_Comment]").eq(i).hide();
    //        $("div[id=lblObj_Comment]").eq(i).show();
    //    }
        
        
    //}

}
function saveMBOItem(data) {
    debugger;
    var d1length = agent.FormTablesByName.FRM048_D1.Rows.length;
    let score = $("div[name=score] input");
    let memo = $("div[name=memo] input");
    for (var i = 0; i < d1length; i++) {
        agent.FormTablesByName.FRM048_D1.Rows[i].self_score = score[i].value;
        agent.FormTablesByName.FRM048_D1.Rows[i].self_memo = memo[i].value;
     //   $("div[id=txtself_score]").eq(i).find('input')[0].value = score[i].value;
     //   $("div[id=txtself_memo]").eq(i).find('input')[0].value = memo[i].value;
    }
    
}




function GetNumber(i) {
    if (i > 9) {
        return i;
    }
    else {
        return '0' + i;
    }
}
function GetDate(val, str, el) {
    var Obj_score = $("div[id=lblObj_score]").eq(i).find('span')[0].innerText;
    if (Obj_score == "" || Obj_score=="0")
    debugger;
    return val;
} 
function txtObjscore(val, str, el) {
    debugger;
    var d2length = agent.FormTablesByName.FRM048_D2.Rows.length;
    var realval = Number(val);
    if (val != '') {
        if (isNaN(realval) == true) {
            val = "0";
        }
    }
    else {
        val = "0";
    }
    var finishscore = Math.round(Number(val) * 100) / 100;
    if (finishscore > 100) {
        finishscore = 100;
        val = 100;
        for (var i = 0; i < d2length; i++) {
            $("div[id=txtGObj_score]").eq(i).find('input').val(finishscore);
        }
    }
       

    var TotalNumber = finishscore;
    var lblclass = "丁";
    if (TotalNumber >= 95) {
        lblclass = "優";
    }
    else if (TotalNumber < 95 && TotalNumber >= 90) {
        lblclass = "甲上";
    }
    else if (TotalNumber < 90 && TotalNumber >= 85) {
        lblclass = "甲";
    }
    else if (TotalNumber < 85 && TotalNumber >= 80) {
        lblclass = "甲下";
    }
    else if (TotalNumber < 80 && TotalNumber >= 76) {
        lblclass = "乙上";
    }
    else if (TotalNumber < 76 && TotalNumber >= 72) {
        lblclass = "乙";
    }
    else if (TotalNumber < 72 && TotalNumber >= 68) {
        lblclass = "乙下";
    }
    else if (TotalNumber < 68 && TotalNumber >= 60) {
        lblclass = "丙";
    }
    for (var i = 0; i < d2length; i++) {
        if (agent.FormTablesByName.FRM048_D2.Rows[i].Obj_class == '') {
            $("div[id=hidObj_class]").eq(i).find('input').val(lblclass);
            $("div[id=lblObj_class]").eq(i).find('span')[0].innerText = lblclass;
        }
    }
    return val;
}






