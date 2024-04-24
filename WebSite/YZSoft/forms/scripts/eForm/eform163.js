function applyDoTransaction(data, index) {
    FileUpdate(data);
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    var resultData;
    if (index == 0) {
        resultData = TOPCO.ajax('../../Handlers/eForm163.ashx?method=DoTransactionTemp', data['FormData']);
    }
    else {
        resultData = TOPCO.ajax('../../Handlers/eForm163.ashx?method=DoTransaction', data['FormData']);
    }
    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM163', key, val);
        }
    }
    
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM163.Topic);
    return true;
}

function approveDoTransaction(data) {
    var resultData = TOPCO.ajax('../../Handlers/eForm163.ashx?method=DoTransaction', data['FormData']);

    if (resultData.DestinationFinish == "") {
        return false;
    }
    data['FormData']['FRM163'].IPR_ID = resultData.IPR_ID;

    //將要寫入的資料補充進去
    for (let i = 0; i < Object.keys(resultData).length; i++) {
        var key = Object.keys(resultData)[i];
        var val = resultData[key];
        if (val != null) {
            TOPCO.setFormValue('FRM163', key, val);
        }
    }
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', $('#uceFormHeader_lblFolio')[0].innerHTML + ' ' + data.FormData.FRM163.Topic);
    return true;
}
function validation(data) {
    
    var result = true;
    var msg = '';
    var frm163 = data['FormData']['FRM163'];
    var frm163d1s = data['FormData']['FRM163_D1']

    $("label[id=lblTopicTitle]").removeClass('font-red');
    $("label[id=lblContextTitle]").removeClass('font-red');

    if (frm163['Topic'] == '' || frm163['Topic'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoTopicValue'] + '\n';
        $("label[id=lblTopicTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    if (frm163['Context'] == '' || frm163['Context'].trim().length == 0) {
        result = false;
        msg += validateMsg['NoContextValue'] + '\n';
        $("label[id=lblContextTitle]").addClass('font-red');
        if (msg != '') alert(msg);
        return false;
    }
    //檢查專利明細
    $("label[name=lblTM_NationTitle]").removeClass('font-red');
    $("label[name=lblTM_NameTitle]").removeClass('font-red');
    $("label[name=lblTM_ColorTitle]").removeClass('font-red');
    $("label[name=lblTM_LogoTitle]").removeClass('font-red');
    $("label[name=lblTM_ProductsTitle]").removeClass('font-red');
    var Nation = [];
    for (var i = 0; i < frm163d1s.length; i++) {
        let frm163d1 = frm163d1s[i];
        if (frm163d1['TM_NationID'] == '' || frm163d1['TM_NationID'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoNationValue'] + '\n';
            $("label[name=lblTM_NationTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm163d1['TM_Name'] == '' || frm163d1['TM_Name'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoNameValue'] + '\n';
            $("label[name=lblTM_NameTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm163d1['TM_Color'] == '' || frm163d1['TM_Color'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoColorValue'] + '\n';
            $("label[name=lblTM_ColorTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm163d1['TM_LogoFileID'] == '' || frm163d1['TM_LogoFileID'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoLogoValue'] + '\n';
            $("label[name=lblTM_LogoTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (!frm163d1['TM_LogoName'].toLowerCase().endsWith(".jpg") && !frm163d1['TM_LogoName'].toLowerCase().endsWith(".gif") && !frm163d1['TM_LogoName'].toLowerCase().endsWith(".png")) {
            result = false;
            msg += validateMsg['NoPicValue'] + '\n';
            $("label[name=lblTM_LogoTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        if (frm163d1['TM_Products'] == '' || frm163d1['TM_Products'].trim().length == 0) {
            result = false;
            msg += validateMsg['NoProductsValue'] + '\n';
            $("label[name=lblTM_ProductsTitle]").eq(i).addClass('font-red');
            if (msg != '') alert(msg);
            return false;
        }
        Nation.push(frm163d1['TM_NationID']); 
    }
    var resultD1 = Nation.filter((item, index, arr) => {
        return arr.indexOf(item) === index;
    })//去除陣列重複值
    if (resultD1.length != frm163d1s.length) {
        msg += validateMsg['ReNationValue'] + '\n';
        if (msg != '') alert(msg);
        return false;

    }
    return true;
}

function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM163_D1');
    grid.appendBlock(0);//增加一行明細
    var count = grid.Blocks.length;
    let lblNationTitle = $("label[name=lblTM_NationTitle]");
    let lblNameTitle = $("label[name=lblTM_NameTitle]");
    let lblColorTitle = $("label[name=lblTM_ColorTitle]");
    let lblLogoTitle = $("label[name=lblTM_LogoTitle]");
    let lblProductsTitle = $("label[name=lblTM_ProductsTitle]");

    for (var i = lblNationTitle.length-1; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblColorTitle[i].innerText = validateMsg['ColorValue'];
        lblLogoTitle[i].innerText = validateMsg['LogoValue'];
        lblProductsTitle[i].innerText = validateMsg['ProductsValue'];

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
    var grid = agent.findGridFromTableName('', 'FRM163_D1');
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

function ApplyShowUI() {
    let lblNationTitle = $("label[name=lblTM_NationTitle]");
    let lblNameTitle = $("label[name=lblTM_NameTitle]");
    let lblColorTitle = $("label[name=lblTM_ColorTitle]");
    let lblLogoTitle = $("label[name=lblTM_LogoTitle]");
    let lblProductsTitle = $("label[name=lblTM_ProductsTitle]");

    for (var i = 0; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblColorTitle[i].innerText = validateMsg['ColorValue'];
        lblLogoTitle[i].innerText = validateMsg['LogoValue'];
        lblProductsTitle[i].innerText = validateMsg['ProductsValue'];
        
    }
    var grid = agent.findGridFromTableName('', 'FRM163_D1');
    var count = grid.Blocks.length;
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
function ApproveShowUI() {
    var count = agent.FormTablesByName.FRM163_D1.Rows.length;
    let lblNationTitle = $("label[name=lblTM_NationTitle]");
    let lblNameTitle = $("label[name=lblTM_NameTitle]");
    let lblColorTitle = $("label[name=lblTM_ColorTitle]");
    let lblLogoTitle = $("label[name=lblTM_LogoTitle]");
    let lblProductsTitle = $("label[name=lblTM_ProductsTitle]");

    for (var i = 0; i < lblNationTitle.length; i++) {
        lblNationTitle[i].innerText = validateMsg['NationValue'];
        lblNameTitle[i].innerText = validateMsg['NameValue'];
        lblColorTitle[i].innerText = validateMsg['ColorValue'];
        lblLogoTitle[i].innerText = validateMsg['LogoValue'];
        lblProductsTitle[i].innerText = validateMsg['ProductsValue'];

    }
    if (count > 1) {

        let Iditem = $("td[name=D1ItemId");
        var Idrows = Iditem.length;
        for (var i = 0; i < Idrows; i++) {
            Iditem.eq(i).show();
        }
    }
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
        data.FormData.FRM163_D1[i - 1].TM_LogoFileID = fileid;
        data.FormData.FRM163_D1[i - 1].TM_LogoName = filename; 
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
function NationNameValueChange(val, e, target) {
    return $(target).parent().find('select option:selected').text();
}