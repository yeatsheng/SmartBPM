function DoTransaction(data, action) {

    TOPCO.tempData = data;
    if (!validation(data)) return false;
    TOPCO.showLoading();
    var coCode = YZSoft.LoginUser.CoCode;
    var frm010 = data['FormData']['FRM010'];
    var bpStation = $("#hidBpStation").val();
    
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm010.ashx?DateFormat=text&method=DoTransaction&cocode=' + coCode + '',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {

                var data = JSON.parse(result);

                if (data.success !== undefined && !data.success) {
                    alert(data.errorMessage);
                    doTransactionresult = false;
                    return;
                }

                TOPCO.setFormValue('FRM010', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM010', 'DestinationUserB', data.DestinationUserB);
                TOPCO.setFormValue('FRM010', 'DestinationUserP', data.DestinationUserP);
                TOPCO.setFormValue('FRM010', 'SignFinManager', data.SignFinManager);
            
            } catch (e) {
                return false;
            }
            debugger
            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });

    var divchkROCIdJS = document.getElementById('divchkROCId');

    if (divchkROCIdJS != undefined) {

        if (divchkROCIdJS.style.display != "none") {

            var chkROCIdItem1 = document.querySelector('input[name="chkROCIdItem1"]');
            var ischkROCIdItem1Checked = chkROCIdItem1.checked;

            var chkROCIdItem2 = document.querySelector('input[name="chkROCIdItem2"]');
            var ischkROCIdItem2Checked = chkROCIdItem2.checked;
            var OriginalContractIdJS = '';
            var OriginalContractJS = '';

            if (ischkROCIdItem1Checked) {
                OriginalContractIdJS = '1;';
                OriginalContractJS = validateMsg['OriginalContractValue1'];
            }
            if (ischkROCIdItem2Checked) {
                OriginalContractIdJS += '2;';
                OriginalContractJS += validateMsg['OriginalContractValue2'];
            }
            

            TOPCO.setFormValue('FRM010', 'ReturnOriginalContractId', OriginalContractIdJS);
            TOPCO.setFormValue('FRM010', 'ReturnOriginalContract', OriginalContractJS);

        }
    }

    //action為送件、瞭解則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if ((action == '送件' || action == '瞭解') && destinationuserD.indexOf(groupChairman) >= 0) {
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM010', 'DestinationUserD', destinationuserD);
        }
    }

    var FormName = '';

    if (bpStation == 'FINISHCONTRACT' || bpStation == 'FINISH') {

        if ((frm010['ReturnOriginalContractId'].includes("1") || frm010['ReturnOriginalContractId'].includes("2")) && action == '送件') {

            FormName = validateMsg['ReminderValue'] + validateMsg['FormNameValue'] + '(' + coCode + ')' + frm010['Gist'];
            if (!frm010['Gist'].includes(validateMsg['ReminderValue'])) {
                TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FormName);
                TOPCO.setFormValue('FRM010', 'Gist', validateMsg['ReminderValue'] + frm010['Gist']);
            }

        }
    }
    if (bpStation == '') {

        FormName = validateMsg['FormNameValue'] + '(' + coCode + ')' + $('#txtGist input').val();
        TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', FormName);
    }
   
    return true;
}
function validation(data) {
    var msg = '';
    var result = true;
    var frm010 = data['FormData']['FRM010'];
    var bpStation = $("#hidBpStation").val();
    
    $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').removeClass('font-red');
    //有專案簽核時先檢核簽核類別再依序檢核各欄位
    if ($('#hidIsShowApproveType').val() == '') {

        //沒選擇簽核類別
        if (frm010['ApproveType'] == '') {
            msg += (validateMsg['uctApproveTypeValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }

        }
        //選擇專案但沒選專案編號
        else if (frm010['ApproveType'] == 'PRJ' && frm010['ProjNo'] == '') {
            msg += (validateMsg['uctProjValue'] + '\n');
            $('#uctApproveType_divApproveType').parent().parent().find('div:nth-child(1)').addClass('font-red');
            if (msg != '') {
                result = false;
                alert(msg);
            }

        }
        //簽核類別後欄位依序檢核
        else {
            
            //if (validationD1(data) != '') {
            //    result = false;
            //    alert(validationD1(data));
            //}     
        }
    }
    //無專案簽核時依序檢核各欄位
    else {
        //if (validationD1(data) != '') {
        //    result = false;
        //    alert(validationD1(data));
        //}
        //  return result;
    }
    var SealUseMethodIdItem = frm010.SealUseMethodId;


    if (SealUseMethodIdItem == '2') {

        if ($('#dtpBorrowDate input').val() == "") {

            msg += (validateMsg['BorrowDateValue'] + '\n');
            result = false;
        }

        if ($('#dtpExpectedReturnDate input').val() == "") {

            msg += (validateMsg['ExpectedReturnDateValue'] + '\n');
            result = false;
        }

        var borrowDate = new Date($('#dtpBorrowDate input').val());
        var expectedReturnDate = new Date($('#dtpExpectedReturnDate input').val());

        if (expectedReturnDate < borrowDate) {
            msg += (validateMsg['CompareDatesValue'] + '\n');
            result = false;
        }

    }


    if ($('#ddlDocumentTypeId select').val() == '7') {

        if ($('#txtCustomerName input').val() == '') {

            msg += (validateMsg['CustomerNameValue'] + '\n');
            result = false;
        }

        if ($('#divInvoiceDate input').val() == "") {

            msg += (validateMsg['InvoiceDateValue'] + '\n');
            result = false;
        }

        if ($('#divInvoiceNo input').val() == "") {

            msg += (validateMsg['InvoiceNoValue'] + '\n');
            result = false;
        }
    }


    if ($('#ddlSealTypeId select').val() == '7') {

        if ($('#txtSealType_OtherDesc input').val().trim() == '') {

            msg += (validateMsg['SealType_OtherDescValue'] + '\n');
            result = false;
        }

        if ($('#ucSelectCoSign_macCoSign').val() == '') {

            msg += (validateMsg['SelectCoSignValue'] + '\n');
            result = false;
        }
    }

    if ($('#ddlSealTypeId select').val() == '') {

        msg += (validateMsg['SealTypeIdValue'] + '\n');
        result = false;
    }

    if ($('#ddlDocumentTypeId select').val() == '') {

        msg += (validateMsg['DocumentTypeIdValue'] + '\n');
        result = false;
    }


    if ($('#txtDescription textarea').length > 0 && $('#txtDescription textarea').val().trim() == '') {

        msg += (validateMsg['DescriptionValue'] + '\n');
        result = false;
    }

    if ($('#txtGist input').length > 0 && $('#txtGist input').val().trim() == '') {

        msg += (validateMsg['GistValue'] + '\n');
        result = false;
    }

    if ($('#ddlDocumentTypeId select').val() == '14') {

        if ($('#txtDocumentType_OtherDesc input').length > 0 && $('#txtDocumentType_OtherDesc input').val().trim() == '') {

            msg += (validateMsg['DocumentType_OtherDescValue'] + '\n');
            result = false;
        }
    }

    

    var atcAttachForm = data.FormData.APP_EFORM_COMMON.AttachForm;
    var coCode = YZSoft.LoginUser.CoCode;
    var targresultJS = '';
    var GetContractCode = $('#hidContractCode input').val();
    var chkIsAddOtherSeal = document.querySelector('input[name="chkIsAddOtherSeal"]');
    var ischkIsAddOtherSealChecked = chkIsAddOtherSeal.checked;

    if (ischkIsAddOtherSealChecked) {

        if ($('#txtAddOtherSealDesc input').length > 0 && $('#txtAddOtherSealDesc input').val().trim() == '') {

            msg += (validateMsg['AddOtherSealDescValue'] + '\n');
            result = false;
        }
        if (!coCode.includes('Z') && !coCode.includes('T')) {

            if ($('#ucSelectCoSign_macCoSign').val() == '') {

                msg += (validateMsg['SelectCoSignValue'] + '\n');
                result = false;
            }
        }
    }


    if (atcAttachForm != "" && atcAttachForm != undefined) {
       
        var match = atcAttachForm.match(/(\d+)\.[^.]*\.[^.]*$/);

        if (match && match[1]) {
            targresultJS = match[1];
        } else {
            // 如果沒有匹配到，匹配任意開頭
            match = atcAttachForm.match(/.*\.(\d+)\.[^.]*$/);
            targresultJS = match ? match[1] : ""; 
        }
    
    } else {
        // 處理 atcAttachForm 為空或未定義的情況
      
    }

    if (bpStation == '') {
        debugger
        if (targresultJS == '106') {
             
            if ($('#ddlDocumentTypeId select').val() == '1' || $('#ddlDocumentTypeId select').val() == '5' || $('#ddlDocumentTypeId select').val() == '13' || $('#ddlDocumentTypeId select').val().startsWith('v2.1') || $('#ddlDocumentTypeId select').val() =='Z.1' || $('#ddlDocumentTypeId select').val() =='Z.2') {
              
                var FormFileUpload = '';
                // 查找 divFormAttach 元素下的文件链接
                let divFormAttach = document.querySelector('#divFormAttach');
                if (divFormAttach) {
                    let linkElement = divFormAttach.querySelector('a');
                    if (linkElement) {
                        let fileLink = linkElement.getAttribute('href');
                        FormFileUpload = fileLink;
                    } 
                }

                 if (FormFileUpload == '') {
                    msg += (validateMsg['NoAdditionalValue'] + '\n');
                    result = false;
                }

            } else {

                msg += (validateMsg['PromptInfValue'] + '\n');
                result = false;
            }


        }
        else {

            if ($('#ddlDocumentTypeId select').val() == '1' || $('#ddlDocumentTypeId select').val() == '5' || $('#ddlDocumentTypeId select').val() == '13' || $('#ddlDocumentTypeId select').val().startsWith('v2.1') || $('#ddlDocumentTypeId select').val() =='Z.1' || $('#ddlDocumentTypeId select').val() =='Z.2') {

                msg += (validateMsg['PromptInfValue2'] + '\n');
                result = false;

            }

        }
    }

    if (bpStation == '') {

        if (coCode == 'T01' || coCode == 'T02' || coCode == 'Z') {

            if ($('#ddlDocumentTypeId select').val() == 'Z.2') {

                if ($('#ddlSealTypeId select').val() == 'Z1' || $('#ddlSealTypeId select').val() == 'Z2') {

                }
                else {
                    msg += (validateMsg['EGContractValue'] + '\n');
                    result = false;
                }
            }
        }

        if ($('#ddlDocumentTypeId select').val() == '14') {

            if (confirm(validateMsg['ConFirmContractValue']) == true) {

            } else {

                result = false;
            }
        }

        if ($('#hidSalesmanEmpNo input').val() != '') {

            var SalesmanEmpNojs = '';
            var ApplyEmpNo = YZSoft.LoginUser.Account;
            SalesmanEmpNojs = $('#hidSalesmanEmpNo input').val();

            if (ApplyEmpNo != SalesmanEmpNojs) {
                var macCoSign = $('#ucSelectCoSign_macCoSign').val();
                if (!macCoSign.includes(SalesmanEmpNojs)) {

                    msg += (validateMsg['SalesmanEmpNoValue'] + '\n');
                    result = false;
                }
            }
        }

        if ($('#hidLegalEmpNo input').val() != '') {

            var LegalEmpNojs = '';
            LegalEmpNojs = $('#hidLegalEmpNo input').val();
            var macCoSign = $('#ucSelectCoSign_macCoSign').val();
            if (!macCoSign.includes(LegalEmpNojs)) {

                msg += (validateMsg['LegalEmpNoValue'] + '\n');
                result = false;
            }
        }
        
        if ($('#hidSealID input').val() != '' && !coCode.includes('Z') && !coCode.includes('T')) {

            var SealIDjs = '';
            SealIDjs = $('#hidSealID input').val();
            var macCoSign = $('#ucSelectCoSign_macCoSign').val();
            if (!macCoSign.includes(SealIDjs)) {

                msg += (validateMsg['SealIDValue'] + '\n');
                result = false;
            }
        }

        debugger;
        if ($('#ddlDocumentTypeId select').val() == 'v2.9') {
            var HRID = '';
            HRID = $('#hidHRID input').val();
            var macCoSign = $('#ucSelectCoSign_macCoSign').val();
            if (!macCoSign.includes(HRID)) {

                msg += (validateMsg['HRIDValue'] + '\n');
                result = false;
            }
        }
        if (coCode == 'T' || coCode == 'B' || coCode == 'T05' || coCode == 'T03') {
            if ($('#ddlDocumentTypeId select').val() == 'v2.5') {
                var CDLID = '';
                CDLID = $('#hidCDLID input').val();
                var macCoSign = $('#ucSelectCoSign_macCoSign').val();
                if (!macCoSign.includes(CDLID)) {

                    msg += (validateMsg['CDLIDValue'] + '\n');
                    result = false;
                }
            }
        }
        

       
    }


    if (bpStation == '') {

        if (msg == '') {

            var targetresult = '';

            if (GetContractCode != '') {

                var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();
               
                if (atcAttachForm != "" && atcAttachForm != undefined) {
                   
                    var match = atcAttachForm.match(/(\d+)\.[^.]*\.[^.]*$/);

                    if (match && match[1]) {
                        targetresult = match[1];
                    } else {
                        // 如果沒有匹配到，嘗試匹配任意開頭
                        match = atcAttachForm.match(/.*\.(\d+)\.[^.]*$/);
                        targetresult = match ? match[1] : ""; 
                    }

                } else {
                    // 處理 atcAttachForm 為空或未定義的情況

                }


                if ($('#ddlDocumentTypeId select').val() == '1' || $('#ddlDocumentTypeId select').val() == '5' || $('#ddlDocumentTypeId select').val() == '13' || $('#ddlDocumentTypeId select').val().startsWith('v2.1')) {
                    if (targetresult == '106') {

                        $.ajax({
                            type: 'Get',
                            url: '../../Handlers/eForm010.ashx?method=UpDateConTract&cocode=' + coCode + '&ContractCode=' + GetContractCode + '&SignetStatus=0',
                            async: false,
                            success: function (result) {
                                var data = JSON.parse(result);
                                return data.success;
                            },
                            error: function (jqXHR, textStatus, errorThrown) {
                            }
                        });

                    }
                }

            }
        }
    }

    if (bpStation == 'FINISH' || bpStation == 'FINISHCONTRACT') {

        if (msg == '') {

            if (SealUseMethodIdItem == '2') {

                if ($('#dtpReturnDate input').val() == '') {
                    msg += (validateMsg['SealCustodianValue'] + '\n');
                    result = false;
                }
                else {
                    
                    var borrowDateContainer = document.getElementById('lblBorrowDate');
                    var dateSpan = borrowDateContainer.querySelector('span');
                    var date = dateSpan.textContent;
                    var borrowDate = new Date(date);

                    var ReturnDate = new Date($('#dtpReturnDate input').val());

                    if (ReturnDate < borrowDate) {
                        msg += (validateMsg['CompareDatesValue2'] + '\n');
                        result = false;
                    } else {
                        TOPCO.setFormValue('FRM010', 'ReturnDate', ReturnDate);
                    }
                }
            }
            
            $.ajax({
                type: 'Get',
                url: '../../Handlers/eForm010.ashx?method=UpDateConTract&cocode=' + coCode + '&ContractCode=' + GetContractCode + '&SignetStatus=3',
                async: false,
                success: function (result) {
                    var data = JSON.parse(result);
                    return data.success;
                },
                error: function (jqXHR, textStatus, errorThrown) {
                }
            });
        }
    }

    if (bpStation == 'FINISHLEGAL') {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=UpDateConTract&cocode=' + coCode + '&ContractCode=' + GetContractCode + '&SignetStatus=6',
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }


    if (bpStation == 'K') {

        var chkROCIdItem1 = document.querySelector('input[name="chkROCIdItem1"]');
        var ischkROCIdItem1Checked = chkROCIdItem1.checked;

        if (ischkROCIdItem1Checked) {

            var BothScanDoc = frm010.BothScanDoc;
            if (BothScanDoc == '') {

                msg += (validateMsg['NoAttachedValue'] + '\n');
                result = false;
            }
        }
    }


    if (msg != '') alert(msg);

    return result;
}



function SealTypeChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());

    var tempData = $("#hfTempData").val();
    var data;
    var coCode;
    if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
        data = JSON.parse(tempData);
        coCode = data.APP_EFORM_COMMON.Cocode;
    }
    else if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) {
        //退件的處理方式
        data = Ext.decode(tempData);
        coCode = data.APP_EFORM_COMMON.Cocode;
    }
    else {

        coCode = YZSoft.LoginUser.CoCode;
    }


    var DocumentTypelist = '';
    var GetDocumentTypeID = '';

    if (coCode != "" && coCode != undefined) {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetDocumentType&cocode=' + coCode + '&SealTypeid=' + val,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                DocumentTypelist = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        var SealID = '';
        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetBPRoleSeal&cocode=' + coCode,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                SealID = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
        
        GetDocumentTypeID = DocumentTypelist.split("§");

        var DocumentTypeSelect = document.querySelector("#ddlDocumentTypeId select");

        var option = document.createElement("option");
        // 清空現有的選項
        DocumentTypeSelect.innerHTML = "";
        $('#hidDocumentType input').val('');

        for (var i = 0; i < GetDocumentTypeID.length; i++) {
            var GetDocdetail = '';
            GetDocdetail = GetDocumentTypeID[i].split("Φ");
            var option = new Option(DocumentTypeMultilingual(GetDocdetail[0]), GetDocdetail[0]);
            DocumentTypeSelect.appendChild(option);

            if ($('#hidDocumentType input').val() == '') {

                $('#hidDocumentType input').val(GetDocdetail[1])
            }
        }

        var chkIsAddInvoiceSealJS = document.querySelector('input[name="chkIsAddInvoiceSeal"]');
        var chkIsAddOtherSealJS = document.querySelector('input[name="chkIsAddOtherSeal"]');
        var chkchkIsGroupProjectJS = document.querySelector('input[name="chkIsGroupProject"]');

        chkIsAddInvoiceSealJS.removeAttribute('disabled');
        chkIsAddOtherSealJS.removeAttribute('disabled');
        chkchkIsGroupProjectJS.removeAttribute('disabled');
        
        if (val == '11' || val == '12' || val == '13') {

            chkIsAddInvoiceSealJS.setAttribute('disabled', 'disabled');
            chkIsAddOtherSealJS.setAttribute('disabled', 'disabled');

            if (val == '12' || val == '13') {

                chkchkIsGroupProjectJS.setAttribute('disabled', 'disabled');

                if (chkIsAddInvoiceSealJS) {
                    chkIsAddInvoiceSealJS.checked = false;
                }
                if (chkIsAddOtherSealJS) {
                    chkIsAddOtherSealJS.checked = false;
                    $('#divAddOtherSealDesc').hide();
                }
                if (chkchkIsGroupProjectJS) {
                    chkchkIsGroupProjectJS.checked = false;
                }
            }
            else {
                chkchkIsGroupProjectJS.removeAttribute('disabled');
            }
        }

        if (val == '14') {

            chkIsAddOtherSealJS.setAttribute('disabled', 'disabled');
            chkchkIsGroupProjectJS.setAttribute('disabled', 'disabled');

            if (chkIsAddInvoiceSealJS) {
                chkIsAddInvoiceSealJS.checked = false;
            }
            if (chkIsAddOtherSealJS) {
                chkIsAddOtherSealJS.checked = false;
                $('#divAddOtherSealDesc').hide();
            }
            if (chkchkIsGroupProjectJS) {
                chkchkIsGroupProjectJS.checked = false;
            }
        }

        var IsAddOtherSeal = document.querySelector('input[name="chkIsAddOtherSeal"]');
        var isIsAddOtherSealChecked = IsAddOtherSeal.checked;
        
        let str = $('#ucSelectCoSign_macCoSign').val();
        if (val == '7') {
            
            var SealIDJS = $('#hidSealID input').val();
            if (SealIDJS.includes(SealID)) {

            }
            else {
                $('#hidSealID input').val(SealID);
                TOPCO.clearCosignUsers("")
                TOPCO.appendCosignUsers("" + SealID + ';' + extractNumbers(str) + "");
            }
      
        }
        else {

            if (!isIsAddOtherSealChecked) {//用印種類"取消選擇"其它(請說明)" 且 有勾選"加蓋其他章" =>不移除執行秘書

                if (str.includes(SealID)) {
                    var modifiedStr = '';
                    modifiedStr = extractNumbers(str);
                    modifiedStr = modifiedStr.replace(new RegExp(SealID + ';?', 'g'), ''); // 移除SealID及其後的分號（如果有）           
                    TOPCO.clearCosignUsers("");
                    TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
                    $('#hidSealID input').val('');
                }
            }
        }
        
    }

    if ($('#ddlSealTypeId select').val() == '7') {

        $('#divSealType_OtherDesc').show();
    }
    else {

        $('#divSealType_OtherDesc').hide();
    }

    if ($('#ddlDocumentTypeId select').val() == '7') {

        $('#divCustomerName').show();
        $('#divInvoiceDate').show();
        $('#divInvoiceNo').show();
    }
    else {

        $('#divCustomerName').hide();
        $('#divInvoiceDate').hide();
        $('#divInvoiceNo').hide();
    }
    return true;
}

