var formId = "FRM147";
debugger;
function applyDoTransaction(data) {
    TOPCO.tempData = data;

    //addD1Row(data);
    //fillD1Table(data);

    if (!validation(data)) return false;

    //var resultData = TOPCO.ajax('../../Handlers/eForm147.ashx?method=DoTransaction', data['FormData']);
    //TOPCO.setFormValue('FRM147', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM147', 'DestinationUserB', resultData.cosignusers);
    //TOPCO.setFormValue('FRM147', 'HireDateDayOfWeek', resultData.hiredatedayofweek);

    return true;
}
function approveDoTransaction(data) {
    UpdateD1Table(data);

    TOPCO.tempData = data;

    return true;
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

function PerfBondWarrantyValueChange(val, e, target) {
    debugger;
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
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



//function addD1Row() {
//    debugger;

//    var grid = agent.findGridFromTableName('', 'FRM147_D1'); // 获取BPM明细物件
//    //var newRow = grid.appendBlock(0); // 增加一行明细
//    grid.appendBlock(0);//增加一行明細

    

//    //隱藏不需要欄位
//    var txtPlacementElements = document.querySelectorAll('[id$="txtPlacement"]');
//    // 获取单选按钮列表
//    var radioButtonList = document.querySelectorAll('input[name="rblFormNeedId"]');
//    // 遍历单选按钮列表，找到被选中的按钮
//    var selectedValue = '';
//    radioButtonList.forEach(function (radioButton) {
//        if (radioButton.checked) {
//            selectedValue = radioButton.value;
//        }
//    });

//    // 获取已选中的选项值
//    var ddlRequiredType = document.getElementById('ddlRequiredType');
//    var selectedOptionValue = ddlRequiredType.value;

//    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetFormNeedIdValCache&&newcocode=' + selectedValue);
//    // 重新设置下拉框的选项值
//    //$('#ddlRequiredType select').empty();
//    //$('#ddlRequiredType select').append($('<option>').val('').text(''));
//    for (var i = 0; i < options.length; i++) {
//        $('#ddlRequiredType select').append($('<option>').val(options[i].RequiredName).text(options[i].RequiredName));
//    }
//    // 重新设置之前选中的选项
//    if (selectedOptionValue) {
//        ddlRequiredType.value = selectedOptionValue;
//    }


//    if (selectedValue === "1") {
//        //var daVal = '1';
//        //FormNeedIdValueChange(daVal);
//        // 隐藏找到的元素及其父级<td>元素
//        txtPlacementElements.forEach(function (txtelement) {
//            // 找到父级<td>元素并隐藏
//            var tdElement = txtelement.closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                //tdElement.style.display = 'none';
//            }

//            // 隐藏元素自身
//            //txtelement.style.display = 'none';

//        });
        
//    }
//    if (selectedValue === "2") {
//        //var daVal = '2';
//        //FormNeedIdValueChange(daVal);
//        // 隐藏找到的元素
//        txtPlacementElements.forEach(function (txtelement) {
//            //隱藏td
//            var tdElement = txtelement.closest('td.tg-0pky.table-light');
//            if (tdElement) {
//                tdElement.style.display = 'none';
//            }
//            // 隐藏元素自身
//            txtelement.style.display = 'none';
            
//        });
//    }
 

//}








function delD1Row(obj) {
    debugger;
    var grid = agent.findGridFromTableName('', 'FRM147_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}

function fillD1Table(data) {
    let jobs = document.getElementsByName("jobtype");
    for (let i = 0; i < jobs.length; i++) {
        let job = jobs[i].querySelector('div:first-child').title;
        let undertaker = jobs[i].querySelector('div:nth-child(2)').title;
        let result = jobs[i].querySelector('div:nth-child(3) input:checked').value

        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[1].setValue(job);
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[2].setValue(undertaker);
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[3].setValue(result);
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[4].setValue(YZSoft.LoginUser.Account);
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[5].setValue(GetDatetimeNow());
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[6].setValue(YZSoft.LoginUser.Account);
        agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[7].setValue(GetDatetimeNow());

        data['FormData']['FRM147_D1'][i].Job = job;
        data['FormData']['FRM147_D1'][i].Undertaker = undertaker
        data['FormData']['FRM147_D1'][i].Result = result;
        data['FormData']['FRM147_D1'][i].SUser = YZSoft.LoginUser.Account;
        data['FormData']['FRM147_D1'][i].SDatetime = GetDatetimeNow();
        data['FormData']['FRM147_D1'][i].XUser = YZSoft.LoginUser.Account;
        data['FormData']['FRM147_D1'][i].XDatetime = GetDatetimeNow();
    }
}
function UpdateD1Table(data) {
    let jobs = document.getElementsByName("jobtype");
    for (let i = 0; i < jobs.length; i++) {
        let result = jobs[i].querySelector('div:nth-child(3) input:checked').value

        if (!jobs[i].querySelector('div:nth-child(3) input:checked').disabled) {
            agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[3].setValue(result);
            agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[4].setValue(YZSoft.LoginUser.Account);
            agent.findGridFromTableName('', 'FRM147_D1').Blocks[i].Eles[5].setValue(GetDatetimeNow());

            data['FormData']['FRM147_D1'][i].Result = result;
            data['FormData']['FRM147_D1'][i].XUser = YZSoft.LoginUser.Account;
            data['FormData']['FRM147_D1'][i].XDatetime = GetDatetimeNow();
        }
    }
}
function GetDatetimeNow() {
    var now = new Date();

    var year = now.getFullYear();
    var month = String(now.getMonth() + 1).padStart(2, '0');
    var day = String(now.getDate()).padStart(2, '0');
    var hours = String(now.getHours()).padStart(2, '0');
    var minutes = String(now.getMinutes()).padStart(2, '0');
    var seconds = String(now.getSeconds()).padStart(2, '0');

    return year + '/' + month + '/' + day + ' ' + hours + ':' + minutes + ':' + seconds;

}
function fillCosignUsers() {
    let result = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetDefaultCosignUsers');
    TOPCO.appendCosignUsers(result.cosignusers);
}

function validation(data) {

    var bpStation = $("#hfBpStation").val();




    if (validateMsg === undefined) return true;

    var msg = '';
    var frm147 = data['FormData']['FRM147'];

    //if (frm147['MailTypeID'] == '') {
    //    msg += (validateMsg['ddlMailTypeIDValue'] + '\n');
    //    result = false;
    //}


    debugger;
    var Today = new Date();
    var year = time.getFullYear();
    var mon = time.getMonth() + 1;
    var date = time.getDate();
    var gettoday = year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (date < 10 ? ('0' + date) : date) + " 00:00:00";

    if (time.getHours() >= 15) {//改成超過三點控卡不能發起今天日期
        if (frm194['AcceptDate'] == gettoday) {
            msg += (validateMsg['overTimeMsg'] + '\n');
            result = false;
        }

    }
    //if (time.getHours() >= 15) {//改成超過三點控卡不能發起今天日期
    //    msg += (validateMsg['overTimeMsg'] + '\n');
    //    result = false;

    //}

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

    for (var i = 0; i < frm147d1row; i++) {
        debugger;
        var frm147D1 = data['FormData']['FRM147_D1'][i];

        if (frm147D1['MailNumber'] == '') {//郵件號碼
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
            result = false;
        }
        if (frm147D1['SendDate'] == '') {//寄件日期
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
            result = false;
        }
        if (frm147D1['MailMoney'] != "0") { //金額
            if (frm147D1['MailMoney'] == "") {
                msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
                result = false;
            }

        }
    }




    if (msg != '') alert(msg);

    return msg == '';
}
//格式化日期字串為yyyy/MM/dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "/" + (mon < 10 ? ('0' + mon) : mon) + "/" + (day < 10 ? ('0' + day) : day);
}
function CocodeValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    let cocode = val;
    if (cocode == '') return;
    let optionsHTML = '';
    let options = TOPCO.ajax('../../Handlers/eForm147.ashx?method=GetDeptList&&newcocode=' + cocode);
    $('#ddlDeptNo select').empty();
    $('#ddlDeptNo select').append($('<option>').val('').text(''));
    for (var i = 0; i < options.length; i++) {
        $('#ddlDeptNo select').append($('<option>').val(options[i].DEPTNO).text(options[i].DEPTABBV));
    }

    var leaderCacheName = atcLeaderList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#atcLeaderList'));
    TOPCO.ajax('../../Handlers/eForm147.ashx?method=SetAssistListCache&cacheName=' + leaderCacheName + '&newcocode=' + cocode);

    var assistCacheName = atcAssistList_txt_Text_parameter.extraParams.cacheName;
    TOPCO.clearAutoComplete($('#atcAssistList'));
    TOPCO.ajax('../../Handlers/eForm147.ashx?method=SetAssistListCache&cacheName=' + assistCacheName + '&newcocode=' + cocode);

    return true;
}
function SelectValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find('select option:selected').text());

    return true;
}
function DateValueChange(val, e, target) {
    $(target).find('input').val($('#dtpDate input').val());

    return true;
}
function GenderValueChange(val, e, target) {
    if (val == 'M')
        $(target).find('input').val(valueText["MaleText"]);
    else
        $(target).find('input').val(valueText["FemaleText"]);
    return true;
}
function MailRequireValueChange(val, e, target) {
    if (val == 'Y')
        $(target).find('input').val(valueText["NeedText"]);
    else
        $(target).find('input').val(valueText["NotNeedText"]);
    return true;
}
function OtherValueChange(val,type, e, target) {
    if (val == '1') {
        $(target).find('input').attr('disabled', false);
        $(target).css('background-color', '#fff');
        if (type == 'DropDownList') {
            $(target).parent().parent().find('select').parent().parent().parent().parent().css('background-color', '#e9ecef');
            $(target).parent().parent().find('select').attr('disabled', true);
            $(target).parent().parent().find('select').val('');
        }
        else {
            $(target).parent().parent().find('table input').parent().parent().parent().parent().css('background-color', '#e9ecef');
            $(target).parent().parent().find('table input').attr('disabled', true);
            $(target).parent().parent().find('table input').val('');
        }
    }
    else {
        $(target).find('input').attr('disabled', true);
        $(target).find('input').val('');
        $(target).css('background-color', '#e9ecef');
        if (type == 'DropDownList') {
            $(target).parent().parent().find('select').parent().parent().parent().parent().css('background-color', '#fff');
            $(target).parent().parent().find('select').attr('disabled', false);
        }
        else {
            $(target).parent().parent().find('table input').parent().parent().parent().parent().css('background-color', '#fff');
            $(target).parent().parent().find('table input').attr('disabled', false);
        }
    }
    return false;
}