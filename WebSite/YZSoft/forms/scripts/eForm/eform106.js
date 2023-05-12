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
function OurSideIdentityIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTypeIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTargetIdValueChange(val, e, target) {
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
function CommAgencyTaxCommIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMDeliveryDateIdValueChange(val, e, target) {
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
    debugger;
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
        // 禁用字段
        //contractTargetList.disabled = true;

        // 启用字段
       // contractTargetList.disabled = false;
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

    }
}

function ChooseContractTargetId(val) {//標的選擇控制細項區塊開合
    if (val == "F") {
        debugger;
        $('#txtContractTarget_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
    }
}