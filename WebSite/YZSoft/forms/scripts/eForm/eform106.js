var formId = "FRM106";


$(document).ready(function () {
    setValue();
    TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return applyDoTransaction(data);
    }
    
    TOPCO.FnBeforeSubmit = function (data) {
        //送件前事件
        //return approveDoTransaction(data);

        setValue();
    }
});
TOPCO.FnsReady.push(function () {
    TOPCO.lockRejectForm();
});

function applyDoTransaction(data) {
    TOPCO.tempData = data;
    
    if (!validation(data)) return false;
    
    TOPCO.showLoading();
    
    
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm106.ashx?DateFormat=text&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM106', 'DestinationUserD', data.DestinationUserD);
                TOPCO.setFormValue('FRM106', 'DestinationUserB', data.DestinationUserB);


                
            } catch (e) {
                return false;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            return false;
        }
    });
    return true;
}

function addD1Row() {

    var grid = agent.findGridFromTableName('', 'FRM106_D1');//取得BPM明細物件
    grid.appendBlock(0);//增加一行明細

}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM106_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列
}


function validation(data) {

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm106 = data['FormData']['FRM106'];

    if (frm106['ApplicationType'] == '0') {
        msg += (validateMsg['ddlAnnounceRangeValue'] + '\n');
        result = false;
    }

    

    


    //if (frm054['ApplicationType'] == '1') { //車位種類選擇"停車位申請單"
    //    if (frm054['CarType'] == '') {//填寫車輛型式
    //        msg += (validateMsg['txtCarTypeValue'] + '\n');
    //        result = false;
    //    }
    //    if (frm054['CarCC'] == '') {//排氣量
    //        msg += (validateMsg['txtCarCCValue'] + '\n');
    //        result = false;
    //    }

    //}

    //if (frm054['ApplicationType'] == '2') { //車位種類選擇"停車位申請單"
    //    TOPCO.setFormValue('FRM054', 'CarType', $('#ddlCarType select').val());
    //}

    debugger;
    var frm106d1row = '';
    for (var i = 0; i < 1000; i++) {

        var frm106D1b = data['FormData']['FRM106_D1'][i];
        if (frm106D1b != undefined) {
            frm106d1row = frm106D1b['RelationRowGuid'];
        }
    }

    for (var i = 0; i < frm106d1row; i++) {

        var frm106D1 = data['FormData']['FRM106_D1'][i];



        if (frm106D1['OtherSideCompilation'] == '') { //統編/統一社會信用代碼/身分證
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtOtherSideCompilationValue'] + '\n');
            result = false;
        }

        if (frm106D1['OtherSideFullName'] == '') {//全名
            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['txtOtherSideFullNameValue'] + '\n');
            result = false;
        }
    }

    //for (var i = 0; i < frm194d1row; i++) {
    //    debugger;
    //    var frm194D1 = data['FormData']['FRM194_D1'][i];

    //    if (frm194D1['MailNumber'] == '') {//郵件號碼
    //        msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailNumberValue'] + '\n');
    //        result = false;
    //    }
    //    if (frm194D1['SendDate'] == '') {//寄件日期
    //        msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['SendDateValue'] + '\n');
    //        result = false;
    //    }
    //    if (frm194D1['MailMoney'] != "0") { //金額
    //        if (frm194D1['MailMoney'] == "") {
    //            msg += ('序號:' + parseInt(i + 1) + '' + validateMsg['MailMoneyValue'] + '\n');
    //            result = false;
    //        }

    //    }
    //}


    if (msg != '') alert(msg);

    return msg == '';
}


//031範例
//function SystemValueChange(val, e, target) {
//    $(target).find('input').val($(target).parent().find('select option:selected').text()); //找radio
//    return true;
//}

//chk範例
//function QualityBasis2AIdValueChange(val, e, target) {
//    var selectedValues = [];
//    $(target).parent().find(':checked').each(function () {
//        selectedValues.push($(this).next('label:first').html());
//    });
//    $(target).find('input').val(selectedValues.join(', '));
//    return true;
//}

//1A
function TransPatternId1AValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function DeliveryDatePriceIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function QualityBasisId1AValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function OurResponsibilitiesId1AValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', ')); 
    return true;
}
//1b
function OurResponsibilitiesId1BValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function PricingModelIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function PerfBondIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function PerfBondProjectPeriodIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function PerfBondWarrantyIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
//1c
function OurWorkContentIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