//function DocumentTypeChange(val, e, target) {

//    var bpStation = $("#hidBpStation").val();
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    var tempData = $("#hfTempData").val();
//    var data;
//    var coCode;
//    if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
//        data = JSON.parse(tempData);
//        coCode = data.APP_EFORM_COMMON.Cocode;
//    }
//    else if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) {
//        //退件的處理方式
//        data = Ext.decode(tempData);
//        coCode = data.APP_EFORM_COMMON.Cocode;
//    }
//    else {

//        coCode = YZSoft.LoginUser.CoCode;
//    }
//    if (val == '14') {

//        $('#divOtherDesc').show();
//    }
//    else {

//        $('#divOtherDesc').hide();
//    }

//    if (val == '7') {

//        $('#divCustomerName').show();
//        $('#divInvoiceDate').show();
//        $('#divInvoiceNo').show();
//    }
//    else {

//        $('#divCustomerName').hide();
//        $('#divInvoiceDate').hide();
//        $('#divInvoiceNo').hide();
//    }

//    var str = $('#ucSelectCoSign_macCoSign').val();
//    var HRID = '';
//    debugger
//    $.ajax({
//        type: 'Get',
//        url: '../../Handlers/eForm010.ashx?method=GetBPRoleHR&cocode=' + coCode,
//        async: false,
//        success: function (result) {
//            var data = JSON.parse(result);
//            HRID = data;
//            return data.success;
//        },
//        error: function (jqXHR, textStatus, errorThrown) {
//        }
//    });
//    if (val == 'v2.9') {

