var formId = "FRM147";

function applyDoTransaction(data) {
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;


    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm147.ashx?method=DoTransaction', data['FormData']);
    var frm147 = data['FormData']['FRM147'];
    TOPCO.setFormValue('FRM147', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM147', 'DestinationUserE', resultData.DestinationUserE);
    debugger;
    var Marketing = "Marketing_ContactPerson";
    var Photography = "Photography_ContactPerson";
    var MarketingLeader = "Marketing_ContactLeader";
    var PhotographyLeader = "Photography_ContactLeader";
    var FormNeedId = frm147['FormNeedId'];//表單需求代碼(1、2)
    if (FormNeedId === "1") {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Marketing);
        TOPCO.setFormValue('FRM147', 'ContactLeaderBPRoleID', MarketingLeader);
        TOPCO.setFormValue('FRM147', 'FormNeed', '申請設計');
        
    }
    else {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Photography);
        TOPCO.setFormValue('FRM147', 'ContactLeaderBPRoleID', PhotographyLeader);
        TOPCO.setFormValue('FRM147', 'FormNeed', '申請攝影');
    }

    TOPCO.setFormValue(formId, "CategoryId", $("#ddlCategoryID option:selected").val());
    TOPCO.setFormValue(formId, "Category", $("#ddlCategoryID option:selected").text());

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

