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

    debugger;
    var Proofreader = frm147['Proofreader'];
    var element = document.getElementById("lblProofreaderNo");//抓工號
    if (element !== null) {
        
        var textElement = element.querySelector(".yz-xform-field-label");
        var textContent = textElement.textContent;

        var left = "(";
        var right = ")";
        var Proofreadervalue = Proofreader + left + textContent + right;
        TOPCO.setFormValue(formId, "Proofreader", Proofreadervalue);
    }

    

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

    if (val === "2") {
        clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }
        $('th.tg-0pky.table-warning:contains("設計")').html('<span class="font-red">*</span>影像');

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

        $('th.tg-0pky.table-warning:contains("影像")').html('<span class="font-red">*</span>設計');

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

//function FormNeedIdValue(val, e, target) {
//    debugger;
//    let FormNeedIdVal = val;
//    if (FormNeedIdVal == '') return;

//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + FormNeedIdVal);

//    //$('#ddlRequiredType select').empty();
//    //$('#ddlRequiredType select').append($('<option>').val('').text(''));

//    for (var i = 0; i < options.length; i++) {
//        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
//    }

//    if (val === "2") {
//        //clearTableInputs();
//        var buttonElement = $("#btnAdd");
//        if (buttonElement) {
//            buttonElement.html("新增影像需求");
//        }
//        $('th.tg-0pky.table-warning:contains("設計")').html('<span class="font-red">*</span>影像');

//        $("#DesignRemark").hide();
//        $("#photographyRemark").show();

//        $('th.tg-0pky.table-secondary').hide();

//        $('[id$="txtPlacement"]').each(function () {
//            var tdElement = $(this).closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                tdElement.hide();
//            }
//            $(this).hide();
//        });
//    }

//    if (val === "1") {
//        //clearTableInputs();
//        var buttonElement = $("#btnAdd");
//        if (buttonElement) {
//            buttonElement.html("新增設計需求");
//        }

//        $('th.tg-0pky.table-warning:contains("影像")').html('<span class="font-red">*</span>設計');

//        $("#DesignRemark").show();
//        $("#photographyRemark").hide();

//        $('th.tg-0pky.table-secondary').show();

//        $('[id$="txtPlacement"]').each(function () {
//            var tdElement = $(this).closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                tdElement.show();
//            }
//            $(this).show();
//        });
//    }


//    if (buttonElement) {
//        if (val === "1" || val === "2") {
//            buttonElement.prop('disabled', false);
//        } else {
//            buttonElement.prop('disabled', true);
//        }
//    }

//    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
//    return true;
//}

let hasFormNeedIdValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

