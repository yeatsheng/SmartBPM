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
    var MarketingLeader = "Marketing_ContactLeader";
    var PhotographyLeader = "Photography_ContactLeader";
    var FormNeedId = frm147['FormNeedId'];//表單需求代碼(1、2)
    if (FormNeedId === "1") {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Marketing);
        TOPCO.setFormValue('FRM147', 'ContactLeaderBPRoleID', MarketingLeader);
    }
    else {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Photography);
        TOPCO.setFormValue('FRM147', 'ContactLeaderBPRoleID', PhotographyLeader);
    }

    TOPCO.setFormValue(formId, "CategoryId", $("#ddlCategoryID option:selected").val());
    TOPCO.setFormValue(formId, "Category", $("#ddlCategoryID option:selected").text());
    //送出時寫入值ContactPerson

    return true;
}
function approveDoTransaction(data, action) {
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

    if (!approveValidation(data)) return false;

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm147.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM147', 'DestinationUserA', data.DestinationUserA);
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
//function FormNeedIdValueChange(val, e, target) {
//    debugger;
//    let FormNeedIdVal = val;
//    if (FormNeedIdVal == '') return;
//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + FormNeedIdVal);
//    $('#ddlRequiredType select').empty();
//    $('#ddlRequiredType select').append($('<option>').val('').text(''));
//    for (var i = 0; i < options.length; i++) {
//        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
//    }

//    //畫面欄位變動
//    if (val === "2") {
//        clearTableInputs();
//        var buttonElement = document.getElementById("btnAdd");
//        if (buttonElement) {
//            buttonElement.innerHTML = "新增攝影需求";
//        }
//        document.getElementById("DesignRemark").style.display = "none";
//        document.getElementById("photographyRemark").style.display = "block";

//        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
//        thElements.forEach(function (element) {
//            //element.style.display = 'none';
//            thElements.hide();
//        });

//        var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
//        txtPlacementElements.forEach(function (txtelement) {
//            var tdElement = txtelement.closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                //tdElement.style.display = 'none';
//                tdElement.hide();
//            }
//            //txtelement.style.display = 'none';
//            txtelement.hide();
//        });
//    }
//    if (val === "1") {
//        clearTableInputs();
//        var buttonElement = document.getElementById("btnAdd");
//        if (buttonElement) {
//            buttonElement.innerHTML = "新增設計需求";
//        }
//        document.getElementById("DesignRemark").style.display = "block";
//        document.getElementById("photographyRemark").style.display = "none";


//        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
//        thElements.forEach(function (element) {
//            element.style.display = 'block';
//            //element.show();
//        });

//        var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
//        txtPlacementElements.forEach(function (txtelement) {
//            var tdElement = txtelement.closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                tdElement.style.display = 'block';
//                //tdElement.show();
//            }
//            txtelement.style.display = 'block';
//            //txtelement.show();
//        });
//    }

//    if (buttonElement) {
//        if (val === "1" || val === "2") {
//            buttonElement.disabled = false;
//        } else {
//            buttonElement.disabled = true;
//        }
//    }
//    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
//    return true;
//}


function FormNeedIdValueChange(val, e, target) {
    debugger;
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
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }

        $("#DesignRemark").hide();
        $("#photographyRemark").show();

        $('th.tg-0pky.table-secondary').hide();

        $('[id$="txtPlacement"]').each(function () {
            var tdElement = $(this).closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.hide();
            }
            $(this).hide();
        });
    }

    if (val === "1") {
        clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增設計需求");
        }

        $("#DesignRemark").show();
        $("#photographyRemark").hide();

        $('th.tg-0pky.table-secondary').show();

        $('[id$="txtPlacement"]').each(function () {
            var tdElement = $(this).closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.show();
            }
            $(this).show();
        });
    }

    if (buttonElement) {
        if (val === "1" || val === "2") {
            buttonElement.prop('disabled', false);
        } else {
            buttonElement.prop('disabled', true);
        }
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function FormNeedIdValueApprove(val, e, target) {
    debugger;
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
        var buttonElement = document.getElementById("btnAdd");
        if (buttonElement) {
            buttonElement.innerHTML = "新增影像需求";
        }
        document.getElementById("DesignRemark").style.display = "none";
        document.getElementById("photographyRemark").style.display = "block";

        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
        thElements.forEach(function (element) {
            element.style.display = 'none';

        });

        var lblPlacementElements = document.querySelectorAll('[id$="lblPlacement"]');
        lblPlacementElements.forEach(function (txtelement) {
            var tdElement = txtelement.closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.style.display = 'none';
            }
            txtelement.style.display = 'none';
        });
    }
    if (val === "1") {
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

        var lblPlacementElements = document.querySelectorAll('[id$="lblPlacement"]');
        lblPlacementElements.forEach(function (txtelement) {
            var tdElement = txtelement.closest('td.tg-0pky.table-light');
            if (tdElement) {
                tdElement.style.display = 'block';
            }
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
                input.selectedIndex = 0;
            }
        });
    });
}

function chkProvideMaterialIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function CategoryValueChange(val, e, target) {//類別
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
    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    if (selectedOptionValue) {
        ddlRequiredType.value = selectedOptionValue;
    }

    txtPlacementElements.forEach(function (txtelement) {
        var tdElement = txtelement.closest('td.tg-0pky.table-light');
        if (selectedValue === "1") {
        } else if (selectedValue === "2") {
            if (tdElement) {
                tdElement.style.display = 'none';
            }
            txtelement.style.display = 'none';
        }
    });
}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}


function validation(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm147 = data['FormData']['FRM147'];

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    var attachmentCount = attachmentItems.length;
    if (attachmentCount < 1) {//附件數量
        msg += (validateMsg['AttachFilesValue'] + '\n');
        result = false;
    }

    if (frm147['CaseName'] == '') {
        msg += (validateMsg['txtCaseNameValue'] + '\n');
        result = false;
    }
    if (frm147['CategoryID'] == '') {
        msg += (validateMsg['ddlCategoryIDValue'] + '\n');
        result = false;

    }
    debugger;
    if (bpStation === 'B') {
        if (frm147['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }


    var frm147d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm147D1b = data['FormData']['FRM147_D1'][i];
        if (frm147D1b != undefined) {
            frm147d1row = frm147D1b['RelationRowGuid'];
        }
    }
    //申請設計的明細ddl ddlRequiredType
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
        //if (frm147D1['Placement'] == '') {//擺放位置(申請設計有)
        //    msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['PlacementValue'] + '\n');
        //    result = false;
        //}
    }

   
    if (msg != '') alert(msg);

    return msg == '';
}
function approveValidation(data) {
    debugger;
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm147 = data['FormData']['FRM147'];
    debugger;
    if (bpStation === 'B') {
        if (frm147['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }


    
    if (msg != '') alert(msg);

    return msg == '';
}
function atcTakerEmpNoOnChange(e, row, text) {


}
window.onload = function () {
    debugger;
    var ddlPriority = document.getElementById('ext-element-6');
    if (ddlPriority !== null) {
        ddlPriority.disabled = true;
    } else {

    }

    //// 获取输入元素
    //var inputElement = document.getElementById("ext-element-16");
    //// 获取输入元素的值
    //var value = inputElement.value;

    //// 获取输入框的当前值
    //var currentValue = inputElement.value;
    //// 将日期字符串解析为日期对象
    //var date = new Date(currentValue);
    //// 提取年、月和日
    //var year = date.getFullYear();
    //var month = (date.getMonth() + 1).toString().padStart(2, '0'); // 月份从0开始，所以要加1，并补零
    //var day = date.getDate().toString().padStart(2, '0'); // 补零
    //// 格式化为yyyy/MM/dd
    //var formattedDate = year + '/' + month + '/' + day;
    //// 更新输入框的值
    //inputElement.value = formattedDate;

};

document.addEventListener("DOMContentLoaded", function () {
    debugger;
    var inputElement = document.getElementById("ext-element-16");
    if (inputElement) {
        var value = inputElement.value;
        console.log(value);
    } else {
        //console.error("Element with id 'ext-element-16' not found.");
    }
});