//        if (!str.includes(HRID)) {

//            TOPCO.clearCosignUsers("")
//            TOPCO.appendCosignUsers("" + HRID + ';' + extractNumbers(str) + "");
//        }
//    } else {

//        if (str.includes(HRID)) {
//            var modifiedStr = '';
//            modifiedStr = extractNumbers(str);
//            modifiedStr = modifiedStr.replace(new RegExp(HRID + ';?', 'g'), ''); // 移除HRID及其後的分號（如果有）
//            TOPCO.clearCosignUsers("");
//            TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
//        }
//    }

//    return true;
//}

function DocumentTypeChange(val, e, target) {
    debugger;
    // 1. 基本設定
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    var coCode = getCoCode($("#hfTempData").val());
    var cosignStr = $('#ucSelectCoSign_macCoSign').val();

    // 2. 控制欄位顯示
    $('#divOtherDesc').toggle(val === '14');
    $('#divCustomerName, #divInvoiceDate, #divInvoiceNo').toggle(val === '7');

    // 3. 處理 HR 控卡
    var HRID = getRoleIdSync('GetBPRoleHR', coCode);
    if (val === 'v2.9') {
        $('#hidHRID input').val(HRID);
        updateCosignUsers(HRID, cosignStr, true);
    } else {
        $('#hidHRID input').val("");
        updateCosignUsers(HRID, cosignStr, false); // 移除 HR
    }

    // 4. 處理 CustomsDeptLeader 控卡
    if (coCode == "T" || coCode == "B" || coCode == "T05" || coCode == "T03") {
        var CDLID = getRoleIdSync('GetBPRoleCDL', coCode);
        if (val === 'v2.5') {
            $('#hidCDLID input').val(CDLID);
            updateCosignUsers(CDLID, cosignStr, true);
        } else {
            $('#hidCDLID input').val("");
            updateCosignUsers(CDLID, cosignStr, false); // 移除 CustomsDeptLeader
        }
    }
    

    return true;
}

