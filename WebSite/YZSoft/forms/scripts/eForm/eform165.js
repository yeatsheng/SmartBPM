function applyDoTransaction(data, index) {
    FileUpdate(data);
    TOPCO.tempData = data;

    if (!validation(data)) return false;


    var resultData;
    if (index == 0) {
        resultData = TOPCO.ajax('../../Handlers/eForm165.ashx?method=DoTransactionTemp', data['FormData']);
    }
    else {
        resultData = TOPCO.ajax('../../Handlers/eForm165.ashx?method=DoTransaction', data['FormData']);
    }

    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM165', key, val);
        }
    }
   
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM165.Topic);
    return true;

}
function approveDoTransaction(data) {
    var resultData = TOPCO.ajax('../../Handlers/eForm165.ashx?method=DoTransaction', data['FormData']);

    if (resultData.DestinationFinish == "") {
        return false;
    }
    data['FormData']['FRM165'].IPR_ID = resultData.IPR_ID;
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM165', key, val);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM165.Topic);
    return true;
}
function validation(data) {    
    var result = true;
    var msg = '';

    var frm165 = data['FormData']['FRM165'];
    var frm165d1s = data['FormData']['FRM165_D1']

    $("label[id=lblTopicTitle]").removeClass('font-red');
    $("label[id=lblContextTitle]").removeClass('font-red');

    //檢查主旨&說明
    if (frm165['Topic'] == '' || frm165['Topic'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTopicValue'] + '\n';
        $("label[id=lblTopicTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;

    }
    if (frm165['Context'] == '' || frm165['Context'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoContextValue'] + '\n';
        $("label[id=lblContextTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;

    }
    $("label[name=lblPT_NationTitle]").removeClass('font-red');
    $("label[name=lblPT_NameTitle]").removeClass('font-red');
    $("label[name=lblPT_InventorTitle]").removeClass('font-red');
    $("label[name=lblPT_OwnerTitle]").removeClass('font-red');
    $("label[name=lblPT_ManualNameTitle]").removeClass('font-red');
    var Nation = [];
    for (var i = 0; i < frm165d1s.length; i++) {
        let frm165d1 = frm165d1s[i];
        if (frm165d1['PT_NationID'] == '' || frm165d1['PT_NationID'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoNationValue'] + '\n';
            $("label[name=lblPT_NationTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm165d1['PT_Name'] == '' || frm165d1['PT_Name'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoNameValue'] + '\n';
            $("label[name=lblPT_NameTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm165d1['PT_Inventor'] == '' || frm165d1['PT_Inventor'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoInventorValue'] + '\n';
            $("label[name=lblPT_InventorTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm165d1['PT_Owner'] == '' || frm165d1['PT_Owner'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoOwnerValue'] + '\n';
            $("label[name=lblPT_OwnerTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm165d1['PT_ManualFileID'] == '' || frm165d1['PT_ManualFileID'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoManualNameValue'] + '\n';
            $("label[name=lblPT_ManualNameTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
       
        Nation.push(frm165d1['PT_NationID']);
    }
    var resultD1 = Nation.filter((item, index, arr) => {
        return arr.indexOf(item) === index;
    })//去除陣列重複值
    if (resultD1.length != frm165d1s.length) {
        msg += validateMsg['ReNationValue'] + '\n';
        if (msg != '') alert(msg);
        return false;

    }
    return true;

}
function ApplyShowUI() {
    let lblNationTitle = $("label[name=lblPT_NationTitle]");
    let lblNameTitle = $("label[name=lblPT_NameTitle]");
    let lblInventorTitle = $("label[name=lblPT_InventorTitle]");
    let lblOwnerTitle = $("label[name=lblPT_OwnerTitle]");
    let lblManualNameTitle = $("label[name=lblPT_ManualNameTitle]");

    for (var i = 0; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblInventorTitle[i].innerText = validateMsg['InventorValue'];
        lblOwnerTitle[i].innerText = validateMsg['OwnerValue'];
        lblManualNameTitle[i].innerText = validateMsg['ManualNameValue'];

    }

}
function ApproveShowUI() {
    var count = agent.FormTablesByName.FRM165_D1.Rows.length;
    let lblNationTitle = $("label[name=lblPT_NationTitle]");
    let lblNameTitle = $("label[name=lblPT_NameTitle]");
    let lblInventorTitle = $("label[name=lblPT_InventorTitle]");
    let lblOwnerTitle = $("label[name=lblPT_OwnerTitle]");
    let lblManualNameTitle = $("label[name=lblPT_ManualNameTitle]");

    for (var i = 0; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblInventorTitle[i].innerText = validateMsg['InventorValue'];
        lblOwnerTitle[i].innerText = validateMsg['OwnerValue'];
        lblManualNameTitle[i].innerText = validateMsg['ManualNameValue'];

    }
    if (count > 1) {

        let Iditem = $("td[name=D1ItemId");
        var Idrows = Iditem.length;
        for (var i = 0; i < Idrows; i++) {
            Iditem.eq(i).show();
        }
    }
}

function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM165_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length;
    let lblNationTitle = $("label[name=lblPT_NationTitle]");
    let lblNameTitle = $("label[name=lblPT_NameTitle]");
    let lblInventorTitle = $("label[name=lblPT_InventorTitle]");
    let lblOwnerTitle = $("label[name=lblPT_OwnerTitle]");
    let lblManualNameTitle = $("label[name=lblPT_ManualNameTitle]");

    for (var i = 0; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblInventorTitle[i].innerText = validateMsg['InventorValue'];
        lblOwnerTitle[i].innerText = validateMsg['OwnerValue'];
        lblManualNameTitle[i].innerText = validateMsg['ManualNameValue'];

    }

    if (count > 1) {

        let Iditem = $("td[name=D1ItemId");
        var Idrows = Iditem.length;
        for (var i = 0; i < Idrows; i++) {
            Iditem.eq(i).show();
        }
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
    var grid = agent.findGridFromTableName('', 'FRM165_D1');
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    grid.deleteBlocks(index - 1, 1);
    var count = grid.Blocks.length;
    if (count == 1) {
        let Iditem = $("td[name=D1ItemId");
        var Idrows = Iditem.length;
        for (var i = 0; i < Idrows; i++) {
            Iditem.eq(i).hide();
        }
        let item = $("td[name=DelD1Item]");
        var rows = item.length;
        for (var i = 0; i < rows; i++) {
            item.eq(i).hide();
        }
        let additem = $("td[id=AddD1Item]");
        additem.attr("colspan", 2)
    }
}

function NationValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').text();
}

function FileUpdate(data) {
    var FileCount = $("#tableD1 tr").length-2;
    for (var i = 1; i < FileCount + 1; i++) {
        var fileid = $("#tableD1 tr").eq(i).find("#attFileID").find("[uploadid]").attr("fileid");
        var filename =$("#tableD1 tr").eq(i).find("#attFileID").find("[uploadid]").attr("filename");
        if (typeof fileid == 'undefined') {
            fileid = "";
        }
        if (typeof filename == 'undefined') {
            filename = "";
        }
        data.FormData.FRM165_D1[i - 1].PT_ManualFileID = fileid;
        data.FormData.FRM165_D1[i - 1].PT_ManualName = filename; 
    }
     
}
function FileUpdateShow(val, str, el) {
    if (val != "") {
        arr = val.split(';');
        if (arr.length > 1) {
            el.children[0].children[1].children[0].remove();
        }     
    }
}
