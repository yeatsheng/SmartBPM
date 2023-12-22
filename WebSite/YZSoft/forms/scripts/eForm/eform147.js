var formId = "FRM147";
debugger;
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();


    //if (!windowsconfrim(data)) return true;

    // 显示确认框，根据确认框的结果来决定是否执行后续操作
    if (windowsconfrim(data)) {
     
        checkType = confirm(validateMsg['Notice2Value']);
        if (!checkType) return false;

    }



    if (!validation(data)) return false;
    

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm147.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);

                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM147', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM147', 'DestinationUserE', data.DestinationUserE);
                //setValue();
                setD1Value();
            } catch (e) {
                return false;
            }
            finally {
                TOPCO.showLoading(false);
            }

        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });



    var resultData = TOPCO.ajax('../../Handlers/eForm147.ashx?method=DoTransaction', data['FormData']);
    var frm147 = data['FormData']['FRM147'];
    var frm147_D1 = data['FormData']['FRM147_D1'];
    //TOPCO.setFormValue('FRM147', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM147', 'DestinationUserE', resultData.DestinationUserE);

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

    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    //使用需求值(1、2)重新撈取案件類別  GetCategoryIDR1DTValueCache
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);
    $('#ddlCategoryId select').empty();
    //ddlCategoryId.append($('<option>').val('').text(''));
    // 在ddlCategoryId的select元素中插入一個空的選項
    $('#ddlCategoryId select').append($('<option>').val('').text(''));
    //$('#ddlCategoryId select').empty().append($('<option>').val('').text(''));


    const englishToChineseMapping = {
        'A': '實體輔銷',
        'B': '數位輔銷',
        'C': '商品包裝',
        'D': '其他',
        'E': '拍攝/錄影',
        'F': '後製'
    };

    for (var i = 0; i < options.length; i++) {
        const chineseText = englishToChineseMapping[options[i].Category] || options[i].Category;
        $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(chineseText));
    }

    //for (var i = 0; i < options.length; i++) {

    //    $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    //}



    if (val === "2") {
        clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }
        $('th.tg-0pky.table-warning:contains("設計項目")').html('<span class="font-red">*</span>影像項目');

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

        $('th.tg-0pky.table-warning:contains("影像項目")').html('<span class="font-red">*</span>設計項目');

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
    return false;
}