// 抓 coCode
function getCoCode(tempData) {
    if ($("#hfTempDataDid").val()) {
        return JSON.parse(tempData).APP_EFORM_COMMON.Cocode;
    } else if ($("#hfDataTid").val()) {
        return Ext.decode(tempData).APP_EFORM_COMMON.Cocode;
    }
    return YZSoft.LoginUser.CoCode;
}

// 同步抓角色工號，並去除前後引號
function getRoleIdSync(method, coCode) {
    debugger;
    var roleID = '';
    $.ajax({
        type: 'GET',
        url: `../../Handlers/eForm010.ashx?method=${method}&cocode=${coCode}`,
        async: false, // 同步
        success: function (result) {
            roleID = result.trim();
            roleID = roleID.replace(/^"+|"+$/g, ''); // 去掉前後所有雙引號
        },
        error: function (jqXHR, textStatus, errorThrown) {
            console.error(`取得 ${method} 失敗`, errorThrown);
        }
    });
    return roleID;
}

// 更新 CosignUsers
function updateCosignUsers(roleID, currentVal, add) {
    let numbers = extractNumbers(currentVal);
    if (add && !currentVal.includes(roleID)) {
        TOPCO.clearCosignUsers("");
        TOPCO.appendCosignUsers(`${roleID};${numbers}`);
    }
    if (!add && currentVal.includes(roleID)) {
        numbers = numbers.replace(new RegExp(roleID + ';?', 'g'), '');
        TOPCO.clearCosignUsers("");
        TOPCO.appendCosignUsers(numbers);
    }
}


