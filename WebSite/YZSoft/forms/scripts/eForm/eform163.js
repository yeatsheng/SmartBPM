function applyDoTransaction(data, action) {
    FileUpdate(data);
    TOPCO.tempData = data;

    var resultData = TOPCO.ajax('../../Handlers/eForm163.ashx?method=DoTransaction', data['FormData']);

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
function approveDoTransaction(data, action) {
    return true;
}
function validation(data) {    
    var frm165 = data['FormData']['FRM165'];
    var frm165d1s = data['FormData']['FRM165_D1']
    //var containsFiles = [];
    ////取得附加檔案
    //var files = TOPCO.getUploadFiles().map(function (file) {
    //    return file;
    //});
    ////檢查上傳檔案是否重複
    //for (var i = 0; i < files.length; i++) {
    //    if (containsFiles.indexOf(files[i].filename) == -1) {
    //        containsFiles.push(files[i].filename);
    //    }
    //}
    //if (containsFiles.length != files.length) {
    //    alert(validateMsg["fileUniqueValid"] + '\r\n');
    //    return false;
    //}

    $('#lblTopicTitle').css('color', 'black');
    $('#lblContextTitle').css('color', 'black');
    //檢查主旨&說明
    if (frm165['Topic'] == '' || frm165['Topic'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
        alert(validateMsg["txtTopicValue"] + '\r\n');
        $('#lblTopicTitle').css('color', 'red');
        return false;
    }
    if (frm165['Context'] == '' || frm165['Context'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
        alert(validateMsg["txtContextVaule"] + '\r\n');
        $('#lblContextTitle').css('color', 'red');
        return false;
    }
    var nationIDs = [];
    //檢查專利明細
    for (var i = 0; i < frm165d1s.length; i++) {
        let frm165d1 = frm165d1s[i];
        $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(0).css('color', 'black');
        $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(1).css('color', 'black');
        $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(2).css('color', 'black');
        $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(3).css('color', 'black');
        $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(4).css('color', 'black');

        if (nationIDs.indexOf(frm165d1['PT_NationID']) == -1) {
            nationIDs.push(frm165d1['PT_NationID']);
        }

        if (frm165d1['PT_NationID'] == '') {
            alert(validateMsg["ddlPT_NationIDValue"] + '\r\n');
            $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(0).css('color', 'red');
            return false;
        }
        if (frm165d1['PT_Name'] == '' || frm165d1['PT_Name'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            alert(validateMsg["txtPT_NameValue"] + '\r\n');
            $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(1).css('color', 'red');
            return false;
        }
        if (frm165d1['PT_Inventor'] == '' || frm165d1['PT_Inventor'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            alert(validateMsg["txtPT_InventorValue"] + '\r\n');
            $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(2).css('color', 'red');
            return false;
        }
        if (frm165d1['PT_Owner'] == '' || frm165d1['PT_Owner'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            alert(validateMsg["txtPT_OwnerValue"] + '\r\n');
            $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(3).css('color', 'red');
            return false;
        }
        if (frm165d1['PT_ManualName'] == '' || frm165d1['PT_ManualName'].replace(/(^\s*)|(\s*$)/g, "").length == 0) {
            alert(validateMsg["txtPT_ManualNameValue"] + '\r\n');
            $('#tableD1').find('.pt-0').eq(i).find('.row').find('.Title').eq(4).css('color', 'red');
            return false;
        }
        
    }
    //檢查重複
    if (nationIDs.length != frm165d1s.length) {
        alert(validateMsg["nationUniqueValid"] + '\r\n');
        return false;
    }

    return true;
}
function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM165_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細
    //初始化設定
    $('#tableD1 tr:eq(1) div button').parent().parent().removeClass('d-none');
    /*$('#tableD1 tr:eq(1) div button').addClass('d-none');*/
    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().removeClass('d-none');
    //明細數量大於1個時
    if (grid.Blocks.length > 1) {
        $('#thDelete').removeClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().removeClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().removeClass('d-none');
    }
    else {
        $('#thDelete').addClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().addClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().addClass('d-none');
    }
}
function delD1Row(obj) {
    var index = parseInt($(obj).parent().parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM165_D1');
    grid.deleteBlocks(index - 1, 1);

    var rowcount = $('#tableD1 >tbody >tr').length;

    if (rowcount === 3)
        showdelBtn();
}

function ApplyShowUI() {
    //var grid = agent.findGridFromTableName('', 'FRM163_D1');//取得BPM明細物件
    //if (grid.getBlockCountDom() <= 1) {
    //    grid.appendBlock(1);//增加2行明細
    //}
    debugger;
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

}

//預設明細第一筆資料刪除欄位不顯示
function showdelBtn() {
    var grid = agent.findGridFromTableName('', 'FRM165_D1');//取得BPM明細物件

    //初始化設定
    $('#tableD1 tr:eq(1) div button').parent().parent().addClass('d-none');
    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().addClass('d-none');

    //明細數量只有一個時
    if (grid.Blocks.length < 2) {
        $('#thDelete').addClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().addClass('d-none');
        $('#thGno').addClass('d-none');
        $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().addClass('d-none');
    }
}
//判斷是否為數字
function IsNaN(val, str, el) {
    if (isNaN(val) == true) {
        alert(validateMsg['txtQtyIsNaNValue'] + '\n');
        $(el).find('input').val('');
    }
    return false;
}
function NationValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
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