//2A  
function TransPatternId2AValueChange(val, e, target) {
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    return true;
}
function ContractRequirementIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function OurSideItemIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', ')); // 將選中的值以逗號分隔的形式合併
    return true;
}
function OurSideIdentityIdValueChange(val, e, target) {//對方身分

    var $hidContractTargetValue = $('#hidContractTarget input').val();//A產品、材料、設備、B工程（包括拆分的材料包）

    if ($hidContractTargetValue == "產品、材料、設備") {//A
        if (val == "1") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "block";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "2") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "block";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "5") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "block";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "3" || val == "4" || val == "6") { //任何不在上述組合的情況）區塊：包括（3~4或6 + A）
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("1a else");
        }
    }

    if ($hidContractTargetValue == "工程（包括拆分的材料包）") {//B
        if (val == "1") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "block";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "2") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "block";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "3" || val == "4" || val == "5" || val == "6") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("b else");
        }

    }

    if ($hidContractTargetValue == "顧問、勞務（例如環評環測、物流倉儲、廢棄物清除、維護保養、產學合作等）") {//C
        if (val == "1") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "block";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        if (val == "2") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "block";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "3" || val == "4" || val == "5" || val == "6") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("c else");
        }

    }

    if ($hidContractTargetValue == "租賃建物、土地、設備等") {//D
        if (val == "3") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "block";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
    }

    if ($hidContractTargetValue == "銀行、投資相關") {//E
        if (val == "4") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "block";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
    }

    if ($hidContractTargetValue == "其他") {//F
        document.getElementById("div_all").style.display = "block";
        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_16k").style.display = "none";
    }
    
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTypeIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTargetIdValueChange(val, e, target) { //標的

    var $hidOurSideIdentityValue = $('#hidOurSideIdentity input').val(); //存了中文(1.客戶、業主、總包)
    var $rblOurSideIdentityIdValue = $('#rblOurSideIdentityId input').val();//無值
    var $rblOurSideIdentityIdValue1 = $('#rblOurSideIdentityId_0 input').val();//無值
    //$(el).parent().append($hidOurSideIdentityValue);

    if ($hidOurSideIdentityValue == "客戶、業主、總包") {//1
        if (val == "A") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "block";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "B") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "block";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "C") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "block";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "D" || val == "E" || val == "F") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("1a else");
        }
    }

    if ($hidOurSideIdentityValue == "供應商、原廠、下包") {//2
        if (val == "A") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "block";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "B") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "block";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "C") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "block";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "D" || val == "E" || val == "F") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("2a else");
        }

    }

    if ($hidOurSideIdentityValue == "租賃權利人（房東、設備所有權人）") {//3
        if (val == "D") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "block";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "A" || val == "B" || val == "C" || val == "E" || val == "F") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("3D else");
        }

    }

    if ($hidOurSideIdentityValue == "銀行、投資相關") {//4
        if (val == "E") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "block";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "A" || val == "B" || val == "C" || val == "D" || val == "F") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("4E else");
        }

    }

    if ($hidOurSideIdentityValue == "通路商") {//5
        if (val == "A") {
            document.getElementById("div_all").style.display = "none";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "block";
            document.getElementById("div_16k").style.display = "none";
        }
        else if (val == "B" || val == "C" || val == "D" || val == "E" || val == "F") {
            document.getElementById("div_all").style.display = "block";
            document.getElementById("div_1A").style.display = "none";
            document.getElementById("div_1B").style.display = "none";
            document.getElementById("div_1C").style.display = "none";
            document.getElementById("div_2A").style.display = "none";
            document.getElementById("div_2B").style.display = "none";
            document.getElementById("div_2C").style.display = "none";
            document.getElementById("div_3D").style.display = "none";
            document.getElementById("div_4E").style.display = "none";
            document.getElementById("div_5A").style.display = "none";
            document.getElementById("div_16k").style.display = "none";
        }
        else {
            alert("5A else");
        }

    }

    if ($hidOurSideIdentityValue == "其他") {//6
        document.getElementById("div_all").style.display = "block";


    }

    if (val == "F") {
        debugger;
        $('#txtContractTarget_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
}


function QualityBasis2AIdValueChange(val, e, target) {//2A品質依據 儲存text中文
    //$(target).find('input').val($(target).parent().find(':checked').next('label:first').html()); // 找後面的label
    //return true;
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', ')); // 將選中的值以逗號分隔的形式合併
    return true;
}

function SpotDistributionAuthAreaIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}


function CommAgencyAuthorizedAreaIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function CommAgencyExclusiveItemIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function SpotDistributionExclusiveItemIdValueChange(val, e, target) {
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html()); // 找後面的label
    return true;
}
function CommAgencyPaymentTermId2AValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function CommAgencyTaxCommIdValueChange(val, e, target) {//2a佣金代理，未稅」佣金=客戶
    debugger;
    //Ex 未稅
    //var $hidCommAgencyTaxComm = $('#hidCommAgencyTaxComm input').val(); //含稅未稅
    if (val == "2") {//未稅
        document.getElementById("txtCommAgencyEx_taxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    } else {
        document.getElementById("txtCommAgencyEx_taxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    }
    if (val == "1") {//含稅
        document.getElementById("txtCommAgencyEx_taxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    } else {
        document.getElementById("txtCommAgencyEx_taxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMDeliveryDateIdValueChange(val, e, target) {
    debugger;
    if (val == "1") {
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').attr('disabled', true);//禁用
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "block";
        document.getElementById("dtpProcurementOrOEMDeliveryDate").style.display = "none";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').val('');//清空
        $('#dtpProcurementOrOEMDeliveryDate input').val('');//清空
    }
    if (val == "2") {
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "none";
        document.getElementById("dtpProcurementOrOEMDeliveryDate").style.display = "block";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').val('');//清空
    }
    if (val == "3") {
        document.getElementById("dtpProcurementOrOEMDeliveryDate").style.display = "none";
        $('#txtProcurementOrOEMDeliveryDate_OtherDesc input').attr('disabled', false);
        document.getElementById("txtProcurementOrOEMDeliveryDate_OtherDesc").style.display = "block";
        $('#dtpProcurementOrOEMDeliveryDate input').val('');//清空
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMPriceItemIdValueChange(val, e, target) { //無值
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function OtherSideResponsibilitiesIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}

//2c
function TypeId2CValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function Non_OrderTypeIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IndustryUnivCoopIPRIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//3d
function LeaseSubjectMatterIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function LeasePurposeIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//4e
function TypeId4EValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function CreditBankGuarIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
//5a
function TransPatternId5AValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function AccessTypeIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join(', '));
    return true;
}
function OurInvoiceObjectIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function ddlAppTypechangeapply(val, e, target) {

    var bpStation = $("#hfBpStation").val();

    if (bpStation == "" || bpStation == undefined) {
        bpStation = "Apply";
    }

    if (val == '0') {

        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#ParkingCarType').hide();
        $('#ParkingDate').hide();
        $('#ParkingRemark').hide();
        $('#TempRemark').hide();
        $('#date2').hide();
        $('#date3').hide();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormNameValue'])
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormNameValue'])

    }

    if (val == '1') {
        $('#TempVisitorTit').hide();
        $('#TempVisitor').hide();
        $('#ParkingCarCCTit').show();
        $('#ParkingCarCC').show();
        $('#txtCarType').show();
        $('#ddlCarType').hide();
        $('#divTempDate').hide();
        $('#TempCarType').hide();
        $('#ParkingDate').show();

        $('#divCarClass').show();//車輛類別
        $('#divCarClassRadio').show();

        $('#ParkingRemark').show();
        $('#TempRemark').hide();
        $('#date2').hide();
        $('#date3').hide();
        $('#changedate2').show();
        $('#changedate3').show();
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName1Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName1Value']);
    }

    if (val == '2') {
        $('#ParkingCarCCTit').hide();
        $('#ParkingCarCC').hide();
        $('#TempVisitorTit').show();
        $('#TempVisitor').show();
        $('#txtCarType').hide();
        $('#ddlCarType').show();
        $('#divTempDate').show();
        $('#TempCarType').show();
        $('#ParkingDate').show();
        $('#ParkingRemark').hide();//備註說明
        $('#TempRemark').show();
        $('#divCarClass').hide();//車輛類別  
        $('#divCarClassRadio').hide();
        $('#changedate2').hide();//車位種類
        $('#changedate3').hide();
        $('#date2').show();
        $('#date3').show();

        $('#lblCarType').hide();//種類為臨時停車隱藏label
        $('#uceFormHeader_hidFolio input').val(validateMsg['txtFormName2Value']);
        $('#uceFormHeader_lblFolio').text(validateMsg['txtFormName2Value']);
    }

}

function rblCarportTypeapply(val, e, target) {
    
    var msg1 = '';
    var fullDate = new Date();
    var yyyy = fullDate.getFullYear();
    var MM = (fullDate.getMonth() + 1) >= 10 ? (fullDate.getMonth() + 1) : ("0" + (fullDate.getMonth() + 1));
    var dd = fullDate.getDate() < 10 ? ("0" + fullDate.getDate()) : fullDate.getDate();
    var today =  MM + dd;

    //車位種類(rblCarportType)=收費停車位(value=2)開放時間
    if (val == '2') {
        if (!(today >= "1201" && today <= "1220" || today >= "0601" && today <= "0620")) {      
            msg1 += (validateMsg['errCarportType'] + '\n');

            if (msg1 != '') alert(msg1);

            $('#rblCarportType_1 input').prop('checked', true);//選擇收費停車位在不符合日期內，自動選回免費停車位
            return false;
        }

    }
    
    return false;
    
}

//格式化日期字串為yyyy-MM-dd
function formatInputDate(date) {
    var year = date.getFullYear();
    var mon = date.getMonth() + 1;
    var day = date.getDate();

    return year + "-" + (mon < 10 ? ('0' + mon) : mon) + "-" + (day < 10 ? ('0' + day) : day);
}
function GetFormatDate(val, stre, el) {
    $(el).find('span').append(val.substring(0, 10).replace(/-/g, '/'));
    return false;
}



//儲存發起表單欄位值
function setValue() {

    //TOPCO.setFormValue(formId, 'UseYN', $("[name = 'rblUseYN']:checked").val());
    
    TOPCO.setFormValue(formId, 'QualityBasis2A', $("[name = 'chkQualityBasis2AId']:checked").val());//品質依據2a

}

function ChooseContractTypeId(val) {

    //var contractTargetList = document.querySelector('.ContractTargetOptions');
    if (val == "NOTK") {//非保密合約開起標的
        //alert("NOTK");
        $('#rblContractTargetId_1 input').attr('disabled', false);
        $('#rblContractTargetId_2 input').attr('disabled', false);
        $('#rblContractTargetId_3 input').attr('disabled', false);
        $('#rblContractTargetId_4 input').attr('disabled', false);
        $('#rblContractTargetId_5 input').attr('disabled', false);
        $('#rblContractTargetId_6 input').attr('disabled', false);
        $('#txtContractName input').attr('disabled', false);
        //非保密合約把16 + K隱藏
        document.getElementById("div_16k").style.display = "none";

        // 禁用字段
        //contractTargetList.disabled = true;

        // 启用字段
        // contractTargetList.disabled = false;
    }
    else if (val == "K") {
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        $('#txtContractName input').attr('disabled', true);//禁用
        $('#txtContractName input').val('');//清空
        //一併清空標的text
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);

        //選擇保密合約關閉所有細項，開啟div_16k
        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_all").style.display = "none";
        document.getElementById("div_16k").style.display = "block";
    }
    else {
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        $('#txtContractName input').attr('disabled', true);//禁用
        $('#txtContractName input').val('');//清空
        //一併清空標的text
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);

        //選擇保密合約關閉所有細項，開啟div_16k
        document.getElementById("div_1A").style.display = "none";
        document.getElementById("div_1B").style.display = "none";
        document.getElementById("div_1C").style.display = "none";
        document.getElementById("div_2A").style.display = "none";
        document.getElementById("div_2B").style.display = "none";
        document.getElementById("div_2C").style.display = "none";
        document.getElementById("div_3D").style.display = "none";
        document.getElementById("div_4E").style.display = "none";
        document.getElementById("div_5A").style.display = "none";
        document.getElementById("div_all").style.display = "none";
        document.getElementById("div_16k").style.display = "none";

    }
}