//function DocumentTypeChange(val, e, target) {

//    var bpStation = $("#hidBpStation").val();
//    $(target).find('input').val($(target).parent().find('select option:selected').text());
//    var tempData = $("#hfTempData").val();
//    var data;
//    var coCode;
//    if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
//        data = JSON.parse(tempData);
//        coCode = data.APP_EFORM_COMMON.Cocode;
//    }
//    else if ($("#hfDataTid").val() != "" && $("#hfDataTid").val() != undefined) {
//        //退件的處理方式
//        data = Ext.decode(tempData);
//        coCode = data.APP_EFORM_COMMON.Cocode;
//    }
//    else {

//        coCode = YZSoft.LoginUser.CoCode;
//    }
//    if (val == '14') {

//        $('#divOtherDesc').show();
//    }
//    else {

//        $('#divOtherDesc').hide();
//    }

//    if (val == '7') {

//        $('#divCustomerName').show();
//        $('#divInvoiceDate').show();
//        $('#divInvoiceNo').show();
//    }
//    else {

//        $('#divCustomerName').hide();
//        $('#divInvoiceDate').hide();
//        $('#divInvoiceNo').hide();
//    }

//    var str = $('#ucSelectCoSign_macCoSign').val();
//    var HRID = '';

//    //$.ajax({
//    //    type: 'Get',
//    //    url: '../../Handlers/eForm010.ashx?method=GetBPRoleCDL&cocode=' + coCode,
//    //    async: false,
//    //    success: function (result) {
//    //        var data = JSON.parse(result);
//    //        HRID = data;
//    //        return data.success;
//    //    },
//    //    error: function (jqXHR, textStatus, errorThrown) {
//    //    }
//    //});

//    if (val == 'v2.9' || val == 'v2.5') {
//        var url;
//        if (val == 'v2.5') {
//            url = '../../Handlers/eForm010.ashx?method=GetBPRoleCDL&cocode=' + coCode;
//        } else { // v2.9
//            url = '../../Handlers/eForm010.ashx?method=GetBPRoleHR&cocode=' + coCode;
//        }

//        $.ajax({
//            type: 'GET',
//            url: url,
//            async: false,
//            success: function (result) {
//                var data = JSON.parse(result);
//                HRID = data;
//            }
//        });

//    //    if (!str.includes(HRID)) {
//    //        TOPCO.clearCosignUsers("");
//    //        TOPCO.appendCosignUsers("" + HRID + ';' + extractNumbers(str) + "");
//    //    }
//    //} else {
//    //    if (str.includes(HRID)) {
//    //        var modifiedStr = extractNumbers(str);
//    //        modifiedStr = modifiedStr.replace(new RegExp(HRID + ';?', 'g'), '');
//    //        TOPCO.clearCosignUsers("");
//    //        TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
//    //    }

//    }

//    //if (val == 'v2.5') {

//    //    if (!str.includes(HRID)) {

//    //        TOPCO.clearCosignUsers("")
//    //        TOPCO.appendCosignUsers("" + HRID + ';' + extractNumbers(str) + "");
//    //    }
//    //} else {

//    //    if (str.includes(HRID)) {
//    //        var modifiedStr = '';
//    //        modifiedStr = extractNumbers(str);
//    //        modifiedStr = modifiedStr.replace(new RegExp(HRID + ';?', 'g'), ''); // 移除HRID及其後的分號（如果有）
//    //        TOPCO.clearCosignUsers("");
//    //        TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
//    //    }
//    //}


