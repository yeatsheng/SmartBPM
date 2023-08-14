var formId = "FRM147";



function applyDoTransaction(data) {
    TOPCO.tempData = data;

    debugger;
    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;


    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm147.ashx?method=DoTransaction', data['FormData']);
    var frm147 = data['FormData']['FRM147'];
    TOPCO.setFormValue('FRM147', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM147', 'DestinationUserE', resultData.DestinationUserE);

    var Marketing = "Marketing_ContactPerson";
    var Photography = "Photography_ContactPerson";
    var FormNeedId = frm147['FormNeedId'];//表單需求代碼(1、2)
    if (FormNeedId === "1") {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Marketing);
    }
    else {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Photography);
    }

    TOPCO.setFormValue(formId, "CategoryId", $("#ddlCategoryID option:selected").val());
    TOPCO.setFormValue(formId, "Category", $("#ddlCategoryID option:selected").text());
    //送出時寫入值ContactPerson

    return true;
}
function approveDoTransaction(data, action) {
    debugger;
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        debugger;
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserA = $("#hidDestinationUserA").val();
        if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
            destinationuserA = destinationuserA.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM147', 'DestinationUserA', destinationuserA);
    }

    TOPCO.tempData = data;

    //if (!validation(data)) return false;

    doTransactionresult = false;

    //setD1ToValue(data);

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm147.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //if (data.DestinationUserP != null && data.DestinationUserP.indexOf('API') != -1) {
                //    alert(data.DestinationUserP);
                //    doTransactionresult = false;
                //    return;
                //}

                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    debugger;
                    //TOPCO.setFormValue('FRM021', 'DestinationUserP', data.DestinationUserP);
                    //TOPCO.setFormValue('FRM021', 'DestinationUserH', data.DestinationUserH);
                    TOPCO.setFormValue('FRM147', 'DestinationUserA', data.DestinationUserA);
                    //TOPCO.setFormValue('FRM021', 'AccountingLeader', data.AccountingLeader);
                    //TOPCO.setFormValue('FRM021', 'CFO', data.CFO);
                }
                
                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    debugger;
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserA = $("#hidDestinationUserA").val();
                    if (action == '送件' && destinationuserA.indexOf(groupChairman) >= 0)
                        destinationuserA = destinationuserA.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM147', 'DestinationUserA', destinationuserA);
                }

               
            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}