function FormNeedIdValue(val, e, target) {
    if (hasFormNeedIdValueExecuted) {
        FormNeedIdValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
        return; // 如果已经执行过，直接返回
    }

    debugger;
    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + FormNeedIdVal);

    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    if (val === "2") {
        //clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }
        $('th.tg-0pky.table-warning:contains("設計")').html('<span class="font-red">*</span>影像');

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
        //clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增設計需求");
        }

        $('th.tg-0pky.table-warning:contains("影像")').html('<span class="font-red">*</span>設計');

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

    hasFormNeedIdValueExecuted = true; // 设置标志变量为true，表示函数已执行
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
        document.getElementById("DesignRemark").style.display = "none";//備註的部分
        document.getElementById("photographyRemark").style.display = "block";

        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
        thElements.forEach(function (element) {
            element.style.display = 'none';

        });
        // 获取所有具有 id 为 "lblPlacement_lblData" 的元素
        var lblPlacementElements = document.querySelectorAll("#lblPlacement_lblData");

        // 循环遍历这些元素并隐藏它们及其对应的 td 元素
        lblPlacementElements.forEach(function (element) {
            // 隐藏当前元素
            element.style.display = "none";

            // 获取当前元素的父 td 元素并隐藏它
            var tdElement = element.closest("td");
            if (tdElement) {
                tdElement.style.display = "none";
            }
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


//function clearTableInputs() {//清空d1
//    var tableRows = document.querySelectorAll('tbody tr');
//    tableRows.forEach(function (row) {
//        var inputElements = row.querySelectorAll('input, select, textarea');

//        inputElements.forEach(function (input) {
//            if (input.type === 'text' || input.tagName === 'TEXTAREA') {
//                input.value = '';
//            } else if (input.tagName === 'SELECT') {
//                input.selectedIndex = 0;
//            }
//        });
//    });
//}
function clearTableInputs() {
    var tableRows = document.querySelectorAll('tbody tr');
    tableRows.forEach(function (row) {
        var inputElements = row.querySelectorAll('input, select, textarea');

        inputElements.forEach(function (input) {
            if (input.type === 'text' || input.tagName === 'TEXTAREA') {
                input.value = '';
            } else if (input.tagName === 'SELECT') {
                input.selectedIndex = 0;
            }

            // 移除包含输入字段的<td>元素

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
    debugger;
    var CategoryID = $("#ddlCategoryID").val();

    if (val === "10") {
        document.getElementById("txtCategoryOtherDesc").style.display = "block";
    }
    else {
        document.getElementById("txtCategoryOtherDesc").style.display = "none";
        $('#txtCategoryOtherDesc input').val('');
    }
        

  //  $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}


function addD1Row() {
    debugger;

    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.appendBlock(0);


    addD1DID();
    //var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
    //var radioButtonList = document.querySelectorAll('input[name="rblFormNeedId"]');
    //var selectedValue = '';

    //radioButtonList.forEach(function (radioButton) {
    //    if (radioButton.checked) {
    //        selectedValue = radioButton.value;
    //    }
    //});

    //let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + selectedValue);
    //var ddlRequiredType = document.getElementById('ddlRequiredType');
    //var selectedOptionValue = ddlRequiredType.value;
    //for (var i = 0; i < options.length; i++) {
    //    $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    //}

    //if (selectedOptionValue) {
    //    ddlRequiredType.value = selectedOptionValue;
    //}

    //txtPlacementElements.forEach(function (txtelement) {
    //    var tdElement = txtelement.closest('td.tg-0pky.table-light');
    //    if (selectedValue === "1") {
    //    } else if (selectedValue === "2") {
    //        if (tdElement) {
    //            tdElement.style.display = 'none';
    //        }
    //        txtelement.style.display = 'none';
    //    }
    //});
}

function addD1DID() {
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
    if (frm147['CategoryId'] == '') {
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
    
    if (frm147['FormNeedId'] == '2') {
        msg += (validateMsg['txtCaseNameValue'] + '\n');
        result = false;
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
            if (frm147['FormNeedId'] == '1') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRequiredTypeValue'] + '\n');//請選擇設計
                result = false;
            }
            if (frm147['FormNeedId'] == '2') {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtRequiredType2Value'] + '\n');//請選擇影像
                result = false;
            }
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
    
    var ddlPriority = document.getElementById('ext-element-6');
    if (ddlPriority !== null) {
        ddlPriority.disabled = true;
    } else {

    }

    // 找到所有包含 "附加檔案" 的元素
    const elements = document.querySelectorAll('.col-2.Title.bg-gray');
    const targetText = '附加檔案';
    elements.forEach(element => {
        if (element.textContent.trim() === targetText) {
            // 創建一個包含星號 "*" 的 span 元素
            const starSpan = document.createElement('span');
            starSpan.textContent = '*';
            starSpan.style.color = 'red';
            // 插入 span 元素到元素的開頭
            element.insertBefore(starSpan, element.firstChild);
        }
    });

    debugger;
    //// 获取日期字符串
    var inputElement = document.getElementById("ext-element-16");

    // 检查是否找到了输入框元素
    if (inputElement) {
        // 获取输入框的值
        var dateValue = inputElement.value;
    }
    //var originalDateString = "2023-09-22 00:00:00";

    //// 将日期字符串转换为日期对象
    //var originalDate = new Date(originalDateString);

    //// 获取年、月和日
    //var year = originalDate.getFullYear();
    //var month = (originalDate.getMonth() + 1).toString().padStart(2, '0'); // 月份从0开始，所以要加1，并且补齐两位
    //var day = originalDate.getDate().toString().padStart(2, '0'); // 补齐两位

    //// 构建新的日期格式
    //var newDateFormat = year + "/" + month + "/" + day;

    //// 更新到指定的输入框
    //var inputElement = document.getElementById("#txtEstimatedDeadline input");
    //    //document.getElementById("ext-element-16");
    //if (inputElement) {
    //    inputElement.value = newDateFormat;
    //}


};


function EstimatedDeadlineValue(val, e, target) {//草稿轉顯示方式(預估交稿日期)
    var dateObject = new Date(val);
    var formattedDate = dateObject.getFullYear() + '/' +
        ('0' + (dateObject.getMonth() + 1)).slice(-2) + '/' +
        ('0' + dateObject.getDate()).slice(-2);
    $('#txtEstimatedDeadline input').val(formattedDate);
    //$('#txtEstimatedDeadline input').val(val);
}