//    if (val == 'v2.9' || val == 'v2.5') {
//        if (!str.includes(HRID)) {
//            TOPCO.clearCosignUsers("");
//            TOPCO.appendCosignUsers("" + HRID + ';' + extractNumbers(str) + "");
//        }
//    } else {
//        if (str.includes(HRID)) {
//            var modifiedStr = '';
//            modifiedStr = extractNumbers(str);
//            modifiedStr = modifiedStr.replace(new RegExp(HRID + ';?', 'g'), ''); // 移除HRID及其後的分號（如果有）           
//            TOPCO.clearCosignUsers("");
//            TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
//        }
//    }

//    return true;
//}
function lblIsGroupProjecttran(val, e, target) {

    if (validateMsg === undefined) return true;

    var IsGroupProjectValueY = '';
    IsGroupProjectValueY = (validateMsg['IsGroupProjectValueY']);
    var IsGroupProjectValueN = '';
    IsGroupProjectValueN = (validateMsg['IsGroupProjectValueN']);


    if (val == '0') {

        $('#lblIsGroupProject').text(IsGroupProjectValueN)
    }
    if (val == '1') {

        $('#lblIsGroupProject').text(IsGroupProjectValueY)
    }

}
function SealUseMethodChange(val, e, target) {

    $('#dtpBorrowDate input').val('');
    $('#dtpExpectedReturnDate input').val('');

    var dtpBorrowDate = document.getElementById("dtpBorrowDate");
    var dtpExpectedReturnDate = document.getElementById("dtpExpectedReturnDate");


    if (val == '1') {

        $('#hidSealUseMethod input').val(SealUseMethodMultilingual(val))

        dtpBorrowDate.classList.add('yz-xform-field-disabled');
        dtpExpectedReturnDate.classList.add('yz-xform-field-disabled');
    }
    if (val == '2') {

        $('#hidSealUseMethod input').val(SealUseMethodMultilingual(val))

        dtpBorrowDate.classList.remove('yz-xform-field-disabled');
        dtpExpectedReturnDate.classList.remove('yz-xform-field-disabled');

    }

    $('#divSealUseMethod').hide();
}

function OriginalContractChange(val, e, target) {

}

//附加表單的檔案下載資訊處理完後
function afterShowUpFiles(files) {

    var $btnUpload = $('#uceFormFileUpload_attAttachFiles input[type="file"]');
    $btnUpload.removeAttr('disabled');//移除按鈕鎖定
    var hfIsReject = $("#hfIsReject").val();

    if (hfIsReject != 'Y') {
        //選擇的附加表單沒有附加檔案或是有出現狀況時，什麼都不做
        if (files === undefined || files.length === 0) return;

        TOPCO.clearUploadFiles();//清空當前表單的附加檔案
        $btnUpload.attr('disabled', true);//加入按鈕鎖定

    }

    //TODO 其他事情
}

function formSelectedValueChanged(obj, selectedRow, selectedText) {

    isShowOptionFiles = false; //<= 關閉檔案帶入
    var coCode = YZSoft.LoginUser.CoCode;
    var ApplyEmpNo = YZSoft.LoginUser.Account;

    var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();
    var ContractCode = '';
    var LSID = '';
    var SealID = '';
    var SalesID = '';
    var SalesIDJudg = '';
    TOPCO.showLoading();
    let str = $('#ucSelectCoSign_macCoSign').val();
    TOPCO.clearCosignUsers("");
    $('#hidLegalEmpNo input').val("");
    $('#hidSalesmanEmpNo input').val("");
    $('#hidContractCode input').val("");
    document.getElementById('linkContractCode').querySelector('.yz-xform-field-hyperlink').innerText = "";
    $('#divContractCode').hide();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm010.ashx?method=GetContractCode&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            ContractCode = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    
    if (ContractCode == '') {

        isShowOptionFiles = false;

    }
    else {
        isShowOptionFiles = true;
        $('#hidContractCode input').val(ContractCode);

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetLegal&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                LSID = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetSales&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                SalesID = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=GetBPRoleSeal&cocode=' + coCode,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                SealID = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });

        var targetresult = '';
        var ContractuseTimes = '';
        if (atcAttachForm != "" && atcAttachForm != undefined) {

            var coCode = YZSoft.LoginUser.CoCode;
            var ContractCodeJS = '';
            ContractuseTimes = '';
            var ChecklatestContract = '';

            if (coCode != "" && coCode != undefined) {

                $.ajax({
                    type: 'Get',
                    url: '../../Handlers/eForm010.ashx?method=CountContractUse&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
                    async: false,
                    success: function (result) {
                        var data = JSON.parse(result);
                        ContractuseTimes = data;
                        return data.success;
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                    }
                });


                $.ajax({
                    type: 'Get',
                    url: '../../Handlers/eForm010.ashx?method=ChecklatestContract&cocode=' + coCode + '&FormInstID=' + atcAttachForm + '&ContractCode=' + ContractCode,
                    async: false,
                    success: function (result) {
                        var data = JSON.parse(result);
                        ChecklatestContract = data;
                        return data.success;
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                    }
                });
              
            }


            if (parseInt(ContractuseTimes) > 0) {
                isShowOptionFiles = false;
                $('#ucUsereFormHistory_atcAttachForm_txt_Value').val('');
                $('#ucUsereFormHistory_atcAttachForm_txt_Text').val('');
                alert(validateMsg['ContractUsageCountValue'] + '\n');               
            }
            else {
                debugger

                $('#hidSalesmanEmpNo input').val(SalesID);

                if (ApplyEmpNo == SalesID) { SalesID = ''; }
                
                if (str.includes(SealID)) {

                    TOPCO.appendCosignUsers("" + extractNumbers(str)  + LSID + ';' + SalesID + "");
                } else {
                   
                    TOPCO.appendCosignUsers("" + LSID + ';' + SalesID + ';' + extractNumbers(str) + "");
                }

                $('#hidLegalEmpNo input').val(LSID);

                if (ChecklatestContract != "" && ChecklatestContract != undefined && ChecklatestContract == atcAttachForm) {
                                     
                    var match = atcAttachForm.match(/(\d+)\.[^.]*\.[^.]*$/);

                    if (match && match[1]) {
                        targetresult = match[1];
                    } else {
                        // 如果沒有匹配到，嘗試匹配任意開頭
                        match = atcAttachForm.match(/.*\.(\d+)\.[^.]*$/);
                        targetresult = match ? match[1] : ""; 
                    }

                  
                    if (targetresult == '106' && ContractCode != '' && ContractCode != undefined) {
                        if (ContractuseTimes == '') { ContractuseTimes = '0' };

                        $('#divContractCode').show();
                        document.getElementById('linkContractCode').querySelector('.yz-xform-field-hyperlink').innerText = ContractCode + '[' + ContractuseTimes + ']';

                        var link = document.getElementsByClassName('yz-xform-field-hyperlink')[0];
                        link.removeAttribute('disabled');
                        var PreSiteURL = GetPreSiteURL();
                        if (PreSiteURL != "" && PreSiteURL != undefined) {

                            link.href = PreSiteURL + '/TopcoContract2/post.Gate.wgx?plugin=Topco.Contract.ContractEdit,Topco.Contract&cocode=A&qsCocode=' + coCode + '&qsCode=' + ContractCode;
                        }
                    }
                    else {

                        $('#divContractCode').hide();
                    }
                } else {
                    isShowOptionFiles = false;
                    $('#ucUsereFormHistory_atcAttachForm_txt_Value').val('');
                    $('#ucUsereFormHistory_atcAttachForm_txt_Text').val('');
                    alert(validateMsg['ChecklatestContractValue'] + '\n');
                    TOPCO.clearCosignUsers("")
                }
            }

        }
        else {

            $('#divContractCode').hide();
        }


    }
    TOPCO.showLoading(false);

}