function FormNeedIdValueChange(val, e, target) {
    debugger;
    ///更新d1
    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + FormNeedIdVal);
    $('#ddlRequiredType select').empty();
    $('#ddlRequiredType select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    //畫面欄位變動
    if (val === "2") {
        clearTableInputs();
        var buttonElement = document.getElementById("btnAdd");
        if (buttonElement) {
            buttonElement.innerHTML = "新增攝影需求";
        }
        document.getElementById("DesignRemark").style.display = "none";
        document.getElementById("photographyRemark").style.display = "block";

        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
        thElements.forEach(function (element) {
            element.style.display = 'none';

        });

        var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');

        // 隐藏找到的元素及其父级<td>元素
        txtPlacementElements.forEach(function (txtelement) {
            // 找到父级<td>元素并隐藏
            var tdElement = txtelement.closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.style.display = 'none';
            }

            // 隐藏元素自身
            txtelement.style.display = 'none';
        });
    }
    if (val === "1") {
        clearTableInputs();
        var buttonElement = document.getElementById("btnAdd");
        if (buttonElement) {
            buttonElement.innerHTML = "新增設計需求";
        }
        document.getElementById("DesignRemark").style.display = "block";
        document.getElementById("photographyRemark").style.display = "none";


        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
        thElements.forEach(function (element) {
            element.style.display = 'block';

        });

        var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');

        // 隐藏找到的元素及其父级<td>元素
        txtPlacementElements.forEach(function (txtelement) {
            // 找到父级<td>元素并隐藏
            var tdElement = txtelement.closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.style.display = 'block';
            }

            // 隐藏元素自身
            txtelement.style.display = 'block';
        });
    }

    if (buttonElement) {
        if (val === "1" || val === "2") {
            buttonElement.disabled = false;
        } else {
            buttonElement.disabled = true;
        }
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function clearTableInputs() {//清空d1
    var tableRows = document.querySelectorAll('tbody tr');
    tableRows.forEach(function (row) {
        var inputElements = row.querySelectorAll('input, select, textarea');

        inputElements.forEach(function (input) {
            if (input.type === 'text' || input.tagName === 'TEXTAREA') {
                input.value = '';
            } else if (input.tagName === 'SELECT') {
                input.selectedIndex = 0; // 将下拉框重置为第一个选项
            }
        });
    });
}

function chkProvideMaterialIdValueChange(val, e, target) {
    debugger;
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function CategoryValueChange(val, e, target) {//類別
    debugger;

    var CategoryID = $("#ddlCategoryID").val();

    if (val === "10") {
        document.getElementById("txtCategoryOtherDesc").style.display = "block";
    }
    else {
        document.getElementById("txtCategoryOtherDesc").style.display = "none";
    }
        

  //  $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}


function addD1Row() {
    debugger;

    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.appendBlock(0);

    var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
    var radioButtonList = document.querySelectorAll('input[name="rblFormNeedId"]');
    var selectedValue = '';

    radioButtonList.forEach(function (radioButton) {
        if (radioButton.checked) {
            selectedValue = radioButton.value;
        }
    });

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + selectedValue);
    var ddlRequiredType = document.getElementById('ddlRequiredType');
    var selectedOptionValue = ddlRequiredType.value;

    //$('#ddlRequiredType select').empty();
    //$('#ddlRequiredType select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    if (selectedOptionValue) {
        ddlRequiredType.value = selectedOptionValue;
    }

    txtPlacementElements.forEach(function (txtelement) {
        var tdElement = txtelement.closest('td.tg-0pky.table-light');
        if (selectedValue === "1") {
            // 这里可以添加其他逻辑，如果需要的话
        } else if (selectedValue === "2") {
            if (tdElement) {
                tdElement.style.display = 'none';
            }
            txtelement.style.display = 'none';
        }
    });
}




function validation(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();




    if (validateMsg === undefined) return true;

    var msg = '';
    var frm147 = data['FormData']['FRM147'];

    if (frm147['CaseName'] == '') {
        msg += (validateMsg['txtCaseNameValue'] + '\n');
        result = false;
    }
    if (frm147['CategoryID'] == '') {
        msg += (validateMsg['ddlCategoryIDValue'] + '\n');
        result = false;

    }

    if (bpStation === 'B') {
        if (frm147['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }

    //debugger;
    //var Today = new Date();
    //var year = time.getFullYear();
    //var mon = time.getMonth() + 1;
    //var date = time.getDate();
    //var gettoday = year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (date < 10 ? ('0' + date) : date) + " 00:00:00";


    var frm147d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm147D1b = data['FormData']['FRM147_D1'][i];
        if (frm147D1b != undefined) {
            frm147d1row = frm147D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm147d1row; i++) {

        var frm147D1 = data['FormData']['FRM147_D1'][i];

        if (frm147D1['RequiredType'] == '') {//需求種類
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRequiredTypeValue'] + '\n');
            result = false;
        }
        if (frm147D1['RequiredQty'] == '') {
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRequiredQtyValue'] + '\n');
            result = false;
        }
        if (frm147D1['RequiredDescription'] == '') {//說明/用途/對象
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRequiredDescriptionValue'] + '\n');
            result = false;
        }
        if (frm147D1['Placement'] == '') {//擺放位置(申請設計有)
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['PlacementValue'] + '\n');
            result = false;
        }
    }

    //for (var i = 0; i < frm147d1row; i++) {
    //    debugger;
    //    var frm147D1 = data['FormData']['FRM147_D1'][i];

    //    if (frm147D1['MailNumber'] == '') {//郵件號碼
    //        msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
    //        result = false;
    //    }
    //    if (frm147D1['SendDate'] == '') {//寄件日期
    //        msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
    //        result = false;
    //    }
    //    if (frm147D1['MailMoney'] != "0") { //金額
    //        if (frm147D1['MailMoney'] == "") {
    //            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
    //            result = false;
    //        }

    //    }
    //}




    if (msg != '') alert(msg);

    return msg == '';
}
function atcTakerEmpNoOnChange(e, row, text) {


}

////格式化日期字串為yyyy/MM/dd
//function formatInputDate(date) {
//    var year = date.getFullYear();
//    var mon = date.getMonth() + 1;
//    var day = date.getDate();

//    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
//}


