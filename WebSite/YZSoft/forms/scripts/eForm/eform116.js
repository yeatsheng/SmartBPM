function applyDoTransaction(data, idx) {
    MailSave(data);
    if (!validation(data)) return false;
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
    var QuitDate = '';
    if ($('#hidQuitDate input').val() != '') {
        var QUITDate = new Date($('#hidQuitDate input').val().replace(/(\d{4})(\d{2})(\d{2})/, '$1-$2-$3'));
        QuitDate = '(' + formatInputDate(QUITDate) + ')';
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', data.FormData.FRM116.QuitUserName + " " + $('#uceFormHeader_lblFolio')[0].innerHTML + QuitDate);
    
    return true;
}
function approveDoTransaction(data) {
   
    var bpStation = $("#hidBpStation").val();
    if (!approvevalidation(data, bpStation)) return false;
    if (bpStation == 'D') {     
        MisSave(data);
    }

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

    return true;
}
function validationD1(frm116, frm116_D1) {

    debugger;
    var msg = '';
    var grid = agent.findGridFromTableName('', 'FRM116_D1');
    for (var i = 0; i < frm116_D1.length; i++) {
        if (grid.Blocks[i].Eles[7].getValue()=='' || frm116_D1[i].Receriver == '' || frm116_D1[i].Receriver.trim().length == 0) {
            msg += validateMsg['NoReceriverValue'] + '\n';
            $("label[id=lblReceriverTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
        if (frm116_D1[i].Receriver == frm116['QuitUser']) {
            msg += validateMsg['NowayReceriver1Value'] + frm116_D1[i].RelationRowGuid + " " + frm116_D1[i].Asdesc + validateMsg['NowayReceriver2Value'] + '\n';
            $("label[id=lblReceriverTitle]").addClass('font-red');
            if (msg != '') alert(msg);

            return false;
        }
    }
    return true;
}
function validation(data) {
    var result = true;
    var msg = '';
    var frm116 = data['FormData']['FRM116'];
    var frm116_D1 = data['FormData']['FRM116_D1'];
    $("label[id=lblQuitUserTitle]").removeClass('font-red');
    $("div[id=lblReceriverTitle]").removeClass('font-red');

    if (frm116['QuitUser'] == '' || frm116['QuitUser'].trim().length == 0 || $("#atcQuitUserTemp input")[0].value =='') {
        msg += validateMsg['NoQuitUserValue'] + '\n';
        $("label[id=lblQuitUserTitle]").addClass('font-red');
        if (msg != '') alert(msg);

        return false;
    }
    if (frm116_D1.length <= 0) {
        msg += validateMsg['NoDataValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
    }
    result = validationD1(frm116,frm116_D1);
   
    return result;
}
function approvevalidation(data, bpStation) {
    var result = true;
    var msg = '';
    var frm116 = data['FormData']['FRM116'];
    var frm116_D1 = data['FormData']['FRM116_D1'];

    if (bpStation == 'A' || bpStation == 'B') {
        result = validationD1(frm116,frm116_D1);
    }

    if (bpStation == 'D') {
        var selectval = $("#ddlMis").find('select option:selected').val();
        if (selectval != "") {
            var enpno = YZSoft.LoginUser.Account;

            if (selectval == enpno) {
                msg += validateMsg['NowayMisValue'] + '\n';
                if (msg != '') alert(msg);
                result = false;
            }
        }
    }
    return result;
}
function ApplyShowUI() {
    var username = $('#hidQuitUserName input').val();
    var user = $('#hidQuitUser input').val();
    if (user != '' && username != '') {
        var UserName = user + ' ' + username;
        TOPCO.setAutoComplete('atcQuitUserTemp', UserName, user);
    }

    var grid = agent.findGridFromTableName('', 'FRM116_D1');
    var count = grid.Blocks.length;
    if (count > 0) {
        if (count == 1) {
            var state = true;
            for (var i = 1; i <= 6; i++) {
                if (grid.Blocks[0].Eles[i].getValue() != '') {
                    state = false;
                    break;
                }               
            }  
            if (state) {
                agent.findGridFromTableName('', 'FRM116_D1').clearBlocks();
                return;
            }
        }
        initD1AutoComplete();
        let lblAsdescTemp = $("label[name=lblAsdescTemp]");
        for (var i = 0; i < count; i++) {
                lblAsdescTemp[i].innerText = grid.rows[i]['bpmformdbconnstring:frm116_d1.asdesc'];
        }
    }
}
function ApproveShowUI() {
    var bpStation = $("#hidBpStation").val();
    var StationC = "C";
    var StationD = "D";
    
    var count = agent.FormTablesByName.FRM116_D1.Rows.length
    if (count > 0) {
        $("#rowD1NoData").hide();
    }  
    $("div[name=ReceriverName]").hide();
    $("#MisUI").hide();
    $("#DesigneeUI").hide();

    let lblAsdescTemp = $("label[name=lblAsdescTemp]");
    for (var i = 0; i < count; i++) {
        lblAsdescTemp[i].innerText = agent.FormTablesByName.FRM116_D1.Rows[i]['Asdesc'];
    }
    if (bpStation == "" || bpStation == "FINISH") {//歸檔//FINISH
        bpStation = "Z";
    }
    if (bpStation < StationC) {
        initD1AutoComplete();
        $("#DesigneeUI").show();
    }
    if (bpStation >= StationC) {
        $("div[name=Receriver]").hide();
        $("div[name=ReceriverName]").show();   
        let lblReceriverName = $("div[name=lblReceriverName] span");
        for (var i = 0; i < count; i++) {          
            var recerivername = agent.FormTablesByName.FRM116_D1.Rows[i]['ReceriverName'];
            lblReceriverName[i].innerText = recerivername;
        }    
    }
    if (bpStation >= StationD) {
        $("#MisUI").show();  
        $("#MisApply").hide();
        $("#MisApprove").hide();

        var PointSendUserName = $("#hidPointSendUserName input").val().split(';');
        $("#MisApply").show();
        if ($("#hidPointSendUserName input").val() != '') {
            $("#MisApprove").show();
            for (var i = 0; i < PointSendUserName.length; i++) {
                var UserName = PointSendUserName[i].split('_');
                var lblMis = $("div[id=lblMis]").find('span')[0].innerText;
                if (lblMis != '') {
                    $("div[id=lblMis]").find('span')[0].innerText += "=>";
                }
                $("div[id=lblMis]").find('span')[0].innerText += UserName[1];
            }
        }
        if (bpStation != StationD) {
            $("#MisApply").hide();
            $("#MisApprove").show();
        }     
    }
}
function atcReceriverTempValueChange(e, row, text) {
    var $this = $('#' + e.target.id).parent().parent().parent().parent().parent().parent();
    if (row != null) {
        $($this).find('#hidReceriver input').val(row.EMPNO);
        $($this).find('#hidReceriverName input').val(row.EMPNAMEC);
    } else {
        $($this).find('#hidReceriver input').val('');
        $($this).find('#hidReceriverName input').val('');
    }
}
function atcQuitUserTempValueChange(e, row, text) {

    if (row === undefined) {
        return;
    }
    TOPCO.showLoading(true);
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm116.ashx?method=Assets&COCODE=' + row.COCODE + '&EMPNO=' + row.EMPNO + '&EMPNAMEC=' + row.EMPNAMEC,
        success: function (result) {
            try {
                var resultData = JSON.parse(result);
                var grid = agent.findGridFromTableName('', 'FRM116_D1');
                grid.clearBlocks();//清空
                $("#rowD1NoData").show();
                if (resultData['Assets'].length > 0) {
                    $("#rowD1NoData").hide();
                    for (var i = 0; i < resultData['Assets'].length; i++) {
                        grid.appendBlock(0);//增加一行明細
                        let lblAsno = $("div[name=lblAsno] span");
                        let lblAsdesc = $("div[name=hidAsdesc] input");
                        let lblAsdescTemp = $("label[name=lblAsdescTemp]");
                        let lblCoabbv = $("div[name=lblCoabbv] span");
                        let lblKeepdeptnon = $("div[name=lblKeepdeptnon] span");
                        let lblKeepusern = $("div[name=lblKeepusern] span");
                        let lblStorage = $("div[name=lblStorage] span");

                        lblAsno[i].innerText = resultData['Assets'][i].ASNO;
                        lblAsdescTemp[i].innerText = resultData['Assets'][i].ASDESC;
                        lblAsdesc[i].value = resultData['Assets'][i].ASDESC;
                        lblCoabbv[i].innerText = resultData['Assets'][i].COABBV;
                        lblKeepdeptnon[i].innerText = resultData['Assets'][i].KEEPDEPTNON;
                        lblKeepusern[i].innerText = resultData['Assets'][i].KEEPUSERN;
                        lblStorage[i].innerText = resultData['Assets'][i].STORAGE;
                        var $table = $('#tableD1').find('div#Receriver table').eq(i);
                        TOPCO.resetAutoComplete($table, (i + 1).toString());
                    }
                }
                else {
                    var msg = '';
                    msg += validateMsg['NoFindDataValue'] + '\n';
                    if (msg != '') alert(msg);
                }
                $('#hidQuitUser input').val(row.EMPNO);
                $('#hidQuitUserName input').val(row.EMPNAMEC);
                if (resultData['Leader'].length > 0) {
                    $('#hidQuitUserLeader input').val(resultData['Leader'][0].EMPNO);
                    $('#hidQuitUserLeaderName input').val(resultData['Leader'][0].EMPNAMEC);
                }
                if (resultData['LeaveDate'].length > 0) {
                    $('#hidQuitDate input').val(resultData['LeaveDate'][0].LeaveDate);              
                }
            } catch (e) {
               
            }
          
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
        }
    });
}
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function initD1AutoComplete() {
    var grid = agent.findGridFromTableName('', 'FRM116_D1');  
    var count = grid.Blocks.length;
    if (count > 0) {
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
}
//一鍵指派交接人 將 AutoComplete(atcDesignee) 中選取的使用者資訊複製到每一列的接收人(Receriver)
function DoingSendUser() {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM116_D1');
    var count = grid.Blocks.length;
    if (count > 0) {
        let hidReceriver = $("div[name=hidReceriver] input");
        let hidReceriverName = $("div[name=hidReceriverName] input");
        var userName = $("#atcDesignee input")[0].value;
        if (userName != "") {
            for (var i = 0; i < count; i++) {
                var user = $("#atcDesignee input")[0].value.split(' ');
                var tableid = $('#tableD1').find('div#Receriver table').eq(i)[0].id;                    
                hidReceriver[i].value = user[0];
                hidReceriverName[i].value = user[1];
                TOPCO.setAutoComplete(tableid, userName, user[0]);
            }             
        }
    }
}

function DoingLeaderTo() {
    debugger;
    var cocodeVal = YZSoft.LoginUser.CoCode;
    var QuitUserNo = $("#atcQuitUserTemp_txt_Value").val(); // 離職人工號
    if (!QuitUserNo) { return; }

    var resultData = TOPCO.ajax('../../Handlers/eForm116.ashx?method=GetQuitUserLeaderValue&cocode=' + cocodeVal + '&QuitUser=' + QuitUserNo);

    if (resultData && resultData.Data && resultData.Data.length > 0) {
        var empno = resultData.Data[0].empno;
        var empnamec = resultData.Data[0].empnamec;
        var combinedValue = empno + " " + empnamec; // 組合 empno 和 empnamec

        //$("input[id$='atcReceriverTemp_txt_Value']").each(function (index) {
        //    var hiddenInput = $(this);
        //    var textInput = hiddenInput.closest("td").find("input[id$='atcReceriverTemp_txt_Text']");

        //    if (hiddenInput.length > 0 && textInput.length > 0) {
        //        // 更新欄位，隱藏欄位只存 empno，顯示欄位存 empno + empnamec
        //        hiddenInput.val(empno);
        //        textInput.val(combinedValue);
        //    }
        //});

        var grid = agent.findGridFromTableName('', 'FRM116_D1');
        //var count = grid.Blocks.length;
        var count = grid?.Blocks?.length || 0; //使用 ?. 和 || 避免 grid.Blocks 為 null 或 undefined
        if (count === 0) { return; }

        //先取得隱藏欄位，下面才存得了值
        let hidReceriver = $("div[name=hidReceriver] input");
        let hidReceriverName = $("div[name=hidReceriverName] input");

        for (var i = 0; i < count; i++) {
            var tableid = $('#tableD1').find('div#Receriver table').eq(i)[0].id;

            // 更新隱藏欄位和顯示欄位
            hidReceriver[i].value = empno;
            hidReceriverName[i].value = empnamec;

            // 設定自動完成
            TOPCO.setAutoComplete(tableid, combinedValue, empno);
        }

        //alert("接收人已成功更新為：" + combinedValue);
    } else {
        //alert("未找到對應的接收人資料！");
    }
}


function DoingUserNameDeleteNO(data) {
    for (var i = 0; i < data.FormData.FRM116_D1.length; i++) {
        var D1_ReceriverName = data.FormData.FRM116_D1[i].ReceriverName.split(' ');
        data.FormData.FRM116_D1[i].ReceriverName = D1_ReceriverName[1];
    }
    
}
function MisSave(data) {
    var selectval = $("#ddlMis").find('select option:selected').val();
    if (selectval != '') {
        var selecttext = $("#ddlMis").find('select option:selected').text();
        var PointSendUser = data.FormData.FRM116.PointSendUser;
        var PointSendUserName = data.FormData.FRM116.PointSendUserName;

        if (PointSendUser != '') {
            PointSendUser += ';' + selectval;
            PointSendUserName += ';' + selectval + '_' + selecttext;
        }
        else {
            PointSendUser = selectval;
            PointSendUserName = selectval + '_' + selecttext;
        }
        data.FormData.FRM116.PointSendUser = PointSendUser;
        data.FormData.FRM116.PointSendUserName = PointSendUserName;
        data.FormData.FRM116.HasPointSendUser = 'Y';
    }
    else {
        data.FormData.FRM116.HasPointSendUser = 'N';
    }
}
function MailSave(data) {
    var frm116 = data['FormData']['FRM116'];
    var frm116_D1 = data['FormData']['FRM116_D1'];
    frm116.iseMail = 'N';
    for (var i = 0; i < frm116_D1.length; i++) {
        if (frm116_D1[i].Asdesc.includes("@")) {
            frm116.iseMail = 'Y';
            break;
        }
    }   
}