function BorrowDateformat(val, e, target) {

    if (val != '') {
        $('#divBorrowDate').show();
        var lblBorrowDateElement = document.getElementById('lblBorrowDate');

        if (lblBorrowDateElement) {
            var originalValueElement = lblBorrowDateElement.querySelector('.yz-xform-field-ele.yz-xform-field-label');
            var originalValue = originalValueElement.textContent;
            if (originalValue != '') {
                var date = new Date(originalValue);

                var year = date.getFullYear();
                var month = ('0' + (date.getMonth() + 1)).slice(-2);
                var day = ('0' + date.getDate()).slice(-2);

                var formattedValue = year + '/' + month + '/' + day;

                originalValueElement.textContent = formattedValue;
            }
        } else {
            console.log('Value not found.');

        }
    } else {

        $('#divBorrowDate').hide();
    }

}

function ExpectedReturnDateformat(val, e, target) {

    if (val != '') {
        $('#divExpectedReturnDate').show();
        var lblExpectedReturnDateElement = document.getElementById('lblExpectedReturnDate');

        if (lblExpectedReturnDateElement) {
            var originalValueElement = lblExpectedReturnDateElement.querySelector('.yz-xform-field-ele.yz-xform-field-label');
            var originalValue = originalValueElement.textContent;
            if (originalValue != '') {

                var date = new Date(originalValue);

                var year = date.getFullYear();
                var month = ('0' + (date.getMonth() + 1)).slice(-2);
                var day = ('0' + date.getDate()).slice(-2);

                var formattedValue = year + '/' + month + '/' + day;

                originalValueElement.textContent = formattedValue;
            }
        } else {

            console.log('Value not found.');

        }
    }
    else {
        $('#divExpectedReturnDate').hide();
    }
}

function ReturnDateformat(val, e, target) {
    var bpStation = $("#hidBpStation").val();
    if (val != '') {
        $('#divReturnDate').show();
        var returnDateElement = document.getElementById('lblReturnDate');

        if (returnDateElement) {
            var originalValueElement = returnDateElement.querySelector('.yz-xform-field-ele.yz-xform-field-label');
            var originalValue = originalValueElement.textContent;
            if (originalValue != '') {
                var date = new Date(originalValue);

                var year = date.getFullYear();
                var month = ('0' + (date.getMonth() + 1)).slice(-2);
                var day = ('0' + date.getDate()).slice(-2);

                var formattedValue = year + '/' + month + '/' + day;

                originalValueElement.textContent = formattedValue;
            }
        } else {
            console.log('Value not found.');

        }
    } else {
        $('#divReturnDate').hide();

    }

    if (bpStation == 'FINISH') {
        $('#divReturnDate').show();
        $('#dtpReturnDate').show();
        $('#divlblReturnDate').hide();
    }
    debugger
    if (bpStation == '') {
        $('#divlblReturnDate').hide();
    }

}

function CustomerName(val, e, target) {

    if (val != '') {

        $('#divCustomerName').show();
    }
    else {

        $('#divCustomerName').hide();
    }

}

function InvoiceDateformat(val, e, target) {

    if (val != '') {
        $('#divInvoiceDate').show();
        var returnDateElement = document.getElementById('lblInvoiceDate');

        if (returnDateElement) {
            var originalValueElement = returnDateElement.querySelector('.yz-xform-field-ele.yz-xform-field-label');
            var originalValue = originalValueElement.textContent;
            if (originalValue != '') {
                var date = new Date(originalValue);

                var year = date.getFullYear();
                var month = ('0' + (date.getMonth() + 1)).slice(-2);
                var day = ('0' + date.getDate()).slice(-2);

                var formattedValue = year + '/' + month + '/' + day;

                originalValueElement.textContent = formattedValue;
            }
        } else {
            console.log('Value not found.');

        }
    } else {
        $('#divInvoiceDate').hide();
    }

}

function InvoiceNo(val, e, target) {

    if (val != '') {

        $('#divInvoiceNo').show();
    }
    else {

        $('#divInvoiceNo').hide();
    }

}

function SealType_OtherDesc(val, e, target) {

    if (val != '') {

        $('#divSealType_OtherDesc').show();
    }
    else {

        $('#divSealType_OtherDesc').hide();
    }

}



