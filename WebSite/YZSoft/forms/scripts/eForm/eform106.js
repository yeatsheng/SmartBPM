var formId = "FRM106";
debugger;
$(document).ready(function () {
    TOPCO.FnBeforeDraft = function (data) {
        return applyDoTransaction(data);
    }

    TOPCO.FnBeforeSubmit = function (data) {
        return applyDoTransaction(data);
    }
});
//TOPCO.FnsReady.push(function () {
//    TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
//});

//$(document).ready(function () {

    
//});


function applyDoTransaction(data) {
    TOPCO.tempData = data;
    debugger;
    if (!validation(data)) return false;
    
    //TOPCO.showLoading();
    
    var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);

    var testFolio = "測試主旨";
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', testFolio);

    
    // 獲取原始文本框元素
    var originalTextElement = document.getElementById('lblContractUseTimes');
    // 獲取原始文本框的值
    var value = originalTextElement.textContent;
    // 去除引號和反斜杠符號
    var cleanedValue = value.replace(/"|\\/g, '');
    // 將清理後的值轉換為數值
    var targetNumber = parseFloat(cleanedValue);
    //寫入筆數
    //targetTextElement.value = value;
    TOPCO.setFormValue('FRM106', 'ContractUseTimes', targetNumber);


    //var ExtNoTextElement = document.getElementById('txtSalesmanExtNo');
    //var SalesmanExtNo = ExtNoTextElement.textContent;
    //TOPCO.setFormValue('FRM106', 'SalesmanExtNo', SalesmanExtNo);

    //var bpStation = $("#hfBpStation").val();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm106.ashx?DateFormat=text&method=DoTransaction',
        //url: '../../Handlers/eForm106.ashx?method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                TOPCO.setFormValue('FRM106', 'DestinationUserA', data.DestinationUserA);
                TOPCO.setFormValue('FRM106', 'DestinationUserL', data.DestinationUserL);
                //TOPCO.setFormValue('FRM106', 'DestinationUserA', resultData.DestinationUserA);
                //TOPCO.setFormValue('FRM106', 'DestinationUserL', resultData.DestinationUserL);
               
                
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
    debugger;
    if (validateMsg === undefined) return true;
    var msg = '';

    var msgConfirm = '';
    var frm106 = data['FormData']['FRM106'];


    // 获取附件项的父元素
    //var attachmentsContainer = document.getElementById("ext-element-185");
    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");    
    // 获取所有附件项
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    // 計算數量
    var attachmentCount = attachmentItems.length;


    //var ExtNoTextElement = document.getElementById('txtSalesmanExtNo');
    //var SalesmanExtNo = ExtNoTextElement.textContent;



    var bpStation = $("#hfBpStation").val();
    if (bpStation == 'B') {
        if (frm106['LegalEmpNo'] == '') {
            msg += (validateMsg['atcLegalEmpNoValue'] + '\n');
            result = false;
        }
    }
    debugger;
    if (bpStation == 'D') {
        msgConfirm += (validateMsg['Notice2Value'] + '\n');
        result = true;
    }


    if (frm106['SalesmanEmpNo'] == '') {
        msg += (validateMsg['atcSalesmanEmpNoValue'] + '\n');
        result = false;
    }
    if (frm106['OurSideItemId'] == '') {
        msg += (validateMsg['chkOurSideItemIdAValue'] + '\n');
        result = false;
    }
    debugger;
    if (frm106['ContractRequirementId'] != '2') {
        if (frm106['ContractTypeId'] == 'NOTK') {
            if (frm106['ContractName'] == '') {
                msg += (validateMsg['txtContractNameValue'] + '\n');
                result = false;
            }
            if (frm106['ContractTargetId'] == '') {
                msg += (validateMsg['txtContractTargetIdValue'] + '\n');
                result = false;
            }
        }
    }
    
    if (frm106['OurSideIdentityId'] == '') {
        msg += (validateMsg['txtOurSideIdentityIdValue'] + '\n');
        result = false;
    }
    if (frm106['OurSideIdentityId'] == '6') {
        if (frm106['OurSideIdentity_OtherDesc'] == '') {
            msg += (validateMsg['txtOurSideIdentity_OtherDescValue'] + '\n');
            result = false;
        }
    }
    if (frm106['SSSSSSSS'] == '') {
        msg += (validateMsg['txtSSSSSS Value'] + '\n');
        result = false;
    }

    //1A
    if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'A') {
        //計算附件數量attachmentCount
        //if (attachmentCount < 4) {
        //    msg += (validateMsg['AttachFilesValue'] + '\n');
        //    result = false;
        //}

        if (frm106['TransPatternId1A'] == '') {
            msg += (validateMsg['rblTransPatternId1AValue'] + '\n');
            result = false;
        }
        if (frm106['ProductName1A'] == '') {
            msg += (validateMsg['txtProductName1AValue'] + '\n');
            result = false;
        }
        if (frm106['Supplier'] == '') {
            msg += (validateMsg['txtSupplierValue'] + '\n');
            result = false;
        }
        if (frm106['DeliveryDateAndPrice'] == '') {
            msg += (validateMsg['rblDeliveryDateAndPriceIdValue'] + '\n');
            result = false;
        }
        if (frm106['PaymentTerms1A'] == '') {
            msg += (validateMsg['allPaymentTermsValue'] + '\n');
            result = false;
        }
        if (frm106['DeliveryDateAndPrice'] == '2') {//單次交易合約
            debugger;
            if (frm106['DeliveryDateAndPriceDeliveryDate'] == '') {//交貨日
                msg += (validateMsg['dtpDeliveryDateAndPriceDeliveryDateValue'] + '\n');
                result = false;
            }
            if (frm106['DeliveryDateAndPriceExtaxPrice'] == '') {//未稅金額
                msg += (validateMsg['txtDeliveryDateAndPriceExtaxPriceValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 1) {//附件數量
                msg += (validateMsg['AttachFilesValue_1A'] + '\n');
                result = false;
            }
        }
        if (frm106['DeliveryDateAndPriceId'] == '3') {//其他必填text
            if (frm106['DeliveryDateAndPrice_OtherDesc'] == '') {
                msg += (validateMsg['txtDeliveryDateAndPrice_OtherDescValue'] + '\n');
                result = false;
            }
        }

        if (frm106['OurResponsibilitiesId1A'] == '') {
            msg += (validateMsg['chkOurResponsibilitiesId1AValue'] + '\n');
            result = false;
        }


        if (frm106['OurResponsibilitiesId1A'] == '3') {
            if (frm106['OurResponsibilitiesStartDate1A'] == '') {//開始
                msg += (validateMsg['dtpOurResponsibilitiesStartDate1AValue'] + '\n');
                result = false;
            }
        }
        if (frm106['OurResponsibilitiesId1A'] == '3') {
            if (frm106['OurResponsibilitiesEndDate1A'] == '') {//結束
                msg += (validateMsg['dtpOurResponsibilitiesStartDate1AValue'] + '\n');
                result = false;
            }
        }
        if (frm106['QualityBasisId1A'] == '') {
            msg += (validateMsg['chkQualityBasisId1AValue'] + '\n');
            result = false;
        }
        if (frm106['QualityBasisId1A'] == '3') {
            if (frm106['QualityBasis1A_OtherDesc'] == '') {
                msg += (validateMsg['txtQualityBasis1A_OtherDescValue'] + '\n');
                result = false;
            }
        }
        if (frm106['IsHasCustomerUsePeriod'] == '') {
            msg += (validateMsg['rblIsHasCustomerUsePeriodValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability1A'] == '') {
            msg += (validateMsg['rblIsSetLimitofOurTotalLiability1AValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability1A'] == 'Y') {
            if (frm106['LimitofOurTotalLiabilityDesc1A'] == '') {
                msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1A'] + '\n');
                result = false;
            }
        }
    }

    //1B
    else if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'B') {
        if (frm106['ProjectName'] == '') {
            msg += (validateMsg['txtProjectNameValue'] + '\n');
            result = false;
        }
        if (frm106['IsJointBiddingOrContracting'] == '') {
            msg += (validateMsg['rblIsJointBiddingOrContractingValue'] + '\n');
            result = false;
        }
        if (frm106['OurResponsibilitiesId1B'] == '') {
            msg += (validateMsg['chkOurResponsibilitiesId1BValue'] + '\n');
            result = false;
        }
        if (frm106['OurResponsibilitiesId1B'] == '5') {
            if (frm106['OurResponsibilitiesStartDate1B'] == '' | frm106['OurResponsibilitiesEndDate1B'] == '') {
                msg += (validateMsg['DateRange'] + '\n');
                result = false;
            }
        }
        if (frm106['StartDate1B'] == '' | frm106['EndDate1B'] == '' | frm106['TrialPeriodStartDate'] == '' | frm106['TrialPeriodEndDate'] == '' | frm106['EstimatedAccDate'] == '') {
            msg += (validateMsg['dtpStartDate1BValue'] + '\n');
            result = false;
        }
        if (frm106['CurrentProjectProgress'] == '') {
            msg += (validateMsg['txtCurrentProjectProgressValue'] + '\n');
            result = false;
        }

        if (frm106['ExtaxTotalPrice1B'] == '') {
            msg += (validateMsg['txtExtaxTotalPrice1BValue'] + '\n');
            result = false;
        }
        if (frm106['PricingModelId'] == '') {
            msg += (validateMsg['rblPricingModelIdValue'] + '\n');
            result = false;
        }
        if (frm106['PricingModelId'] == '4') {
            if (frm106['PricingModel_OtherDesc'] == '') {
                msg += (validateMsg['txtPricingModel_OtherDesc'] + '\n');
                result = false;
            }
        }
        if (frm106['PaymentTerms1B'] == '') {
            msg += (validateMsg['allPaymentTermsValue'] + '\n'); //請填寫付款條件
            result = false;
        }
        if (frm106['IsHasOwnerPaymentItem'] == '') {
            msg += (validateMsg['rblIsHasOwnerPaymentItemValue'] + '\n');
            result = false;
        }
        if (frm106['IsHasOwnerPaymentItem'] == 'YES') {
            if (frm106['IsOwnerPaymentItemNotedInTheQuotation'] == 'N') {
                if (frm106['txtOwnerPaymentItemDesc'] == '') {
                    msg += (validateMsg['txtOwnerPaymentItemDescValue'] + '\n');
                    result = false;
                }
            }
            
        }
        //履約擔保

        //是否同意逾期違約金
        if (frm106['IsAgreeLiquidatedDamages'] == '') {
            msg += (validateMsg['rblIsAgreeLiquidatedDamagesValue'] + '\n');
            result = false;
        }
        if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
            if (frm106['AgreeLiquidatedDamagesDays'] == '') {
                msg += (validateMsg['txtAgreeLiquidatedDamagesDaysValue'] + '\n');
                result = false;
            }
        }
        if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
            if (frm106['AgreeLiquidatedDamagesDaysPerth'] == '') {
                msg += (validateMsg['txtAgreeLiquidatedDamagesDaysPerthValue'] + '\n');
                result = false;
            }
        }
        if (frm106['IsAgreeLiquidatedDamages'] == 'Y') {
            if (frm106['AgreeLiquidatedDamagesCumUpperLimitPerth'] == '') {
                msg += (validateMsg['txtAgreeLiquidatedDamagesCumUpperLimitPerth'] + '\n');
                result = false;
            }
        }
        //設定我方總賠償責任上限
        if (frm106['IsSetLimitofOurTotalLiability1B'] == '') {
            msg += (validateMsg['rblIsSetLimitofOurTotalLiability1BValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability1B'] == 'Y') {
            if (frm106['LimitofOurTotalLiabilityDesc1B'] == '') {
                msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1BValue'] + '\n');
                result = false;
            }
        }
        debugger;
        if (attachmentCount < 2) {//附件數量
            msg += (validateMsg['AttachFilesValue_1B'] + '\n');
            result = false;
        }
    }

    //1C
    else if (frm106['OurSideIdentityId'] == '1' && frm106['ContractTargetId'] == 'C') {
        if (frm106['OurWorkContentId'] == '') {
            msg += (validateMsg['rblOurWorkContentIdValue'] + '\n');
            result = false;
        }
        if (frm106['OurWorkContentId'] == '6') {
            if (frm106['txtOurWorkContent_OtherDesc'] == '') {
                msg += (validateMsg['OurWorkContent_OtherDesc'] + '\n');
                result = false;
            }
        }
        if (frm106['StartDate1C'] == '') {
            msg += (validateMsg['dtpStartDate1CValue'] + '\n');
            result = false;
        }
        if (frm106['EndDate1C'] == '') {
            msg += (validateMsg['dtpStartDate1CValue'] + '\n');
            result = false;
        }
        if (frm106['ExtaxTotalPrice1C'] == '') {
            msg += (validateMsg['txtExtaxTotalPrice1CValue'] + '\n');
            result = false;
        }
        if (frm106['PaymentTerms1C'] == '') {//付款條件
            msg += (validateMsg['allPaymentTermsValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability1C'] == '') {
            msg += (validateMsg['rblIsSetLimitofOurTotalLiability1CValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability1C'] == 'Y') {
            if (frm106['LimitofOurTotalLiabilityDesc1C'] == '') {
                msg += (validateMsg['txtLimitofOurTotalLiabilityDesc1CValue'] + '\n');
                result = false;
            }
        }
        if (attachmentCount < 1) {//附件數量
            msg += (validateMsg['AttachFilesValue_1C'] + '\n');
            result = false;
        }
    }

    //2a
    else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'A') {
        debugger;
        if (frm106['TransPatternId2A'] == '') {
            msg += (validateMsg['rblTransPatternId2AValue'] + '\n');
            result = false;
        }
        if (frm106['TransPatternId2A'] == '4') {
            if (frm106['TransPattern2A_OtherDesc'] == '') {
                msg += (validateMsg['allOtherDescValue'] + '\n');
                result = false;
            }
        }

        if (frm106['TransPatternId2A'] == '1') {//現品經銷的必填
            //如選 現品經銷 授權區域
            if (frm106['SpotDistributionAuthAreaId'] == '') {
                msg += (validateMsg['chkSpotDistributionAuthAreaIdValue'] + '\n');
                result = false;
            }
            if (frm106['SpotDistributionAuthAreaId'] == '7') {
                if (frm106['QualityBasis2A_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsSpotDistributionExclusive'] == '') {//獨家
                msg += (validateMsg['rblIsSpotDistributionExclusiveValue'] + '\n');
                result = false;
            }
            if (frm106['IsSpotDistributionExclusive'] == 'Y') {//是獨家
                if (frm106['SpotDistributionExclusiveItemId'] == '') {
                    msg += (validateMsg['rblSpotDistributionExclusiveItemIdValue'] + '\n');
                    result = false;
                }
                if (frm106['SpotDistributionExclusiveItemId'] == '3') {
                    if (attachmentCount < 1) {//是約定客戶檢查附件數量
                        msg += (validateMsg['AttachFilesValue_2A1'] + '\n');
                        result = false;
                    }
                }
            }
            if (frm106['IsSpotDistributionOperateCompetProd'] == '') {//可否經營競爭性商品
                msg += (validateMsg['rblIsSpotDistributionOperateCompetProdValue'] + '\n');
                result = false;
            }
            if (frm106['IsSpotDistributionOperateCompetProd'] == 'N') {//受限原因
                if (frm106['SpotDistributionOperateCompetProdDesc'] == '') {
                    msg += (validateMsg['txtSpotDistributionOperateCompetProdDescValue'] + '\n');
                    result = false;
                }
            }


        }


        if (frm106['TransPatternId2A'] == '2') {//佣金代理必填
            //如選 佣金代理 授權區域
            if (frm106['CommAgencyAuthorizedAreaId'] == '') {
                msg += (validateMsg['chkSpotDistributionAuthAreaIdValue'] + '\n');
                result = false;
            }
            if (frm106['CommAgencyAuthorizedAreaId'] == '7') {
                if (frm106['CommAgencyAuthorizedArea_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['IsCommAgencyExclusive'] == '') {//獨家
                msg += (validateMsg['rblIsSpotDistributionExclusiveValue'] + '\n');
                result = false;
            }
            if (frm106['IsCommAgencyExclusive'] == 'Y') {//是獨家
                if (frm106['CommAgencyExclusiveItemId'] == '') {
                    msg += (validateMsg['rblSpotDistributionExclusiveItemIdValue'] + '\n');
                    result = false;
                }
                if (frm106['CommAgencyExclusiveItemId'] == '3') {
                    if (attachmentCount < 1) {//附件數量
                        msg += (validateMsg['AttachFilesValue_2A2'] + '\n');
                        result = false;
                    }
                }
            }
            if (frm106['IsCommAgencyOperateCompetitiveProd'] == '') {//可否經營競爭性商品
                msg += (validateMsg['rblIsCommAgencyOperateCompetitiveProdValue'] + '\n');
                result = false;
            }
            if (frm106['IsCommAgencyOperateCompetitiveProd'] == 'N') {//受限原因
                if (frm106['CommAgencyOperateCompetitiveProdDesc'] == '') {
                    msg += (validateMsg['txtSpotDistributionOperateCompetProdDescValue'] + '\n');
                    result = false;
                }
            }

            if (frm106['CommAgencyTaxCommId'] == '') {
                msg += (validateMsg['rblCommAgencyTaxCommIdValue'] + '\n');
                result = false;
            }
            if (frm106['CommAgencyTaxCommId'] == '2') {//選擇未稅
                if (frm106['CommAgencyExtaxOrderAmount'] == '') {
                    msg += (validateMsg['CommAgencyExtaxOrderAmountValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['CommAgencyTaxCommId'] == '1') {//選擇含稅
                if (frm106['CommAgencyTaxOrderAmount'] == '') {
                    msg += (validateMsg['CommAgencyTaxOrderAmount'] + '\n');
                    result = false;
                }
            }
            if (frm106['CommAgencyPaymentTermId2A'] == '') {
                msg += (validateMsg['rblCommAgencyPaymentTermId2AValue'] + '\n');
                result = false;
            }
            if (frm106['CommAgencyPaymentTermId2A'] == '4') {
                if (frm106['CommAgencyPaymentTerm2A_OtherDesc'] == '' | frm106['CommAgencyPaymentTermDays2A'] == '') {
                    msg += (validateMsg['txtCommAgencyPaymentTerm2A_OtherDescValue'] + '\n');
                    result = false;
                }
            }

            if (frm106['CommAgencyEffect'] == '') {
                msg += (validateMsg['txtCommAgencyEffectValue'] + '\n');
                result = false;
            }


        }


        if (frm106['TransPatternId2A'] == '3') {//採購或代工必填
            //如選 採購或代工 交期
            if (frm106['ProcurementOrOEMDeliveryDateId'] == '') {
                msg += (validateMsg['rblProcurementOrOEMDeliveryDateIdValue'] + '\n');
                result = false;
            }
            if (frm106['ProcurementOrOEMDeliveryDateId'] == '2') {
                if (frm106['ProcurementOrOEMDeliveryDateValue'] == '') {
                    msg += (validateMsg['dtpProcurementOrOEMDeliveryDateValue'] + '\n');
                    result = false;
                }
            }
            if (frm106['ProcurementOrOEMDeliveryDateId'] == '3') {//採購或代工 交期
                if (frm106['ProcurementOrOEMDeliveryDate_OtherDesc'] == '') {
                    msg += (validateMsg['allOtherDescValue'] + '\n');
                    result = false;
                }

            }
            if (frm106['ProcurementOrOEMPriceItemId'] == '') {//價格
                msg += (validateMsg['rblProcurementOrOEMPriceItemIdValue'] + '\n');
                result = false;
            }
            if (frm106['ProcurementOrOEMPriceItemId'] == '2') {//價格
                if (frm106['ProcurementOrOEMUntaxedAmount'] == '') {
                    msg += (validateMsg['txtProcurementOrOEMUntaxedAmount'] + '\n');
                    result = false;
                }
            }



        }


        if (frm106['ProductName2A'] == '') {
            msg += (validateMsg['txtProductName2AValue'] + '\n');
            result = false;
        }
        if (frm106['ProductOriginalFactoryOrMfr'] == '') {
            msg += (validateMsg['txtProductOriginalFactoryOrMfrValue'] + '\n');
            result = false;
        }

        if (frm106['PaymentTerms2A'] == '') {
            msg += (validateMsg['txtPaymentTerms2AValue'] + '\n');
            result = false;
        }

        if (frm106['QualityBasis2AId'] == '') {
            msg += (validateMsg['chkQualityBasis2AIdValue'] + '\n');
            result = false;
        }
        if (frm106['QualityBasis2AId'] == '3') {
            if (frm106['QualityBasis2A_OtherDesc'] == '') {
                msg += (validateMsg['allOtherDescValue'] + '\n');
                result = false;
            }
        }



        if (frm106['IsSetLiquidatedDamages'] == '') {//是否需設定逾期違約金
            msg += (validateMsg['rblIsSetLiquidatedDamagesValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLiquidatedDamages'] == 'Y') {//Y
            if (frm106['LiquidatedDamagesDailyPercent'] == '') {//Y
                msg += (validateMsg['txtLiquidatedDamagesDailyPercentValue'] + '\n');
                result = false;
            }
        }
    }

    //2b
    else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'B') {
        if (frm106['OwnerProjectName'] == '') {
            msg += (validateMsg['txtOwnerProjectNameValue'] + '\n');
            result = false;
        }
        if (frm106['OwnerProjectContent'] == '') {
            msg += (validateMsg['txtOwnerProjectContentValue'] + '\n');
            result = false;
        }
        if (frm106['SupAgreedItems'] == '') {
            msg += (validateMsg['txtSupAgreedItemsValue'] + '\n');
            result = false;
        }
        if (attachmentCount < 2) {//附件數量
            msg += (validateMsg['AttachFilesValue_2B'] + '\n');
            result = false;
        }

    }
    //2C
    else if (frm106['OurSideIdentityId'] == '2' && frm106['ContractTargetId'] == 'C') {
        if (frm106['TypeId2C'] == '') {
            msg += (validateMsg['rblTypeId2CValue'] + '\n');
            result = false;
        }
        if (frm106['TypeId2C'] == '2') {
            if (frm106['NonOrderTypeId'] == '') {
                msg += (validateMsg['rblNonOrderTypeIdValue'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId2C'] == '1') {//如選我方接單後的發包
            if (frm106['OurOrderContent'] == '') {
                msg += (validateMsg['txtOurOrderContentValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 2) {//附件數量
                msg += (validateMsg['AttachFilesValue_2C1'] + '\n');
                result = false;
            }
        }
        if (frm106['NonOrderTypeId'] == '2C') {
            if (frm106['NonOrder_OtherDesc'] == '') {
                msg += (validateMsg['allOtherDescValue'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2A') {//非接單後的發包必填區塊[非接單後的發包+內部顧問]
            if (frm106['InternalConsMatters'] == '') {
                msg += (validateMsg['txtInternalConsMattersValue'] + '\n');
                result = false;
            }
            if (frm106['InternalConsFee'] == '') {
                msg += (validateMsg['txtInternalConsFeeValue'] + '\n');
                result = false;
            }
            if (frm106['InternalConsPaymentTerms'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            if (frm106['InternalConsStartDate'] == '' | frm106['InternalConsEndDate'] == '') {
                msg += (validateMsg['DateRange'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2B') {//非接單後的發包+產學合作
            if (frm106['IndustryUnivCoopProjectName'] == '') {
                msg += (validateMsg['txtIndustryUnivCoopProjectNameValue'] + '\n');
                result = false;
            }
            if (frm106['IndustryUnivCoopTotalCost'] == '') {
                msg += (validateMsg['txtIndustryUnivCoopTotalCostValue'] + '\n');
                result = false;
            }
            if (frm106['IndustryUnivCoopPaymentTerms'] == '') {
                msg += (validateMsg['allPaymentTermsValue'] + '\n');
                result = false;
            }
            if (frm106['IndustryUnivCoopStartDate'] == '' | frm106['IndustryUnivCoopEndDate'] == '') {
                msg += (validateMsg['DateRange'] + '\n');
                result = false;
            }
            if (frm106['IndustryUnivCoopIPRId'] == '') {
                msg += (validateMsg['rblIndustryUnivCoopIPRIdValue'] + '\n');
                result = false;
            }
            if (frm106['IndustryUnivCoopIPRId'] == '4') {
                if (frm106['IndustryUnivCoopIPR_OtherDesc'] == '') {
                    msg += (validateMsg['txtIndustryUnivCoopIPR_OtherDescValue'] + '\n');
                    result = false;
                }
            }
            if (attachmentCount < 1) {//附件數量
                msg += (validateMsg['AttachFilesValue_2C2'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId2C'] == '2' && frm106['NonOrderTypeId'] == '2C') {//非接單後的發包+其他
            if (frm106['OtherContent'] == '') {
                msg += (validateMsg['txtOtherContentValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 1) {//附件數量
                msg += (validateMsg['AttachFilesValue_2C3'] + '\n');
                result = false;
            }
        }

    }
    //3d
    else if (frm106['OurSideIdentityId'] == '3' && frm106['ContractTargetId'] == 'D') {

        if (frm106['LeaseSubjectMatterId'] == '') {
            msg += (validateMsg['rblLeaseSubjectMatterIdValue'] + '\n');
            result = false;
        }
        if (frm106['LeaseSubjectMatterId'] == '1') {//如選不動產，承租目的
            if (frm106['LeasePurposeId'] == '') {
                msg += (validateMsg['rblLeasePurposeIdValue'] + '\n');
                result = false;
            }
            if (attachmentCount < 2) {//附件數量
                msg += (validateMsg['AttachFilesValue_3D'] + '\n');
                result = false;
            }
        }
        if (frm106['MonthlyRent'] == '') {//月租金
            msg += (validateMsg['txtMonthlyRentValue'] + '\n');
            result = false;
        }
        if (frm106['MonthlyRentTotalRent'] == '') {
            msg += (validateMsg['txtMonthlyRentTotalRentValue'] + '\n');
            result = false;
        }
        if (frm106['Deposit'] == '') {
            msg += (validateMsg['txtDepositValue'] + '\n');
            result = false;
        }
        if (frm106['OtherFee'] == '') {
            msg += (validateMsg['txtOtherFeeValue'] + '\n');
            result = false;
        }
        if (frm106['LeaseStartDate'] == '') {
            msg += (validateMsg['dtpLeaseStartDateValue'] + '\n');
            result = false;
        }
        if (frm106['LeaseEndDate'] == '') {
            msg += (validateMsg['dtpLeaseEndDateValue'] + '\n');
            result = false;
        }


    }
    //4e
    else if (frm106['OurSideIdentityId'] == '4' && frm106['ContractTargetId'] == 'E') {
        if (frm106['TypeId4E'] == '') {
            msg += (validateMsg['rblTypeId4EValue'] + '\n');
            result = false;
        }
        if (frm106['TypeId4E'] == '1') {
            if (frm106['CreditBankLineofCredit'] == '') {
                msg += (validateMsg['txtCreditBankLineofCreditValue'] + '\n');
                result = false;
            }
            if (frm106['CreditBankStartDate'] == '' | frm106['CreditBankEndDate'] == '') {
                msg += (validateMsg['DateRange'] + '\n');
                result = false;
            }
            if (frm106['CreditBankGuarId'] == '') {
                msg += (validateMsg['chkCreditBankGuarIdValue'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId4E'] == '2') {
            if (frm106['NonAccreditedBankDesc'] == '') {
                msg += (validateMsg['txtNonAccreditedBankDescValue'] + '\n');
                result = false;
            }
        }
        if (frm106['TypeId4E'] == '3') {
            if (frm106['InvestmentRelatedDesc'] == '') {
                msg += (validateMsg['txtInvestmentRelatedDescValue'] + '\n');
                result = false;
            }
        }
    }

    //5A
    else if (frm106['OurSideIdentityId'] == '5' && frm106['ContractTargetId'] == 'A') {
        if (frm106['TransPatternId5A'] == '') {
            msg += (validateMsg['rblTransPatternId5AValue'] + '\n');
            result = false;
        }
        if (frm106['TransPatternId5A'] == '3') {
            if (frm106['TransPattern5A_OtherDesc'] == '') {
                msg += (validateMsg['allOtherDescValue'] + '\n');
                result = false;
            }
        }
        if (frm106['chkAccessTypeId'] == '') {
            msg += (validateMsg['chkAccessTypeIdValue'] + '\n');
            result = false;
        }
        if (frm106['ChannelExtraction'] == '') {
            msg += (validateMsg['txtChannelExtractionValue'] + '\n');
            result = false;
        }
        if (frm106['OurInvoiceObjectId'] == '') {
            msg += (validateMsg['rblOurInvoiceObjectIdValue'] + '\n');
            result = false;
        }
        if (frm106['OurInvoiceObjectId'] == '3') {
            if (frm106['OurInvoiceObject_OtherDesc'] == '') {
                msg += (validateMsg['allOtherDescValue'] + '\n');
                result = false;
            }
        }
        if (frm106['PaymentTerms5A'] == '') {
            msg += (validateMsg['allPaymentTermsValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability5A'] == '') {
            msg += (validateMsg['rblIsSetLimitofOurTotalLiability5AValue'] + '\n');
            result = false;
        }
        if (frm106['IsSetLimitofOurTotalLiability5A'] == 'Y') {
            if (frm106['LimitofOurTotalLiabilityDesc5A'] == '') {
                msg += (validateMsg['txtLimitofOurTotalLiabilityDesc5AValue'] + '\n');
                result = false;
            }
        }
        if (attachmentCount < 1) {//附件數量
            msg += (validateMsg['AttachFilesValue_5A'] + '\n');
            result = false;
        }
    }

    //16 + K
    else if (frm106['ContractTypeId'] == 'K') {//保密合約
        if (frm106['ExpectedCooperationContent'] == '') {
            msg += (validateMsg['txtExpectedCooperationContentValue'] + '\n');
            result = false;
        }
        if (frm106['OurInfo'] == '') {
            msg += (validateMsg['txtOurInfoValue'] + '\n');
            result = false;
        }
        if (frm106['OtherPartyInfo'] == '') {
            msg += (validateMsg['txtOtherPartyInfoValue'] + '\n');
            result = false;
        }
        if (frm106['IsProvidedToThirdParty'] == '') {
            msg += (validateMsg['rblIsProvidedToThirdPartyValue'] + '\n');
            result = false;
        }
        if (frm106['ConfidentialityPeriodStartDate'] == '' | frm106['ConfidentialityPeriodEndDate'] == '') {
            msg += (validateMsg['dtpConfidentialityDateRange'] + '\n');
            result = false;
        }
    }

    else {//all
        if (frm106['BackgroundFactDesc'] == '') {
            msg += (validateMsg['txtBackgroundFactDescValue'] + '\n');
            result = false;
        }
        if (frm106['TwowayCooperationModel'] == '') {
            msg += (validateMsg['txtTwowayCooperationModelValue'] + '\n');
            result = false;
        }
        if (frm106['PaymentTerms'] == '') {
            msg += (validateMsg['allPaymentTermsValue'] + '\n');
            result = false;
        }
       
    }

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


    if (msg != '') alert(msg);

    return msg == '';
    //return false;
}

//1A
function TransPatternId1AValueChange(val, e, target) {
    if (val == "4") {
        $('#txtTransPattern1A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern1A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern1A_OtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function DeliveryDateAndPriceIdValueChange(val, e, target) {
    debugger;
    if (val == "2") {
        $('#dtpDeliveryDateAndPriceDeliveryDate input').attr('disabled', false);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', false);
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', true);
        $('#txtDeliveryDateAndPrice_OtherDesc input').val('');

        document.getElementById("dtpDeliveryDateAndPriceDeliveryDate").style.display = "block";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "block";
        document.getElementById("XLabel55").style.display = "block";  
    }
    else if (val == "3") {
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', false);
        $('#dtpDeliveryDateAndPriceDeliveryDate input').attr('disabled', true);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', true);
        $('#dtpDeliveryDateAndPriceDeliveryDate input').val('');
        $('#txtDeliveryDateAndPriceExtaxPrice input').val('');

        document.getElementById("dtpDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";
    }
    else if (val == "1") {
        $('#txtDeliveryDateAndPrice_OtherDesc input').val('');
        $('#dtpDeliveryDateAndPriceDeliveryDate input').val('');
        $('#txtDeliveryDateAndPriceExtaxPrice input').val('');
        $('#dtpDeliveryDateAndPriceDeliveryDate input').attr('disabled', true);
        $('#txtDeliveryDateAndPriceExtaxPrice input').attr('disabled', true);
        $('#txtDeliveryDateAndPrice_OtherDesc input').attr('disabled', true);

        document.getElementById("dtpDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";
    }
    else {
        document.getElementById("dtpDeliveryDateAndPriceDeliveryDate").style.display = "none";
        document.getElementById("txtDeliveryDateAndPriceExtaxPrice").style.display = "none";
        document.getElementById("XLabel55").style.display = "none";
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function QualityBasisId1AValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));

    if (val.includes("3")) {
        $('#txtQualityBasis1A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtQualityBasis1A_OtherDesc input').attr('disabled', true);
        $('#txtQualityBasis1A_OtherDesc input').val('');
    }

    
    return true;
}

function IsHasCustomerUsePeriodValueChange(val, e, target) {
    //if (val == "N") {
    //    $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', true);
    //    $('#txtCustomerUsePeriodAfterDeliveryDesc input').val('');
    //    document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "none";
    //}
    //else {
    //    $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', false);
    //    document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "block";
    //}
    if (val == "Y") {
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', false);
        document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "block";
    } else {
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').attr('disabled', true);
        $('#txtCustomerUsePeriodAfterDeliveryDesc input').val('');
        document.getElementById("txtCustomerUsePeriodAfterDeliveryDesc").style.display = "none";
    }


}
function OurResponsibilitiesId1AValueChange(val, e, target) {
    var value = val.replaceAll(',', ';');
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    /*$(target).find('input').val(selectedValues.join(';')); */

    if (value.includes("4")) {
        $('#txtOurResponsibilities1A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurResponsibilities1A_OtherDesc input').attr('disabled', true);
        $('#txtOurResponsibilities1A_OtherDesc input').val('');//清空
    }
    
    if (value.includes("3")) {
        document.getElementById("dtpOurResponsibilitiesStartDate1A").style.display = "block";
        document.getElementById("dtpOurResponsibilitiesEndDate1A").style.display = "block";
    }
    else {
        document.getElementById("dtpOurResponsibilitiesStartDate1A").style.display = "none";
        document.getElementById("dtpOurResponsibilitiesEndDate1A").style.display = "none";
        $('#dtpOurResponsibilitiesStartDate1A input').val('');
        $('#dtpOurResponsibilitiesEndDate1A input').val('');
    }


    return value;
}
function IsSetLimitofOurTotalLiability1AValueChange(val, e, target) {//我方總賠償責任上限
    if (val == "Y") {
        $('#txtLimitofOurTotalLiabilityDesc1A input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1A").style.display = "block";
        document.getElementById("lblTitl6_1A").style.display = "block";
        document.getElementById("lblTitl7_1A").style.display = "block";
    }
    else {
        $('#txtLimitofOurTotalLiabilityDesc1A input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1A").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1A input').val('');//清空
        document.getElementById("lblTitl6_1A").style.display = "none";
        document.getElementById("lblTitl7_1A").style.display = "none";
        
    }
}

//1b
function OurResponsibilitiesId1BValueChange(val, e, target) {
    if (val.includes("5")) {
        $('#dtpOurResponsibilitiesStartDate1B input').attr('disabled', false);
        $('#dtpOurResponsibilitiesEndDate1B input').attr('disabled', false);
        document.getElementById("dtpOurResponsibilitiesStartDate1B").style.display = "block";
        document.getElementById("dtpOurResponsibilitiesEndDate1B").style.display = "block";
    }
    else {
        $('#dtpOurResponsibilitiesStartDate1B input').attr('disabled', true);
        $('#dtpOurResponsibilitiesEndDate1B input').attr('disabled', true);
        $('#dtpOurResponsibilitiesStartDate1B input').val('');
        $('#dtpOurResponsibilitiesEndDate1B input').val('');
        document.getElementById("dtpOurResponsibilitiesStartDate1B").style.display = "none";
        document.getElementById("dtpOurResponsibilitiesEndDate1B").style.display = "none";
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PricingModelIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());

    if (val == "4") {
        $('#txtPricingModel_OtherDesc input').attr('disabled', false);
        
    }
    else {
        $('#txtPricingModel_OtherDesc input').attr('disabled', true);
        $('#txtPricingModel_OtherDesc input').val('');//清空
    }

    
    return true;
}

function IsHasOwnerPaymentItemValueChange(val, e, target) {//1B業主付款項目(有無)
    if (val == "NO") {
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').prop('checked', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').prop('checked', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').attr('disabled', true);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');//清空
    }
    else if (val == "YES") {
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').attr('disabled', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_N input').attr('disabled', false);
        $('#rblIsOwnerPaymentItemNotedInTheQuotation_Y input').prop('checked', true);
        $('#txtOwnerPaymentItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');
    }
}

function IsOwnerPaymentItemNotedInTheQuotationValueChange(val, e, target) {//1B業主付款項目(是否)
    debugger;
    if (val == "N") {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOwnerPaymentItemDesc input').attr('disabled', true);
        $('#txtOwnerPaymentItemDesc input').val('');//清空
    }
}

function IsAgreeLiquidatedDamagesValueChange(val, e, target) {//1B是否同意逾期違約金
    if (val == "N") {
        $('#txtAgreeLiquidatedDamagesDays input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesDaysPerth input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').attr('disabled', true);
        $('#txtAgreeLiquidatedDamagesDays input').val('');//清空
        $('#txtAgreeLiquidatedDamagesDaysPerth input').val('');//清空
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').val('');//清空
        document.getElementById("txtAgreeLiquidatedDamagesDays").style.display = "none";
        document.getElementById("txtAgreeLiquidatedDamagesDaysPerth").style.display = "none";
        document.getElementById("txtAgreeLiquidatedDamagesCumUpperLimitPerth").style.display = "none";

        document.getElementById("lblTitl1_1B").style.display = "none";
        document.getElementById("lblTitl2_1B").style.display = "none";
        document.getElementById("XLabel9").style.display = "none";
        document.getElementById("lblTitl3_1B").style.display = "none";
        document.getElementById("XLabel7").style.display = "none";
        
    }
    else {
        $('#txtAgreeLiquidatedDamagesDays input').attr('disabled', false);
        $('#txtAgreeLiquidatedDamagesDaysPerth input').attr('disabled', false);
        $('#txtAgreeLiquidatedDamagesCumUpperLimitPerth input').attr('disabled', false);
        document.getElementById("txtAgreeLiquidatedDamagesDays").style.display = "block";
        document.getElementById("txtAgreeLiquidatedDamagesDaysPerth").style.display = "block";
        document.getElementById("txtAgreeLiquidatedDamagesCumUpperLimitPerth").style.display = "block";

        document.getElementById("lblTitl1_1B").style.display = "block";
        document.getElementById("lblTitl2_1B").style.display = "block";
        document.getElementById("XLabel9").style.display = "block";
        document.getElementById("lblTitl3_1B").style.display = "block";
        document.getElementById("XLabel7").style.display = "block";
    }
    
} 
function IsSetLimitofOurTotalLiability1BValueChange(val, e, target) {//設定我方總賠償責任上限
    if (val == "N") {
        $('#txtLimitofOurTotalLiabilityDesc1B input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1B").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1B input').val('');//清空
        document.getElementById("lblTitl4_1B").style.display = "none";
        document.getElementById("lblTitl5_1B").style.display = "none";
    }
    else {

        $('#txtLimitofOurTotalLiabilityDesc1B input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1B").style.display = "block";
        document.getElementById("lblTitl4_1B").style.display = "block";
        document.getElementById("lblTitl5_1B").style.display = "block";
     }
}

function PerfBondIdValueChange(val, e, target) {
    if (val.includes("3")) {
        $('#txtPerfBond_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtPerfBond_OtherDesc input').attr('disabled', true);
        $('#txtPerfBond_OtherDesc input').val('');//清空
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PerfBondProjectPeriodIdValueChange(val, e, target) {
    if (val.includes("3")) {
        $('#txtPerfBondProjectPeriod_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtPerfBondProjectPeriod_OtherDesc input').attr('disabled', true);
        $('#txtPerfBondProjectPeriod_OtherDesc input').val('');//清空
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function PerfBondWarrantyIdValueChange(val, e, target) {

    if (val.includes("3")) {
        $('#txtPerfBondWarranty_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtPerfBondWarranty_OtherDesc input').attr('disabled', true);
        $('#txtPerfBondWarranty_OtherDesc input').val('');//清空
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
//1c
function OurWorkContentIdValueChange(val, e, target) {
    if (val == "1") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', false);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠

        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
    }
    else if (val == "2") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', false);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠

        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
    }
    else if (val == "3") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', false);//容量
        $('#txtOurWorkContentSite input').attr('disabled', false);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠

        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
    }
    else if (val == "4") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', false);//對應處理廠

        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
    }
    else if (val == "5") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');

    }

    else if (val == "6") {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', false);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
    }
    else {
        $('#txtOurWorkContentDeviceName input').attr('disabled', true);//設備名稱
        $('#txtOurWorkContentCaseFullName input').attr('disabled', true);//案場全名
        $('#txtOurWorkContentCapacity input').attr('disabled', true);//容量
        $('#txtOurWorkContentSite input').attr('disabled', true);//廠址
        $('#txtOurWorkContentCorTreatmentPlant input').attr('disabled', true);//對應處理廠
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContent_OtherDesc input').attr('disabled', true);
        $('#txtOurWorkContentDeviceName input').val('');
        $('#txtOurWorkContentCaseFullName input').val('');
        $('#txtOurWorkContentCapacity input').val('');
        $('#txtOurWorkContentSite input').val('');
        $('#txtOurWorkContentCorTreatmentPlant input').val('');
        $('#txtOurWorkContent_OtherDesc input').val('');//清空
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IsSetLimitofOurTotalLiability1CValueChange(val, e, target) {//設定我方總賠償責任上限
    if (val == "N") {
        $('#txtLimitofOurTotalLiabilityDesc1C input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1C").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc1C input').val('');//清空
        document.getElementById("lblTitl8_1C").style.display = "none";
        document.getElementById("lblTitl9_1C").style.display = "none";
    }
    else {

        $('#txtLimitofOurTotalLiabilityDesc1C input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc1C").style.display = "block";
        document.getElementById("lblTitl8_1C").style.display = "block";
        document.getElementById("lblTitl9_1C").style.display = "block";
    }
}


//2A  
function TransPatternId2AValueChange(val, e, target) {
    debugger;
    if (val == "1") {//現品經銷
        //佣金代理chkCommAgencyAuthorizedAreaId_0

        $('#chkCommAgencyAuthorizedAreaId_0 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_2 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_3 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_4 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_5 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_6 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_1 input').attr('disabled', true);
        document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;
        


        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', true);
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').val('');
        $('#rblIsCommAgencyExclusive_N input').attr('disabled', true);
        $('#rblIsCommAgencyExclusive_Y input').attr('disabled', true);
        $('#rblIsCommAgencyExclusive_N input').prop('checked', false);
        $('#rblIsCommAgencyExclusive_Y input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_0 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_0 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_2 input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').attr('disabled', true);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').attr('disabled', true);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').prop('checked', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', true);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').val('');
        $('#rblCommAgencyTaxCommId_0 input').attr('disabled', true);
        $('#rblCommAgencyTaxCommId_1 input').attr('disabled', true);
        $('#rblCommAgencyTaxCommId_0 input').prop('checked', false);
        $('#rblCommAgencyTaxCommId_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_0 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_1 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_2 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_3 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_0 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_2 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_3 input').prop('checked', false);
        $('#txtCommAgencyEffect input').attr('disabled', true);
        $('#txtCommAgencyEffect input').val('');
        //採購或代工
        $('#rblProcurementOrOEMDeliveryDateId_0 input').attr('disabled', true);
        $('#rblProcurementOrOEMDeliveryDateId_1 input').attr('disabled', true);
        $('#rblProcurementOrOEMDeliveryDateId_2 input').attr('disabled', true);
        $('#rblProcurementOrOEMDeliveryDateId_0 input').prop('checked', false);
        $('#rblProcurementOrOEMDeliveryDateId_1 input').prop('checked', false);
        $('#rblProcurementOrOEMDeliveryDateId_2 input').prop('checked', false);

        $('#rblProcurementOrOEMPriceItemId_0 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_1 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_2 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_0 input').prop('checked', false);
        $('#rblProcurementOrOEMPriceItemId_1 input').prop('checked', false);
        $('#rblProcurementOrOEMPriceItemId_2 input').prop('checked', false);
    }
    else if (val == "2") {//佣金代理	
        debugger;
        //// 選取 checkbox list 元素
        //var checkboxList = document.getElementById('chkSpotDistributionAuthAreaId');

        //// 選取所有的 checkbox 元素
        //var checkboxes = checkboxList.getElementsByTagName('input');

        //// 迭代所有的 checkbox 元素，將其勾選狀態設置為 false
        //for (var i = 0; i < checkboxes.length; i++) {
        //    checkboxes[i].checked = false;
        //}



        //現品經銷 
        $('#chkSpotDistributionAuthAreaId_0 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_1 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_2 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_3 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_4 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_5 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_6 input').attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_0").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_1").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_2").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_3").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_4").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_5").attr('disabled', true);
        //document.getElementById("chkSpotDistributionAuthAreaId_6").attr('disabled', true);

        document.getElementById("chkSpotDistributionAuthAreaId_0").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_1").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_2").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_3").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_4").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_5").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_6").checked = false;

        $('#rblIsSpotDistributionExclusive_0 input').attr('disabled', true);
        $('#rblIsSpotDistributionExclusive_1 input').attr('disabled', true);
        $('#rblIsSpotDistributionExclusive_0 input').prop('checked', false);
        $('#rblIsSpotDistributionExclusive_1 input').prop('checked', false);

        //佣金代理 
        $('#chkCommAgencyAuthorizedAreaId_0 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_1 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_2 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_3 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_4 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_5 input').attr('disabled', false);
        $('#chkCommAgencyAuthorizedAreaId_6 input').attr('disabled', false);
        //document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        //document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;

        
        
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', false);
        $('#rblIsCommAgencyExclusive_N input').attr('disabled', false);
        $('#rblIsCommAgencyExclusive_Y input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_0 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').attr('disabled', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').attr('disabled', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', false);
        $('#rblCommAgencyTaxCommId_0 input').attr('disabled', false);
        $('#rblCommAgencyTaxCommId_1 input').attr('disabled', false);
        $('#rblCommAgencyPaymentTermId2A_0 input').attr('disabled', false);
        $('#rblCommAgencyPaymentTermId2A_1 input').attr('disabled', false);
        $('#rblCommAgencyPaymentTermId2A_2 input').attr('disabled', false);
        $('#rblCommAgencyPaymentTermId2A_3 input').attr('disabled', false);
        $('#txtCommAgencyEffect input').attr('disabled', false);

        $('#txtCommAgencyAuthorizedArea_OtherDesc input').prop('checked', false);
        $('#rblIsCommAgencyExclusive_N input').prop('checked', false);
        $('#rblIsCommAgencyExclusive_Y input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_0 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_2 input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').prop('checked', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').prop('checked', false);
        $('#rblCommAgencyTaxCommId_0 input').prop('checked', false);
        $('#rblCommAgencyTaxCommId_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_0 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_2 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_3 input').prop('checked', false);
        $('#txtCommAgencyEffect input').prop('checked', false);

        //採購或代工
        $('#rblProcurementOrOEMDeliveryDateId_0 input').attr('disabled', true);
        $('#rblProcurementOrOEMDeliveryDateId_1 input').attr('disabled', true);
        $('#rblProcurementOrOEMDeliveryDateId_2 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_0 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_1 input').attr('disabled', true);
        $('#rblProcurementOrOEMPriceItemId_2 input').attr('disabled', true);

        $('#rblProcurementOrOEMDeliveryDateId_0 input').prop('checked', false);
        $('#rblProcurementOrOEMDeliveryDateId_1 input').prop('checked', false);
        $('#rblProcurementOrOEMDeliveryDateId_2 input').prop('checked', false);
        $('#rblProcurementOrOEMPriceItemId_0 input').prop('checked', false);
        $('#rblProcurementOrOEMPriceItemId_1 input').prop('checked', false);
        $('#rblProcurementOrOEMPriceItemId_2 input').prop('checked', false);

    }
    else if (val == "3") {//代工
        //現品經銷
        $('#chkSpotDistributionAuthAreaId_0 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_1 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_2 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_3 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_4 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_5 input').attr('disabled', true);
        $('#chkSpotDistributionAuthAreaId_6 input').attr('disabled', true);
        $('#rblIsSpotDistributionExclusive_0 input').attr('disabled', true);
        $('#rblIsSpotDistributionExclusive_1 input').attr('disabled', true);

        document.getElementById("chkSpotDistributionAuthAreaId_0").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_1").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_2").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_3").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_4").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_5").checked = false;
        document.getElementById("chkSpotDistributionAuthAreaId_6").checked = false;

        $('#rblIsSpotDistributionExclusive_0 input').prop('checked', false);
        $('#rblIsSpotDistributionExclusive_1 input').prop('checked', false);

        //佣金代理
        $('#chkCommAgencyAuthorizedAreaId_0 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_2 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_3 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_4 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_5 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_6 input').attr('disabled', true);
        $('#chkCommAgencyAuthorizedAreaId_1 input').attr('disabled', true);
        document.getElementById("chkCommAgencyAuthorizedAreaId_0").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_1").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_2").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_3").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_4").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_5").checked = false;
        document.getElementById("chkCommAgencyAuthorizedAreaId_6").checked = false;


        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', true);
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').val('');
        $('#rblIsCommAgencyExclusive_N input').attr('disabled', true);
        $('#rblIsCommAgencyExclusive_Y input').attr('disabled', true);
        $('#rblIsCommAgencyExclusive_N input').prop('checked', false);
        $('#rblIsCommAgencyExclusive_Y input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_0 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_0 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_2 input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').attr('disabled', true);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').attr('disabled', true);
        $('#rblIsCommAgencyOperateCompetitiveProd_Y input').prop('checked', false);
        $('#rblIsCommAgencyOperateCompetitiveProd_N input').prop('checked', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', true);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').val('');
        $('#rblCommAgencyTaxCommId_0 input').attr('disabled', true);
        $('#rblCommAgencyTaxCommId_1 input').attr('disabled', true);
        $('#rblCommAgencyTaxCommId_0 input').prop('checked', false);
        $('#rblCommAgencyTaxCommId_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_0 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_1 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_2 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_3 input').attr('disabled', true);
        $('#rblCommAgencyPaymentTermId2A_0 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_1 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_2 input').prop('checked', false);
        $('#rblCommAgencyPaymentTermId2A_3 input').prop('checked', false);
        $('#txtCommAgencyEffect input').attr('disabled', true);
        $('#txtCommAgencyEffect input').val('');

        //採購或代工
        $('#rblProcurementOrOEMDeliveryDateId_0 input').attr('disabled', false);
        $('#rblProcurementOrOEMDeliveryDateId_1 input').attr('disabled', false);
        $('#rblProcurementOrOEMDeliveryDateId_2 input').attr('disabled', false);
        $('#rblProcurementOrOEMPriceItemId_0 input').attr('disabled', false);
        $('#rblProcurementOrOEMPriceItemId_1 input').attr('disabled', false);
        $('#rblProcurementOrOEMPriceItemId_2 input').attr('disabled', false);

    }
    else {

    }




    if (val == "4") {
        $('#txtTransPattern2A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern2A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern2A_OtherDesc input').val('');//清空
    }


    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractRequirementIdValueChange(val, e, target) {//需求變動時
    debugger;

    var bpStation = $("#hfBpStation").val();
    if (bpStation == '') {
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";
            //$('#lblContractUseTimes input').attr('disabled', false);
            //document.getElementById("lblContractUseTimes").style.display = "block";
            
            document.getElementById("atcContractCode").style.display = "block";
            $('#rblContractTypeId_2 input').prop('checked', true);
            $('#rblContractTypeId_2 input').attr('disabled', false);

            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            document.getElementById("div_16k").style.display = "none";


        }
        if (val == "1" || val =="3") {//新約
            document.getElementById("atcFilerNo").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("CaseNumber").style.display = "none";
            //document.getElementById("lblContractUseTimes").style.display = "none";
                       
            document.getElementById("atcContractCode").style.display = "none";
            $('#txtContractTarget_OtherDesc input').attr('disabled', true);
            $('#txtContractTarget_OtherDesc input').val('');
            $('#rblContractTargetId_1 input').prop('checked', false);
            $('#rblContractTargetId_2 input').prop('checked', false);
            $('#rblContractTargetId_3 input').prop('checked', false);
            $('#rblContractTargetId_4 input').prop('checked', false);
            $('#rblContractTargetId_5 input').prop('checked', false);
            $('#rblContractTargetId_6 input').prop('checked', false);

            //新約還要清空舊約有帶入的值(立案人、負責業務、合約編號)
            //$('#atcFilerNo input').val('');
            $('#atcContractCode input').val('');
            //$('#CaseNumber a').val('');
            $('#txtContractName input').val('');
            // 获取具有指定id的元素
            var element = document.getElementById("CaseNumber");
            // 清空元素的内容
            element.innerHTML = "";
            $('#lblContractUseTimes input').val('');
            document.getElementById("lblContractUseTimes").innerHTML = '';
        }
        else {

        }
    }
    
    
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractRequirementIdValue(val, e, target) {//需求載入時
    debugger;
    var bpStation = $("#hfBpStation").val();
    if (bpStation == '' || bpStation == 'FINISH' || bpStation == 'L') {
        if (val == "2") {//既有合約
            document.getElementById("atcFilerNo").style.display = "block";
            document.getElementById("div_title1").style.display = "block";
            $('#CaseNumber input').attr('disabled', false);
            document.getElementById("CaseNumber").style.display = "block";

            //$('#lblContractUseTimes input').attr('disabled', false);
            //document.getElementById("lblContractUseTimes").style.display = "block";
            
            document.getElementById("atcContractCode").style.display = "block";

            $('#rblContractTypeId_2 input').prop('checked', true);
            $('#rblContractTypeId_2 input').attr('disabled', false);
            $('#rblContractTargetId_1 input').attr('disabled', false);
            $('#rblContractTargetId_2 input').attr('disabled', false);
            $('#rblContractTargetId_3 input').attr('disabled', false);
            $('#rblContractTargetId_4 input').attr('disabled', false);
            $('#rblContractTargetId_5 input').attr('disabled', false);
            $('#rblContractTargetId_6 input').attr('disabled', false);
            $('#txtContractName input').attr('disabled', false);
            //非保密合約把16 + K隱藏
            document.getElementById("div_16k").style.display = "none";


        }
        if (val == "1" ) {//新約 移除需求3
            document.getElementById("atcFilerNo").style.display = "none";
            document.getElementById("div_title1").style.display = "none";
            document.getElementById("CaseNumber").style.display = "none";
            document.getElementById("atcContractCode").style.display = "none";

        }
    }
    else {

    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function OurSideItemIdValueChange(val, e, target) {
    if (val.includes("2")) {
        $('#txtOurSideItemDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurSideItemDesc input').attr('disabled', true);
        $('#txtOurSideItemDesc input').val('');//清空
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; ')); // 將選中的值以逗號分隔的形式合併
    return true;
}
function OurSideIdentityIdValueChange(val, e, target) {//對方身分
    var $hidContractTargetValue = $('#hidContractTarget input').val();//A產品、材料、設備、B工程（包括拆分的材料包）
    debugger;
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
        else if (val == "6") {//另外新增選擇其它開啟TEXT
            $('#txtOurSideIdentity_OtherDesc input').attr('disabled', false);
        }
        else {
            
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


    if (val == "6") {
        $('#txtOurSideIdentity_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurSideIdentity_OtherDesc input').attr('disabled', true);
        $('#txtOurSideIdentity_OtherDesc input').val('');
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTypeIdValueChange(val, e, target) {//保密非保密
    if (val == "NOTK") {//非保密合約開起標的
        $('#rblContractTargetId_1 input').attr('disabled', false);
        $('#rblContractTargetId_2 input').attr('disabled', false);
        $('#rblContractTargetId_3 input').attr('disabled', false);
        $('#rblContractTargetId_4 input').attr('disabled', false);
        $('#rblContractTargetId_5 input').attr('disabled', false);
        $('#rblContractTargetId_6 input').attr('disabled', false);
        document.getElementById("txtContractName").disabled = false;
        document.getElementById("div_16k").style.display = "none";
    }
    else if (val == "K") {
        debugger;
        $('#rblContractTargetId_1 input').attr('disabled', true);
        $('#rblContractTargetId_2 input').attr('disabled', true);
        $('#rblContractTargetId_3 input').attr('disabled', true);
        $('#rblContractTargetId_4 input').attr('disabled', true);
        $('#rblContractTargetId_5 input').attr('disabled', true);
        $('#rblContractTargetId_6 input').attr('disabled', true);
        $('#txtContractName input').attr('disabled', true);//禁用
        document.getElementById("txtContractName").value = "";
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
        $('#rblContractTargetId_1 input').prop('checked', false);
        $('#rblContractTargetId_2 input').prop('checked', false);
        $('#rblContractTargetId_3 input').prop('checked', false);
        $('#rblContractTargetId_4 input').prop('checked', false);
        $('#rblContractTargetId_5 input').prop('checked', false);
        $('#rblContractTargetId_6 input').prop('checked', false);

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
        //6/13先蓋起來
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

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ContractTypeIdValue(val, e, target) {//保密非保密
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
    }
    else if (val == "K") {
        debugger;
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
        $('#txtContractName input').attr('disabled', true);//禁用

    }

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
        else
        {
            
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
            
        }

    }

    if ($hidOurSideIdentityValue == "其他") {//6
        document.getElementById("div_all").style.display = "block";


    }

    if (val == "F") {
        $('#txtContractTarget_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtContractTarget_OtherDesc input').attr('disabled', true);
        $('#txtContractTarget_OtherDesc input').val('');//清空
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
}


function QualityBasis2AIdValueChange(val, e, target) {//2A品質依據 儲存text中文
    if (val.includes("3")) {
        $('#txtQualityBasis2A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtQualityBasis2A_OtherDesc input').attr('disabled', true);
        $('#txtQualityBasis2A_OtherDesc input').val('');//清空
    }


    //$(target).find('input').val($(target).parent().find(':checked').next('label:first').html()); // 找後面的label
    //return true;
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; ')); // 將選中的值以逗號分隔的形式合併
    return true;
}

function SpotDistributionAuthAreaIdValueChange(val, e, target) {
    if (val.includes("7")) {
        $('#txtSpotDistributionAuthArea_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtSpotDistributionAuthArea_OtherDesc input').attr('disabled', true);
        $('#txtSpotDistributionAuthArea_OtherDesc input').val('');//清空
    }


    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}


function CommAgencyAuthorizedAreaIdValueChange(val, e, target) {
    if (val.includes("7")) {
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').attr('disabled', true);
        $('#txtCommAgencyAuthorizedArea_OtherDesc input').val('');//清空
    }

    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function IsCommAgencyExclusiveValueChange(val, e, target) {//2a佣金代理 獨家(y/n控制選項不可選)
    if (val == "N") {
        $('#rblCommAgencyExclusiveItemId input').val('');//清空
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_2 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_3 input').prop('checked', false);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', true);
        $('#rblCommAgencyExclusiveItemId_3 input').attr('disabled', true);
    }
    else if (val == "Y") {
        $('#rblCommAgencyExclusiveItemId_1 input').prop('checked', true);
        $('#rblCommAgencyExclusiveItemId_1 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_2 input').attr('disabled', false);
        $('#rblCommAgencyExclusiveItemId_3 input').attr('disabled', false);
    }
    else {

    }
}

function IsCommAgencyOperateCompetitiveProd(val, e, target) {
    if (val == "N") {
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', false);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').removeClass('gray-text');
    }
    else {
        $('#txtCommAgencyOperateCompetitiveProdDesc input').attr('disabled', true);
        $('#txtCommAgencyOperateCompetitiveProdDesc input').val('');//清空
        $('#txtCommAgencyOperateCompetitiveProdDesc input').addClass('gray-text');
    }
}

function CommAgencyExclusiveItemIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IsSpotDistributionExclusiveValueChange(val, e, target) {//2a現品經銷 獨家(y/n控制選項不可選)
    if (val == "N") {
        $('#rblSpotDistributionExclusiveItemId input').val('');//清空
        $('#rblSpotDistributionExclusiveItemId_1 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_2 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_3 input').prop('checked', false);
        $('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', true);
        $('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', true);


    }
    else if (val == "Y") {
        $('#rblSpotDistributionExclusiveItemId_1 input').prop('checked', true);
        $('#rblSpotDistributionExclusiveItemId_1 input').attr('disabled', false);
        $('#rblSpotDistributionExclusiveItemId_2 input').attr('disabled', false);
        $('#rblSpotDistributionExclusiveItemId_3 input').attr('disabled', false);
    }
    else {

    }

}

function IsSpotDistributionOperateCompetProdValueChange(val, e, target) {//現品經銷 我方可否經營競爭性商品
    if (val == "N") {
        $('#txtSpotDistributionOperateCompetProdDesc input').attr('disabled', false);
        $('#txtSpotDistributionOperateCompetProdDesc input').removeClass('gray-text');
    }
    else {
        $('#txtSpotDistributionOperateCompetProdDesc input').attr('disabled', true);
        $('#txtSpotDistributionOperateCompetProdDesc input').val('');//清空
        $('#txtSpotDistributionOperateCompetProdDesc input').addClass('gray-text');
    }
}
function SpotDistributionExclusiveItemIdValueChange(val, e, target) {
    //$(target).find('input').val($(target).parent().find('select option:selected').text());
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html()); // 找後面的label
    return true;
}
function CommAgencyPaymentTermId2AValueChange(val, e, target) {//佣金代理 付款條件
    if (val == "4") {
        $('#txtCommAgencyPaymentTerm2A_OtherDesc input').attr('disabled', false);
        $('#txtCommAgencyPaymentTermDays2A input').attr('disabled', false);

    } else {
        $('#txtCommAgencyPaymentTerm2A_OtherDesc input').val('');//清空
        $('#txtCommAgencyPaymentTermDays2A input').val('');//清空
        $('#txtCommAgencyPaymentTerm2A_OtherDesc input').attr('disabled', true);
        $('#txtCommAgencyPaymentTermDays2A input').attr('disabled', true);
    }

    
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function CommAgencyTaxCommIdValueChange(val, e, target) {//2a佣金代理，未稅」佣金=客戶
    //Ex 未稅
    if (val == "2") {//未稅
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    } else {
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    }
    if (val == "1") {//含稅
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "none";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "block";
    } else {
        document.getElementById("txtCommAgencyExtaxOrderAmount").style.display = "block";
        document.getElementById("txtCommAgencyTaxOrderAmount").style.display = "none";
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function ProcurementOrOEMDeliveryDateIdValueChange(val, e, target) {//採購或代工 交期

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
    if (val == "1") {
        $('#txtProcurementOrOEMUntaxedAmount input').attr('disabled', true);
        $('#txtProcurementOrOEMUntaxedAmount input').val('');//清空
    } else {
        $('#txtProcurementOrOEMUntaxedAmount input').attr('disabled', false);
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function OtherSideResponsibilitiesIdValueChange(val, e, target) {
    if (val.includes("5")) {
        $('#txtOtherSideResponsibilities_OtherDesc input').attr('disabled', false);
    }
    else if (val.includes("4")) {
        $('#txtOtherSideResponsibilitiesDeliveryMonth input').attr('disabled', false);
    }
    else if (val.includes("3")) {
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').attr('disabled', false);   
    }
    else {
        $('#txtOtherSideResponsibilities_OtherDesc input').attr('disabled', true);
        $('#txtOtherSideResponsibilities_OtherDesc input').val('');

        $('#txtOtherSideResponsibilitiesDeliveryMonth input').attr('disabled', true);
        $('#txtOtherSideResponsibilitiesDeliveryMonth input').val('');
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').attr('disabled', true);
        $('#txtOtherSideResponsibilitiesAfterAcceptMonth input').val('');
         }



    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}

function IsSetLiquidatedDamagesValueChange(val, e, target) {//2a是否同意逾期違約金
    if (val == "N") {
        $('#txtLiquidatedDamagesDailyPercent input').attr('disabled', true);
        $('#txtLiquidatedDamagesDailyPercent input').val('');//清空
        document.getElementById("txtLiquidatedDamagesDailyPercent").style.display = "none";
        document.getElementById("lblTitl10_2A").style.display = "none";
        document.getElementById("XLabel8").style.display = "none";
    }
    else {
        $('#txtLiquidatedDamagesDailyPercent input').attr('disabled', false);
        document.getElementById("txtLiquidatedDamagesDailyPercent").style.display = "block";
        document.getElementById("lblTitl10_2A").style.display = "block";
        document.getElementById("XLabel8").style.display = "block";
    }

} 

//2c
function TypeId2CValueChange(val, e, target) {
    var $hidContractTargetValue = $('#hidContractTarget input').val();
    var $hidNonOrderTypeValue = $('#hidNonOrderType input').val(); //內部顧問、
    var $ddlNonOrderTypeValue = $('#ddlNonOrderType input').val();
    var $hidType2CValue = $('#hidType2C input').val();
    if (val == "1") {
        $('#txtOurOrderContent textarea').attr('disabled', false);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters input').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        $('#dtpInternalConsStartDate input').prop('disabled', true);
        $('#dtpInternalConsEndDate input').prop('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#dtpIndustryUnivCoopStartDate input').prop('disabled', true);
        $('#dtpIndustryUnivCoopEndDate input').prop('disabled', true);

        $('#rblNonOrderTypeId_1 input').prop('checked', false);
        $('#rblNonOrderTypeId_2 input').prop('checked', false);
        $('#rblNonOrderTypeId_3 input').prop('checked', false);
        $('#rblNonOrderTypeId_1 input').attr('disabled', true);
        $('#rblNonOrderTypeId_2 input').attr('disabled', true);
        $('#rblNonOrderTypeId_3 input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);


        $('#txtOtherContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').val('');//清空
        $('#txtInternalConsMatters input').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        $('#dtpInternalConsStartDate input').val('');
        $('#dtpInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#dtpIndustryUnivCoopStartDate input').val('');
        $('#dtpIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
    }
    else if (val == "2") {
        $('#rblNonOrderTypeId_1 input').attr('disabled', false);
        $('#rblNonOrderTypeId_2 input').attr('disabled', false);
        $('#rblNonOrderTypeId_3 input').attr('disabled', false);
        //$('#rblNonOrderTypeId_1 input').prop('checked', true);//自動選擇2a顧問內容無法觸發NonOrderTypeIdValueChange(function)將下列相關欄位開啟填寫

        if (val == "2" && $hidNonOrderTypeValue == "內部顧問") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', false);
            $('#txtInternalConsMatters input').attr('disabled', false);
            $('#txtInternalConsFee input').attr('disabled', false);
            $('#txtInternalConsPaymentTerms input').attr('disabled', false);
            //$('#dtpInternalConsStartDate input').attr('disabled', false);
            document.getElementById('dtpInternalConsStartDate').disabled = false;
            $('#dtpInternalConsEndDate input').attr('disabled', false);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
            $('#dtpIndustryUnivCoopStartDate input').attr('disabled', true);
            $('#dtpIndustryUnivCoopEndDate input').attr('disabled', true);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
            $('#txtNonOrder_OtherDesc input').attr('disabled', true);

            $('#txtOtherContent textarea').attr('disabled', true);

            $('#txtOurOrderContent textarea').val('');;
            $('#txtIndustryUnivCoopProjectName input').val('');
            $('#txtIndustryUnivCoopTotalCost input').val('');
            $('#txtIndustryUnivCoopPaymentTerms input').val('');
            $('#dtpIndustryUnivCoopStartDate input').val('');
            $('#dtpIndustryUnivCoopEndDate input').val('');
            $('#rblIndustryUnivCoopIPRId input').val('');
            $('#txtNonOrder_OtherDesc input').val('');
            $('#txtOtherContent textarea').val('');
        }
        else if (val == "2" && $hidNonOrderTypeValue == "產學合作") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', true);
            $('#txtInternalConsMatters input').attr('disabled', true);
            $('#txtInternalConsFee input').attr('disabled', true);
            $('#txtInternalConsPaymentTerms input').attr('disabled', true);
            $('#dtpInternalConsStartDate input').attr('disabled', true);
            $('#dtpInternalConsEndDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', false);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', false);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', false);
            $('#dtpIndustryUnivCoopStartDate input').attr('disabled', false);
            $('#dtpIndustryUnivCoopEndDate input').attr('disabled', false);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', false);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', false);
            $('#txtNonOrder_OtherDesc input').attr('disabled', false);

            $('#txtOtherContent textarea').attr('disabled', true);

            $('#txtOurOrderContent textarea').val('');
            $('#rblNonOrderTypeId input').val('');//清空
            $('#txtInternalConsMatters input').val('');
            $('#txtInternalConsFee input').val('');
            $('#txtInternalConsPaymentTerms input').val('');
            $('#dtpInternalConsStartDate input').val('');
            $('#dtpInternalConsEndDate input').val('');
            $('#txtOtherContent textarea').val('');
        }
        else if (val == "2" && $hidNonOrderTypeValue == "其他") {
            $('#txtOurOrderContent textarea').attr('disabled', true);
            $('#rblNonOrderTypeId input').attr('disabled', true);
            $('#txtInternalConsMatters input').attr('disabled', true);
            $('#txtInternalConsFee input').attr('disabled', true);
            $('#txtInternalConsPaymentTerms input').attr('disabled', true);
            $('#dtpInternalConsStartDate input').attr('disabled', true);
            $('#dtpInternalConsEndDate input').attr('disabled', true);
            $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
            $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
            $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
            $('#dtpIndustryUnivCoopStartDate input').attr('disabled', true);
            $('#dtpIndustryUnivCoopEndDate input').attr('disabled', true);

            $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
            $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
            $('#txtNonOrder_OtherDesc input').attr('disabled', true);

            $('#txtOtherContent textarea').attr('disabled', false);

            $('#txtOurOrderContent textarea').val('');//清空
            $('#rblNonOrderTypeId input').val('');
            $('#txtInternalConsMatters input').val('');
            $('#txtInternalConsFee input').val('');
            $('#txtInternalConsPaymentTerms input').val('');
            $('#dtpInternalConsStartDate input').val('');
            $('#dtpInternalConsEndDate input').val('');
            $('#txtIndustryUnivCoopProjectName input').val('');
            $('#txtIndustryUnivCoopTotalCost input').val('');
            $('#txtIndustryUnivCoopPaymentTerms input').val('');
            $('#dtpIndustryUnivCoopStartDate input').val('');
            $('#dtpIndustryUnivCoopEndDate input').val('');
            $('#rblIndustryUnivCoopIPRId input').val('');
            $('#txtNonOrder_OtherDesc input').val('');

        }
    }
    
    else
    {
        $('#txtOurOrderContent textarea').val('');
        $('#rblNonOrderTypeId input').val('');//清空
        $('#txtInternalConsMatters input').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        $('#dtpInternalConsStartDate input').val('');
        $('#dtpInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#dtpIndustryUnivCoopStartDate input').val('');
        $('#dtpIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function NonOrderTypeIdValueChange(val, e, target) {
    if (val == "2A") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', false);
        $('#txtInternalConsMatters input').attr('disabled', false);
        $('#txtInternalConsFee input').attr('disabled', false);
        $('#txtInternalConsPaymentTerms input').attr('disabled', false);
        //$('#dtpInternalConsStartDate input').attr('disabled', false);
        document.getElementById('dtpInternalConsStartDate').disabled = false;
        $('#dtpInternalConsEndDate input').attr('disabled', false);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#dtpIndustryUnivCoopStartDate input').attr('disabled', true);
        $('#dtpIndustryUnivCoopEndDate input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);

        $('#txtOtherContent textarea').attr('disabled', true);

        $('#txtOurOrderContent textarea').val('');;
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#dtpIndustryUnivCoopStartDate input').val('');
        $('#dtpIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        $('#txtNonOrder_OtherDesc input').val('');
        $('#txtOtherContent textarea').val('');
    }
    else if (val == "2B") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters input').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        $('#dtpInternalConsStartDate text').attr('disabled', true);
        $('#dtpInternalConsEndDate text').attr('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', false);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', false);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', false);
        $('#dtpIndustryUnivCoopStartDate input').attr('disabled', false);
        $('#dtpIndustryUnivCoopEndDate input').attr('disabled', false);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', false);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', false);
        $('#txtNonOrder_OtherDesc input').attr('disabled', true);

        $('#txtOtherContent textarea').attr('disabled', true);

        $('#txtOurOrderContent textarea').val('');
        $('#rblNonOrderTypeId input').val('');//清空
        $('#txtInternalConsMatters input').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        $('#dtpInternalConsStartDate input').val('');
        $('#dtpInternalConsEndDate input').val('');
        $('#txtOtherContent textarea').val('');
        $('#txtNonOrder_OtherDesc input').val('');
    }
    else if (val == "2C") {
        $('#txtOurOrderContent textarea').attr('disabled', true);
        $('#rblNonOrderTypeId input').attr('disabled', true);
        $('#txtInternalConsMatters input').attr('disabled', true);
        $('#txtInternalConsFee input').attr('disabled', true);
        $('#txtInternalConsPaymentTerms input').attr('disabled', true);
        $('#dtpInternalConsStartDate input').attr('disabled', true);
        $('#dtpInternalConsEndDate input').attr('disabled', true);
        $('#txtIndustryUnivCoopProjectName input').attr('disabled', true);
        $('#txtIndustryUnivCoopTotalCost input').attr('disabled', true);
        $('#txtIndustryUnivCoopPaymentTerms input').attr('disabled', true);
        $('#dtpIndustryUnivCoopStartDate input').attr('disabled', true);
        $('#dtpIndustryUnivCoopEndDate input').attr('disabled', true);

        $('#rblIndustryUnivCoopIPRId_1 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_2 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_3 input').attr('disabled', true);
        $('#rblIndustryUnivCoopIPRId_4 input').attr('disabled', true);
        $('#txtNonOrder_OtherDesc input').attr('disabled', false);

        $('#txtOtherContent textarea').attr('disabled', false);

        $('#txtOurOrderContent textarea').val('');//清空
        $('#rblNonOrderTypeId input').val('');
        $('#txtInternalConsMatters input').val('');
        $('#txtInternalConsFee input').val('');
        $('#txtInternalConsPaymentTerms input').val('');
        $('#dtpInternalConsStartDate input').val('');
        $('#dtpInternalConsEndDate input').val('');
        $('#txtIndustryUnivCoopProjectName input').val('');
        $('#txtIndustryUnivCoopTotalCost input').val('');
        $('#txtIndustryUnivCoopPaymentTerms input').val('');
        $('#dtpIndustryUnivCoopStartDate input').val('');
        $('#dtpIndustryUnivCoopEndDate input').val('');
        $('#rblIndustryUnivCoopIPRId input').val('');
        

    }
    else {

    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function IndustryUnivCoopIPRIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//3d
function LeaseSubjectMatterIdValueChange(val, e, target) {
    if (val == "1") {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', false);
        $('#txtLeaseSubjectMatter_OtherDesc input').val('');
    }
    else if (val == "3") {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', true);
        $('#txtLeaseSubjectMatterAddress input').val('');//清空
        $('#txtLeaseSubjectMatter_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtLeaseSubjectMatterAddress input').attr('disabled', true);
        $('#txtLeaseSubjectMatter_OtherDesc input').attr('disabled', true);
        $('#txtLeaseSubjectMatterAddress input').val('');
        $('#txtLeaseSubjectMatter_OtherDesc input').val('');
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function LeasePurposeIdValueChange(val, e, target) {
    if (val == "5") {
        $('#txtLeasePurpose_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtLeasePurpose_OtherDesc input').attr('disabled', true);
        $('#txtLeasePurpose_OtherDesc input').val('');//清空
    }
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
//4e
function TypeId4EValueChange(val, e, target) {
    if (val == "1") {
        $('#txtCreditBankLineofCredit input').attr('disabled', false);
        $('#dtpCreditBankStartDate input').attr('disabled', false);
        $('#dtpCreditBankEndDate input').attr('disabled', false);
        $('#chkCreditBankGuarId_1 input').attr('disabled', false);
        $('#chkCreditBankGuarId_2 input').attr('disabled', false);
        $('#chkCreditBankGuarId_3 input').attr('disabled', false);
        $('#chkCreditBankGuarId_4 input').attr('disabled', false);
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', false);

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);

        $('#txtNonAccreditedBankDesc textarea').val('');
        $('#txtInvestmentRelatedDesc textarea').val('');
    }
    else if (val == "2") {
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('#dtpCreditBankStartDate input').attr('disabled', true);
        $('#dtpCreditBankEndDate input').attr('disabled', true);

        $('#hidCreditBankGuar').attr('disabled', true);
        $('#hidCreditBankGuar input').attr('disabled', true);
        $('#chkCreditBankGuarId_0 input').attr('disabled', true);
        $('#chkCreditBankGuarId_1 input').attr('disabled', true);
        $('#chkCreditBankGuarId_2 input').attr('disabled', true);
        $('#chkCreditBankGuarId_3 input').attr('disabled', true);
        $('#chkCreditBankGuarId_4 input').attr('disabled', true);
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', false);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', true);

        $('#txtCreditBankLineofCredit input').val('');
        $('#dtpCreditBankStartDate input').val('');
        $('#dtpCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId_1 input').val('');
        $('#chkCreditBankGuarId_2 input').val('');
        $('#chkCreditBankGuarId_3 input').val('');
        $('#chkCreditBankGuarId_4 input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');

        $('#txtInvestmentRelatedDesc textarea').val('');
    }
    else if (val == "3") {
        $('#txtCreditBankLineofCredit input').attr('disabled', true);
        $('#dtpCreditBankStartDate input').attr('disabled', true);
        $('#dtpCreditBankEndDate input').attr('disabled', true);
        $('#chkCreditBankGuarId_1 input').attr('disabled', true);
        $('#chkCreditBankGuarId_2 input').attr('disabled', true);
        $('#chkCreditBankGuarId_3 input').attr('disabled', true);
        $('#chkCreditBankGuarId_4 input').attr('disabled', true);
        $('#txtCreditBankGuar_OtherDesc input').attr('disabled', true);

        $('#txtNonAccreditedBankDesc textarea').attr('disabled', true);
        $('#txtInvestmentRelatedDesc textarea').attr('disabled', false);

        $('#txtCreditBankLineofCredit input').val('');
        $('#dtpCreditBankStartDate input').val('');
        $('#dtpCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId_1 input').val('');
        $('#chkCreditBankGuarId_2 input').val('');
        $('#chkCreditBankGuarId_3 input').val('');
        $('#chkCreditBankGuarId_4 input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');

        $('#txtNonAccreditedBankDesc textarea').val('');
    }
    else {
        $('#txtCreditBankLineofCredit input').val('');
        $('#dtpCreditBankStartDate input').val('');
        $('#dtpCreditBankEndDate input').val('');
        $('#chkCreditBankGuarId input').val('');
        $('#txtCreditBankGuar_OtherDesc input').val('');
        $('#txtInvestmentRelatedDesc textarea').val('');
        $('#txtNonAccreditedBankDesc textarea').val('');
    }


    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}
function CreditBankGuarIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
//5a
function TransPatternId5AValueChange(val, e, target) {
    if (val == "3") {
        $('#txtTransPattern5A_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtTransPattern5A_OtherDesc input').attr('disabled', true);
        $('#txtTransPattern5A_OtherDesc input').val('');//清空
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function AccessTypeIdValueChange(val, e, target) {
    var selectedValues = [];
    $(target).parent().find(':checked').each(function () {
        selectedValues.push($(this).next('label:first').html());
    });
    $(target).find('input').val(selectedValues.join('; '));
    return true;
}
function OurInvoiceObjectIdValueChange(val, e, target) {
    if (val == "3") {
        $('#txtOurInvoiceObject_OtherDesc input').attr('disabled', false);
    }
    else {
        $('#txtOurInvoiceObject_OtherDesc input').attr('disabled', true);
        $('#txtOurInvoiceObject_OtherDesc input').val('');//清空
    }

    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function IsSetLimitofOurTotalLiability5AValueChange(val, e, target) {
    if (val == "N") {
        $('#txtLimitofOurTotalLiabilityDesc5A input').attr('disabled', true);
        document.getElementById("txtLimitofOurTotalLiabilityDesc5A").style.display = "none";
        $('#txtLimitofOurTotalLiabilityDesc5A input').val('');//清空
        document.getElementById("lblTitl11_5A").style.display = "none";
        document.getElementById("lblTitl12_5A").style.display = "none";
    }
    else {

        $('#txtLimitofOurTotalLiabilityDesc5A input').attr('disabled', false);
        document.getElementById("txtLimitofOurTotalLiabilityDesc5A").style.display = "block";                      
        document.getElementById("lblTitl11_5A").style.display = "block";
        document.getElementById("lblTitl12_5A").style.display = "block";
    }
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

   
    TOPCO.setFormValue(formId, 'QualityBasis2A', $("[name = 'chkQualityBasis2AId']:checked").val());//品質依據2a

}


function atcLegalEmpNoOnChange(e, row, text) {
    var resultData = TOPCO.ajax('../../Handlers/eForm106.ashx?method=DoTransaction', data['FormData']);
    var bpStation = $("#hfBpStation").val();
    if (bpStation == 'B') {
        $('#rblContractTypeId').prop('readonly', false);
        $("#rblContractTargetId").prop("readonly", false);
    }

    TOPCO.showLoading();
}

function atcSalesmanEmpNoOnChange(e, row, text) {
    debugger;
    



    //var empno = '';
    //var cocode = '';
    ////if (cocode == "" && empno == "") return;
    //if (row == undefined) empno = YZSoft.LoginUser.Account; //所選的工號沒在立案人預設帶登入者
    //else empno = row.EMPNO; //取得立案人工號 若是要取其他欄位就是row.欄位名稱

    //var url = '../../Handlers/eForm106.ashx?method=GetSalesmanEmpNo&empno=' + empno;
    //TOPCO.ajax(url);


    var ext_no = row.EXT_NO;
    var empno = row.EMPNO;
    
    $('#txtSalesmanExtNo input').val(ext_no);

    TOPCO.showLoading();
    $.ajax({
        type: 'Get',
        url: '../../Handlers/eForm106.ashx?method=GetSalesmanEmpNo&EmpNo=' + empno,
        success: function (result) {
            var data = JSON.parse(result);
            if (data.success != true) {
                TOPCO.showLoading(false);
                return;
            }

            TOPCO.showLoading(false);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            alert(queryFormError);
        }
    });
}
//立案人
function atcSelectEmpnoOnChange(e, row, text) {
    var $table = $('#atcContractCode');
    TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項
    var empno = '';
    var cocode = '';
    //if (cocode == "" && empno == "") return;
    if (row == undefined) empno = YZSoft.LoginUser.Account; //所選的工號沒在立案人預設帶登入者
    else empno = row.EMPNO; //取得立案人工號 若是要取其他欄位就是row.欄位名稱

    if (row == undefined) cocode = YZSoft.LoginUser.CoCode;
    else cocode = row.COCODE;


    if (empno == '') return; //立案人工號為空就不繼續執行
    var cacheName = atcContractCode_txt_Text_parameter.extraParams.cacheName;
    var url = '../../Handlers/eForm106.ashx?method=GetFrom&cacheName=' + cacheName + '&empno=' + empno + '&cocode=' + cocode;
    TOPCO.ajax(url);
    div_atcContractCode.style.display = "block";
}


function atcContractCodeOnChange(e, row, text) {
    debugger;
    //$("#CaseNumber input").val(target);
    var CODE = row.CODE;
    var TITLE = row.TITLE;
    var COCODE = row.COCODE;
    var value1 = "A";
    var SALESMANEMPNO = row.SALESMANEMPNO;
    var SALESMANEMPNAME = row.SALESMANEMPNAME;
    var SALESMANEXTNO = row.SALESMANEXTNO;

    if (COCODE == undefined) COCODE = YZSoft.LoginUser.CoCode;
    else COCODE = row.COCODE;

    document.getElementById("CaseNumber").innerHTML = CODE;
    $('#txtContractName input').val(TITLE);
    $('#atcSalesmanEmpNo input').val(SALESMANEMPNAME);
    $('#txtSalesmanExtNo input').val(SALESMANEXTNO);



    var url = '../../Handlers/eForm106.ashx?method=GetCnt&cocode=' + COCODE + '&ContractCode=' + CODE;
    //TOPCO.ajax(url);
    //TOPCO.ajax(url, ajaxCallback);
    sendAjaxRequest(url, ajaxCallback);
    //TOPCO.ajax(url);
    
    // 點選完核約案號後隐藏atcContractCode的选项，重新點選立案人會在顯示合約案號選項
    div_atcContractCode.style.display = "none";

}

//function ajaxCallback(response) {
//    console.log(response); // 输出返回值到控制台
//    document.getElementById("lblContractUseTimes").innerHTML = response;
//}

function ajaxCallback(response) {
    console.log(response); // 输出返回值到控制台
    document.getElementById("lblContractUseTimes").innerHTML = response;
}

function sendAjaxRequest(url, callback) {
    var xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            callback(xhr.responseText);
        }
    };
    xhr.open("GET", url, true);
    xhr.send();
}

//function atcContractCodeOnChange(e, row, text) {
//    // 其他代码...

//    var value1 = "A";
//    var CODE = row.CODE;
//    var url = '../../Handlers/eForm106.ashx?method=GetCnt&cocode=' + value1 + '&ContractCode=' + CODE;

//    sendAjaxRequest(url, ajaxCallback);
//}
