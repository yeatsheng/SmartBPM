var formId = "FRM147";

function applyDoTransaction(data) {
    TOPCO.tempData = data;

    var bpStation = $("#hidBpStation").val();

    if (!validation(data)) return false;


    //TOPCO.showLoading();
    var resultData = TOPCO.ajax('../../Handlers/eForm147.ashx?method=DoTransaction', data['FormData']);
    var frm147 = data['FormData']['FRM147'];
    var frm147_D1 = data['FormData']['FRM147_D1'];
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
        TOPCO.setFormValue('FRM147', 'FormNeed', '申請設計');

    }
    else {
        TOPCO.setFormValue('FRM147', 'ContactPersonBPRoleID', Photography);
        TOPCO.setFormValue('FRM147', 'ContactLeaderBPRoleID', PhotographyLeader);
        TOPCO.setFormValue('FRM147', 'FormNeed', '申請攝影');
    }
    debugger;
    //TOPCO.setFormValue('FRM147_D1', "CategoryId", $("#ddlCategoryId option:selected").val());
    //TOPCO.setFormValue('FRM147_D1', "Category", $("#ddlCategoryId option:selected").text());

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


function FormNeedDraftUse(val, e, target) { //表單需求(1、2)

    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;
    debugger;
    //使用需求值(1、2)重新撈取案件類別  GetCategoryIDR1DTValueCache
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);

    $('#hidCategory select').append($('<option>').val(options[i].Category).text(options[i].Category));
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
    return true;
}


function FormNeedIdValueChange(val, e, target) { //表單需求(1、2)

    let FormNeedIdVal = val;
    if (FormNeedIdVal == '') return;
    debugger;
    //使用需求值(1、2)重新撈取案件類別  GetCategoryIDR1DTValueCache
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);
    $('#ddlCategoryId select').empty();
    //ddlCategoryId.append($('<option>').val('').text(''));
    // 在ddlCategoryId的select元素中插入一個空的選項
    $('#ddlCategoryId select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {

        $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    }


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
    return true;
}



//let hasFormNeedIdValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

function FormNeedIdValue(val, e, target) {
    debugger;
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


//let hasNewValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)
//1124新增 newGetFormNeedValue
let hasFormNeedIdValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

let globalFormNeedIdVal; // 全局变量，用于存储第一次调用的值
function newGetFormNeedValue(val, e, target) {
    debugger;
    //$(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    //if (hasNewValueExecuted) {
    //    FormNeedIdValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
    //    return; // 如果已经执行过，直接返回
    //}

    // 如果是第一次调用，将val保存到全局变量中
    if (!globalFormNeedIdVal) {
        globalFormNeedIdVal = val;
    }

    let FormNeedIdVal = globalFormNeedIdVal;
    if (FormNeedIdVal == '') return;
    debugger;
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + FormNeedIdVal);


    // 檢查 options 是否為陣列
    console.log(options);
    //alert(options);


    //這個迴圈會抓不到DDL
    // 在循環之前移除現有的空的 <option> 元素
    $('#ddlCategoryId select').empty();
    //for (var i = 0; i < options.length; i++) {
    //// 檢查 CategoryId 和 Category 的值是否存在
    //    console.log(options[i].CategoryId, options[i].Category, options[i].XgdDocSeq );

    //// 找到包含 xgdDocSeq 的父元素，然後找到對應的 ddlCategoryId
    //var currentDdlCategoryId = $('#xgdDocSeq:contains(' + options[i].XgdDocSeq + ')').closest('div').find('#ddlCategoryId select');

    //// 將選項添加到當前 ddlCategoryId 的下拉式選單中
    //    currentDdlCategoryId.append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    //    console.log(currentDdlCategoryId);

    //}

    //這個迴圈會全部塞入相同值
    for (var i = 0; i < options.length; i++) {
        // 檢查 CategoryId 和 Category 的值是否存在
        console.log(options[i].CategoryId, options[i].Category);

        $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
        //$('#ddlCategoryId').val(options[i].Category)


    }
    hasFormNeedIdValueExecuted = true; // 设置标志变量为true，表示函数已执行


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

    //hasFormNeedIdValueExecuted = true; // 设置标志变量为true，表示函数已执行
    return false;;
}


