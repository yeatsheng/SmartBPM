function validation(data) {

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm094 = data['FormData']['FRM094'];

    if (frm094['AnnounceRangeValue'] == '') {
        msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
        result = false;
    }

    if (frm094['AnnounceRangeClassValue'] == '') {
        msg += (validateMsg['ddlAnnounceRangeClassValue'] + '\n');
        result = false;
    }
    debugger;
    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    //// 計算數量20240723移除
    //var attachmentCount = attachmentItems.length;
    //if (frm094['AnnounceRangeClassValue'] == "02") {
    //    if (attachmentCount < 1) {//附件數量
    //        msg += (validateMsg['AttachFilesValue'] + '\n');
    //        result = false;
    //    }
    //}
 
    if (!$('#atcRoutineAnnounceDeptno').is(':hidden') && frm094['RoutineAnnounceDeptno'] == '') {
        msg += (validateMsg['atcRoutineAnnounceDeptno'] + '\n');
        result = false;
    }

    if (!$('#divMail').is(':hidden')) {

        var $cocodeOptions = $('#libEmailAnnounceCocodeList select').find('option');
        TOPCO.setFormValue('FRM094', 'EmailAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));

        if ($cocodeOptions.length === 0) {
            msg += (validateMsg['libEmailAnnounceCocodeList'] + '\n');
            result = false;
        }

        if (frm094['EmailAnnounceTopic'] == '') {
            msg += (validateMsg['txtEmailAnnounceTopic'] + '\n');
            result = false;
        }

        if (frm094['EmailAnnounceContent'] == '') {
            msg += (validateMsg['txtEmailAnnounceContent'] + '\n');
            result = false;
        }
    }

    if (!$('#divEIP').is(':hidden')) {

        var $cocodeOptions = $('#libEIPAnnounceCocodeList select').find('option');
        TOPCO.setFormValue('FRM094', 'EIPAnnounceCocodeList', $cocodeOptions.map((_, e) => e.value).get().join(','));
        $cocodeOptions.prop("selected", true);
        debugger;
        TOPCO.setFormValue('FRM094', 'EIPAnnounceDept', $('#ddlEIPAnnounceDeptValue select option:selected').text());
        TOPCO.setFormValue('FRM094', 'EIPAnnounceClass', $('#ddlEIPAnnounceClassValue select option:selected').text());

        if (frm094['EIPAnnounceDeptValue'] == '') {
            msg += (validateMsg['ddlEIPAnnounceDeptValue'] + '\n');
            result = false;
        }
        
        if (frm094['EIPAnnounceClassValue'] == '') {
            msg += (validateMsg['ddlEIPAnnounceClassValue'] + '\n');
            result = false;
        }

        if ($cocodeOptions.length === 0) {
            msg += (validateMsg['libEIPAnnounceCocodeList'] + '\n');
            result = false;
        }

        if (frm094['EIPAnnounceTopic'] == '') {
            msg += (validateMsg['txtEIPAnnounceTopic'] + '\n');
            result = false;
        }

        if (frm094['EIPAnnounceContent'] == '') {
            msg += (validateMsg['txtEIPAnnounceContent'] + '\n');
            result = false;
        }

        if (frm094['EIPAnnounceDateS'] == '' || frm094['EIPAnnounceDateE'] == '') {
            msg += (validateMsg['dtpEIPAnnounceDate'] + '\n');
            result = false;
        }

        if (frm094['EIPAnnounceDateS'] > frm094['EIPAnnounceDateE'] && frm094['EIPAnnounceDateE'] != '') {
            msg += (validateMsg['dtpEIPAnnounceDateSE'] + '\n');
            result = false;
        }
    }

    if (msg != '') alert(msg);

    return msg == '';
}

function setCtlCoCode(values, leftCtrId, rightCtrId) {
    if (values == "" || values == undefined) return;

    var cocodes = values.split(',');
    cocodes.forEach(function (cocode) {
        var $leftCtrId = $('#' + leftCtrId + ' select');
        var $rightCtrId = $('#' + rightCtrId + ' select');
        var $matchOption = $leftCtrId.find('option[value="' + cocode + '"]');

        $matchOption.hide();
        $rightCtrId.append($("<option></option>").attr("value", $matchOption.val()).text($matchOption.text()));
    });
}

function rangeValueChange(val, e, target) {
    debugger;
    $(target).find('input').val($('#ddlAnnounceRangeValue select option:selected').text());

    var $divMail = $('#divMail');
    var $divEIP = $('#divEIP');
    var $divExcludeDept = $('#divExcludeDept');

    

    $divMail.hide();
    $divEIP.hide();

    switch (val) {
        case "01":
            $divEIP.show();
            $('#libEIPAnnounceCocodes select option').show();
            $('#libEIPAnnounceCocodeList select option').remove();
            $divMail.find('input').val('');
            $divExcludeDept.show();
            break;
        case "02":
            $divMail.show();
            $('#libEmailAnnounceCocodes select option').show();
            $('#libEmailAnnounceCocodeList select option').remove();
            $divEIP.find('input').val('');
            $divExcludeDept.hide();
            agent.findGridFromTableName('', 'FRM094_D1').clearBlocks();
            
            //$('#atcExcludeDept_txt_Text').val('');
            break;
        case "03":
            $divMail.show();
            $divEIP.show();
            $divExcludeDept.show();
            break;
        default:
    }
    return true;
}

function rangeClassValueChange(val, e, target) {
    $(target).find('input').val($('#ddlAnnounceRangeClassValue select option:selected').text());

    var $divRoutineAnnounceDeptno = $('#divRoutineAnnounceDeptno');
    if (val == "01") {
        $divRoutineAnnounceDeptno.children().show();
        return true;
    }

    $divRoutineAnnounceDeptno.children().hide();
    $divRoutineAnnounceDeptno.find('input').val('');
    return true;
}

function addCoCodes(leftCtl, rightCtl) {
    var $left = $('#' + leftCtl + ' select');
    var $right = $('#' + rightCtl + ' select');
    var $selectedOptions = $left.find('option:selected');

    $selectedOptions.each(function () {
        $right.append($("<option></option>").attr("value", $(this).val()).text($(this).text()));
    });

    $selectedOptions.hide();
    $selectedOptions.prop("selected", false);
}

function minusCoCodes(leftCtl, rightCtl) {
    var $left = $('#' + leftCtl + ' select');
    var $right = $('#' + rightCtl + ' select');
    var $selectedOptions = $right.find('option:selected');

    $selectedOptions.each(function () {
        $left.find('option[value="' + $(this).val() + '"]').show();
    })

    $selectedOptions.remove();
}

function zoneInit(val, stru, el) {
    if (val == '') return true;

    var $select = $(el).next();
    var html = '<ul class="pl-0 text-start">'

    val.split(',').forEach(function (v) {
        var text = $select.find('option[value="' + v + '"]').text();
        if (text == "") return;
        html += ('<li>' + text + '</li>');
    })

    html += '</ul>';

    $select.parent().append(html);
    $(el).parent().parent().show();

    return true;
}

function genDateLabel(val, stre, el) {
    var sDate = $('#hidEIPAnnounceDateS input').val().substring(0, 10).replace(/-/g, '/');
    var eDate = $('#hidEIPAnnounceDateE input').val().substring(0, 10).replace(/-/g, '/');

    $(el).parent().append(sDate + '~' + eDate);

    return true;
}

function tempExcludeDept(e, row, val) {
    tempExcludeDeptRow = row;
}

function excludeDeptChange() {
    debugger;
    if (tempExcludeDeptRow === undefined) return;

    var cocode = tempExcludeDeptRow['COCODE'];
    var coabbv = tempExcludeDeptRow['COABBV'];
    var deptno = tempExcludeDeptRow['DEPTNO'];
    var deptabbv = tempExcludeDeptRow['DEPTABBV'];

    var grid = agent.findGridFromTableName('', 'FRM094_D1');
    var index = grid.Blocks.length - 1;

    grid.appendBlock(0);

    index++;
    grid.Blocks[index].Eles[1].setValue(cocode);
    grid.Blocks[index].Eles[2].setValue(coabbv);
    grid.Blocks[index].Eles[3].setValue(deptno);
    grid.Blocks[index].Eles[4].setValue(deptabbv);

    $('#atcExcludeDept').find('input').val('');
}

function removeD1(obj) {
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    var grid = agent.findGridFromTableName('', 'FRM094_D1');
    grid.deleteBlocks(index - 1, 1);
}

function doTransaction(data) {
  
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();
    if (bpStation == "B") {
        //提示訊息
        var result = windowsconfrim(data);
        if (result) {

            var SDate = data['FormData']['FRM094']['EIPAnnounceDateS'].substring(0, 10);
            var EDate = data['FormData']['FRM094']['EIPAnnounceDateE'].substring(0, 10);

            // 使用警告訊息內容進行確認提示
            var msgAlert = validateMsg['Notice2Value'] + " 開始日期: " + SDate + " 結束日期: " + EDate;
            var checkType = confirm(msgAlert);

            // 如果使用者選擇「取消」，則返回 false，停止後續動作
            if (!checkType) return false;
        } else {
            // 這裡可以加入當 result 為 false 時的其他邏輯處理
        }
    }
    
    if (!validation(data)) return false;
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm094.ashx?method=DoTransaction', data['FormData']);


    if (resultData == null) {
        return false;
    }
    //將要寫入的資料補充進去
    TOPCO.setFormValue('FRM094', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM094', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('FRM094', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM094', 'MailTo', resultData.MailTo);
    //清空公告部門 ddlEIPAnnounceDeptValue、公告類別EIPAnnounceClassValue
    if (data['FormData']['FRM094']['AnnounceRangeValue'] == '02') {
        TOPCO.setFormValue('FRM094', 'EIPAnnounceDeptValue', "");
        TOPCO.setFormValue('FRM094', 'EIPAnnounceClassValue', "");
        
    }


    debugger;
    var titleFolio = valueText["titleFolioText"];
    var frm094 = data['FormData']['FRM094'];
    if (frm094['EIPAnnounceDateS'] != "") {
        var dateOnly = frm094['EIPAnnounceDateS'].split(' ')[0];
        var newtitle = titleFolio + "（" + dateOnly + "）";
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', newtitle);
    }
    else {
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);
    }
    
    return true;
}

