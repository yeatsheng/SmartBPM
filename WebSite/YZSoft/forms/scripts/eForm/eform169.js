function applyDoTransaction(data,idx) {
    if (idx == 1) {//送件才新增
        atcAccompanyValue(data);
    }
    var bpStation = $("#hidBpStation").val();
    if (!validation(data, bpStation)) return false;
    

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm169.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM169', key, val);
        }
    }
    
    return true;
}
function approveDoTransaction(data) {

    var bpStation = $("#hidBpStation").val();
    if (!validationApprove(data, bpStation)) return false;

    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm169.ashx?method=DoTransaction', data['FormData']);

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM169', key, val);
        }
    }

    return true;
}

function validation(data, bpStation) {
    var result = true;
    var msg = '';
    var frm169 = data['FormData']['FRM169'];

    $("label[id=lblDateTitle]").removeClass('font-red');
    $("label[id=lblPlaceTitle]").removeClass('font-red');
    $("label[id=lblAuditTitle]").removeClass('font-red');
    $("label[id=lblFaultMemoTitle]").removeClass('font-red');
   

    if (frm169['AuditDate'] == '' || frm169['AuditDate'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoDateValue'] + '\n';
        $("label[id=lblDateTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm169['AuditPlace'] == '' || frm169['AuditPlace'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoPlaceValue'] + '\n';
        $("label[id=lblPlaceTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm169['AuditEmpno'] == '' || frm169['AuditEmpno'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoAuditValue'] + '\n';
        $("label[id=lblAuditTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (!validationD1(data)) return false;
    if (frm169['FaultMemo'] == '' || frm169['FaultMemo'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoFaultMemoValue'] + '\n';
        $("label[id=lblFaultMemoTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    
    return result;
}
function atcAccompanyValue(data) {
    var cosign = data.FormData.APP_EFORM_COSIGN;
    var frm169 = data['FormData']['FRM169'];
    for (var i = 0; i < cosign.length; i++) {
        if (cosign[i].CosignUser == frm169['Accompany'].toString()) {
            return;
        }          
    }
    if (frm169['Accompany'] != '') {
        let newData = {
            CosignUser: frm169['Accompany'],
            CosignUserName: frm169['AccompanyName'],
            RelationRowGuid: '',
            RowPrimaryKeys: ''
        };
        data.FormData.APP_EFORM_COSIGN.push(newData);
    }
}
function validationD1(data) {
    var result = true;
    var msg = '';
    var frm169_D1 = data['FormData']['FRM169_D1'];

    var Clause = [];

    
    for (var i = 0; i < frm169_D1.length; i++) {
        if (frm169_D1[i].Clause == '' || frm169_D1[i].Clause.trim().length == 0) {
            result = false;
            msg += validateMsg['NOValue'] + (i + 1).toString() + validateMsg['NoClauseValue'] + '\n';           
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169_D1[i].Content == '' || frm169_D1[i].Content.trim().length == 0) {
            result = false;
            msg += validateMsg['NOValue'] + (i + 1).toString() + validateMsg['NoClauseValue'] + '\n';   
            if (msg != '') alert(msg);
            return false;
        }   
        Clause.push(frm169_D1[i].Clause);
    }
    var resultD1 = Clause.filter((item, index, arr) => {
        return arr.indexOf(item) === index;
    })//去除陣列重複值
    if (resultD1.length != frm169_D1.length) {
        msg += validateMsg['ReClauseValue'] + '\n';
        if (msg != '') alert(msg);
        return false;
       
    }
    return result;
}

function validationApprove(data, bpStation) {

    var result = true;
    var msg = '';
    var d1other = "0";
    var d1length = agent.FormTablesByName.FRM169_D1.Rows.length;

    var frm169 = data['FormData']['FRM169'];
    if (bpStation == "B") {
        if (agent.FormTablesByName.FRM169.Rows[0].CoCode == "A") {
            for (var i = 0; i < d1length; i++) {
                if (agent.FormTablesByName.FRM169_D1.Rows[i].ClauseName == "其他") {
                    d1other = "1";
                    break;
                }
            }
            $("label[id=lblSHAdminTitle]").removeClass('font-red');
            if (d1other=="1" &&(frm169['SHAdmin'] == '' || frm169['SHAdmin'].trim().length == 0)) {
                result = false;
                msg += validateMsg['NoSHAdminValue'] + '\n';
                $("label[id=lblSHAdminTitle]").addClass('font-red');
                if (msg != '') alert(msg);
                return false;
            }
        }
    }
    if (bpStation == "C") {
        $("label[id=lblFaultReasonTitle]").removeClass('font-red');
        $("label[id=lblCorrectiveTitle]").removeClass('font-red');
        $("label[id=lblPreventTitle]").removeClass('font-red');
        $("label[id=lblDueDateTitle]").removeClass('font-red');


        if (frm169['FaultReason'] == '' || frm169['FaultReason'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoFaultReasonValue'] + '\n';
            $("label[id=lblFaultReasonTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['Corrective'] == '' || frm169['Corrective'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoCorrectiveValue'] + '\n';
            $("label[id=lblCorrectiveTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['Prevent'] == '' || frm169['Prevent'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoPreventValue'] + '\n';
            $("label[id=lblPreventTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['DueDate'] == '' || frm169['DueDate'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoDueDateValue'] + '\n';
            $("label[id=lblDueDateTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
    }
    if (bpStation == "E") {
        $("label[id=lblImproveMemoTitle]").removeClass('font-red');
        $("label[id=lblTrackConfirmTitle]").removeClass('font-red');
        $("label[id=lblCloseCaseTitle]").removeClass('font-red');

        if (frm169['ImproveMemo'] == '' || frm169['ImproveMemo'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoImproveMemoValue'] + '\n';
            $("label[id=lblImproveMemoTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['TrackConfirm'] == '' || frm169['TrackConfirmName'] == '' || frm169['TrackConfirm'].trim().length == 0 || frm169['TrackConfirmName'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoTrackConfirmValue'] + '\n';
            $("label[id=lblTrackConfirmTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm169['CloseCase'] == '' || frm169['CloseCase'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoCloseCaseValue'] + '\n';
            $("label[id=lblCloseCaseTitle]").addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
       
    }
    return result;
}
function atcAuditValueChange(e, row, text) {
   
    if (row != null) {
        $('#hidAuditCoCode input').val(row.COCODE);
        $('#hidAuditDeptno input').val(row.DEPTNO);
        $('#hidAuditDeptName input').val(row.DEPTABBV);
        $('#hidAuditEmpName input').val(row.EMPNAMEC);
        $('#hidAuditDeptEmpName input').val(row.DEPTABBV+" "+row.EMPNAMEC);
    }
}
function ClauseNameValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').text();
}
function TitleKeyValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').attr('titlekey');
}
function BproleIDValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').attr('bproleid');
}

function ApplyShowUI() {
    var grid = agent.findGridFromTableName('', 'FRM169_D1');//取得BPM明細物件
    var count = grid.Blocks.length;
    if (count > 1) {
        let title = $("td[id=DelD1ItemTitle]");
        title.show();
        let item = $("td[name=DelD1Item]");
        var rows = item.length;
        for (var i = 0; i < rows; i++) {
            item.eq(i).show();
        }
        let additem = $("td[id=AddD1Item]");
        additem.attr("colspan", 4)
    }
    var Accompany = agent.FormTablesByName.FRM169.Rows[0].Accompany;//取得會稽人員
    if (typeof (Accompany) != 'undefined' && Accompany!='') {
        var cosign = TOPCO.getCosignUsers();//取得全會簽      

        for (var i = 0; i < cosign.length; i++) {
            if (cosign[i]['CosignUser'] == Accompany) {
                cosign.splice(i, 1);                
                break;
            }
        }
        var newcosign = "";
        TOPCO.clearCosignUsers("");
        for (var i = 0; i < cosign.length; i++) {
            newcosign = cosign[i]['CosignUser'];              
            TOPCO.appendCosignUsers(newcosign);                          
        }                   
    }
}

function ApproveShowUI() {

    var bpStation = $("#hidBpStation").val();
    var AuditDateTemp = new Date(agent.FormTablesByName.FRM169.Rows[0].AuditDate);
    var AuditDate = formatInputDate(AuditDateTemp);
    var d1length = agent.FormTablesByName.FRM169_D1.Rows.length;
    var d1other = "0";
    
    $("div[id=lblAuditDate]").find('span')[0].innerText = AuditDate;
    var StationB = "B";
    var StationC = "C";
    var StationE = "E";
    if (bpStation == "0") {//歸檔
        bpStation = "Z";
    }
    $("#lbltxtFaultMemoNote1").hide();
    $("#lbltxtFaultMemoNote2").hide();
    $("#lbltxtFaultMemoNote3").hide();
    $("#Note").hide();
    $("#UserG").hide();
    if (bpStation >= StationB) {
        if (agent.FormTablesByName.FRM169.Rows[0].CoCode == "A") {
            for (var i = 0; i < d1length; i++) {
                if (agent.FormTablesByName.FRM169_D1.Rows[i].ClauseName == "其他") {
                    d1other = "1";
                    break;
                }
            }
            if (d1other == "1") {
                $("#UserG").show();
                if (bpStation == StationB) {                   
                    $("#UserGApprove").hide();
                }
                else {
                    $("#UserGApply").hide();
                    $("span[name=caseBstar]").hide();
                }
            }
            
        }
        
    }
    if (bpStation >= StationC) {
        if (bpStation == StationC) {
            $("div[id=uctFaultReason_lblData]").hide();
            $("div[id=uctCorrective_lblData]").hide();
            $("div[id=uctPrevent_lblData]").hide();
            $("div[id=lblDueDate]").hide();
            $("#Note").show();    
            $("#lbltxtFaultMemoNote1").show();
            $("#lbltxtFaultMemoNote2").show();
            $("#lbltxtFaultMemoNote3").show();
        }

        if (bpStation > StationC) {
            $("span[name=caseCstar]").hide();
            $("div[id=txtFaultReason]").hide();
            $("div[id=txtCorrective]").hide();
            $("div[id=txtPrevent]").hide();
            $("div[id=dtpDueDate]").hide();
            if (agent.FormTablesByName.FRM169.Rows[0].DueDate != "") {
                var DueDateTemp = new Date(agent.FormTablesByName.FRM169.Rows[0].DueDate);           
                var DueDate = formatInputDate(DueDateTemp);
                $("div[id=lblDueDate]").find('span')[0].innerText = DueDate;
            }
        }
    }
    else {
        $("div[id=CaseC]").hide();
    }

    if (bpStation >= StationE) {
        if (bpStation == StationE) {
            $("div[id=uctImproveMemo_lblData]").hide();
            $("div[id=uctTrackConfirmName_lblData]").hide();
            $("div[id=lblCloseCaseName]").hide();
            $("div[id=TrackConfirmApprove]").hide();
            $("div[id=CloseCaseApprove]").hide();           
            TOPCO.showAllAttachDel(false);
            if ($("#ddlTrackConfirm select").val() == '4') {
                $("div[id=txtTrackConfirmName]").show();
            }
        }
        if (bpStation > StationE) {
            $("span[name=caseEstar]").hide();
            $("div[id=txtImproveMemo]").hide();
            $("div[id=ddlTrackConfirm]").hide();
            $("div[id=ddlCloseCase]").hide();
            $("#lblTrack2ConfirmName").text($("#txtTrackConfirmName input").val());
            $("#lblClose2CaseName span").text($("#hidCloseCaseName input").val());
           $("div[id=TrackConfirmApply]").hide();
            $("div[id=CloseCaseApply]").hide();
        }
    }
    else {
        $("div[id=CaseE]").hide();
    }
}

function addD1Row() {
  
    var grid = agent.findGridFromTableName('', 'FRM169_D1');//取得BPM明細物件
    
    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length;
    if (count > 1) {
        let title = $("td[id=DelD1ItemTitle]");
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
    var grid = agent.findGridFromTableName('', 'FRM169_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    grid.deleteBlocks(index - 1, 1);
    var count = grid.Blocks.length;
    if (count == 1) {
        let title = $("td[id=DelD1ItemTitle]");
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
function TrackConfirmValueChange(val, e, target) {
    
    if (val == '4') {
        $(target).show();
        $("#txtTrackConfirmName input").val("");
        return '';
    }   
    else {
        $(target).hide();
        var valtmp = $(target).parent().prev().children().find('select option:selected').text();
        $("#txtTrackConfirmName input").val(valtmp);
        return valtmp;
    }   
    
}
function TrackConfirmNameValueChange(val, e, target) {
   
    $("#lblTrack2ConfirmName span").val(val);
    return val;
}

function CloseCaseValueChange(val, e, target) {
    
    var valtmp = $(target).parent().find('select option:selected').text();
    $("#hidCloseCaseName input").val(valtmp);
    return valtmp;
}
function CloseCaseNameValueChange(val, e, target) {
    
    $("#lblClose2CaseName span").val(val);
    return val;
}