//1127測試
async function newGetValue(val, e, target) {

    try {
        debugger;
        let result = await TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetR1draft&newcocode=' + val);
        var selectedValue = $(target).find('select').val();

        var Draft_R1 = result.Draft_R1;
        selectedValue = Draft_R1;



        $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
        return true;
    } catch (error) {
        //console.error('Error:', error);
        return false;
    }
}
async function newGetValue2(val, e, target) {
    debugger;
    try {
        let result = await TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetR3draft&newcocode=' + val);
        var selectedValue = $(target).find('select').val();

        var Draft_R3 = result.Draft_R3;
        selectedValue = Draft_R3;

       
        
        $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

        return true;
    } catch (error) {
        //console.error('Error:', error);
        return false;
    }
}

//function newGetValue(val, e, target) {
//    debugger;
//    let result = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetDefaultCosignUsers&newcocode=' + val);


//    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
//    return true;
//}


//1123測試新增
//function newGetFormNeedValue(val, e, target) {
//    debugger;
//    //let FormNeedIdVal = val;
//    //if (FormNeedIdVal == '') return;

//    // 保存当前选择的值
//    let currentSelectedValue = $('#ddlCategoryId select').val();

//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + val);

//    let ddlCategoryId = $('#ddlCategoryId select');
//    ddlCategoryId.empty();

//    for (var i = 0; i < options.length; i++) {
//        let option = $('<option>').text(options[i].Category).val(options[i].CategoryId);

//        ddlCategoryId.append(option);
//    }

//    // 设置回之前保存的选择的值
//    ddlCategoryId.val(currentSelectedValue);
//}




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



let hasCategoryValueExecuted = false; // 判斷草稿開啟執行一次(不清空d1)

function CategoryValue(val, e, target) {
    debugger;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    if (hasCategoryValueExecuted) {
        CategoryValueChange(val, e, target);//重新選擇需求需執行另一個FUNCTION
        return; // 如果已经执行过，直接返回
    }

    let CategoryValue = val;
    if (CategoryValue == '') return;

    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&newcocode=' + CategoryValue);

    for (var i = 0; i < options.length; i++) {
        $('#ddlRequiredTypeId select').append($('<option>').val(options[i].RequiredTypeId).text(options[i].RequiredName));
    }
    //$(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    hasCategoryValueExecuted = true; // 设置标志变量为true，表示函数已执行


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


    return true;
}

function newGetCategoryValue(val, e, target) {
    debugger;
    
    //if (hasCategoryValueExecuted) {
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

    hasCategoryValueExecuted = true; // 设置标志变量为true，表示函数已执行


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


    return true;
}

function RequiredValueChange(val, e, target) { //設計

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function addD1Row() {
    var grid = agent.findGridFromTableName('', 'FRM147_D1');
    grid.appendBlock(0);

    addD1DID();


}

function addD1DID() {
    debugger;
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


    //使用需求值(1、2)重新撈取案件類別  GetCategoryIDR1DTValueCache
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=rblFormNeedIdonclickUSE&newcocode=' + selectedRadioButtonValue);
    //$('#ddlCategoryId select').empty();
    // 在ddlCategoryId的select元素中插入一個空的選項
    $('#ddlCategoryId select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {

        $('#ddlCategoryId select').append($('<option>').val(options[i].CategoryId).text(options[i].Category));
    }


}
function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}


function ddlCategoryIDChange(obj) {
    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所點選的物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    debugger;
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
    debugger;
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
            debugger;
            // 更新 ddlCategoryId 的選項
            var ddlCategoryId = $btn.parent().parent().find('[id$="ddlCategoryId"] select');
            ddlCategoryId.empty();
            ddlCategoryId.append($('<option>').val('').text(''));
            for (var i = 0; i < options.length; i++) {
                ddlCategoryId.append($('<option>').val(options[i].CategoryId).text(options[i].Category));
            }
        },
        error: function (error) {
            debugger;
            console.error('Error fetching options:', error);
        }
    });
}