function FormNeedIdValueChange(val, e, target) { //表單需求(1、2)
    debugger;
    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    //重新撈取ddlRequiredTypeId  GetNeedIdValueCache
    // 抓案件類別ABCD
    //var selectElement = document.getElementById('ext-element-18');
    //var selectedValue = selectElement.value;//ABC
    //var selectedIndex = selectElement.selectedIndex;
    //var selectedText = selectElement.options[selectedIndex].text;//中文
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



let hasFormNeedIdValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

function FormNeedIdValue(val, e, target) {
    debugger;
    if (hasFormNeedIdValueExecuted) {
        FormNeedIdValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
        return; // 如果已经执行过，直接返回
    }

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
    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    //畫面欄位變動
    if (val === "2") {
        var buttonElement = document.getElementById("btnAdd");
        if (buttonElement) {
            buttonElement.innerHTML = "新增影像需求";
        }
        $('th.tg-0pky.table-warning:contains("設計")').html('<span class="font-red">*</span>影像');
        document.getElementById("DesignRemark").style.display = "none";//備註的部分
        document.getElementById("photographyRemark").style.display = "block";

        var thElements = document.querySelectorAll('th.tg-0pky.table-secondary');
        thElements.forEach(function (element) {
            $(element).hide();

        });
        // 获取所有具有 id 为 "lblPlacement_lblData" 的元素
        var lblPlacementElements = document.querySelectorAll("#lblPlacement_lblData");

        // 循环遍历这些元素并隐藏它们及其对应的 td 元素
        lblPlacementElements.forEach(function (element) {
            // 隐藏当前元素
            $(element).hide();


            // 获取当前元素的父 td 元素并隐藏它
            var tdElement = element.closest("td");
            if (tdElement) {
                $(tdElement).hide();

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
            $(element).show();
        });

        var lblPlacementElements = document.querySelectorAll('[id$="lblPlacement"]');
        lblPlacementElements.forEach(function (txtelement) {
            var tdElement = txtelement.closest('td.tg-0pky.table-light');
            if (tdElement) {
                $(tdElement).show();
            }
            $(txtelement).show();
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

//function CategoryValueChange(val, e, target) {//案件類別(ABC)
//    debugger;
//    //var CategoryID = $("#ddlCategoryID").val();
//    //重新撈取ddlRequiredType  GetNeedIdValueCache
//    let ddlCategoryIDVal = val;
//    if (ddlCategoryIDVal == '') return;



//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryIDVal);

//    $('#ddlRequiredType select').empty();
//    $('#ddlRequiredType select').append($('<option>').val('').text(''));

//    for (var i = 0; i < options.length; i++) {
//        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
//    }


//    //if (val === "D") {//其他
//    //    document.getElementById("txtCategoryOtherDesc").style.display = "block";
//    //}
//    //else {
//    //    document.getElementById("txtCategoryOtherDesc").style.display = "none";
//    //    $('#txtCategoryOtherDesc input').val('');
//    //}


//    return true;
//}



//function CategoryValueChange(val, e, target) {
//    debugger;

//    let ddlCategoryIDVal = val;
//    if (ddlCategoryIDVal == '') return;

//    // 獲取前一個兄弟元素（即序號 xgdDocSeq 所在的 td 元素）
//    var xgdDocSeqElement = $(target).prev('td').find('[id$=xgdDocSeq]');

//    // 獲取 xgdDocSeq 的值
//    var xgdDocSeq = xgdDocSeqElement.text().trim();

//    // 獲取同一序號後面的 ddlRequiredType
//    var ddlRequiredTypeElement = xgdDocSeqElement.closest('tr').find('[id$=ddlRequiredType] select');

//    // 在這裡使用 xgdDocSeq 和 ddlRequiredTypeElement 做你需要的處理
//    // 例如，設定 ddlRequiredType 的選項

//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryIDVal);

//    ddlRequiredTypeElement.empty();
//    ddlRequiredTypeElement.append($('<option>').val('').text(''));

//    for (var i = 0; i < options.length; i++) {
//        ddlRequiredTypeElement.append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
//    }

//    return true;
//}

function CategoryValueChange(val, e, target) {
    debugger;

    //let ddlCategoryIDVal = val;
    //if (ddlCategoryIDVal == '') return;

    //// 獲取前一個兄弟元素（即序號 xgdDocSeq 所在的 td 元素）
    //var xgdDocSeqElement = $(target).closest('tr').find('[id$=xgdDocSeq]');

    //// 獲取 xgdDocSeq 的值
    //var xgdDocSeq = xgdDocSeqElement.text().trim();

    //// 獲取同一序號後面的 ddlCategoryID
    //var ddlCategoryIDElement = xgdDocSeqElement.closest('tr').find('.yz-xform-dropdownlist-cnt select');

    //// 使用 ddlCategoryIDElement 做你需要的處理
    //// 例如，設定 ddlCategoryIDElement 的選項

    //let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryIDVal);

    //ddlCategoryIDElement.empty();
    //ddlCategoryIDElement.append($('<option>').val('').text(''));

    //for (var i = 0; i < options.length; i++) {
    //    ddlCategoryIDElement.append($('<option>').val(options[i].Category).text(options[i].Category));
    //}

    return true;
}




let hasCategoryValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

function CategoryValue(val, e, target) {
    debugger;
    if (hasCategoryValueExecuted) {
        CategoryValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
        return; // 如果已经执行过，直接返回
    }

    let CategoryValue = val;
    if (CategoryValue == '') return;

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + CategoryValue);

    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    hasCategoryValueExecuted = true; // 设置标志变量为true，表示函数已执行
}

function RequiredValueChange(val, e, target) { //設計
    debugger;

    let ddlCategoryIDVal = val;
    if (ddlCategoryIDVal == '') return;

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryIDVal);

    $('#ddlRequiredType select').empty();
    $('#ddlRequiredType select').append($('<option>').val('').text(''));

    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    //var v123 = val;
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    //return true;
}

function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.appendBlock(0);

    //addD1DID();
}

function addD1DID() {

    var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
    //新增d1之前，先找案件類別ddl有沒有值
    // 抓案件類別ABCD
    var selectElement = document.getElementById('ext-element-18');
    var selectedValue = selectElement.value;//ABC
    var selectedIndex = selectElement.selectedIndex;
    var selectedText = selectElement.options[selectedIndex].text;//中文

    if (selectedValue == '') return;
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + selectedValue);
    var ddlRequiredType = document.getElementById('ddlRequiredType');
    var selectedOptionValue = ddlRequiredType.value;
    for (var i = 0; i < options.length; i++) {
        $().append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
    }

    if (selectedOptionValue) {
        ddlRequiredType.value = selectedOptionValue;
    }

    var radioButtons = document.getElementsByName("rblFormNeedId");
    var selectedRadioButtonValue;
    for (var i = 0; i < radioButtons.length; i++) {
        if (radioButtons[i].checked) {
            selectedRadioButtonValue = radioButtons[i].value;
            break;
        }
    }
    txtPlacementElements.forEach(function (txtelement) {
        var tdElement = txtelement.closest('td.tg-0pky.table-light');//顯示隱藏d1欄位
        if (selectedRadioButtonValue === "1") {//要抓rblFormNeedId的值判斷D1欄位顯示隱藏
        } else if (selectedRadioButtonValue === "2") {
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


function ddlCategoryIDChange(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所點選的物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號

    // 獲取點選行的 ddlCategoryID 的值
    var ddlCategoryID = $btn.parent().parent().find('[id$="ddlCategoryID"] select').val();

    // 做一些處理，例如根據 ddlCategoryID 重新撈取 ddlRequiredType 的資料
    if (ddlCategoryID) {
        // 使用 AJAX 或其他方式重新撈取 ddlRequiredType 的資料
        let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryID);

        // 更新 ddlRequiredType 的選項
        var ddlRequiredType = $btn.parent().parent().find('[id$="ddlRequiredType"] select');
        ddlRequiredType.empty();
        ddlRequiredType.append($('<option>').val('').text(''));
        for (var i = 0; i < options.length; i++) {
            ddlRequiredType.append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
        }
    }
}
function validation(data) {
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
    if (frm147['CategoryId'] == '10') {
        if (frm147['CategoryOtherDesc'] == '') {
            msg += (validateMsg['txtCategoryOtherDescValue'] + '\n');
            result = false;
        }
    }

    if (bpStation === 'B') {
        if (frm147['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }
    
    if (frm147['FormNeedId'] == '') {
        msg += (validateMsg['txtFormNeedIdValue'] + '\n');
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

        if (frm147D1['RequiredTypeId'] == '') {//需求種類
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

        if (frm147['FormNeedId'] == '1') {
            if (frm147D1['Placement'] == '') {//擺放位置(申請設計有)
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtPlacementValue'] + '\n');
            result = false;
        }
           
        }
        
    }

   
    if (msg != '') alert(msg);

    return msg == '';
}
function approveValidation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm147 = data['FormData']['FRM147'];
    if (bpStation === 'B') {
        if (frm147['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }


    if (bpStation === 'D') {
        var uploadedFiles = TOPCO.getUploadFiles();
        if (uploadedFiles.length <= 1) {
            var files = uploadedFiles.map(function (file) {
                msg += (validateMsg['AttachFilesValue'] + '\n');
                return false;
            });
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
    // 關卡d不可顯示刪除附加檔案的按鈕
    var elementToHide = document.querySelector('span.del.yz-xform-field-notprint');

    // 检查元素是否存在
    if (elementToHide) {
        // 设置元素的样式为"display: none;"
        elementToHide.style.display = 'none';
        //console.log('Element hidden successfully!');
    } else {
        //console.log('Element not found!');
    }

    //// 获取日期字符串
    var inputElement = document.getElementById("ext-element-16");

    // 检查是否找到了输入框元素
    if (inputElement) {
        // 获取输入框的值
        var dateValue = inputElement.value;
    }


    
};


function EstimatedDeadlineValue(val, e, target) {//草稿轉顯示方式(預估交稿日期)
    var dateObject = new Date(val);
    var formattedDate = dateObject.getFullYear() + '/' +
        ('0' + (dateObject.getMonth() + 1)).slice(-2) + '/' +
        ('0' + dateObject.getDate()).slice(-2);
    $('#txtEstimatedDeadline input').val(formattedDate);
}