function IsAddOtherSeal(val, e, target) {

    var chkIsAddOtherSeal = document.querySelector('input[name="chkIsAddOtherSeal"]');
    var ischkIsAddOtherSealChecked = chkIsAddOtherSeal.checked;
    var CoSign = $('#ucSelectCoSign_macCoSign').val();
    var SealID = '';
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm010.ashx?method=GetBPRoleSeal&cocode=' + coCode,
        async: false,
        success: function (result) {
            var data = JSON.parse(result);
            SealID = data;
            return data.success;
        },
        error: function (jqXHR, textStatus, errorThrown) {
        }
    });
    if (ischkIsAddOtherSealChecked) {
        $('#divAddOtherSealDesc').show();
        var coCode = YZSoft.LoginUser.CoCode;

        if (coCode != "" && coCode != undefined) {
            if (!coCode.includes('Z') && !coCode.includes('T')) {
                              
                var SealIDJS = $('#hidSealID input').val();

                if (SealIDJS.includes(SealID)) {

                }
                else {
                    $('#hidSealID input').val(SealID);
                }

                if (CoSign.includes(SealID)) {

                } else {
                    TOPCO.clearCosignUsers("");
                    TOPCO.appendCosignUsers("" + SealID + ';' + extractNumbers(CoSign) + "");
                }
            }
        }
    }
    else {

        var SealTypeIdJS = $('#ddlSealTypeId select').val();
        if (SealTypeIdJS != '7') {//用印種類"選擇"其它(請說明)" 且 取消勾選"加蓋其他章" 不移除執行秘書
            if (CoSign.includes(SealID)) {
                var modifiedStr = '';
                modifiedStr = extractNumbers(CoSign);
                modifiedStr = modifiedStr.replace(new RegExp(SealID + ';?', 'g'), ''); // 移除SealID及其後的分號（如果有）           
                TOPCO.clearCosignUsers("");
                TOPCO.appendCosignUsers("" + extractNumbers(modifiedStr) + "");
            }
            $('#hidSealID input').val('');
        }
        $('#divAddOtherSealDesc').hide();
              
    }
    $('#divContractCode').hide();
}

function RecedeTXN(data) {


    var bpStation = $("#hidBpStation").val();
    var coCode = YZSoft.LoginUser.CoCode;
    var GetContractCode = $('#hidContractCode input').val();
    if (bpStation != 'K' || bpStation != 'FINISHLEGAL') {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=UpDateConTract&cocode=' + coCode + '&ContractCode=' + GetContractCode + '&SignetStatus=2',
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
    return true;
}



function ReturnOriginalContractId(val, e, target) {

    var tempData = $("#hfTempData").val();
    var data;

    var chkROCIdItem1 = document.querySelector('input[name="chkROCIdItem1"]');
    var chkROCIdItem2 = document.querySelector('input[name="chkROCIdItem2"]');

    if ($("#hfTempData").val() != "" && $("#hfTempData").val() != undefined) {
        data = Ext.decode(tempData);
    }
    if (data.FRM010.ReturnOriginalContractId != "" && data.FRM010.ReturnOriginalContractId != undefined) {
        
        if (data.FRM010.ReturnOriginalContractId.includes("1")) {

            if (chkROCIdItem1) {
                chkROCIdItem1.checked = true;
            }
        }

        if (data.FRM010.ReturnOriginalContractId.includes("2")) {

            if (chkROCIdItem2) {
                chkROCIdItem2.checked = true;
            }
        }

    }

}

function linkContractCode(val, e, target) {
   
    $('#divhidContractCode').hide();
    var ContractuseTimes = '';
    var tempData = $("#hfTempData").val();
    if ($("#hfTempData").val() != "" && $("#hfTempData").val() != undefined) {
        var data = Ext.decode(tempData);


        var atcAttachForm = data.APP_EFORM_COMMON.AttachForm;
        var coCode = data.APP_EFORM_COMMON.Cocode;

        if (coCode != "" && coCode != undefined) {

            $.ajax({
                type: 'Get',
                url: '../../Handlers/eForm010.ashx?method=CountContractUse&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
                async: false,
                success: function (result) {
                    var data = JSON.parse(result);
                    ContractuseTimes = data;
                    return data.success;
                },
                error: function (jqXHR, textStatus, errorThrown) {
                }
            });
        }

        if (val != '') {
            $('#divContractCode').show();
            var linkText = document.getElementById('linkContractCode').querySelector('.yz-xform-field-hyperlink');
            linkText.innerHTML = val + '<span style="color: red;">[' + ContractuseTimes + ']</span>';
            var link = document.getElementsByClassName('yz-xform-field-hyperlink')[0];
            link.removeAttribute('disabled');
            var coCode = YZSoft.LoginUser.CoCode;
            var PreSiteURL = GetPreSiteURL();
            if (PreSiteURL != "" && PreSiteURL != undefined) {
                link.href = PreSiteURL + '/TopcoContract2/post.Gate.wgx?plugin=Topco.Contract.ContractEdit,Topco.Contract&cocode=A&qsCocode=' + coCode + '&qsCode=' + val;
            }
        }
        else {

            $('#divContractCode').hide();
        }
    }

}


function allowBothScanReadFiles() {
    //雙方用印後文件掃描檔上傳BPM檔案資訊完全載入後觸發函式
   
    var tempData = $("#hfTempData").val();
    var data;
   
    var EmpNo = YZSoft.LoginUser.Account;
    var tResult = "";
    if ($("#hfTempData").val() != "" && $("#hfTempData").val() != undefined) {
        data = Ext.decode(tempData);
    }
    var coCode = data.APP_EFORM_COMMON.Cocode;
    if (coCode != "" && coCode != undefined) {

        $.ajax({
            type: 'Get',
            url: '../../Handlers/eForm010.ashx?method=Checklegal&cocode=' + coCode + '&empno=' + EmpNo,
            async: false,
            success: function (result) {
                var data = JSON.parse(result);
                tResult = data;
                return data.success;
            },
            error: function (jqXHR, textStatus, errorThrown) {
            }
        });
    }
    
    if (tResult != 'allowed') {
        $('#uceBothScanDoc_attAttachFiles').find('a').removeClass('link');
    }
}

function extractNumbers(inputString) {
    
    const matches = inputString.match(/[A-Za-z0-9;]+/g);

    if (matches) {
        
        return matches.join('');
    } else {
        
        return '';
    }
}