function FormNeedIdValue(val, e, target) {

    if (hasFormNeedIdValueExecuted) {
        FormNeedIdValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
        return; // 如果已经执行过，直接返回
    }

    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&newcocode=' + FormNeedIdVal);

    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredTypeId select').append($('<option>').val(options[i].RequiredTypeId).text(options[i].RequiredName));
    }

    if (val === "2") {
        //clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }
        $('th.tg-0pky.table-warning:contains("設計項目")').html('<span class="font-red">*</span>影像項目');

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

        $('th.tg-0pky.table-warning:contains("影像項目")').html('<span class="font-red">*</span>設計項目');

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

let hasnewGetFormNeedValue = false; // 判斷草稿開啟執行一次(不清空d1)
function newGetFormNeedValue(val, e, target) {
    if (hasnewGetFormNeedValue == true) return;

    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;

    //let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);
    ////$('#ddlCategoryId select').empty(); //草稿不需要全部ddl都清空
    //// 在ddlCategoryId的select元素中插入一個空的選項
    //$('#ddlCategoryId select').append($('<option>').val('').text(''));

    //for (var i = 0; i < options.length; i++) {
    //    $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    //    //$('#ddlCategoryId').val(options[i].Category)
    //}

    // 保存原先的選中值
    let originalSelectedValues = {};
    $('#ddlCategoryId select option').each(function () {
        originalSelectedValues[$(this).val()] = $(this).is(':selected');
    });

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);

    // 在ddlCategoryId的select元素中插入一個空的選項
    $('#ddlCategoryId select').empty().append($('<option>').val('').text(''));

    for (var i = 0; i < options.length; i++) {
        $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    }

    // 還原原先的選中值
    Object.keys(originalSelectedValues).forEach(function (key) {
        $('#ddlCategoryId select option[value="' + key + '"]').prop('selected', originalSelectedValues[key]);
    });

    hasnewGetFormNeedValue = true; // 设置标志变量为true，表示函数已执行
    //草稿不繼續新增
    if (val === "2") {
        //clearTableInputs();
        var buttonElement = $("#btnAdd");
        if (buttonElement) {
            buttonElement.html("新增影像需求");
        }
        $('th.tg-0pky.table-warning:contains("設計項目")').html('<span class="font-red">*</span>影像項目');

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

        $('th.tg-0pky.table-warning:contains("影像項目")').html('<span class="font-red">*</span>設計項目');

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

    //// 獲取元素
    //var divTableD1 = document.getElementById("div_tableD1");
    //// 將元素的 display 設置為 "none"
    //divTableD1.style.display = "none";

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return false;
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
        $('th.tg-0pky.table-warning:contains("設計項目")').html('<span class="font-red">*</span>影像項目');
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


function CategoryValueChange(val, e, target) {//案件類別(ABC)
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function Category1214(val, e, target) {//案件類別(ABC)
  
    var result = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetCategory&newcocode=' + val);
    var CategoryVal = result.Category;
    var selectElement = $("#ddlCategoryId select");
    selectElement.find("option[value='" + val + "']").text(CategoryVal);

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function RequiredType1214(val, e, target) {//案件類別(ABC)
 
    var result = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetRequiredType&newcocode=' + val);
    var GetRequiredTypeVal = result.RequiredType;
    var selectElement = $("#ddlRequiredTypeId select");
    selectElement.find("option[value='" + val + "']").text(GetRequiredTypeVal);

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function CategoryExpress(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return ;
}

let hasnewGetCategoryValue = false; // 判斷草稿開啟執行一次(不清空d1)
function newGetCategoryValue(val, e, target) {

    
    //if (hasnewGetCategoryValue) {
    //    CategoryValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
    //    return; // 如果已经执行过，直接返回
    //}

    let CategoryValue = val;
    if (CategoryValue == '') return;


    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&newcocode=' + CategoryValue);



    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredTypeId select').append($('<option>').val(options[i].RequiredTypeId).text(options[i].RequiredName));
    }
    //$(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    hasnewGetCategoryValue = true; // 设置标志变量为true，表示函数已执行


    //1117新增
    var radioButtons = document.getElementsByName("rblFormNeedId");
    var selectedRadioButtonValue;
    for (var i = 0; i < radioButtons.length; i++) {
        if (radioButtons[i].checked) {
            selectedRadioButtonValue = radioButtons[i].value;
            break;
        }
    }
    var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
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

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function RequiredValueChange(val, e, target) { //設計

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
} 
function RequiredExpress(val, e, target) { //設計

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return ;
}
function addD1Row(e, row, val) {

    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.appendBlock(0);
    everyDataRow = row;
    addD1DID();
    //insertEmptyOption();

}

function insertEmptyOption() {

    var ddlCategoryIdSelect = $('#ddlCategoryId select');
    if (ddlCategoryIdSelect.find('option[value=""]').length === 0) {
        // 如果不存在，才插入空白选项
        ddlCategoryIdSelect.prepend($('<option>').val('').text(''));
    }

}


function addD1DID() {

    var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');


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

    // 定位到新添加的ddlCategoryId
    var newDdlCategoryId = $('#ddlCategoryId select').last();

    // 發送請求獲取新的Category選項
    var url = '../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + selectedRadioButtonValue;
    $.getJSON(url, function (options) {
        // 清空現有選項
        newDdlCategoryId.empty();
        // 在最前面補一個空白列
        newDdlCategoryId.prepend($('<option>').val('').text(''));
        // 添加新的選項
        $.each(options, function (index, option) {
            newDdlCategoryId.append($('<option>').val(option.CategoryId).text(option.Category));
        });
    });
}
function delD1Row(obj) {
    
    //var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    //var $btn = $(obj);//取得所按下的刪除按鈕物件
    //var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    //grid.deleteBlocks(no - 1, 1);//刪除該行資料列

    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;
    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.deleteBlocks(index - 1, 1);
}


function ddlCategoryIDChange(obj) {

    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所點選的物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號

    // 獲取點選行的 ddlCategoryID 的值
    var ddlCategoryId = $btn.parent().parent().find('[id$="ddlCategoryId"] select').val();

    // 做一些處理，例如根據 ddlCategoryId 重新撈取 ddlRequiredType 的資料
    if (ddlCategoryId) {
        // 使用 AJAX 或其他方式重新撈取 ddlRequiredType 的資料
        let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + ddlCategoryId);

        // 更新 ddlRequiredType 的選項
        var ddlRequiredTypeId = $btn.parent().parent().find('[id$="ddlRequiredTypeId"] select');
        ddlRequiredTypeId.empty();
        ddlRequiredTypeId.append($('<option>').val('').text(''));
        for (var i = 0; i < options.length; i++) {
            ddlRequiredTypeId.append($('<option>').val(options[i].RequiredTypeId).text(options[i].RequiredName));
        }
    }
}
function validation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msgConfirm = '';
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

        //debugger;
        //if (frm147['FormNeedId'] == '1') {
        //    if (frm147D1['RequiredTypeId'] == 'A5') {
        //        msgConfirm += (validateMsg['Notice2Value'] + '\n');
        //        result = window.alert(msgConfirm);
        //        //// 判斷使用者是否點擊了取消
        //        //if (!result) {
        //        //    //console.log("使用者點擊了取消");
        //        //    return false;
        //        //}
        //    }
            
        //}
        
    }

    if (msg != '') alert(msg);

    //if (msgConfirm != '') alert(msgConfirm);
    return msg == '';
}

function windowsconfrim(data) {
    debugger;
    var frm147 = data['FormData']['FRM147'];
    var frm147d1row = 0;
    for (var i = 0; i < 1000; i++) {
        var frm147D1b = data['FormData']['FRM147_D1'][i];
        if (frm147D1b !== undefined) {
            frm147d1row = frm147D1b['RelationRowGuid'];
        }
    }
    function buildAlertMessage() {
        var msgAlert = '';

        for (var i = 0; i < frm147d1row; i++) {
            var frm147D1 = data['FormData']['FRM147_D1'][i];
            debugger;
            if (frm147['FormNeedId'] == '1' && frm147D1['RequiredTypeId'] == 'A5') {
                msgAlert += (validateMsg['Notice2Value'] + '\n');
            }
        }
        return msgAlert;
    }
    var msgAlert = buildAlertMessage();
    // 显示警告框
    //window.alert(msgAlert);
    // 返回 true，表示继续执行后续逻辑
    return true;

    //// 显示验证消息
    //if (msgAlert != '') {
    //    alert(msgAlert);
    //    return true;
    //}

    //if (msgConfirm != '') alert(msgConfirm);

    // 返回验证结果
    //return false;

}


//function windowsconfrim(data) {
//    debugger;
//    var msgConfirm = '';

//    var frm147 = data['FormData']['FRM147'];

//    var frm147d1row = '';
//    for (var i = 0; i < 1000; i++) {

//        var frm147D1b = data['FormData']['FRM147_D1'][i];
//        if (frm147D1b != undefined) {
//            frm147d1row = frm147D1b['RelationRowGuid'];
//        }
//    }

//    for (var i = 0; i < frm147d1row; i++) {

//        var frm147D1 = data['FormData']['FRM147_D1'][i];
//        debugger;
//        if (frm147['FormNeedId'] == '1') {
//            if (frm147D1['RequiredTypeId'] == 'A5') {
//                msgConfirm += (validateMsg['Notice2Value'] + '\n');
//                result = window.confirm(msgConfirm);
//                //result = msgConfirm;
//                // 判斷使用者是否點擊了取消
//                if (!result) {
//                    //console.log("使用者點擊了取消");
//                    return false;
//                }
//            }

//        }

//    }

//    return true;

//}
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
function setD1Value() {


    if (everyDataRow === undefined) return;

    var RequiredTypeId = everyDataRow['RequiredTypeId'];
    var RequiredType = everyDataRow['RequiredType'];
    var RequiredQty = everyDataRow['RequiredQty'];
    var RequiredDescription = everyDataRow['RequiredDescription'];
    var Placement = everyDataRow['Placement'];
    var CategoryId = everyDataRow['CategoryId'];
    var Category = everyDataRow['Category'];

    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    var index = grid.Blocks.length - 1;

    grid.appendBlock(0);
    index++;

    grid.Blocks[index].Eles[1].setValue(RequiredTypeId);
    grid.Blocks[index].Eles[2].setValue(RequiredType);
    grid.Blocks[index].Eles[3].setValue(RequiredQty);
    grid.Blocks[index].Eles[4].setValue(RequiredDescription);
    grid.Blocks[index].Eles[5].setValue(Placement);
    grid.Blocks[index].Eles[6].setValue(CategoryId);
    grid.Blocks[index].Eles[7].setValue(Category);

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
    // 簽核不顯示刪除附加檔案的按鈕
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

function rblFormNeedIdonclick(obj) {

    //取得需求選項
    var radioButtons = document.getElementsByName("rblFormNeedId");
    var selectedRadioButtonValue;
    for (var i = 0; i < radioButtons.length; i++) {
        if (radioButtons[i].checked) {
            selectedRadioButtonValue = radioButtons[i].value;
            break;
        }
    }
    TOPCO.ajax({

        url: '../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + selectedRadioButtonValue,
        success: function (response) {
            // Assuming response is already parsed as JSON
            let options = response;

            // 更新 ddlCategoryId 的選項
            var ddlCategoryId = $btn.parent().parent().find('[id$="ddlCategoryId"] select');
            ddlCategoryId.empty();
            ddlCategoryId.append($('<option>').val('').text(''));
            for (var i = 0; i < options.length; i++) {
                ddlCategoryId.append($('<option>').val(options[i].CategoryId).text(options[i].Category));
            }
        },
        error: function (error) {

            console.error('Error fetching options:', error);
        }
    });
}