function ApproveTransaction(data) {

    TOPCO.tempData = data;
    var resultData = TOPCO.ajax('../../Handlers/eForm094.ashx?method=DoTransaction', data['FormData']);
    if (resultData == null) {
        return false;
    }
    var bpStation = $("#hidBpStation").val();
    if (bpStation == "B") {
        //提示訊息
        var result = windowsconfrim(data);
        if (result) {

            var SDate = data['FormData']['FRM094']['EIPAnnounceDateS'].substring(0, 10);
            var EDate = data['FormData']['FRM094']['EIPAnnounceDateE'].substring(0, 10);

            // 使用警告訊息內容進行確認提示
            var msgAlert = validateMsg['Notice2Value'] + " 開始日期: " + SDate + " 結束日期: " + EDate;
            var checkType = confirm(msgAlert);

            // 如果使用者選擇「取消」，則返回 false，停止後續動作
            if (!checkType) return false;
        } else {
            // 這裡可以加入當 result 為 false 時的其他邏輯處理
        }
    }


    //將要寫入的資料補充進去
    TOPCO.setFormValue('FRM094', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM094', 'DestinationUserD', resultData.DestinationUserD);
    TOPCO.setFormValue('FRM094', 'DestinationUserC', resultData.DestinationUserC);
    TOPCO.setFormValue('FRM094', 'MailTo', resultData.MailTo);
    sendmail(data);
    return true;
}

function EIPAnnounceDeptValueChange(val) {
    debugger;
    //EIP公告：公告部門」選擇"員工福委會"：「EIP公告：公告類別」固定選擇"一般公告"，不開放修改
    var ddl = document.getElementById("ext-element-27");
    if (val == "10") {
        ddl.value = "general"; // 設置為 "一般公告"
        ddl.disabled = true;   // 禁用選擇
    } else {
        ddl.disabled = false;  // 啟用選擇
    }
    
}

function windowsconfrim(data) {
    debugger;
    var frm094 = data['FormData']['FRM094'];

    function buildAlertMessage() {
        var msgAlert = '';


        var SDate = frm094['EIPAnnounceDateS'];
        var EDate = frm094['EIPAnnounceDateE'];

        var SdateOnly = SDate.substring(0, 10);
        var EdateOnly = EDate.substring(0, 10);

        if (frm094['EIPAnnounceDateS'] != "" && frm094['EIPAnnounceDateE'] != "") {
            //msgAlert += (validateMsg['Notice2Value'] + SdateOnly + EdateOnly + '\n');

            msgAlert += (validateMsg['Notice2Value'] + " 開始日期: " + SdateOnly + " 結束日期: " + EdateOnly + '\n');

            //msgAlert += ("測試" + " 開始日期: " + SdateOnly + " 結束日期: " + EdateOnly + '\n');

        }

        return msgAlert;
    }
    var msgAlert = buildAlertMessage();
    // 显示警告框
    //window.alert(msgAlert);
    // 返回 true，表示继续执行后续逻辑

    if (msgAlert != "") {
        return true;
    }
    else {
        return false;
    }


}
function sendmail(data) {
    var tid = $("#hfDataTid").val();
    var toAddress = "alfven.kuo@topco-global.com;barbara.lien@topco-global.com;ricky.cho@topco-global.com";
    var subject = "測試標題094";
    var content = "測試文件內容094";

    debugger;
    //// 檢查是否存在附件
    //let attachmentsContainer = document.querySelector('#uceFormFileUpload_attAttachFiles');
    //let attachments = attachmentsContainer.querySelectorAll('.yz-xform-field-attachments-item');

    



    // 找到 id 為 uceFormFileUpload_attAttachFiles 的 div
    var attachmentContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    if (attachmentContainer) {
        // 查找所有具有 fileid 屬性的子 div
        var fileDivs = attachmentContainer.querySelectorAll("div[fileid]");

        // 提取所有 fileid 值並用逗號隔開
        var fileidValues = Array.from(fileDivs).map(div => div.getAttribute("fileid"));
        var fileidString = fileidValues.join(",");

        var resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail&fileIds=' + fileidString);

        //var resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail&fileId' + fileidString);
        //ar resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail&fileIds[]=${encodeURIComponent(fileidString)}');
        //var ajaxUrl = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail&fileId=' + fileidString);



        // 以 POST 方法傳遞 fileIds
        //var fileIdsParam = fileidValues.map(fileid => 'fileIds[]=${encodeURIComponent(fileid)}').join("&");

        //let fileIds = ['202411120010', '202411120011'];  // 假設這是你取得的所有 fileid
        //let fileIdsParam = fileIds.map(id => `fileIds[]=${encodeURIComponent(id)}`).join('&');


        //TOPCO.ajax({
        //    url: '../../Handlers/eForm094.ashx?method=SendSMTPEmail',
        //    method: 'POST',
        //    data: fileIdsParam,
        //    success: function (response) {
        //        console.log(response);
        //    }
        //});




        console.log("fileid:", fileidString);
    } else {

        var resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail&fileId=' + fileidString);

        console.log("找不到 id 為 uceFormFileUpload_attAttachFiles 的 div");
    }







    

    //var resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail');


}


//function sendmail(data) {
//    var tid = $("#hfDataTid").val();
//    debugger;
//    var toAddress = "alfven.kuo@topco-global.com;barbara.lien@topco-global.com;ricky.cho@topco-global.com";
//    var subject = "測試標題094";
//    var content = "測試文件內容094";
//    //var resultVal = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendMail&toAddress=' + toAddress + '&subject=' + subject + '&content=' + content);

//    debugger;

//    // 檢查是否存在附件
//    let attachmentsContainer = document.querySelector('#uceFormFileUpload_attAttachFiles');
//    let attachments = attachmentsContainer.querySelectorAll('.yz-xform-field-attachments-item');

//    if (attachments.length > 0) {
//        // 準備 FormData 將附件資訊傳遞到 Handlers
//        let formData = new FormData();

//        // 遍歷附件並將檔案資訊添加到 FormData
//        attachments.forEach((attachment, index) => {
//            let filename = attachment.getAttribute('filename'); // 獲取檔名
//            let fileId = attachment.getAttribute('fileid'); // 假設有 fileId 可作為標識

//            // 添加附件資訊到 FormData
//            formData.append(`fileNames[${index}]`, filename);
//            formData.append(`fileIds[${index}]`, fileId);
//        });

//        // 發送 AJAX 請求將附件資訊傳遞給 Handlers
//        fetch('../../Handlers/eForm094.ashx?method=SendSMTPEmail', {
//            method: 'POST',
//            body: formData
//        }).then(response => response.json())
//            .then(data => {
//                console.log('郵件已發送，伺服器回應:', data);
//            }).catch(error => {
//                console.error('發送郵件時出錯:', error);
//            });
//    } else {
//        console.log('沒有找到附件。');
//    }

//    var resultVal22 = TOPCO.ajax('../../Handlers/eForm094.ashx?method=SendSMTPEmail');



//}