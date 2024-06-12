<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM106";
        var d1Table = "FRM106_D1";
        var srv = new FRM106Service(_dbSrv);

        if (Request["tid"] != null)//退件
        {
            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfBpStation.Value = GetBPstation();
        }


        var formName = PageLangs.Get("eform106_FormName", "合約撰擬及審閱單");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hfBpStation.Value = bpStation;
        var cocode = LoginUser.CoCode;
        var cocodeName = LoginUser.CoAbbv;
        var formData = GetFormData<Form106Data>();
        //txtSalesmanDeptNo.Visible = false;//20240529新增
        //txtSalesmanDeptABBV.Visible = false;//20240529新增

        //var val44 = formData.APP_EFORM_COMMON.Folio;
        //hfFolio.Value = val44;

        #region BPM綁定主表資料欄位
        lblCoCodeName.XDataBind = lblCoCodeName.GetBPMBindingString(masterTable);
        lblContractUseTimes.XDataBind = lblContractUseTimes.GetBPMBindingString(masterTable);//次數
        chkOurSideItemId.XDataBind = chkOurSideItemId.GetBPMBindingString(masterTable);//我方選項（沒點無法發出表單
        hidOurSideItem.XDataBind = hidOurSideItem.GetBPMBindingString(masterTable);
        txtOurSideItemDesc.XDataBind = txtOurSideItemDesc.GetBPMBindingString(masterTable);//企業共簽說明

        txtOtherSideCompilation.XDataBind = txtOtherSideCompilation.GetBPMBindingString(masterTable);//統編/統一社會信用代碼/身分證d1表
        txtOtherSideFullName.XDataBind = txtOtherSideFullName.GetBPMBindingString(masterTable);//全名d1表
        rblContractRequirementId.XDataBind = rblContractRequirementId.GetBPMBindingString(masterTable);//需求
        hidContractRequirement.XDataBind = hidContractRequirement.GetBPMBindingString(masterTable);

        rblOurSideIdentityId.XDataBind = rblOurSideIdentityId.GetBPMBindingString(masterTable);//對方身分
        hidOurSideIdentity.XDataBind = hidOurSideIdentity.GetBPMBindingString(masterTable);
        txtOurSideIdentity_OtherDesc.XDataBind = txtOurSideIdentity_OtherDesc.GetBPMBindingString(masterTable);

        rblContractTypeId.XDataBind = rblContractTypeId.GetBPMBindingString(masterTable);//文件
        hidContractType.XDataBind = hidContractType.GetBPMBindingString(masterTable);
        txtContractName.XDataBind = txtContractName.GetBPMBindingString(masterTable);
        txtContractEffectiveDate.XDataBind = txtContractEffectiveDate.GetBPMBindingString(masterTable);
        rblContractTargetId.XDataBind = rblContractTargetId.GetBPMBindingString(masterTable);//標的
        hidContractTarget.XDataBind = hidContractTarget.GetBPMBindingString(masterTable);
        txtContractTarget_OtherDesc.XDataBind = txtContractTarget_OtherDesc.GetBPMBindingString(masterTable);

        //20240523新增判斷不讓被退件重送表單的發單人執行js
        if (bpStation.Equals("")){//新發單
            if (Request["tid"] == null){//非退件
                hidContractRequirement.HiddenExpress = string.Format("javascript('ContractRequirementIdValueNewChange',{0})", rblContractRequirementId.XDataBind);//需求
                hidContractRequirement.Express = string.Format("javascript('ContractRequirementIdValue',{0})", rblContractRequirementId.XDataBind);
            }
        }


        //hidContractRequirement.HiddenExpress = string.Format("javascript('ContractRequirementIdValue',{0})", rblContractRequirementId.XDataBind);//20240215新曾
        hidOurSideItem.HiddenExpress = string.Format("javascript('OurSideItemIdValueChange',{0})", chkOurSideItemId.XDataBind);
        hidOurSideIdentity.HiddenExpress = string.Format("javascript('OurSideIdentityIdValueChange',{0})", rblOurSideIdentityId.XDataBind);
        hidContractType.Express = string.Format("javascript('ContractTypeIdValueChange',{0})", rblContractTypeId.XDataBind);//文件
        hidContractType.HiddenExpress = string.Format("javascript('ContractTypeIdValue',{0})", rblContractTypeId.XDataBind);
        hidContractTarget.HiddenExpress = string.Format("javascript('ContractTargetIdValueChange',{0})", rblContractTargetId.XDataBind);


        //負責業務
        atcSalesman.XDataBindText = atcSalesman.GetBPMBindingString(tableName: masterTable, colName: "SalesmanEmpName");
        atcSalesman.XDataBindValue = atcSalesman.GetBPMBindingString(tableName: masterTable, colName: "SalesmanEmpNo");
        atcSalesman.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcSalesman.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        //atcSalesmanEmpNo.XDataBindText = atcSalesmanEmpNo.GetBPMBindingString(tableName: masterTable, colName: "SalesmanEmpName");
        //atcSalesmanEmpNo.XDataBindValue = atcSalesmanEmpNo.GetBPMBindingString(tableName: masterTable, colName: "SalesmanEmpNo");
        //atcSalesmanEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        //atcSalesmanEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        txtSalesmanExtNo.XDataBind = txtSalesmanExtNo.GetBPMBindingString(masterTable);
        hidSalesmanDeptNo.XDataBind = hidSalesmanDeptNo.GetBPMBindingString(masterTable);//20240529新增
        hidSalesmanDeptABBV.XDataBind = hidSalesmanDeptABBV.GetBPMBindingString(masterTable);
        ////選擇既有合約案號暫存負責業務
        //hidSalesmanEmpno.XDataBind = hidSalesmanEmpno.GetBPMBindingString(masterTable);
        //hidSalesmanEmpName.XDataBind = hidSalesmanEmpName.GetBPMBindingString(masterTable);

        //法務承辦 法務主管(B)關卡顯示
        atcLegalEmpNo.XDataBindText = atcLegalEmpNo.GetBPMBindingString(tableName: masterTable, colName: "LegalEmpName");
        atcLegalEmpNo.XDataBindValue = atcLegalEmpNo.GetBPMBindingString(tableName: masterTable, colName: "LegalEmpNo");
        atcLegalEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcLegalEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });
        //合約案號
        atcContractCode.XDataBindValue = atcContractCode.GetBPMBindingString(tableName: masterTable, colName: "ContractCode");

        //立案人
        atcFilerNo.XDataBindText = atcFilerNo.GetBPMBindingString(tableName: masterTable, colName: "FilerName");
        atcFilerNo.XDataBindValue = atcFilerNo.GetBPMBindingString(tableName: masterTable, colName: "FilerNo");
        atcFilerNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號") });
        atcFilerNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        //（1 + A）區塊
        rblTransPatternId1A.XDataBind = rblTransPatternId1A.GetBPMBindingString(masterTable);//交易態樣
        hidTransPattern1A.XDataBind = hidTransPattern1A.GetBPMBindingString(masterTable);
        txtTransPattern1A_OtherDesc.XDataBind = txtTransPattern1A_OtherDesc.GetBPMBindingString(masterTable);
        txtProductName1A.XDataBind = txtProductName1A.GetBPMBindingString(masterTable);
        txtSupplier.XDataBind = txtSupplier.GetBPMBindingString(masterTable);
        rblDeliveryDateAndPriceId.XDataBind = rblDeliveryDateAndPriceId.GetBPMBindingString(masterTable);
        hidDeliveryDateAndPrice.XDataBind = hidDeliveryDateAndPrice.GetBPMBindingString(masterTable);
        txtDeliveryDateAndPriceExtaxPrice.XDataBind = txtDeliveryDateAndPriceExtaxPrice.GetBPMBindingString(masterTable);//未稅價格
        txtDeliveryDateAndPriceDeliveryDate.XDataBind = txtDeliveryDateAndPriceDeliveryDate.GetBPMBindingString(masterTable);//交貨日
        txtDeliveryDateAndPrice_OtherDesc.XDataBind = txtDeliveryDateAndPrice_OtherDesc.GetBPMBindingString(masterTable);

        txtPaymentTerms1A.XDataBind = txtPaymentTerms1A.GetBPMBindingString(masterTable);//付款條件
        chkQualityBasisId1A.XDataBind = chkQualityBasisId1A.GetBPMBindingString(masterTable);//品質依據
        hidQualityBasis1A.XDataBind = hidQualityBasis1A.GetBPMBindingString(masterTable);
        txtQualityBasis1A_OtherDesc.XDataBind = txtQualityBasis1A_OtherDesc.GetBPMBindingString(masterTable);
        rblIsHasCustomerUsePeriod.XDataBind = rblIsHasCustomerUsePeriod.GetBPMBindingString(masterTable);
        txtCustomerUsePeriodAfterDeliveryDesc.XDataBind = txtCustomerUsePeriodAfterDeliveryDesc.GetBPMBindingString(masterTable);
        chkOurResponsibilitiesId1A.XDataBind = chkOurResponsibilitiesId1A.GetBPMBindingString(masterTable);//我方責任事項
        hidOurResponsibilities1A.XDataBind = hidOurResponsibilities1A.GetBPMBindingString(masterTable);
        //dtpOurResponsibilitiesStartDate1A.XDataBind = dtpOurResponsibilitiesStartDate1A.GetBPMBindingString(masterTable);
        //dtpOurResponsibilitiesEndDate1A.XDataBind = dtpOurResponsibilitiesEndDate1A.GetBPMBindingString(masterTable);
        txtOurResponsibilitiesStartDate1A.XDataBind = txtOurResponsibilitiesStartDate1A.GetBPMBindingString(masterTable);
        txtOurResponsibilitiesEndDate1A.XDataBind = txtOurResponsibilitiesEndDate1A.GetBPMBindingString(masterTable);
        txtOurResponsibilities1A_OtherDesc.XDataBind = txtOurResponsibilities1A_OtherDesc.GetBPMBindingString(masterTable);

        rblIsSetLimitofOurTotalLiability1A.XDataBind = rblIsSetLimitofOurTotalLiability1A.GetBPMBindingString(masterTable);//是否設定我方總賠償責任上限
        txtLimitofOurTotalLiabilityDesc1A.XDataBind = txtLimitofOurTotalLiabilityDesc1A.GetBPMBindingString(masterTable);
        txtOtherDesc1A.XDataBind = txtOtherDesc1A.GetBPMBindingString(masterTable);//其他說明事項



        hidTransPattern1A.HiddenExpress = string.Format("javascript('TransPatternId1AValueChange',{0})", rblTransPatternId1A.XDataBind);//交易態樣
        hidDeliveryDateAndPrice.HiddenExpress = string.Format("javascript('DeliveryDateAndPriceIdValueChange',{0})", rblDeliveryDateAndPriceId.XDataBind);
        hidQualityBasis1A.HiddenExpress = string.Format("javascript('QualityBasisId1AValueChange',{0})", chkQualityBasisId1A.XDataBind);
        rblIsHasCustomerUsePeriod.HiddenExpress = string.Format("javascript('IsHasCustomerUsePeriodValueChange',{0})", rblIsHasCustomerUsePeriod.XDataBind);
        hidOurResponsibilities1A.HiddenExpress = string.Format("javascript('OurResponsibilitiesId1AValueChange',{0})", chkOurResponsibilitiesId1A.XDataBind);
        rblIsSetLimitofOurTotalLiability1A.HiddenExpress = string.Format("javascript('IsSetLimitofOurTotalLiability1AValueChange',{0})", rblIsSetLimitofOurTotalLiability1A.XDataBind);
        if (Request["tid"] != null)//退件
        {
            //退件需求選擇3沒有隱藏下面單號欄位，觸發才隱藏
            //hidContractRequirement.HiddenExpress = string.Format("javascript('ContractRequirementIdValue',{0})", rblContractRequirementId.XDataBind);

            //20240523退件重送申請人關卡
            hidContractRequirement.HiddenExpress = string.Format("javascript('ContractRequirementIdUSEReturn',{0})", rblContractRequirementId.XDataBind);

        }

        //（1 + B）區塊
        txtProjectName.XDataBind = txtProjectName.GetBPMBindingString(masterTable);//工程名稱
        rblIsJointBiddingOrContracting.XDataBind = rblIsJointBiddingOrContracting.GetBPMBindingString(masterTable);
        chkOurResponsibilitiesId1B.XDataBind = chkOurResponsibilitiesId1B.GetBPMBindingString(masterTable);//我方責任事項
        hidOurResponsibilities1B.XDataBind = hidOurResponsibilities1B.GetBPMBindingString(masterTable);
        //dtpOurResponsibilitiesStartDate1B.XDataBind = dtpOurResponsibilitiesStartDate1B.GetBPMBindingString(masterTable);//保固期間
        //dtpOurResponsibilitiesEndDate1B.XDataBind = dtpOurResponsibilitiesEndDate1B.GetBPMBindingString(masterTable);
        txtOurResponsibilitiesStartDate1B.XDataBind = txtOurResponsibilitiesStartDate1B.GetBPMBindingString(masterTable);//保固起算點
        txtOurResponsibilitiesEndDate1B.XDataBind = txtOurResponsibilitiesEndDate1B.GetBPMBindingString(masterTable);//保固期間
        //dtpStartDate1B.XDataBind = dtpStartDate1B.GetBPMBindingString(masterTable);
        //dtpEndDate1B.XDataBind = dtpEndDate1B.GetBPMBindingString(masterTable);
        //dtpTrialPeriodStartDate.XDataBind = dtpTrialPeriodStartDate.GetBPMBindingString(masterTable);
        //dtpTrialPeriodEndDate.XDataBind = dtpTrialPeriodEndDate.GetBPMBindingString(masterTable);
        //dtpEstimatedAccDate.XDataBind = dtpEstimatedAccDate.GetBPMBindingString(masterTable);
        txtStartDate1B.XDataBind = txtStartDate1B.GetBPMBindingString(masterTable);
        txtEndDate1B.XDataBind = txtEndDate1B.GetBPMBindingString(masterTable);
        txtTrialPeriodStartDate.XDataBind = txtTrialPeriodStartDate.GetBPMBindingString(masterTable);
        //txtTrialPeriodEndDate.XDataBind = txtTrialPeriodEndDate.GetBPMBindingString(masterTable);//20240524移除
        txtEstimatedAccDate.XDataBind = txtEstimatedAccDate.GetBPMBindingString(masterTable);

        txtCurrentProjectProgress.XDataBind = txtCurrentProjectProgress.GetBPMBindingString(masterTable);
        txtExtaxTotalPrice1B.XDataBind = txtExtaxTotalPrice1B.GetBPMBindingString(masterTable);//「未稅」總價(欄位id問題Ex-taxTotalPrice1B)
        rblPricingModelId.XDataBind = rblPricingModelId.GetBPMBindingString(masterTable);//計價模式
        hidPricingModel.XDataBind = hidPricingModel.GetBPMBindingString(masterTable);
        txtPricingModel_OtherDesc.XDataBind = txtPricingModel_OtherDesc.GetBPMBindingString(masterTable);//計價模式說明
        txtPaymentTerms1B.XDataBind = txtPaymentTerms1B.GetBPMBindingString(masterTable);//付款條件
        rblIsHasOwnerPaymentItem.XDataBind = rblIsHasOwnerPaymentItem.GetBPMBindingString(masterTable);//業主付款項目(無/有)
        rblIsOwnerPaymentItemNotedInTheQuotation.XDataBind = rblIsOwnerPaymentItemNotedInTheQuotation.GetBPMBindingString(masterTable);//業主付款項目(是/否)
        txtOwnerPaymentItemDesc.XDataBind = txtOwnerPaymentItemDesc.GetBPMBindingString(masterTable);

        chkPerfBondId.XDataBind = chkPerfBondId.GetBPMBindingString(masterTable);//履約擔保
        hidPerfBond.XDataBind = hidPerfBond.GetBPMBindingString(masterTable);
        txtPerfBondProjectPeriodQuota.XDataBind = txtPerfBondProjectPeriodQuota.GetBPMBindingString(masterTable);//履約擔保工程期間額度
        txtPerfBond_OtherDesc.XDataBind = txtPerfBond_OtherDesc.GetBPMBindingString(masterTable);//履約擔保工程期間其他
        chkPerfBondProjectPeriod.XDataBind = chkPerfBondProjectPeriod.GetBPMBindingString(masterTable);//履約擔保工程期間chk方式
        hidPerfBondProjectPeriodId.XDataBind = hidPerfBondProjectPeriodId.GetBPMBindingString(masterTable);
        txtPerfBondProjectPeriod_OtherDesc.XDataBind = txtPerfBondProjectPeriod_OtherDesc.GetBPMBindingString(masterTable);

        chkPerfBondWarranty.XDataBind = chkPerfBondWarranty.GetBPMBindingString(masterTable);//履約擔保(保固方式)chk方式
        hidPerfBondWarrantyId.XDataBind = hidPerfBondWarrantyId.GetBPMBindingString(masterTable);
        txtPerfBondWarrantyQuota.XDataBind = txtPerfBondWarrantyQuota.GetBPMBindingString(masterTable);//履約擔保保固額度
        txtPerfBondWarranty_OtherDesc.XDataBind = txtPerfBondWarranty_OtherDesc.GetBPMBindingString(masterTable);//履約擔保保固其他


        rblIsAgreeLiquidatedDamages.XDataBind = rblIsAgreeLiquidatedDamages.GetBPMBindingString(masterTable);//是否同意逾期違約金
        txtAgreeLiquidatedDamagesDays.XDataBind = txtAgreeLiquidatedDamagesDays.GetBPMBindingString(masterTable);//每日
        txtAgreeLiquidatedDamagesDaysPerth.XDataBind = txtAgreeLiquidatedDamagesDaysPerth.GetBPMBindingString(masterTable);//違約金：___‰
        txtAgreeLiquidatedDamagesCumUpperLimitPerth.XDataBind = txtAgreeLiquidatedDamagesCumUpperLimitPerth.GetBPMBindingString(masterTable);//累計上限___‰
        rblIsSetLimitofOurTotalLiability1B.XDataBind = rblIsSetLimitofOurTotalLiability1B.GetBPMBindingString(masterTable);//設定我方總賠償責任上限
                                                                                                                           //hidIsSetLimitofOurTotalLiability1B.XDataBind = hidIsSetLimitofOurTotalLiability1B.GetBPMBindingString(masterTable);
        txtLimitofOurTotalLiabilityDesc1B.XDataBind = txtLimitofOurTotalLiabilityDesc1B.GetBPMBindingString(masterTable);//上限text
        txtOtherDesc1B.XDataBind = txtOtherDesc1B.GetBPMBindingString(masterTable);//其他說明事項

        rblIsJointBiddingOrContracting.HiddenExpress = string.Format("javascript('IsJointBiddingOrContractingValueChange',{0})", rblIsJointBiddingOrContracting.XDataBind);
        hidOurResponsibilities1B.HiddenExpress = string.Format("javascript('OurResponsibilitiesId1BValueChange',{0})", chkOurResponsibilitiesId1B.XDataBind);
        hidPricingModel.HiddenExpress = string.Format("javascript('PricingModelIdValueChange',{0})", rblPricingModelId.XDataBind);
        hidPerfBond.HiddenExpress = string.Format("javascript('PerfBondIdValueChange',{0})", chkPerfBondId.XDataBind);
        hidPerfBondProjectPeriodId.HiddenExpress = string.Format("javascript('PerfBondProjectPeriodIdValueChange',{0})", chkPerfBondProjectPeriod.XDataBind);
        hidPerfBondWarrantyId.HiddenExpress = string.Format("javascript('PerfBondWarrantyIdValueChange',{0})", chkPerfBondWarranty.XDataBind);
        rblIsHasOwnerPaymentItem.HiddenExpress = string.Format("javascript('IsHasOwnerPaymentItemValueChange',{0})", rblIsHasOwnerPaymentItem.XDataBind);//1b-業主付款項目(有/無)
        rblIsOwnerPaymentItemNotedInTheQuotation.HiddenExpress = string.Format("javascript('IsOwnerPaymentItemNotedInTheQuotationValueChange',{0})", rblIsOwnerPaymentItemNotedInTheQuotation.XDataBind);//(是/否)
        rblIsAgreeLiquidatedDamages.HiddenExpress = string.Format("javascript('IsAgreeLiquidatedDamagesValueChange',{0})", rblIsAgreeLiquidatedDamages.XDataBind);
        rblIsSetLimitofOurTotalLiability1B.HiddenExpress = string.Format("javascript('IsSetLimitofOurTotalLiability1BValueChange',{0})", rblIsSetLimitofOurTotalLiability1B.XDataBind);


        //（1 + C）區塊
        rblOurWorkContentId.XDataBind = rblOurWorkContentId.GetBPMBindingString(masterTable);//我方工作內容
        hidOurWorkContent.XDataBind = hidOurWorkContent.GetBPMBindingString(masterTable);
        txtOurWorkContent_OtherDesc.XDataBind = txtOurWorkContent_OtherDesc.GetBPMBindingString(masterTable);
        txtOurWorkContentDeviceName.XDataBind = txtOurWorkContentDeviceName.GetBPMBindingString(masterTable);
        txtOurWorkContentCaseFullName.XDataBind = txtOurWorkContentCaseFullName.GetBPMBindingString(masterTable);
        txtOurWorkContentCapacity.XDataBind = txtOurWorkContentCapacity.GetBPMBindingString(masterTable);
        txtOurWorkContentSite.XDataBind = txtOurWorkContentSite.GetBPMBindingString(masterTable);
        txtOurWorkContentCorTreatmentPlant.XDataBind = txtOurWorkContentCorTreatmentPlant.GetBPMBindingString(masterTable);

        //dtpStartDate1C.XDataBind = dtpStartDate1C.GetBPMBindingString(masterTable);//期間
        //dtpEndDate1C.XDataBind = dtpEndDate1C.GetBPMBindingString(masterTable);//期間
        txtStartDate1C.XDataBind = txtStartDate1C.GetBPMBindingString(masterTable);//期間
        //txtEndDate1C.XDataBind = txtEndDate1C.GetBPMBindingString(masterTable);//期間20240524移除
        txtPaymentTerms1C.XDataBind = txtPaymentTerms1C.GetBPMBindingString(masterTable);//付款條件
        txtExtaxTotalPrice1C.XDataBind = txtExtaxTotalPrice1C.GetBPMBindingString(masterTable);//總價（未稅）
        rblIsSetLimitofOurTotalLiability1C.XDataBind = rblIsSetLimitofOurTotalLiability1C.GetBPMBindingString(masterTable);//總賠償責任上限
        txtLimitofOurTotalLiabilityDesc1C.XDataBind = txtLimitofOurTotalLiabilityDesc1C.GetBPMBindingString(masterTable);
        txtOtherDesc1C.XDataBind = txtOtherDesc1C.GetBPMBindingString(masterTable);//其他說明事項

        hidOurWorkContent.HiddenExpress = string.Format("javascript('OurWorkContentIdValueChange',{0})", rblOurWorkContentId.XDataBind);
        rblIsSetLimitofOurTotalLiability1C.HiddenExpress = string.Format("javascript('IsSetLimitofOurTotalLiability1CValueChange',{0})", rblIsSetLimitofOurTotalLiability1C.XDataBind);


        //（2 + A）區塊
        hidTransPattern2A.XDataBind = hidTransPattern2A.GetBPMBindingString(masterTable);//交易態樣
        rblTransPatternId2A.XDataBind = rblTransPatternId2A.GetBPMBindingString(masterTable);
        chkQualityBasis2AId.XDataBind = chkQualityBasis2AId.GetBPMBindingString(masterTable);//品質依據
        hidQualityBasis2A.XDataBind = hidQualityBasis2A.GetBPMBindingString(masterTable);
        chkSpotDistributionAuthAreaId.XDataBind = chkSpotDistributionAuthAreaId.GetBPMBindingString(masterTable);//授權區域
        hidSpotDistributionAuthArea.XDataBind = hidSpotDistributionAuthArea.GetBPMBindingString(masterTable);
        txtSpotDistributionAuthArea_OtherDesc.XDataBind = txtSpotDistributionAuthArea_OtherDesc.GetBPMBindingString(masterTable);
        rblIsSpotDistributionExclusive.XDataBind = rblIsSpotDistributionExclusive.GetBPMBindingString(masterTable);//現品經銷獨家(Y/N)
        rblSpotDistributionExclusiveItemId.XDataBind = rblSpotDistributionExclusiveItemId.GetBPMBindingString(masterTable);//獨家項目代碼
        hidSpotDistributionExclusiveItem.XDataBind = hidSpotDistributionExclusiveItem.GetBPMBindingString(masterTable);//獨家項目名稱
        txtSpotDistributionExclusiveItem_Y1Desc.XDataBind = txtSpotDistributionExclusiveItem_Y1Desc.GetBPMBindingString(masterTable);//20240524新增

        rblSpotDistributionPaymentTermId2A.XDataBind = rblSpotDistributionPaymentTermId2A.GetBPMBindingString(masterTable);//現品經銷 付款條件
        hidSpotDistributionPaymentTerm2A.XDataBind = hidSpotDistributionPaymentTerm2A.GetBPMBindingString(masterTable);
        txtSpotDistributionPaymentTermDays2A_1Days.XDataBind = txtSpotDistributionPaymentTermDays2A_1Days.GetBPMBindingString(masterTable);//現品經銷 付款條件的天數
        txtSpotDistributionPaymentTermDays2A_2Days.XDataBind = txtSpotDistributionPaymentTermDays2A_2Days.GetBPMBindingString(masterTable);
        txtSpotDistributionPaymentTermDays2A_3Days.XDataBind = txtSpotDistributionPaymentTermDays2A_3Days.GetBPMBindingString(masterTable);
        txtSpotDistributionPaymentTermId2A_OtherDesc.XDataBind = txtSpotDistributionPaymentTermId2A_OtherDesc.GetBPMBindingString(masterTable);
        rblIsSpotDistributionOperateCompetProd.XDataBind = rblIsSpotDistributionOperateCompetProd.GetBPMBindingString(masterTable);
        txtSpotDistributionOperateCompetProdDesc.XDataBind = txtSpotDistributionOperateCompetProdDesc.GetBPMBindingString(masterTable);
        chkCommAgencyAuthorizedAreaId.XDataBind = chkCommAgencyAuthorizedAreaId.GetBPMBindingString(masterTable);//傭金代理 授權區域代碼
        hidCommAgencyAuthorizedArea.XDataBind = hidCommAgencyAuthorizedArea.GetBPMBindingString(masterTable);//授權區域名稱
        txtCommAgencyAuthorizedArea_OtherDesc.XDataBind = txtCommAgencyAuthorizedArea_OtherDesc.GetBPMBindingString(masterTable);
        rblIsCommAgencyExclusive.XDataBind = rblIsCommAgencyExclusive.GetBPMBindingString(masterTable);//佣金代理獨家(Y/N)
        rblCommAgencyExclusiveItemId.XDataBind = rblCommAgencyExclusiveItemId.GetBPMBindingString(masterTable);//佣金代理，獨家項目代碼
        hidCommAgencyExclusiveItem.XDataBind = hidCommAgencyExclusiveItem.GetBPMBindingString(masterTable);
        txtCommAgencyExclusiveItem_Y1Desc.XDataBind = txtCommAgencyExclusiveItem_Y1Desc.GetBPMBindingString(masterTable);
        rblIsCommAgencyOperateCompetitiveProd.XDataBind = rblIsCommAgencyOperateCompetitiveProd.GetBPMBindingString(masterTable);//我方可否經營競爭性商品
        txtCommAgencyOperateCompetitiveProdDesc.XDataBind = txtCommAgencyOperateCompetitiveProdDesc.GetBPMBindingString(masterTable);
        hidCommAgencyTaxComm.XDataBind = hidCommAgencyTaxComm.GetBPMBindingString(masterTable);//「未稅」佣金=客戶
        rblCommAgencyTaxCommId.XDataBind = rblCommAgencyTaxCommId.GetBPMBindingString(masterTable);
        txtCommAgencyTaxOrderAmount.XDataBind = txtCommAgencyTaxOrderAmount.GetBPMBindingString(masterTable);//含稅
        txtCommAgencyExtaxOrderAmount.XDataBind = txtCommAgencyExtaxOrderAmount.GetBPMBindingString(masterTable);//未稅
        hidCommAgencyPaymentTerm2A.XDataBind = hidCommAgencyPaymentTerm2A.GetBPMBindingString(masterTable);//付款條件
        rblCommAgencyPaymentTermId2A.XDataBind = rblCommAgencyPaymentTermId2A.GetBPMBindingString(masterTable);
        //txtCommAgencyPaymentTermDays2A.XDataBind = txtCommAgencyPaymentTermDays2A.GetBPMBindingString(masterTable);
        txtCommAgencyPaymentTermDays2A_1Days.XDataBind = txtCommAgencyPaymentTermDays2A_1Days.GetBPMBindingString(masterTable);
        txtCommAgencyPaymentTermDays2A_2Days.XDataBind = txtCommAgencyPaymentTermDays2A_2Days.GetBPMBindingString(masterTable);
        txtCommAgencyPaymentTermDays2A_3Days.XDataBind = txtCommAgencyPaymentTermDays2A_3Days.GetBPMBindingString(masterTable);
        txtCommAgencyPaymentTerm2A_OtherDesc.XDataBind = txtCommAgencyPaymentTerm2A_OtherDesc.GetBPMBindingString(masterTable);
        //txtCommAgencyPaymentTermDays2A.XDataBind = txtCommAgencyPaymentTermDays2A.GetBPMBindingString(masterTable);
        txtCommAgencyEffect.XDataBind = txtCommAgencyEffect.GetBPMBindingString(masterTable);//隱匿客戶訂單，效果
        hidProcurementOrOEMDelivery.XDataBind = hidProcurementOrOEMDelivery.GetBPMBindingString(masterTable);//佣金代理，交期
        rblProcurementOrOEMDeliveryDateId.XDataBind = rblProcurementOrOEMDeliveryDateId.GetBPMBindingString(masterTable);
        txtProcurementOrOEMDeliveryDate.XDataBind = txtProcurementOrOEMDeliveryDate.GetBPMBindingString(masterTable);
        txtProcurementOrOEMDeliveryDate_OtherDesc.XDataBind = txtProcurementOrOEMDeliveryDate_OtherDesc.GetBPMBindingString(masterTable);
        hidProcurementOrOEMPriceItem.XDataBind = hidProcurementOrOEMPriceItem.GetBPMBindingString(masterTable);//價格
        rblProcurementOrOEMPriceItemId.XDataBind = rblProcurementOrOEMPriceItemId.GetBPMBindingString(masterTable);
        txtProcurementOrOEMUntaxedAmount.XDataBind = txtProcurementOrOEMUntaxedAmount.GetBPMBindingString(masterTable);
        rblProcurementOrOEMPaymentTermId2A.XDataBind = rblProcurementOrOEMPaymentTermId2A.GetBPMBindingString(masterTable);
        hidProcurementOrOEMPaymentTerm2A.XDataBind = hidProcurementOrOEMPaymentTerm2A.GetBPMBindingString(masterTable);
        txtProcurementOrOEMPaymentTermDays2A_1Days.XDataBind = txtProcurementOrOEMPaymentTermDays2A_1Days.GetBPMBindingString(masterTable);
        txtProcurementOrOEMPaymentTermDays2A_2Days.XDataBind = txtProcurementOrOEMPaymentTermDays2A_2Days.GetBPMBindingString(masterTable);
        txtProcurementOrOEMPaymentTermDays2A_3Days.XDataBind = txtProcurementOrOEMPaymentTermDays2A_3Days.GetBPMBindingString(masterTable);
        txtProcurementOrOEMPaymentTermDays2A_OtherDesc.XDataBind = txtProcurementOrOEMPaymentTermDays2A_OtherDesc.GetBPMBindingString(masterTable);


        chkOtherSideResponsibilitiesId.XDataBind = chkOtherSideResponsibilitiesId.GetBPMBindingString(masterTable);//對方責任事項
        hidOtherSideResponsibilities.XDataBind = hidOtherSideResponsibilities.GetBPMBindingString(masterTable);
        txtOtherSideResponsibilities_OtherDesc.XDataBind = txtOtherSideResponsibilities_OtherDesc.GetBPMBindingString(masterTable);
        txtOtherSideResponsibilitiesDeliveryMonth.XDataBind = txtOtherSideResponsibilitiesDeliveryMonth.GetBPMBindingString(masterTable);//交貨___月內製造產品
        txtOtherSideResponsibilitiesAfterAcceptMonth.XDataBind = txtOtherSideResponsibilitiesAfterAcceptMonth.GetBPMBindingString(masterTable);//驗收後___個月
        txtOtherSideResponsibilities_OtherDesc.XDataBind = txtOtherSideResponsibilities_OtherDesc.GetBPMBindingString(masterTable);
        rblIsSetLiquidatedDamages.XDataBind = rblIsSetLiquidatedDamages.GetBPMBindingString(masterTable);//是否需設定逾期違約金
        txtLiquidatedDamagesDailyPercent.XDataBind = txtLiquidatedDamagesDailyPercent.GetBPMBindingString(masterTable);
        txtOtherDesc2A.XDataBind = txtOtherDesc2A.GetBPMBindingString(masterTable);

        hidTransPattern2A.HiddenExpress = string.Format("javascript('TransPatternId2AValueChange',{0})", rblTransPatternId2A.XDataBind);
        hidQualityBasis2A.HiddenExpress = string.Format("javascript('QualityBasis2AIdValueChange',{0})", chkQualityBasis2AId.XDataBind);//品質依據
        hidSpotDistributionAuthArea.HiddenExpress = string.Format("javascript('SpotDistributionAuthAreaIdValueChange',{0})", chkSpotDistributionAuthAreaId.XDataBind);//授權區域
        hidCommAgencyAuthorizedArea.HiddenExpress = string.Format("javascript('CommAgencyAuthorizedAreaIdValueChange',{0})", chkCommAgencyAuthorizedAreaId.XDataBind);//傭金代理 授權區域代碼
        rblIsCommAgencyExclusive.HiddenExpress = string.Format("javascript('IsCommAgencyExclusiveValueChange',{0})", rblIsCommAgencyExclusive.XDataBind);
        hidIsCommAgencyOperateCompetitiveProd.HiddenExpress = string.Format("javascript('IsCommAgencyOperateCompetitiveProd',{0})", rblIsCommAgencyOperateCompetitiveProd.XDataBind);
        hidCommAgencyExclusiveItem.HiddenExpress = string.Format("javascript('CommAgencyExclusiveItemIdValueChange',{0})", rblCommAgencyExclusiveItemId.XDataBind);
        //rblIsSpotDistributionExclusive.Express = string.Format("javascript('IsSpotDistributionExclusiveValueChange',{0})", rblIsSpotDistributionExclusive.XDataBind);
        rblIsSpotDistributionExclusive.HiddenExpress = string.Format("javascript('IsSpotDistributionExclusiveValueChange',{0})", rblIsSpotDistributionExclusive.XDataBind);//現品經銷 獨家
        hidSpotDistributionExclusiveItem.Express = string.Format("javascript('SpotDistributionExclusiveItemIdValueChange',{0})", rblSpotDistributionExclusiveItemId.XDataBind);
        hidSpotDistributionExclusiveItem.HiddenExpress = string.Format("javascript('SpotDistributionExclusiveItemIdValueChange',{0})", rblSpotDistributionExclusiveItemId.XDataBind);
        rblIsSpotDistributionOperateCompetProd.HiddenExpress = string.Format("javascript('IsSpotDistributionOperateCompetProdValueChange',{0})", rblIsSpotDistributionOperateCompetProd.XDataBind);
        hidCommAgencyTaxComm.HiddenExpress = string.Format("javascript('CommAgencyTaxCommIdValueChange',{0})", rblCommAgencyTaxCommId.XDataBind);
        hidSpotDistributionPaymentTerm2A.HiddenExpress = string.Format("javascript('SpotDistributionPaymentTermId2AValueChange',{0})", rblSpotDistributionPaymentTermId2A.XDataBind);//現品銷 付款條件

        hidCommAgencyPaymentTerm2A.HiddenExpress = string.Format("javascript('CommAgencyPaymentTermId2AValueChange',{0})", rblCommAgencyPaymentTermId2A.XDataBind);
        hidProcurementOrOEMDelivery.Express = string.Format("javascript('ProcurementOrOEMDeliveryDateIdValueChange',{0})", rblProcurementOrOEMDeliveryDateId.XDataBind);//佣金代理，交期
        hidProcurementOrOEMDelivery.HiddenExpress = string.Format("javascript('ProcurementOrOEMDeliveryDateIdValueChange',{0})", rblProcurementOrOEMDeliveryDateId.XDataBind);
        hidProcurementOrOEMPriceItem.HiddenExpress = string.Format("javascript('ProcurementOrOEMPriceItemIdValueChange',{0})", rblProcurementOrOEMPriceItemId.XDataBind);
        hidProcurementOrOEMPaymentTerm2A.HiddenExpress = string.Format("javascript('ProcurementOrOEMPaymentTermId2AValueChange',{0})", rblProcurementOrOEMPaymentTermId2A.XDataBind);//採購/代工 付款條件
        hidOtherSideResponsibilities.HiddenExpress = string.Format("javascript('OtherSideResponsibilitiesIdValueChange',{0})", chkOtherSideResponsibilitiesId.XDataBind);
        rblIsSetLiquidatedDamages.HiddenExpress = string.Format("javascript('IsSetLiquidatedDamagesValueChange',{0})", rblIsSetLiquidatedDamages.XDataBind);
        txtTransPattern2A_OtherDesc.XDataBind = txtTransPattern2A_OtherDesc.GetBPMBindingString(masterTable);
        txtProductName2A.XDataBind = txtProductName2A.GetBPMBindingString(masterTable);
        rblIsProductOriginalFactoryOrMfr.XDataBind = rblIsProductOriginalFactoryOrMfr.GetBPMBindingString(masterTable);//2a 產品原廠/製造商
        txtProductOriginalFactoryOrMfr.XDataBind = txtProductOriginalFactoryOrMfr.GetBPMBindingString(masterTable);
        //txtPaymentTerms2A.XDataBind = txtPaymentTerms2A.GetBPMBindingString(masterTable);
        txtQualityBasis2A_OtherDesc.XDataBind = txtQualityBasis2A_OtherDesc.GetBPMBindingString(masterTable);//品質依據-其他
        rblIsSetLiquidatedDamages.XDataBind = rblIsSetLiquidatedDamages.GetBPMBindingString(masterTable);//是否需設定逾期違約金(Y/N)
        txtOtherDesc2A.XDataBind = txtOtherDesc2A.GetBPMBindingString(masterTable);//其他說明事項
        rblIsProductOriginalFactoryOrMfr.HiddenExpress = string.Format("javascript('IsProductOriginalFactoryOrMfrValueChange',{0})", rblIsProductOriginalFactoryOrMfr.XDataBind);
        //（2 + B）區塊
        txtOwnerProjectName.XDataBind = txtOwnerProjectName.GetBPMBindingString(masterTable);
        txtOwnerProjectContent.XDataBind = txtOwnerProjectContent.GetBPMBindingString(masterTable);
        txtSupAgreedItems.XDataBind = txtSupAgreedItems.GetBPMBindingString(masterTable);
        //（2 + C）區塊
        rblTypeId2C.XDataBind = rblTypeId2C.GetBPMBindingString(masterTable);//類型
        hidType2C.XDataBind = hidType2C.GetBPMBindingString(masterTable);
        rblNonOrderTypeId.XDataBind = rblNonOrderTypeId.GetBPMBindingString(masterTable);//內部顧問 、產學合作、其他
        hidNonOrderType.XDataBind = hidNonOrderType.GetBPMBindingString(masterTable);
        txtNonOrder_OtherDesc.XDataBind = txtNonOrder_OtherDesc.GetBPMBindingString(masterTable);
        txtOurOrderContent.XDataBind = txtOurOrderContent.GetBPMBindingString(masterTable);
        txtInternalConsMatters.XDataBind = txtInternalConsMatters.GetBPMBindingString(masterTable);
        txtInternalConsFee.XDataBind = txtInternalConsFee.GetBPMBindingString(masterTable);
        txtInternalConsPaymentTerms.XDataBind = txtInternalConsPaymentTerms.GetBPMBindingString(masterTable);
        //dtpInternalConsStartDate.XDataBind = dtpInternalConsStartDate.GetBPMBindingString(masterTable);//期間起
        //dtpInternalConsEndDate.XDataBind = dtpInternalConsEndDate.GetBPMBindingString(masterTable);//期間迄
        txtInternalConsStartDate.XDataBind = txtInternalConsStartDate.GetBPMBindingString(masterTable);//期間起
        txtInternalConsEndDate.XDataBind = txtInternalConsEndDate.GetBPMBindingString(masterTable);//期間迄
        txtIndustryUnivCoopProjectName.XDataBind = txtIndustryUnivCoopProjectName.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopTotalCost.XDataBind = txtIndustryUnivCoopTotalCost.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopPaymentTerms.XDataBind = txtIndustryUnivCoopPaymentTerms.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopStartDate.XDataBind = txtIndustryUnivCoopStartDate.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopEndDate.XDataBind = txtIndustryUnivCoopEndDate.GetBPMBindingString(masterTable);
        rblIndustryUnivCoopIPRId.XDataBind = rblIndustryUnivCoopIPRId.GetBPMBindingString(masterTable);//成果的智財權
        hidIndustryUnivCoopIPRType.XDataBind = hidIndustryUnivCoopIPRType.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopIPR_OtherDesc.XDataBind = txtIndustryUnivCoopIPR_OtherDesc.GetBPMBindingString(masterTable);
        txtOtherContent.XDataBind = txtOtherContent.GetBPMBindingString(masterTable);
        txtOtherDesc2C.XDataBind = txtOtherDesc2C.GetBPMBindingString(masterTable);

        hidType2C.HiddenExpress = string.Format("javascript('TypeId2CValueChange',{0})", rblTypeId2C.XDataBind);
        hidNonOrderType.HiddenExpress = string.Format("javascript('NonOrderTypeIdValueChange',{0})", rblNonOrderTypeId.XDataBind);
        hidIndustryUnivCoopIPRType.HiddenExpress = string.Format("javascript('IndustryUnivCoopIPRIdValueChange',{0})", rblIndustryUnivCoopIPRId.XDataBind);

        //（3 + D）區塊
        rblLeaseSubjectMatterId.XDataBind = rblLeaseSubjectMatterId.GetBPMBindingString(masterTable);
        hidLeaseSubjectMatter.XDataBind = hidLeaseSubjectMatter.GetBPMBindingString(masterTable);
        txtLeaseSubjectMatterAddress.XDataBind = txtLeaseSubjectMatterAddress.GetBPMBindingString(masterTable);
        txtLeaseSubjectMatter_OtherDesc.XDataBind = txtLeaseSubjectMatter_OtherDesc.GetBPMBindingString(masterTable);
        rblLeasePurposeId.XDataBind = rblLeasePurposeId.GetBPMBindingString(masterTable);
        hidLeasePurpose.XDataBind = hidLeasePurpose.GetBPMBindingString(masterTable);
        txtLeasePurpose_OtherDesc.XDataBind = txtLeasePurpose_OtherDesc.GetBPMBindingString(masterTable);
        txtMonthlyRent.XDataBind = txtMonthlyRent.GetBPMBindingString(masterTable);
        txtMonthlyRentTotalRent.XDataBind = txtMonthlyRentTotalRent.GetBPMBindingString(masterTable);
        txtDeposit.XDataBind = txtDeposit.GetBPMBindingString(masterTable);//押金
        txtOtherFee.XDataBind = txtOtherFee.GetBPMBindingString(masterTable);//物業、管理等其他費用
        txtLeaseStartDate.XDataBind = txtLeaseStartDate.GetBPMBindingString(masterTable);
        //txtLeaseEndDate.XDataBind = txtLeaseEndDate.GetBPMBindingString(masterTable);//20240524移除
        txtOtherDesc3D.XDataBind = txtOtherDesc3D.GetBPMBindingString(masterTable);

        hidLeasePurpose.HiddenExpress = string.Format("javascript('LeasePurposeIdValueChange',{0})", rblLeasePurposeId.XDataBind);//不動產承租目的
        hidLeaseSubjectMatter.HiddenExpress = string.Format("javascript('LeaseSubjectMatterIdValueChange',{0})", rblLeaseSubjectMatterId.XDataBind);//租賃標的物


        //（4 + E）區塊
        rblTypeId4E.XDataBind = rblTypeId4E.GetBPMBindingString(masterTable);
        hidType4E.XDataBind = hidType4E.GetBPMBindingString(masterTable);
        txtCreditBankLineofCredit.XDataBind = txtCreditBankLineofCredit.GetBPMBindingString(masterTable);
        txtCreditBankStartDate.XDataBind = txtCreditBankStartDate.GetBPMBindingString(masterTable);
        txtCreditBankEndDate.XDataBind = txtCreditBankEndDate.GetBPMBindingString(masterTable);
        chkCreditBankGuarId.XDataBind = chkCreditBankGuarId.GetBPMBindingString(masterTable);//銀行 授信銀行擔保、連帶保證人、本票、無、其他
        txtCreditBankGuar_JointGuarantor.XDataBind = txtCreditBankGuar_JointGuarantor.GetBPMBindingString(masterTable);
        txtCreditBankGuar_OtherDesc.XDataBind = txtCreditBankGuar_OtherDesc.GetBPMBindingString(masterTable);
        hidCreditBankGuar.XDataBind = hidCreditBankGuar.GetBPMBindingString(masterTable);
        txtNonAccreditedBankDesc.XDataBind = txtNonAccreditedBankDesc.GetBPMBindingString(masterTable);
        txtInvestmentRelatedDesc.XDataBind = txtInvestmentRelatedDesc.GetBPMBindingString(masterTable);
        rblIsApplyEndGuaranteeAmount.XDataBind = rblIsApplyEndGuaranteeAmount.GetBPMBindingString(masterTable);
        txtOtherDesc4E.XDataBind = txtOtherDesc4E.GetBPMBindingString(masterTable);

        hidType4E.HiddenExpress = string.Format("javascript('TypeId4EValueChange',{0})", rblTypeId4E.XDataBind);
        hidCreditBankGuar.HiddenExpress = string.Format("javascript('CreditBankGuarIdValueChange',{0})", chkCreditBankGuarId.XDataBind);
        //（5 + A）區塊
        rblTransPatternId5A.XDataBind = rblTransPatternId5A.GetBPMBindingString(masterTable);
        hidTransPattern5A.XDataBind = hidTransPattern5A.GetBPMBindingString(masterTable);
        txtTransPattern5A_OtherDesc.XDataBind = txtTransPattern5A_OtherDesc.GetBPMBindingString(masterTable);
        chkAccessTypeId.XDataBind = chkAccessTypeId.GetBPMBindingString(masterTable);
        hidAccessType.XDataBind = hidAccessType.GetBPMBindingString(masterTable);
        txtChannelExtraction.XDataBind = txtChannelExtraction.GetBPMBindingString(masterTable);//通路抽成
        rblOurInvoiceObjectId.XDataBind = rblOurInvoiceObjectId.GetBPMBindingString(masterTable);//我方發票開立對象
        txtOurInvoiceObject_OtherDesc.XDataBind = txtOurInvoiceObject_OtherDesc.GetBPMBindingString(masterTable);
        txtPaymentTerms5A.XDataBind = txtPaymentTerms5A.GetBPMBindingString(masterTable);
        rblIsSetLimitofOurTotalLiability5A.XDataBind = rblIsSetLimitofOurTotalLiability5A.GetBPMBindingString(masterTable);//是否設定我方總賠償責任上限
        txtLimitofOurTotalLiabilityDesc5A.XDataBind = txtLimitofOurTotalLiabilityDesc5A.GetBPMBindingString(masterTable);
        txtProductsOnTheShelves.XDataBind = txtProductsOnTheShelves.GetBPMBindingString(masterTable);
        txtOtherDesc5A.XDataBind = txtOtherDesc5A.GetBPMBindingString(masterTable);

        hidTransPattern5A.HiddenExpress = string.Format("javascript('TransPatternId5AValueChange',{0})", rblTransPatternId5A.XDataBind);
        hidAccessType.HiddenExpress = string.Format("javascript('AccessTypeIdValueChange',{0})", chkAccessTypeId.XDataBind);
        hidOurInvoiceObject.HiddenExpress = string.Format("javascript('OurInvoiceObjectIdValueChange',{0})", rblOurInvoiceObjectId.XDataBind);
        rblIsSetLimitofOurTotalLiability5A.HiddenExpress = string.Format("javascript('IsSetLimitofOurTotalLiability5AValueChange',{0})", rblIsSetLimitofOurTotalLiability5A.XDataBind);
        //（1~6 + k）區塊
        txtExpectedCooperationContent.XDataBind = txtExpectedCooperationContent.GetBPMBindingString(masterTable);
        txtOurInfo.XDataBind = txtOurInfo.GetBPMBindingString(masterTable);
        txtOtherPartyInfo.XDataBind = txtOtherPartyInfo.GetBPMBindingString(masterTable);
        rblIsProvidedToThirdParty.XDataBind = rblIsProvidedToThirdParty.GetBPMBindingString(masterTable);
        txtProvidedToThirdParty.XDataBind = txtProvidedToThirdParty.GetBPMBindingString(masterTable);
        txtConfidentialityPeriodStartDate.XDataBind = txtConfidentialityPeriodStartDate.GetBPMBindingString(masterTable);
        //txtConfidentialityPeriodEndDate.XDataBind = txtConfidentialityPeriodEndDate.GetBPMBindingString(masterTable);//20240524移除
        txtOtherDescK.XDataBind = txtOtherDescK.GetBPMBindingString(masterTable);
        rblIsProvidedToThirdParty.HiddenExpress = string.Format("javascript('IsProvidedToThirdPartyValueChange',{0})", rblIsProvidedToThirdParty.XDataBind);

        //（任何不在上開組合的情況）區塊
        txtBackgroundFactDesc.XDataBind = txtBackgroundFactDesc.GetBPMBindingString(masterTable);
        txtTwowayCooperationModel.XDataBind = txtTwowayCooperationModel.GetBPMBindingString(masterTable);
        txtPaymentTerms.XDataBind = txtPaymentTerms.GetBPMBindingString(masterTable);
        txtOtherDesc.XDataBind = txtOtherDesc.GetBPMBindingString(masterTable);

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        txtOtherSideCompilation.XDataBind = txtOtherSideCompilation.GetBPMBindingString(d1Table);
        txtOtherSideFullName.XDataBind = txtOtherSideFullName.GetBPMBindingString(d1Table);

        #endregion

        #region 多國語處理
        InitializeLang();
        lbl_1bremind.Text = PageLangs.Get("EForm106_remind", "*提醒向財務申請背書保證額度:");
        lblFilerNo.Text= PageLangs.Get("EForm106_lblFilerNo", "立案人:");
        lblTitl1_1B.Text= PageLangs.Get("EForm106_lblTitl1", "每");
        lblTitl2_1B.Text= PageLangs.Get("EForm106_DAY", "日");
        lblTitl3_1B.Text= PageLangs.Get("EForm106_lblTitl3_1B", "累計上限");
        lblTitl4_1B.Text= PageLangs.Get("EForm106_lblTitl4by", "以");
        lblTitl5_1B.Text= PageLangs.Get("EForm106_lblTitl5upper", "為上限");
        lblTitl6_1A.Text= PageLangs.Get("EForm106_lblTitl4by", "以");
        lblTitl7_1A.Text= PageLangs.Get("EForm106_lblTitl5upper", "為上限");
        lblUploadQuotation_1A.Text= PageLangs.Get("EForm106_UploadQuotationOrders", "（上傳報價單和訂單）");
        lblTitl8_1C.Text= PageLangs.Get("EForm106_lblTitl4by", "以");
        lblTitl9_1C.Text= PageLangs.Get("EForm106_lblTitl5upper", "為上限");
        lblTitl10_2A.Text= PageLangs.Get("EForm106_daily", "每日");
        lblTitl11_2A.Text= PageLangs.Get("EForm106_lblProductOriginalFactoryOrMfr", "原廠/製造商");

        XLabel16.Text= PageLangs.Get("EForm106_Exclusive", "獨家");
        XLabel17.Text= PageLangs.Get("EForm106_IsCAOCP", "我方可否經營競爭性商品");
        XLabel19.Text= PageLangs.Get("EForm106_CommAgencyTaxComm", "「未稅」佣金=客戶");
        XLabel23.Text= PageLangs.Get("EForm106_OrderAmount", "訂單金額 X");
        XLabel22.Text= PageLangs.Get("EForm106_PaymentTerms", "付款條件");
        XLabel21.Text= PageLangs.Get("EForm106_CommAgencyEffect", "如對方隱匿客戶訂單，效果");
        XLabel11.Text= PageLangs.Get("EForm106_AuthorizedArea", "授權區域");
        XLabel15.Text= PageLangs.Get("EForm106_AuthorizedArea", "授權區域");

        XLabel26.Text= PageLangs.Get("Form106_DeliveryDate", "交期");
        XLabel27.Text= PageLangs.Get("Price", "價格");
        XLabel28.Text= PageLangs.Get("Form106_InternalConsMatters", "顧問事項");
        XLabel29.Text= PageLangs.Get("Form106_InternalConsFee", "顧問費");
        XLabel31.Text= PageLangs.Get("EForm106_PaymentTerms", "付款條件");
        XLabel32.Text= PageLangs.Get("EForm106_InternalConsStartDate", "期間，起");
        XLabel33.Text= PageLangs.Get("EForm106_ENDDate", "，迄");
        XLabel10.Text= PageLangs.Get("EForm106_PlanName", "計畫名稱");
        XLabel37.Text= PageLangs.Get("EForm106_IndustryUnivCoopTotalCost", "「含稅」總費用");
        XLabel39.Text= PageLangs.Get("EForm106_PaymentTerms", "付款條件");
        XLabel40.Text= PageLangs.Get("EForm106_InternalConsStartDate", "期間，起");
        XLabel41.Text= PageLangs.Get("EForm106_ENDDate", "，迄");
        XLabel42.Text= PageLangs.Get("EForm106_IndustryUnivCoopIPRType", "成果的智財權");
        XLabel45.Text= PageLangs.Get("EForm106_ICreditBankLineofCredit", "授信額度");
        XLabel34.Text= PageLangs.Get("EForm106_CreditBankStartDate", "授信期間，起");
        XLabel36.Text= PageLangs.Get("EForm106_ENDDate", "，迄");
        XLabel43.Text= PageLangs.Get("EForm106_Guar", "擔保");
        XLabel46.Text= PageLangs.Get("EForm106_Upload5a", "(上傳原約)");
        lblTitl11_5A.Text= PageLangs.Get("EForm106_lblTitl4by", "以");
        lblTitl12_5A.Text= PageLangs.Get("EForm106_lblTitl5upper", "為上限");
        lblUpload1_2A.Text= PageLangs.Get("EForm106_lblUpload1_2A", "(上傳客戶名單)");
        lblUpload2_2A.Text= PageLangs.Get("EForm106_lblUpload1_2A", "(上傳客戶名單)");

        //1B
        XLabel3.Text= PageLangs.Get("EForm106_lblDate1b1", "開工日");
        XLabel2.Text= PageLangs.Get("EForm106_lblDate1b2", "完工日");
        XLabel4.Text= PageLangs.Get("EForm106_lblDate1b3", "試車期");
        XLabel5.Text= PageLangs.Get("EForm106_lblDate1b4", "預計驗收通過日");
        XLabel56.Text= PageLangs.Get("EForm106_lblXLabel56", "，方式");
        XLabel57.Text= PageLangs.Get("EForm106_lblXLabel56", "，方式");

        //1C我方工作內容
        XLabel38.Text= PageLangs.Get("EForm106_lblOurWorkContent1_1C", "(案場全名");
        XLabel48.Text= PageLangs.Get("EForm106_lblOurWorkContent2_1C", "(設備名稱");
        XLabel1.Text= PageLangs.Get("EForm106_lblOurWorkContent3_1C", "(容量");
        XLabel30.Text= PageLangs.Get("EForm106_lblOurWorkContent4_1C", "廠址");
        XLabel35.Text= PageLangs.Get("EForm106_lblOurWorkContent5_1C", "(對應處理廠");

        #endregion


        Bind(srv);

        if (Request["did"] != null)//草稿
        {
            hfTempDataDid.Value = Request["did"].ToString();
            //div_ContractTarget.Style["display"] = "block";

        }


        var code = CaseNumber;
        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        var url = preSiteURL + "/TopcoContract2/post.Gate.wgx?plugin=Topco.Contract.ContractEdit, Topco.Contract&cocode=A&qsCocode=" + cocode + "&qsCode=" + code;
        CaseNumber.HRef = url;

        //XTextBox1.Text = cocodeName;
        lblCoCodeName.Text = cocodeName;

        //改到JS
        ////原先啟單不顯示會簽，其他關卡不顯示會簽
        //ucSelectCoSign.Visible = false; //關卡A-會簽
        //ucSelectCoSign.ReadOnly = false;


        if (bpStation.Equals("B"))
        {
            atcLegalEmpNo.Visible = true;
            Legal_div.Visible = true;
        }
        else
        {
            atcLegalEmpNo.Visible = false;
            Legal_div.Visible = false;
            //txtContractUseTimes.Text = ContractUseTimes;
        }

        if (bpStation.Equals("") && Request["tid"] == null)//新發單並且非退件
        {

            var extnoVal = srv.GetExtNo(LoginUser.UserID,LoginUser.CoCode);
            txtSalesmanExtNo.Text = extnoVal;

            //需求區塊
            atcContractCode.Visible = true;
            rblContractRequirementId.Enabled = true;
            //ucSelectCoSign.Visible = false;
            //ucSelectCoSign.ReadOnly = false;


            if (Request["tid"] != null) // 發單人退件要在bpstation=空的地方
            {
                //ucSelectCoSign.Visible = true;

                //新增=>被退件申請人開啟重送時顯示單號CaseNumber、隱藏下拉選項
                var ContractRequirementId = formData.FRM106.ContractRequirementId;
                var ContractUseTimes = formData.FRM106.ContractUseTimes;
                if (ContractRequirementId != null && ContractRequirementId == "2")
                {
                    //atcContractCode.Visible = false;
                    rblContractRequirementId.Enabled = false;
                    atcFilerNo.Enabled = false;
                    CaseNumber.Visible = true;
                    lblContractUseTimes.Visible = true;

                }
                if (ContractRequirementId == "3" || ContractRequirementId == "1")
                {
                    atcContractCode.Visible = false;
                    rblContractRequirementId.Enabled = false;
                    atcFilerNo.Enabled = false;
                    //CaseNumber.Visible = false;
                    lblContractUseTimes.Visible = true;
                    lblFilerNo.Visible = false;
                    atcFilerNo.Visible = false;



                }


            }

            lblSalesmanEmpName.Visible = false;
            lblSalesmanEmpNo_Left.Visible = false;
            lblSalesmanEmpNo.Visible = false;
            lblSalesmanEmpNo_Right.Visible = false;

        }
        else
        {
            //簽核中
            //if (Request["tid"] != null)
            //{
            //    ucSelectCoSign.Visible = true;
            //    ucSelectCoSign.ReadOnly = true;
            //}
            //if (tid == "") { 
            //ucSelectCoSign.Visible = false;
            //    ucSelectCoSign.ReadOnly = false;
            //}


            atcSalesman.Enabled = false;//負責業務非發單不可選
            atcSalesman.Visible = false;//負責業務非發單不可見

            lblSalesmanEmpName.XDataBind = lblSalesmanEmpName.GetBPMBindingString(masterTable);
            lblSalesmanEmpNo.XDataBind = lblSalesmanEmpNo.GetBPMBindingString(masterTable);
            lblSalesmanEmpName.Visible = true;
            lblSalesmanEmpNo_Left.Visible = true;
            lblSalesmanEmpNo.Visible = true;
            lblSalesmanEmpNo_Right.Visible = true;



            //var formData = GetFormData<Form106Data>();
            var ContractRequirementId = formData.FRM106.ContractRequirementId;
            var ContractUseTimes = formData.FRM106.ContractUseTimes;
            if (ContractRequirementId != null && ContractRequirementId == "2")
            {
                atcContractCode.Visible = false;
                rblContractRequirementId.Enabled = false;
                atcFilerNo.Enabled = false;
                // CaseNumber.Visible = true;
                lblContractUseTimes.Visible = true;

                PageInit(srv);
            }
            if (ContractRequirementId == "3" || ContractRequirementId == "1")
            {
                atcContractCode.Visible = false;
                rblContractRequirementId.Enabled = false;
                atcFilerNo.Enabled = false;
                //CaseNumber.Visible = false;
                lblContractUseTimes.Visible = true;
                lblFilerNo.Visible = false;
                atcFilerNo.Visible = false;
                PageInit(srv);
                if (Request["tid"] != null) // 退件
                {
                    //uceFormFileUpload.ReadOnly = false; //1208新增
                    // 在相關的代碼文件中，找到該使用者控制項
                    //uceFormFileUpload.IsShowUploader = false; //1211新增

                    hfDataTid.Value = Request["tid"].ToString();
                    // 如果選1、3 被退回申請人、會簽、關卡b=>刪除合約
                    if (bpStation.Equals("B") || bpStation.Equals("A") || bpStation.Equals(""))
                    {
                        //202310/30規格移除[刪除合約]
                        //var deletedId = srv.DELETE_CONTRACTCONTRACT(formData, LoginUser);

                        //// 检查返回的值是否有效
                        //if (deletedId != 0)
                        //{
                        //    // 可以进行转换
                        //    decimal lastDeletedId = Convert.ToDecimal(deletedId);
                        //    // 其他操作...
                        //}
                        //else
                        //{
                        //    // 处理无效的返回值
                        //}
                    }
                }

            }

        }

    }


    protected void PageInit(FRM106Service srv)
    {
        //顯示既有合約代入內容
        var formData = GetFormData<Form106Data>();
        var cocode = formData.FRM106.CoCode;
        var CaseNumberValue = formData.FRM106.ContractCode;
        CaseNumber.InnerText = CaseNumberValue;
        hfContractCode.Value = CaseNumberValue;

        var ContractName = formData.FRM106.ContractName;
        txtContractName.Text = ContractName;
        var FolioVal = formData.APP_EFORM_COMMON.Folio;
        hfFolio.Value = FolioVal;


    }


    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM106Service srv)
    {
        //法務承辦
        atcLegalEmpNo.DataSource = srv.GetLegal();
        atcLegalEmpNo.DataBind();//沒有sql，邏輯法務承辦人員的資料來源：崇越(A)法務室(部門代號00192)的所有在職同仁
        //負責業務
        atcSalesman.DataSource = srv.GetSalesmanEmpNo(LoginUser.UserID, LoginUser.CoCode);
        atcSalesman.DataBind();
        //立案人
        atcFilerNo.DataSource = srv.GetFiler(LoginUser.UserID, LoginUser.CoCode);
        atcFilerNo.DataBind();

    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //文件
        foreach (ListItem listItem in rblContractTypeId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ContractTypeId_{0}", listItem.Value), listItem.Text);
        }
        //需求
        foreach (ListItem listItem in rblContractRequirementId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ContractRequirementId_{0}", listItem.Value), listItem.Text);
        }
        //對方身分
        foreach (ListItem listItem in rblOurSideIdentityId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurSideIdentityId_{0}", listItem.Value), listItem.Text);
        }
        //標的
        foreach (ListItem listItem in rblContractTargetId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ContractTargetId_{0}", listItem.Value), listItem.Text);
        }

        foreach (ListItem listItem in chkOurSideItemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurSideItemId_{0}", listItem.Value), listItem.Text);
        }
        //1A
        foreach (ListItem listItem in rblTransPatternId1A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_TransPatternId1A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblDeliveryDateAndPriceId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_DeliveryDateAndPriceId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkOurResponsibilitiesId1A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurResponsibilitiesId1A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkQualityBasisId1A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_QualityBasisId1A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsHasCustomerUsePeriod.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsHasCustomerUsePeriod_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSetLimitofOurTotalLiability1A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSetLimitofOurTotalLiability1A_{0}", listItem.Value), listItem.Text);
        }

        //1B
        foreach (ListItem listItem in chkOurResponsibilitiesId1B.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurResponsibilitiesId1B_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblPricingModelId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_PricingModelId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsHasOwnerPaymentItem.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsHasOwnerPaymentItem_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsOwnerPaymentItemNotedInTheQuotation.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsOwnerPaymentItemNotedInTheQuotation_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkPerfBondId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_PerfBondId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkPerfBondProjectPeriod.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_PerfBondProjectPeriod_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkPerfBondWarranty.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_PerfBondWarranty_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsAgreeLiquidatedDamages.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsAgreeLiquidatedDamages_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSetLimitofOurTotalLiability1B.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSetLimitofOurTotalLiability1B_{0}", listItem.Value), listItem.Text);
        }
        //1C
        foreach (ListItem listItem in rblOurWorkContentId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurWorkContentId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSetLimitofOurTotalLiability1C.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSetLimitofOurTotalLiability1C_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsJointBiddingOrContracting.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_EForm106_rbl_{0}", listItem.Value), listItem.Text);
        }

        //2a
        foreach (ListItem listItem in rblProcurementOrOEMDeliveryDateId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ProcurementOrOEMDeliveryDateId_{0}", listItem.Value), listItem.Text);
        }
        //2A交易態樣
        foreach (ListItem listItem in rblTransPatternId2A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_TransPatternId2A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkQualityBasis2AId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_QualityBasis2AId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkSpotDistributionAuthAreaId.Items)//授權區域
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_SpotDistributionAuthAreaId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSpotDistributionExclusive.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSpotDistributionExclusive_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblSpotDistributionExclusiveItemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_SpotDistributionExclusiveItemId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSpotDistributionOperateCompetProd.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSpotDistributionOperateCompetProd_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkCommAgencyAuthorizedAreaId.Items)//授權區域
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_SpotDistributionAuthAreaId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsCommAgencyExclusive.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsCommAgencyExclusive_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsCommAgencyOperateCompetitiveProd.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_rbl_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblCommAgencyTaxCommId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_rblCommAgencyTaxCommId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblCommAgencyPaymentTermId2A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_CommAgencyPaymentTermId2A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblProcurementOrOEMDeliveryDateId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ProcurementOrOEMDeliveryDateId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblProcurementOrOEMPriceItemId.Items)//價格
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_ProcurementOrOEMPriceItemId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkOtherSideResponsibilitiesId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OtherSideResponsibilitiesId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSetLiquidatedDamages.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_rbl_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblCommAgencyExclusiveItemId.Items)//獨家
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_SpotDistributionExclusiveItemId_{0}", listItem.Value), listItem.Text);
        }
        //2C
        foreach (ListItem listItem in rblTypeId2C.Items)//我方接單後的發包
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_TypeId2C_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblNonOrderTypeId.Items)//內部顧問
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_NonOrderTypeId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIndustryUnivCoopIPRId.Items)//成果的智財權
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IndustryUnivCoopIPRId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblLeaseSubjectMatterId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_LeaseSubjectMatterId_{0}", listItem.Value), listItem.Text);
        }
        //3D
        foreach (ListItem listItem in rblLeaseSubjectMatterId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_LeaseSubjectMatterId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblLeasePurposeId.Items)//不動產承租目的
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_LeasePurposeId_{0}", listItem.Value), listItem.Text);
        }

        //4e
        foreach (ListItem listItem in rblTypeId4E.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_TypeId4E_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkCreditBankGuarId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_CreditBankGuarId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsApplyEndGuaranteeAmount.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsApplyEnd_{0}", listItem.Value), listItem.Text);
        }
        //5A
        foreach (ListItem listItem in rblTransPatternId5A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_TransPatternId5A_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkAccessTypeId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_AccessTypeId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblOurInvoiceObjectId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_OurInvoiceObjectId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsSetLimitofOurTotalLiability5A.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_IsSetLimitofOurTotalLiability5A_{0}", listItem.Value), listItem.Text);
        }
        //16K
        foreach (ListItem listItem in rblIsProvidedToThirdParty.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_rbl_{0}", listItem.Value), listItem.Text);
        }
        //EX
        foreach (ListItem listItem in chkQualityBasis2AId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_Require_{0}", listItem.Value), listItem.Text);
        }
        chkQualityBasis2AId.Text = PageLangs.Get("EForm106_Require", "品質依據");

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_106", "合約撰擬及審閱單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform106.js?20240612001"></script>

    <style>
        .XLabel46Style {
            margin-left: 90px;
            margin-top: -88px;
 
        }

        .divFilerNoStyle { /*立案人div*/
            margin-left: 316px;
            margin-top: 10px;
        }
        .CaseNumberstyle { /*案號*/
            margin-left: 100px;
            margin-top: 22px;
        }
        .lblContractUseTimestyle { /*次數*/
            margin-left: 97px;
            margin-top: -45px;
   
        }
        .txtOurSideItemStyle { /*關企共簽text*/
            margin-left: 170px;
            margin-top: -58px;
        }
        .txtStyle { /*標的使用text*/
            margin-left: 130px;
            padding: 0px;
        }
        .yz-xform-field-cnt .yz-xform-field-wrap {
            font-size: 16px;
            padding: 1px; /*textbox的高度*/
            background-color: #fff0;
        }

        /*交期、價格字體[上傳報價單] [上傳訂單(OPTIONAL)]*/
        .yz-xform-field-ele { 
             display: block;
             width: 100%;
             text-align: left;
             vertical-align: middle;
             font-size: 15px; /*只有變更這項*/
             padding: 0 0;
         }
        .txtOurSideIdentityStyle { /*對方身分使用text*/
            margin-left: 90px;
            /*margin-bottom: 6px;*/
            margin-top: 120px;
            
        }
        .col-5 {
            min-height: 0px;
            padding-right: 0px;
            padding-left: 0px;
        }
        .col-7 {
            min-height: 0px;
            padding-right: 0px;
            padding-left: 0px;
        }
        .txteliveryDateAndPriceExStyle { /*1A未稅金額text*/
            margin-left: 55px;
            padding: 0px;
            width: 10px;
        }
        .txtDeliveryDateAndPrice_OtherDescStyle {
            margin-left: 130px;
            margin-bottom: 4px;

        }
        
        .txtOurResponsibilities1A_OtherDescStyle {
            margin-left: 76px;
            margin-bottom: -72px;
        }
        .dtpOurResponsibilitiesStartDate1A {
            margin-left: 125px;
            margin-bottom: -20px;
        }
        .XLabel521a1styl {
           margin-left: 78px;
            margin-bottom: -20px;
        }
        .dtpdash1a1styl {
            /*margin-left: 227px;*/
            margin-left: 240px; /*textbox使用*/
            margin-bottom: -20px;
        }
        .dtpOurResponsibilitiesEndDate1A {
            /*margin-left: 236px;*/
            margin-left: 290px;  /*textbox使用*/
            margin-bottom: -20px;
        }
        .txtOurResponsibilitiesStartDate1BStyle { 
            margin-left: 551px;
            margin-top: 28px;
        }
        .dtpdash1bStyle { 
            margin-left: 651px;
            margin-top: 28px;
        }
        .txtOurResponsibilitiesEndDate1B_Style { 
            margin-left: 700px;
            margin-top: 28px;
        }
        .txtPerfBondProjectPeriodQuotaStyle { /*1B履約擔保工程期間額度text*/
            /*padding: 0px 0px 0px 3px;*/
            margin-left: 153px;
            margin-top: 4px;

        }
        .lblPerfBondProjectPeriodQuotaStyle { /*1B履約擔保工程期間方式label*/
            margin-left: 250px;
            margin-top: 4px;

            width: 55px;
        }
        .txtPerfBondWarrantyQuotaStyle { /*1B履約擔保固，額度text*/
            /*padding: 0px 0px 0px 3px;*/
            margin-left: 120px;
            margin-top: 26px;
            width: 3px;
        }
        .lblPerfBondWarrantyQuotaStyle { /*1B履約擔保保固，額度方式label*/
            margin-left: 230px;
            margin-top: 26px;

            width: 55px;
        }
        .chkPerfBondProjectPeriodIdStyle { /*1B履約擔保保固，額度方式label*/
            margin-left: 290px;
            margin-top: 4px;

            width: 55px;
        }
        .lblPerfBondProjectPeriod_OtherDescStyle { 
            margin-left: 525px;
            margin-top: 4px;

        }
        .txtPerfBond_OtherDescStyle {
            margin-left: 80px;
            margin-top: 53px;
        }
        .txtPerfBondWarranty_OtherDescStyle {
            margin-left: 520px;
            margin-top: 26px;
        }
        .chkPerfBondProjectPeriodStyle { /*1B履約擔保工程期間方式chk*/
            margin-right: 300px;
            margin-bottom: 30px;
        }
        .txtPerfBondProjectPeriod_OtherDescStyle { /*1B履約擔保工程期間方式其他text*/
            margin-left: 70px;
            margin-bottom: -4px;
            padding: 0px;
   
        }
        .chkPerfBondWarrantyIdStyle { /*1B履約擔保保固，chk*/
            margin-left: 268px;
            margin-top: 26px;
            width: 55px;
        }

        .XLabel50Style { /*2a現品經銷 付款條件 lbl*/
            margin-left: 126px;
            margin-top: 10px;
            padding: 0px;
            height: 22px;
        }
        .txtProcurementOrOEMDeliveryDateStyle { /*2a 採購代工交貨日text*/
            margin-left: 234px;
            margin-top: 36px;
            padding: 0px;
            height: 22px;
        }
        .txtProcurementOrOEMDeliveryDate_OtherDescStyle { /*2a 採購代工交期text*/
            margin-left: 100px;
            margin-top: 60px;
            padding: 0px;
            height: 22px;
        }
        .txtSpotDistributionY1Desc_Style { 
            margin-left: 305px;
            margin-top: 42px;
            padding: 0px;
            height: 22px;
        }
        .lblUpload1_2A_Style { 
            margin-left: 314px;
            margin-top: 66px;
            padding: 0px;
            height: 22px;
        }
        .Y1Desc_Style { 
            margin-left: 245px;
            margin-top: 67px;
            padding: 0px;
            height: 22px;
        }
        .txt2A_1DaysStyle { /*2a現品經銷 付款條件 天數text*/
            margin-left: 157px;
            margin-top: 10px;
            padding: 0px;
            height: 22px;
        }
        .XLabel51Style { /*2a現品經銷 付款條件 天lbl*/
            margin-left: 263px;
            margin-top: 10px;
            padding: 0px;
            height: 22px;
        }

        .XLabel53Style { /*2a現品經銷 付款條件 lbl*/
            margin-left: 126px;
            margin-top: 34px;
            padding: 0px;
            height: 22px;
        }
        .txt2A_2DaysStyle { /*2a現品經銷 付款條件 天數text*/
            margin-left: 157px;
            margin-top: 34px;
            padding: 0px;
            height: 22px;
        }
        .XLabel54Style { /*2a現品經銷 付款條件 天lbl*/
            margin-left: 263px;
            margin-top: 34px;
            padding: 0px;
            height: 22px;
        }
        .txt2A_3DaysStyle { /*2a現品經銷 付款條件 天數text*/
            margin-left: 157px;
            margin-top: 79px;
            padding: 0px;
            height: 22px;
        }
        .XLabel59Style { /*2a現品經銷 付款條件  後lbl*/
            margin-left: 263px;
            margin-top: 79px;
            padding: 0px;
            height: 22px;
        }

        .XLabel60Style { /*2a現品經銷 付款條件 天lbl*/
            margin-left: 405px;
            margin-top: 79px;
            padding: 0px;
            height: 22px;
        }
        .txt2A_3DayOtherDescsStyle { /*2a現品經銷 付款條件 其他text*/
            margin-left: 296px;
            margin-top: 79px;
            padding: 0px;
            height: 22px;
        }
        .txtOtherSide1style { /*2a-對方責任事項*/
            margin-left: -9px;
            margin-top: 70px;
            height: 22px;
            width:10px;
        }
        .txtOtherSide2style { /*2a-對方責任事項*/
            margin-left: -155px;
            margin-top: 47px;
            height: 22px;
        }
        .txtOtherDesc2a { /*2a-對方責任事項*/
            margin-left: -79px;
            margin-top: 96px;
            height: 22px;
        }
        .lblOtherSide1style { /*2a-對方責任事項*/
            margin-left: 0px;
            margin-top: 47px;
            height: 22px;
        }
        .lblOtherSide2style { /*2a-對方責任事項*/
            margin-left: -20px;
            margin-top: 69px;
            height: 22px;
        }
        .txtOurWorkContentStyle { /*1C我方工作內容使用text*/
            margin-left: 73px;
            margin-top: 115px;
            padding: 0px;
            height: 22px;
        }

        .txtOurWorkContentDeviceNameStyle { /*1C設備相關服務*/
            margin-left: 210px;
            /* margin-top: 1px;*/
            margin-bottom: 0px;
            padding: 0px;
            height: 22px;
        }
        .lblbrackets1Style { /*設備名稱括弧*/
            margin-left: 313px;
            margin-top: -1px;
            padding: 0px;
            height: 22px;
        }
        .lblXLabel48Style { /*設備名稱lbl*/
            margin-left: 138px;
            margin-top: -1px;
            padding: 0px;
            height: 22px;
        }
        .lblbrackets2Style { /*案場全名括弧*/
            margin-left: 324px;
            margin-top: 22px;
            padding: 0px;
            height: 22px;
        }
        .lblOurWorkContentCaseFullNameStyle { /*案場全名lbl*/
            margin-left: 151px;
            margin-top: 22px;
            padding: 0px;
            height: 22px;
        }
        .txtOurWorkContentCaseFullNameStyle { /*案場全名*/
            margin-left: 220px;
            margin-top: 23px;
            padding: 0px;
            height: 22px;
        }
        .txtOurWorkContentCapacityStyle { /*容量*/
            margin-left: 163px;
            margin-top: 45px;
            padding: 0px;
            height: 22px;
        }
        .lblOurWorkContentCapacityStyle {  /*容量lbl*/
            margin-left: 120px;
            margin-top: 45px;
            padding: 0px;
            height: 22px;
        }
        
        .txtOurWorkContentSiteStyle { /*場址*/
            margin-left: 310px;
            margin-top: 45px;
            padding: 0px;
            height: 22px;
        }
        .lblbrackets3Style { /*場址後面括弧*/
            margin-left: 410px;
            margin-top: 45px;
            padding: 0px;
            height: 22px;
        }
        .lblOurWorkContentSiteStyle { /*場址lbl*/
            margin-left: 271px;
            margin-top: 45px;
            padding: 0px;
            height: 22px;
        }
        .lblbrackets4Style { /*對應處理後面括弧*/
            margin-left: 320px;
            margin-top: 67px;
            padding: 0px;
            height: 22px;
        }
        .lblCorTreatmentPlantStyle { /*對應處理廠lbl*/
            margin-left: 120px;
            margin-top: 67px;
            padding: 0px;
            height: 22px;
        }
        .txtCorTreatmentPlantStyle { /*對應處理廠txt*/
            margin-left: 205px;
            margin-top: 67px;
            padding: 0px;
            height: 22px;
        }


        .txtLeaseSubjectMatterAddressStyle { /*3d租賃標的物：地址text*/
            border-width: 200px;
            margin-left: 190px;
            margin-bottom: 47px;
            padding: 0px;
            height: 25px;
            width: 200px;

        }
        .txtLeaseSubjectMatter_OtherDescStyle { /*3d其他text*/
            margin-left: 120px;
            margin-bottom: 8px;
            padding: 0px;
            height: 25px;
            width: 200px;
        }

        .txt4E_CreditBankGuarStyle { /*4e 擔保 連帶保證人 text*/
            margin-left: 175px;
            margin-top: 22px;
            padding: 0px;
            height: 22px;
        }
        .txt4E_OtherDescStyle { /*4e 擔保 其他 text*/
            margin-left: 175px;
            margin-top: 87px;
            padding: 0px;
            height: 22px;
        }
        .txtOurInvoiceObjectStyle { /*5a我方發票開立對象text*/
            margin-left: 296px;
            margin-bottom: 10px;
            padding: 0px;
            height: 25px;
        }

        .txtIndustryUnivCoopIPRStyle {
            margin-left: 160px;
            margin-bottom: 10px;
        }
        
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />

                    <!--法務主管顯示-->
                    <div class="row TBborder" id="Legal_div" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_LegalEmpNo", "法務承辦")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcLegalEmpNo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                        </div>

                        <div class="col-2 Title bg-gray">
                        </div>
                        <div class="col-4 ContentA AlignL">
                        </div>
                    </div>

                    <!--主要欄位-->
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm106_SalesmanEmpNo", "負責業務")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcSalesman" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec" OnClientSelectedValueChanged="atcSalesmanEmpNoOnChange">
                            </cc1:AutoComplete>
                            <aspxform:XLabel ID="lblSalesmanEmpName" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblSalesmanEmpNo_Left" runat="server" Text="("></aspxform:XLabel>
                            <aspxform:XLabel ID="lblSalesmanEmpNo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblSalesmanEmpNo_Right" runat="server" Text=")"></aspxform:XLabel>
                        </div>


                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_SalesmanExtNo", "系統自動帶出分機")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtSalesmanExtNo" runat="server" Style="width: 90px" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidSalesmanDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidSalesmanDeptABBV" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            
                        </div>
                    </div>
        
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <div>
                                <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm106_ContractRequirement", "需求")%>
                                <p style="color: #831E16"><%=PageLangs.Get("EForm106_UploadContractRequirement","(上傳審閱文件)") %></p>
                                </div>
                        </div>
                        <div class="col-10 ContenB">
                            <aspxform:XTextBox ID="hidContractRequirement" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblContractRequirementId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblContractRequirementId_1" type="radio" name="ContractRequirementIdOptions" Text="新約(審閱、撰寫)" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblContractRequirementId_3" type="radio" name="ContractRequirementIdOptions" Text="既有合約(續約、增補、終止)-不接續案號"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblContractRequirementId_2" type="radio" name="ContractRequirementIdOptions" Text="既有合約(續約、增補、終止)-接續前一案號"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            <aspxform:XLabel ID="XLabel46" runat="server" Text="(上傳原約)" CssClass="XLabel46Style top-0 start-0" style="color: #831E16"></aspxform:XLabel>
                       
                      
                                    
                                    <div class="row">
                                            <div class=" w-15" id="div_title1">
                                                <aspxform:XLabel ID="lblFilerNo" runat="server"  ></aspxform:XLabel>
                                            </div>
                                            <div class=" w-15" id="div_title2">
                                                <div class="DownText" >
                                                    <cc1:AutoComplete ID="atcFilerNo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec" 
                                        OnClientSelectedValueChanged="atcSelectEmpnoOnChange" style="text-align: right;">
                                    </cc1:AutoComplete>
                                    <input type="hidden" id="hfAcSelectEmpnoCacheName" runat="server" />
                                              
                                                </div>
                                            </div>
                                   <div class=" w-15" id="div_atcContractCode">
                                     <cc1:AutoComplete ID="atcContractCode" runat="server" ValueField="ContractCode" TextField="ContractCode" SearchField="ContractCode,ContractName" OnClientSelectedValueChanged="atcContractCodeOnChange">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="ContractCode" Title="案件編號" Width="100px" />
                                            <cc1:AutoCompleteColumn BaseFieldName="ContractName" Title="案件名稱" Width="100px" />
                                        </Columns>
                                    </cc1:AutoComplete>
                             <aspxform:XTextBox ID="hidSalesmanEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidSalesmanEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <div class="col-3">
                                                <div class="DownText">
                                                    <a href="url2" runat="server" id="CaseNumber" ></a>
                                    <aspxform:XLabel ID="lblContractUseTimes" runat="server"  Text="" style="color: red;"></aspxform:XLabel>

                                                </div>
                                            </div>
                    </div>
                        </div>

                    </div>


                    





                    <br />

                    <div class="row TBborder" rowspan="3">
                        <div class="col-2 Title bg-gray" colspan="3">
                            <%=PageLangs.Get("EForm106_Signatory", "簽約人")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <div class="col-1 Title bg-gray">
                                    <span class="font-red">*</span>
                                    <%=PageLangs.Get("EForm106_OUR", "我方")%>
                                </div>
                                <div class="col-3 ContentB BrText">
                                    <aspxform:XLabel ID="lblCoCodeName" runat="server" Enabled="false"></aspxform:XLabel>
                                    
                                </div>
                                <div class="col-8 ContentB BrText">
                                    <aspxform:XTextBox ID="hidOurSideItem" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XCheckBoxList ID="chkOurSideItemId" runat="server" RepeatDirection="Horizontal" class="form-check-input">
                                        <asp:ListItem Text="正確" Value="1" />
                                        <asp:ListItem Text="關企共簽" Value="2" />
                                    </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtOurSideItemDesc" runat="server" CssClass="txtOurSideItemStyle top-0 start-0 " Style="width: 90px; height: 25px" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </div>

                            </div>
                            <div class="col-12 tr-box">
                                <div class="col-1 Title bg-gray">
                                    <span class="font-red">*</span>
                                    <%=PageLangs.Get("EForm106_otherside", "對方")%>
                                </div>
                                <div class="col-11 ContentB BrText">
                                    <div class="col-12 tr-box">
                                        <div class="col-7 Title bg-gray">
                                            <%=PageLangs.Get("EForm106_Compilation", "統編/統一社會信用代碼/身分證")%>
                                        </div>
                                        <div class="col-5 Title bg-gray">
                                            <%=PageLangs.Get("EForm106_identity", "對方身分")%>
                                        </div>
                                    </div>

                                    <div class="col-12 tr-box">
                                        <div class="col-7 Border-bottom">
                                            <div class="DownText">
                                                <table class="table table-bordered" id="tableD1" runat="server">
                                                    <thead class="table-secondary">
                                                        <tr>
                                                            <th class="tg-0pky table-warning" style="padding: 10px"><%= PageLangs.Get("EForm106_DocSeq","序號") %></th>
                                                            <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm106_Compilation","統編/統一社會信用代碼 身分證") %></th>
                                                            <th class="tg-0pky table-danger"><%= PageLangs.Get("EFORM106_FullName","全名") %></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                            <td class="tg-0pky table-light" style="background-color: white">
                                                                <aspxform:XTextBox ID="txtOtherSideCompilation" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                                            </td>
                                                            <td class="tg-0pky table-light" style="background-color: white">
                                                                <aspxform:XTextBox ID="txtOtherSideFullName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                                            </td>


                                                            <td class="text-start" style="background-color: white">
                                                                <button class="btn btn-secondary" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("Delete", "刪除") %></button>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>

                                            </div>
                                        </div>


                                        <div class="col-5 Border-bottom">
                                            <div class="DownText">
                                                <aspxform:XTextBox ID="hidOurSideIdentity" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XRadioButtonList ID="rblOurSideIdentityId" runat="server" BorderColor="#DCDCDC" BorderWidth="1">
                                                    <asp:ListItem Value="1" id="rblOurSideIdentityId_1" type="radio" name="OurSideIdentityOptions" Text="客戶、業主、總包(我方收款)"></asp:ListItem>
                                                    <asp:ListItem Value="2" id="rblOurSideIdentityId_2" type="radio" name="OurSideIdentityOptions" Text="供應商、原廠、下包(我方付款)"></asp:ListItem>
                                                    <asp:ListItem Value="3" id="rblOurSideIdentityId_3" type="radio" name="OurSideIdentityOptions" Text="租賃權利人（房東、設備所有權人）"></asp:ListItem>
                                                    <asp:ListItem Value="4" id="rblOurSideIdentityId_4" type="radio" name="OurSideIdentityOptions" Text="銀行、投資相關"></asp:ListItem>
                                                    <asp:ListItem Value="5" id="rblOurSideIdentityId_5" type="radio" name="OurSideIdentityOptions" Text="通路商"></asp:ListItem>
                                                    <asp:ListItem Value="6" id="rblOurSideIdentityId_6" type="radio" name="OurSideIdentityOptions" Text="其他"></asp:ListItem>
                                                </aspxform:XRadioButtonList>
                                            </div>
                                            <aspxform:XTextBox ID="txtOurSideIdentity_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurSideIdentityStyle position-absolute top-0 start-0 " Style="display: block"></aspxform:XTextBox>
                                        </div>

                                    </div>

                                    <div class="col-12 ContentB BrText">
                                        <%=PageLangs.Get("EForm106_SelfIncrement", "（對方多人時，自增欄位）")%>
                                        <button class="btn btn-secondary text-start" runat="server" id="btnAdd" type="button" onclick="addD1Row();"><%= PageLangs.Get("eform194_AddedRevisions","新增") %></button>
                                    </div>



                                </div>


                            </div>
                        </div>
                    </div>


                    <h2></h2>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm106_ContractEffectiveDate", "合約生效日")%>
                        </div>
                        <div class="col-10 ContentB" id="divContractEffectiveDate">
                            <aspxform:XTextBox ID="txtContractEffectiveDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>
                    <h2></h2>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm106_ContractType", "文件")%>
                        </div>
                        <div class="col-10 ContentB" id="divContractTypeId">

                            <aspxform:XTextBox ID="hidContractType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblContractTypeId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="K" id="rblContractTypeId_1" type="radio" name="ContractTypeIdOptions" Text="保密合約"></asp:ListItem>
                                <asp:ListItem Value="NOTK" id="rblContractTypeId_2" type="radio" name="ContractTypeIdOptions" Text="非保密合約，請填寫完整正確合約名稱"></asp:ListItem>
                            </aspxform:XRadioButtonList>

                            <aspxform:XTextBox ID="txtContractName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                    </div>

                    <h2></h2>
                    

                    <div class="row TBborder" id="div_ContractTarget" runat="server" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm106_ContractTarget", "標的")%>
                        </div>
                        <div class="col-10 ContenB">

                            <aspxform:XRadioButtonList ID="rblContractTargetId" runat="server" RepeatDirection="Vertical">
                                <asp:ListItem Value="A" id="rblContractTargetId_1" type="radio" name="ContractTargetOptions" Text="產品、材料、設備"></asp:ListItem>
                                <asp:ListItem Value="B" id="rblContractTargetId_2" type="radio" name="ContractTargetOptions" Text="工程（包括拆分的材料包）"></asp:ListItem>
                                <asp:ListItem Value="C" id="rblContractTargetId_3" type="radio" name="ContractTargetOptions" Text="顧問、勞務（例如環評環測、物流倉儲、廢棄物清除、維護保養、產學合作等）"></asp:ListItem>
                                <asp:ListItem Value="D" id="rblContractTargetId_4" type="radio" name="ContractTargetOptions" Text="租賃建物、土地、設備等"></asp:ListItem>
                                <asp:ListItem Value="E" id="rblContractTargetId_5" type="radio" name="ContractTargetOptions" Text="銀行、投資相關"></asp:ListItem>
                                <asp:ListItem Value="F" id="rblContractTargetId_6" type="radio" name="ContractTargetOptions" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="hidContractTarget" runat="server" HiddenInput="true" Style="visibility: hidden;" CssClass="txtStyle position-absolute bottom-0 start-0 translate-middle-x"></aspxform:XTextBox>
                            <div class="row">
                                <div class="col-auto">
                                    <aspxform:XTextBox ID="txtContractTarget_OtherDesc" CssClass="txtStyle position-absolute bottom-0 start-0 translate-middle-x" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>

                                </div>
                            </div>
                        </div>

                    </div>

                    <h2></h2>

                    <h2 class="SubTitle" style="display: none;">名細區塊（1 + A）區塊 </h2>
                    <div class="table-responsive" id="div_1A" style="display: none;">
                        <!--名細區塊（1 + A）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_TransPattern", "交易態樣")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidTransPattern1A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblTransPatternId1A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblTransPatternId1A_1" type="radio" name="TransPatternId1AOptions" Text="現品銷售"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTransPatternId1A_2" type="radio" name="TransPatternId1AOptions" Text="寄售"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTransPatternId1A_3" type="radio" name="TransPatternId1AOptions" Text="代工"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblTransPatternId1A_4" type="radio" name="TransPatternId1AOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtTransPattern1A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProductName", "產品名（大類通稱，非料號）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductName1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_Supplier", "供應商")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtSupplier" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                         <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_DeliveryDateAndPrice", "交期、價格")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidDeliveryDateAndPrice" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblDeliveryDateAndPriceId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblDeliveryDateAndPriceId_1" type="radio" name="DeliveryDateAndPriceOptions" Text="長期合約，依各訂單"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblDeliveryDateAndPriceId_2" type="radio" name="DeliveryDateAndPriceOptions" Text="單次交易合約，交貨日"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblDeliveryDateAndPriceId_3" type="radio" name="DeliveryDateAndPriceOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                                <aspxform:XTextBox ID="txtDeliveryDateAndPriceDeliveryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Style="margin-top: 20px; height: 25px" />
                                <aspxform:XLabel ID="XLabel55" runat="server" Text="，未稅金額"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtDeliveryDateAndPriceExtaxPrice" BorderWidth="1" BorderColor="#DCDCDC" runat="server" Style="margin-top: 20px; height: 25px" CssClass="txteliveryDateAndPriceExStyle  bottom-0 start-0 translate-middle-x" />
                                <aspxform:XTextBox ID="txtDeliveryDateAndPrice_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server" Height="22px" CssClass="txtDeliveryDateAndPrice_OtherDescStyle position-absolute bottom-0 start-0 translate-middle-x" />
                                <aspxform:XLabel ID="lblUploadQuotation_1A" runat="server" Style="color: #831E16" Text="（上傳報價單和訂單）"></aspxform:XLabel>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_PaymentTerms", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_OurResponsibilities", "我方責任事項")%>
                            </div>
                            <div class="col-10 ContentB BrText AlignL">
                                <aspxform:XTextBox ID="hidOurResponsibilities1A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkOurResponsibilitiesId1A" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Text="交貨" Value="1" />
                                    <asp:ListItem Text="安裝" Value="2" />
                                    <asp:ListItem Text="保固" Value="3" />
                                    <asp:ListItem Text="其他" Value="4" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XLabel ID="XLabel52" runat=server text="起算點" Style="display: none; height: 25px" CssClass="XLabel521a1styl position-absolute top-2 start-0"></aspxform:XLabel>

                                <aspxform:XTextBox ID="txtOurResponsibilities1A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurResponsibilities1A_OtherDescStyle position-absolute top-2 start-0" Style="height: 20px"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtOurResponsibilitiesStartDate1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="dtpOurResponsibilitiesStartDate1A position-absolute top-2 start-0" Style="height: 25px"></aspxform:XTextBox>
                                <aspxform:XLabel ID="dtpdash1a1" runat=server text=",期間" Style="display: none; height: 25px" CssClass="dtpdash1a1styl position-absolute top-2 start-0"></aspxform:XLabel>
                            <aspxform:XTextBox ID="txtOurResponsibilitiesEndDate1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="dtpOurResponsibilitiesEndDate1A position-absolute top-2 start-0" Style="height: 25px"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_QualityBasis", "品質依據")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidQualityBasis1A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkQualityBasisId1A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="規格書" Value="1" />
                                    <asp:ListItem Text="訂單" Value="2" />
                                    <asp:ListItem Text="其他" Value="3" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtQualityBasis1A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="div_1AHasCustomer" style="display:none;">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsHasCustomerUsePeriod", "如為寄庫交易，客戶領用期限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsHasCustomerUsePeriod" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsHasCustomerUsePeriod_N" type="radio" name="IsHasCustomerUsePeriodOptions" Text="無"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsHasCustomerUsePeriod_Y" type="radio" name="IsHasCustomerUsePeriodOptions" Text="有，交貨後"></asp:ListItem>
                                    
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtCustomerUsePeriodAfterDeliveryDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_YNIsSetLimitofOurTotalLiability", "是否設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1A_N" type="radio" name="IsSetLimitofOurTotalLiability1AOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1A_Y" type="radio" name="IsSetLimitofOurTotalLiability1AOptions" Text="是"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl6_1A" runat="server"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl7_1A" runat="server"></aspxform:XLabel></br>
                            </div>

                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc1A" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                            </div>
                        </div>


                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（1 + B）區塊 </h2>
                    <div class="table-responsive" id="div_1B" style="display: block;">
                        <!--名細區塊（1 + B）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProjectName", "工程名稱")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProjectName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsJointBiddingOrContracting", "共同投標、聯合承攬")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsJointBiddingOrContracting" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsJointBiddingOrContracting_N" type="radio" name="IsJointBiddingOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsJointBiddingOrContracting_Y" type="radio" name="IsJointBiddingOptions" Text="是"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lbl_1bremind" runat=server Style="color: #831E16; display: none " Text="*提醒向財務申請背書保證額度" ></aspxform:XLabel>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <div>
                                    <span class="TableText font-red">*</span>
                                    <%= PageLangs.Get("EForm106_Responsibilities","我方責任事項") %>
                                    <p style="color: #831E16"><%= PageLangs.Get("EForm106_UploadQuotation","(上傳報價單)") %></p>
                                </div>

                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidOurResponsibilities1B" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkOurResponsibilitiesId1B" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="設計" Value="1" />
                                    <asp:ListItem Text="材料採購 " Value="2" />
                                    <asp:ListItem Text="施工" Value="3" />
                                    <asp:ListItem Text="太陽能核備作業辦理" Value="4" />
                                    <asp:ListItem Text="保固" Value="5" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XLabel ID="XLabel72" runat="server" Style="display: none" Text="起算點"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtOurResponsibilitiesStartDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurResponsibilitiesStartDate1BStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XLabel ID="dtpdash1b" runat=server Text=",期間" CssClass="dtpdash1bStyle position-absolute top-0 start-0"></aspxform:XLabel>

                                <aspxform:XTextBox ID="txtOurResponsibilitiesEndDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurResponsibilitiesEndDate1B_Style position-absolute top-0 start-0"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_WorkDate", "工期")%>
                            </div>
                            <div class="col-10 ContentB">

                                <aspxform:XLabel ID="XLabel3" runat="server" Text="開工日"></aspxform:XLabel>

                                <aspxform:XTextBox ID="txtStartDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" class="datepicker-toggle-button"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="完工日"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtEndDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>

                                <aspxform:XLabel ID="XLabel4" runat="server" Text="試車期"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtTrialPeriodStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                </br>

                                <aspxform:XLabel ID="XLabel5" runat="server" Text="預計驗收通過日"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtEstimatedAccDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>

                            </div>

                        </div>


                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProjectProgress", "目前工程進度")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtCurrentProjectProgress" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ExtaxTotalPrice", "「未稅」總價")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtExtaxTotalPrice1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PricingModel", "計價模式")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidPricingModel" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblPricingModelId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblPricingModelId_1" type="radio" name="PricingModelIdOptions" Text="固定總價"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblPricingModelId_2" type="radio" name="PricingModelIdOptions" Text="固定單價＋實作實算"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblPricingModelId_3" type="radio" name="PricingModelIdOptions" Text="實際發包成本＋管理利潤"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblPricingModelId_4" type="radio" name="PricingModelIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtPricingModel_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PaymentTerms", "付款條件 ")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsHasOwnerPayment", "業主付款項目")%>
                            </div>
                            <div class="col-10 ContentB">

                                <aspxform:XRadioButtonList ID="rblIsHasOwnerPaymentItem" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="NO" id="rblIsHasOwnerPaymentItem_N" type="radio" name="IsHasOwnerPaymentItemOptions" Text="無"></asp:ListItem>
                                    <asp:ListItem Value="YES" id="rblIsHasOwnerPaymentItem_Y" type="radio" name="IsHasOwnerPaymentItemOptions" Text="有=>是否已註記在報價單中"></asp:ListItem>
                                </aspxform:XRadioButtonList>
         
                                <aspxform:XRadioButtonList ID="rblIsOwnerPaymentItemNotedInTheQuotation" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="rblIsOwnerPaymentItemNotedInTheQuotation_Y" type="radio" name="IsOwnerPaymentItemNotedInTheQuotationOptions" Text="是"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblIsOwnerPaymentItemNotedInTheQuotation_N" type="radio" name="IsOwnerPaymentItemNotedInTheQuotationOptions" Text="否，請說明業主付款項目"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtOwnerPaymentItemDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>



                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PerfBond", "履約擔保")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidPerfBond" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkPerfBondId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Text="工程期間，額度" Value="1" />
                                    <asp:ListItem Text="保固，額度" Value="2" />
                                    <asp:ListItem Text="其他" Value="3" />
                                    <asp:ListItem Text="無" Value="4" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XLabel ID="XLabel56" runat="server" Text="，方式" CssClass="lblPerfBondProjectPeriodQuotaStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel57" runat="server" Text="，方式" CssClass="lblPerfBondWarrantyQuotaStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtPerfBondProjectPeriodQuota" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="22px" CssClass="txtPerfBondProjectPeriodQuotaStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtPerfBondWarrantyQuota" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="22px" CssClass="txtPerfBondWarrantyQuotaStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtPerfBond_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="22px" CssClass="txtPerfBond_OtherDescStyle position-absolute top-0 start-0"></aspxform:XTextBox>

                                <aspxform:XTextBox ID="hidPerfBondProjectPeriodId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkPerfBondProjectPeriod" runat="server" RepeatDirection="Horizontal" CssClass="chkPerfBondProjectPeriodIdStyle position-absolute top-0 start-0" >
                                    <asp:ListItem Text="銀行保函" Value="1" />
                                    <asp:ListItem Text="票據" Value="2" />
                                    <asp:ListItem Text="其他" Value="3" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtPerfBondProjectPeriod_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="22px" CssClass="lblPerfBondProjectPeriod_OtherDescStyle position-absolute top-0 start-0 "></aspxform:XTextBox>

                                <aspxform:XTextBox ID="hidPerfBondWarrantyId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkPerfBondWarranty" runat="server" RepeatDirection="Horizontal" CssClass="chkPerfBondWarrantyIdStyle position-absolute top-0 start-0 ">
                                    <asp:ListItem Text="銀行保函" Value="1" Enabled="false"/>
                                    <asp:ListItem Text="票據" Value="2" Enabled="false"/>
                                    <asp:ListItem Text="其他" Value="3" Enabled="false"/>
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtPerfBondWarranty_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="22px" CssClass="txtPerfBondWarranty_OtherDescStyle position-absolute top-0 start-0 "></aspxform:XTextBox>
                            </div>

                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsAgreeLiquidatedDamages", "是否同意逾期違約金")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsAgreeLiquidatedDamages" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="IsAgreeLiquidatedDamages_N" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsAgreeLiquidatedDamages_Y" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="是" ></asp:ListItem>                
                                </aspxform:XRadioButtonList>

                                <aspxform:XLabel ID="lblTitl1_1B" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesDays" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl2_1B" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesDaysPerth" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel9" runat="server" Text="% ,"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblTitl3_1B" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesCumUpperLimitPerth" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel7" runat="server" Text="%"></aspxform:XLabel>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability", "設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1B" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1B_N" type="radio" name="IsSetLimitofOurTotalLiability1BOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1B_Y" type="radio" name="IsSetLimitofOurTotalLiability1BOptions" Text="是"></asp:ListItem>                  
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl4_1B" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl5_1B" runat="server"></aspxform:XLabel></br>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc1B" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>



                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（1 + C）區塊 </h2>
                    <div class="table-responsive" id="div_1C" style="display: block;">
                        <!--名細區塊（1 + C）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <div>
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("EForm106_WorkContent", "我方工作內容")%>
                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_UploadQuotationOrders", "（上傳報價單和訂單）")%></p>
                                </div>

                            </div>
                            <div class="col-10 ContenC">
                                <aspxform:XTextBox ID="hidOurWorkContent" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblOurWorkContentId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblOurWorkContentId_1" type="radio" name="OurWorkContentIdOptions" Text="設備相關服務"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblOurWorkContentId_2" type="radio" name="OurWorkContentIdOptions" Text="環境評估、監測"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblOurWorkContentId_3" type="radio" name="OurWorkContentIdOptions" Text="太陽能維運"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblOurWorkContentId_4" type="radio" name="OurWorkContentIdOptions" Text="廢棄物清除"></asp:ListItem>
                                    <asp:ListItem Value="5" id="rblOurWorkContentId_5" type="radio" name="OurWorkContentIdOptions" Text="運動服務"></asp:ListItem>
                                    <asp:ListItem Value="6" id="rblOurWorkContentId_6" type="radio" name="OurWorkContentIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtOurWorkContent_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurWorkContentStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtOurWorkContentDeviceName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurWorkContentDeviceNameStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel38" runat="server" Text="(案場全名" CssClass="lblOurWorkContentCaseFullNameStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtOurWorkContentCaseFullName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurWorkContentCaseFullNameStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel48" runat="server" Text="(設備名稱" CssClass="lblXLabel48Style position-absolute top-0 start-0"></aspxform:XLabel>

                                <aspxform:XLabel ID="XLabel1" runat="server" Text="(容量" CssClass="lblOurWorkContentCapacityStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtOurWorkContentCapacity" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurWorkContentCapacityStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel30" runat="server" Text="廠址" CssClass="lblOurWorkContentSiteStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtOurWorkContentSite" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtOurWorkContentSiteStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                               
                                <aspxform:XLabel ID="XLabel35" runat="server" Text="(對應處理廠" CssClass="lblCorTreatmentPlantStyle position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtOurWorkContentCorTreatmentPlant" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtCorTreatmentPlantStyle position-absolute top-0 start-0"></aspxform:XTextBox>                           
                            
                                <aspxform:XLabel ID="lblbrackets1" runat="server" text=")" CssClass="lblbrackets1Style position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblbrackets2" runat="server" text=")" CssClass="lblbrackets2Style position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblbrackets3" runat="server" text=")" CssClass="lblbrackets3Style position-absolute top-0 start-0"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblbrackets4" runat="server" text=")" CssClass="lblbrackets4Style position-absolute top-0 start-0"></aspxform:XLabel>

                            
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_Period", "期間")%>
                            </div>
                            <div class="col-10 ContentA AlignL">
                                <%--<aspxform:XDateTimePicker ID="dtpStartDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />~
                                <aspxform:XDateTimePicker ID="dtpEndDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                                <aspxform:XTextBox ID="txtStartDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                <%--<aspxform:XTextBox ID="txtEndDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>--%>

                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ExtaxTotalPrice", "總價（未稅）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtExtaxTotalPrice1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PaymentTerms", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability", "設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1C" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1C_N" type="radio" name="IsSetLimitofOurTotalLiability1COptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1C_Y" type="radio" name="IsSetLimitofOurTotalLiability1COptions" Text="是"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl8_1C" runat="server"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl9_1C" runat="server"></aspxform:XLabel></br>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc1C" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（2 + A）區塊  </h2>
                    <div class="table-responsive" id="div_2A" style="display: block;">
                        <!--名細區塊（2 + A）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_TransPattern", "交易態樣")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidTransPattern2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblTransPatternId2A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblTransPatternId2A_1" type="radio" name="TransPatternId2AOptions" Text="現品經銷"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTransPatternId2A_2" type="radio" name="TransPatternId2AOptions" Text="佣金代理"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTransPatternId2A_3" type="radio" name="TransPatternId2AOptions" Text="採購"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblTransPatternId2A_4" type="radio" name="TransPatternId2AOptions" Text="代工"></asp:ListItem>
                                    <asp:ListItem Value="5" id="rblTransPatternId2A_5" type="radio" name="TransPatternId2AOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                                <aspxform:XTextBox ID="txtTransPattern2A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProductName", "產品名（大類通稱，非料號）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductName2A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProductOriginalFactoryOrMfr", "產品原廠/製造商")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsProductOriginalFactoryOrMfr" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="IsProductOriginalFactoryOrMfr_Y" type="radio" name="IsProductOriginalFactoryOrMfrOptions" Text="簽約對象"></asp:ListItem>
                                    <asp:ListItem Value="N" id="IsProductOriginalFactoryOrMfr_N" type="radio" name="IsProductOriginalFactoryOrMfrOptions" Text="非簽約對象"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl11_2A" runat="server"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtProductOriginalFactoryOrMfr" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_QualityBasis", "品質依據")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidQualityBasis2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkQualityBasis2AId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="規格書" Value="1" />
                                    <asp:ListItem Text="訂單" Value="2" />
                                    <asp:ListItem Text="其他" Value="3" />
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtQualityBasis2A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>


                        <div class="row TBborder" >
                            <div class="col-2 Title bg-gray Border-right" id="div_SpotDistribution" style="display: none;">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_SpotDistribution", "現品經銷")%>
                            </div>
                            <div class="col-10" id="div_SpotDistribution2" style="display: none;">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel11" runat="server" Text="授權區域"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidSpotDistributionAuthArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XCheckBoxList ID="chkSpotDistributionAuthAreaId" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Text="台灣" Value="1" />
                                                        <asp:ListItem Text="中國" Value="2" />
                                                        <asp:ListItem Text="新加坡" Value="3" />
                                                        <asp:ListItem Text="馬來西亞" Value="4" />
                                                        <asp:ListItem Text="美國" Value="5" />
                                                        <asp:ListItem Text="日本" Value="6" />
                                                        <asp:ListItem Text="其他" Value="7" />
                                                    </aspxform:XCheckBoxList>
                                                    <aspxform:XTextBox ID="txtSpotDistributionAuthArea_OtherDesc" runat="server"  BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel12" runat="server" Text="獨家"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XRadioButtonList ID="rblIsSpotDistributionExclusive" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="N" id="rblIsSpotDistributionExclusive_N" type="radio" name="IsSpotDistributionExclusiveOptions" Text="否"></asp:ListItem>
                                                        <asp:ListItem Value="Y" id="rblIsSpotDistributionExclusive_Y" type="radio" name="IsSpotDistributionExclusiveOptions" Text="是 獨家範圍"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>

                                                    <div class="DownText">
                                                        <aspxform:XTextBox ID="hidSpotDistributionExclusiveItem" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XRadioButtonList ID="rblSpotDistributionExclusiveItemId" runat="server" RepeatDirection="Vertical">                                                          
                                                            <asp:ListItem Value="Y2" id="rblSpotDistributionExclusiveItemId_2" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="全區域" Enabled="false"></asp:ListItem>
                                                            <asp:ListItem Value="Y1" id="rblSpotDistributionExclusiveItemId_1" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="部分區域" Enabled="false"></asp:ListItem>
                                                            <asp:ListItem Value="Y3" id="rblSpotDistributionExclusiveItemId_3" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="約定客戶" ></asp:ListItem>
                                                        
                                                        </aspxform:XRadioButtonList>
                                                        <aspxform:XTextBox ID="txtSpotDistributionExclusiveItem_Y1Desc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtSpotDistributionY1Desc_Style position-absolute top-0 start-0"></aspxform:XTextBox>
                                                        <aspxform:XLabel ID="lblUpload1_2A" Style="color: #831E16" runat="server" Text="(上傳客戶名單)" CssClass="lblUpload1_2A_Style position-absolute top-0 start-0"></aspxform:XLabel>

                                                    </div>

                                                </div>

                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel49" runat="server" Text="付款條件"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">                                                    
                                                    <aspxform:XRadioButtonList ID="rblSpotDistributionPaymentTermId2A" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Value="1" id="rblSpotDistributionPaymentTermId2A_1" type="radio" name="SpotDistributionPaymentTermId2AOptions" Text="客戶下單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblSpotDistributionPaymentTermId2A_2" type="radio" name="SpotDistributionPaymentTermId2AOptions" Text="交貨"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblSpotDistributionPaymentTermId2A_3" type="radio" name="SpotDistributionPaymentTermId2AOptions" Text="客戶付款"></asp:ListItem>
                                                        <asp:ListItem Value="4" id="rblSpotDistributionPaymentTermId2A_4" type="radio" name="SpotDistributionPaymentTermId2AOptions" Text="其他"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="hidSpotDistributionPaymentTerm2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel50" runat="server" Text="後，"  CssClass="XLabel50Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtSpotDistributionPaymentTermDays2A_1Days" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txt2A_1DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel51" runat="server" Text="天" CssClass="XLabel51Style position-absolute top-0 start-0"></aspxform:XLabel>

                                                    <aspxform:XLabel ID="XLabel53" runat="server" Text="後，" CssClass="XLabel53Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtSpotDistributionPaymentTermDays2A_2Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_2DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel54" runat="server" Text="天"  CssClass="XLabel54Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    
                                                    <aspxform:XLabel ID="XLabel59" runat="server" Text="後，" CssClass="XLabel59Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtSpotDistributionPaymentTermId2A_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel60" runat="server" Text="天"  CssClass="XLabel60Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtSpotDistributionPaymentTermDays2A_3Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DayOtherDescsStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                              
                                                
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel13" runat="server" Text="我方可否經營競爭性商品"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XRadioButtonList ID="rblIsSpotDistributionOperateCompetProd" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" id="rblIsSpotDistributionOperateCompetProd_Y" type="radio" name="IsSpotDistributionOperateCompetProdOptions" Text="可"></asp:ListItem>
                                                        <asp:ListItem Value="N" id="rblIsSpotDistributionOperateCompetProd_N" type="radio" name="IsSpotDistributionOperateCompetProdOptions" Text="不可"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XLabel ID="XLabel14" runat="server" Text="，請說明同意受限 原因"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtSpotDistributionOperateCompetProdDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="hidIsSpotDistributionOperateCompetProd" runat="server" HiddenInput="true" Style="visibility: hidden;"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" >
                            <div class="col-2 Title bg-gray Border-right" id="div_brokerage" style="display: none;">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_brokerage", "佣金代理")%>
                            </div>
                            <div class="col-10" id="div_brokerage2" style="display: none;">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel15" runat="server" Text="授權區域"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XCheckBoxList ID="chkCommAgencyAuthorizedAreaId" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Text="台灣" Value="1" />
                                                        <asp:ListItem Text="中國" Value="2" />
                                                        <asp:ListItem Text="新加坡" Value="3" />
                                                        <asp:ListItem Text="馬來西亞" Value="4" />
                                                        <asp:ListItem Text="美國" Value="5" />
                                                        <asp:ListItem Text="日本" Value="6" />
                                                        <asp:ListItem Text="其他" Value="7" />
                                                    </aspxform:XCheckBoxList>
                                                    <aspxform:XTextBox ID="hidCommAgencyAuthorizedArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="txtCommAgencyAuthorizedArea_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel16" runat="server" Text="獨家"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XRadioButtonList ID="rblIsCommAgencyExclusive" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="N" id="rblIsCommAgencyExclusive_N" type="radio" name="IsCommAgencyExclusiveOptions" Text="否"></asp:ListItem>
                                                        <asp:ListItem Value="Y" id="rblIsCommAgencyExclusive_Y" type="radio" name="IsCommAgencyExclusiveOptions" Text="是 獨家範圍"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <div class="DownText">
                                                        <aspxform:XTextBox ID="hidCommAgencyExclusiveItem" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                        <aspxform:XRadioButtonList ID="rblCommAgencyExclusiveItemId" runat="server" RepeatDirection="Vertical">    
                                                            <asp:ListItem Value="Y2" id="rblCommAgencyExclusiveItemId_2" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="全區域" Enabled="false"></asp:ListItem>
                                                            <asp:ListItem Value="Y1" id="rblCommAgencyExclusiveItemId_1" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="部分區域" Enabled="false"></asp:ListItem>                       
                                                            <asp:ListItem Value="Y3" id="rblCommAgencyExclusiveItemId_3" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="約定客戶" Enabled="false"></asp:ListItem>
                                                        </aspxform:XRadioButtonList>
                                                        <aspxform:XTextBox ID="txtCommAgencyExclusiveItem_Y1Desc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtSpotDistributionY1Desc_Style position-absolute top-0 start-0"></aspxform:XTextBox>
                                                        <aspxform:XLabel ID="lblUpload2_2A" Style="color: #831E16" runat="server" Text="(上傳客戶名單)" CssClass="lblUpload1_2A_Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    </div>
                                                </div>

                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel17" runat="server" Text="我方可否經營競爭性商品"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XRadioButtonList ID="rblIsCommAgencyOperateCompetitiveProd" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="Y" id="rblIsCommAgencyOperateCompetitiveProd_Y" type="radio" name="IsCommAgencyOperateCompetitiveProdOptions" Text="可"></asp:ListItem>
                                                        <asp:ListItem Value="N" id="rblIsCommAgencyOperateCompetitiveProd_N" type="radio" name="IsCommAgencyOperateCompetitiveProdOptions" Text="不可"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XLabel ID="XLabel18" runat="server" Text="，請說明同意受限 原因"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyOperateCompetitiveProdDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="hidIsCommAgencyOperateCompetitiveProd" runat="server" HiddenInput="true" Style="visibility: hidden;"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel19" runat="server" Text="「未稅」佣金=客戶"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidCommAgencyTaxComm" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblCommAgencyTaxCommId" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" id="rblCommAgencyTaxCommId_1" type="radio" name="CommAgencyTaxCommIdOptions" Text="含稅"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblCommAgencyTaxCommId_2" type="radio" name="CommAgencyTaxCommIdOptions" Text="未稅"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XLabel ID="XLabel23" runat="server" Text="訂單金額 X"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyTaxOrderAmount" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="txtCommAgencyExtaxOrderAmount" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel20" runat="server" Text="%"></aspxform:XLabel>
                                                </div>
                                            </div>
                                        </div>
                                         <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel22" runat="server" Text="付款條件"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">   
                                                    
                                                    <aspxform:XRadioButtonList ID="rblCommAgencyPaymentTermId2A" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Value="1" id="rblCommAgencyPaymentTermId2A_1" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶下單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblCommAgencyPaymentTermId2A_2" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="交貨"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblCommAgencyPaymentTermId2A_3" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶付款"></asp:ListItem>
                                                        <asp:ListItem Value="4" id="rblCommAgencyPaymentTermId2A_4" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="其他"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="hidCommAgencyPaymentTerm2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel63" runat="server" Text="後，"  CssClass="XLabel50Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTermDays2A_1Days" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txt2A_1DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel25" runat="server" Text="天" CssClass="XLabel51Style position-absolute top-0 start-0"></aspxform:XLabel>

                                                    <aspxform:XLabel ID="XLabel61" runat="server" Text="後，" CssClass="XLabel53Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTermDays2A_2Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_2DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel62" runat="server" Text="天"  CssClass="XLabel54Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    
                                                    <aspxform:XLabel ID="XLabel24" runat="server" Text="後，" CssClass="XLabel59Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTerm2A_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel64" runat="server" Text="天"  CssClass="XLabel60Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTermDays2A_3Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DayOtherDescsStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                              
                                                
                                                </div>
                                            </div>
                                        </div>


                                        <%--<div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel22" runat="server" Text="付款條件"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidCommAgencyPaymentTerm2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblCommAgencyPaymentTermId2A" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" id="rblCommAgencyPaymentTermId2A_1" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶下單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblCommAgencyPaymentTermId2A_2" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="交貨"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblCommAgencyPaymentTermId2A_3" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶付款"></asp:ListItem>
                                                        <asp:ListItem Value="4" id="rblCommAgencyPaymentTermId2A_4" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="其他"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTerm2A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel24" runat="server" Text="後，"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCommAgencyPaymentTermDays2A" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel25" runat="server" Text="天"></aspxform:XLabel>
                                                </div>
                                            </div>
                                        </div>--%>


                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel21" runat="server" Text="如對方隱匿客戶訂單，效果"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="txtCommAgencyEffect" CssClass="w-100" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" >
                            <div class="col-2 Title bg-gray Border-right" id="div_PurchasingOEM" style="display: none;">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PurchasingOEM", "採購/代工")%>
                            </div>
                            <div class="col-10" id="div_PurchasingOEM2" style="display: none;">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-1 Title">
                                                <aspxform:XLabel ID="XLabel26" runat="server" Text="交期"></aspxform:XLabel>
                                            </div>
                                            <div class="col-11">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidProcurementOrOEMDelivery" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblProcurementOrOEMDeliveryDateId" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Value="1" id="rblProcurementOrOEMDeliveryDateId_1" type="radio" name="ProcurementOrOEMDeliveryDateIdOptions" Text="長期合約，依各訂單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblProcurementOrOEMDeliveryDateId_2" type="radio" name="ProcurementOrOEMDeliveryDateIdOptions" Text="單次交易合約，交貨日"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblProcurementOrOEMDeliveryDateId_3" type="radio" name="ProcurementOrOEMDeliveryDateIdOptions" Text="其他"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMDeliveryDate" runat="server" BorderColor="#DCDCDC" CssClass="txtProcurementOrOEMDeliveryDateStyle position-absolute top-0 start-0" BorderWidth="1" style="display: none;"/>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMDeliveryDate_OtherDesc" runat="server" BorderColor="#DCDCDC" CssClass="txtProcurementOrOEMDeliveryDate_OtherDescStyle position-absolute top-0 start-0" BorderWidth="1" style="display: none;"></aspxform:XTextBox>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-1 Title">
                                                <aspxform:XLabel ID="XLabel27" runat="server" Text="價格"></aspxform:XLabel>
                                            </div>
                                            <div class="col-11">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidProcurementOrOEMPriceItem" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblProcurementOrOEMPriceItemId" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" id="rblProcurementOrOEMPriceItemId_1" type="radio" name="ProcurementOrOEMPriceItemIdOptions" Text="長期合約，依各訂單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblProcurementOrOEMPriceItemId_2" type="radio" name="ProcurementOrOEMPriceItemIdOptions" Text="單次交易合約「未稅」金額"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMUntaxedAmount" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-3 Title">
                                                <aspxform:XLabel ID="XLabel65" runat="server" Text="付款條件"></aspxform:XLabel>
                                            </div>
                                            <div class="col-9">
                                                <div class="DownText">   
                                                         
                                                    <aspxform:XRadioButtonList ID="rblProcurementOrOEMPaymentTermId2A" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Value="1" id="rblProcurementOrOEMPaymentTermId2A_1" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶下單"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblProcurementOrOEMPaymentTermId2A_2" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="交貨"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblProcurementOrOEMPaymentTermId2A_3" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶付款"></asp:ListItem>
                                                        <asp:ListItem Value="4" id="rblProcurementOrOEMPaymentTermId2A_4" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="其他"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                    <aspxform:XTextBox ID="hidProcurementOrOEMPaymentTerm2A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel66" runat="server" Text="後，"  CssClass="XLabel50Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMPaymentTermDays2A_1Days" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txt2A_1DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel67" runat="server" Text="天" CssClass="XLabel51Style position-absolute top-0 start-0"></aspxform:XLabel>

                                                    <aspxform:XLabel ID="XLabel68" runat="server" Text="後，" CssClass="XLabel53Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMPaymentTermDays2A_2Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_2DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel69" runat="server" Text="天"  CssClass="XLabel54Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    
                                                    <aspxform:XLabel ID="XLabel70" runat="server" Text="後，" CssClass="XLabel59Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMPaymentTermDays2A_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DaysStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel71" runat="server" Text="天"  CssClass="XLabel60Style position-absolute top-0 start-0"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtProcurementOrOEMPaymentTermDays2A_3Days" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt2A_3DayOtherDescsStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                              
                                                
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                            </div>
                        </div>

                        <br />
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_Responsibility", "對方責任事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidOtherSideResponsibilities" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkOtherSideResponsibilitiesId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Text="交貨" Value="1" />
                                    <asp:ListItem Text="安裝" Value="2" />
                                    <asp:ListItem Text="交貨" Value="3" />
                                    <asp:ListItem Text="保固，驗收後" Value="4" />
                                    <asp:ListItem Text="其他" Value="5" />
                                </aspxform:XCheckBoxList>

                                <aspxform:XTextBox ID="txtOtherSideResponsibilitiesDeliveryMonth" BorderWidth="1" BorderColor="#DCDCDC" runat="server"  CssClass="txtOtherSide1style top-0 start-0 "></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtOtherSideResponsibilitiesAfterAcceptMonth" BorderWidth="1" BorderColor="#DCDCDC" runat="server"  CssClass="txtOtherSide2style top-0 start-0 "></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtOtherSideResponsibilities_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txtOtherDesc2a top-0 start-0 "></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel44" runat="server" Text="月內製造產品" CssClass="lblOtherSide1style top-0 start-0 "></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel47" runat="server" Text="個月" CssClass="lblOtherSide2style top-0 start-0 "></aspxform:XLabel>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsSetLiquidatedDamages", "是否需設定逾期違約金")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLiquidatedDamages" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsSetLiquidatedDamages_N" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsSetLiquidatedDamages_Y" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="是"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl10_2A" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtLiquidatedDamagesDailyPercent" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel8" runat="server">%</aspxform:XLabel></br>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc2A" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
          

                    <h2 class="SubTitle" style="display: none;">名細區塊（2 + B）區塊 
                    </h2>
                    <div class="table-responsive" id="div_2B" style="display: block;">
                        <!--名細區塊（2 + B）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_OwnerProjectName", "對應業主工程名稱")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOwnerProjectName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <div>
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("EForm106_OurOrderContent", "發包內容")%>
                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_ProcurementQuotation", "（上傳採購單和報價單）")%></p>
                                </div>

                            </div>
                            <div class="col-10 ContentB BrText">
                                <div class="w200-btn">
                                    <aspxform:XTextBox ID="txtOwnerProjectContent" runat="server" Rows="5" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>

                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_SupAgreedItems", "採購單以外，需再另以合約補充約定的事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtSupAgreedItems" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（2 + C）區塊 </h2>
                    <div class="table-responsive" id="div_2C" style="display: none;">
                        <!--名細區塊（2 + C）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_TypeId", "類型")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidType2C" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblTypeId2C" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblTypeId2C_1" type="radio" name="TypeId2COptions" Text="我方接單後的發包"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTypeId2C_2" type="radio" name="TypeId2COptions" Text="非接單後的發包"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="XLabel6" runat="server" Text="("></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidNonOrderType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblNonOrderTypeId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="2A" id="rblNonOrderTypeId_1" type="radio" name="NonOrderTypeIdOptions" Text="內部顧問"></asp:ListItem>
                                    <asp:ListItem Value="2B" id="rblNonOrderTypeId_2" type="radio" name="NonOrderTypeIdOptions" Text="產學合作"></asp:ListItem>
                                    <asp:ListItem Value="2C" id="rblNonOrderTypeId_3" type="radio" name="NonOrderTypeIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtNonOrder_OtherDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel58" runat="server" Text=" )"></aspxform:XLabel>
                                
                            </div>
                        </div>

                        <div class="row TBborder" id="div_2COurOrderContentTIL" style="display:none;">
                            <div class="col-2 Title bg-gray Border-right">
                                <div>
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("EForm106_OurOrderContentTIL", "我方接單後的發包內容")%>
                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_Upload2c", "（上傳客戶訂單或合約、報價單和我方採購單）")%></p>

                                </div>
                            </div>
                            <div class="col-10">
                                <div class="col-12 ContentA AlignL">
                                    <div>
                                        <span class="TableText font-red">*</span>
                                        <%=PageLangs.Get("EForm106_OurOrderContent", "發包內容")%>
                                    </div>
                                    <div class="col-10 ContentA AlignL">
                                        <aspxform:XTextBox ID="txtOurOrderContent" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" id="div_2CInternalConsultant" style="display: none;">
                            <div class="col-2 Title bg-gray Border-right">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_InternalConsultant", "內部顧問")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                    <aspxform:XLabel ID="XLabel28" runat="server" Text="顧問事項"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtInternalConsMatters" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                    <%--<aspxform:XTextBox ID="txtInternalConsMatters" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>--%>
                                              

                                            </div>

                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                         
                                                    <aspxform:XLabel ID="XLabel29" runat="server" Text="顧問費"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtInternalConsFee" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_REMARK2C", "（請填「含」營業稅、代扣繳所得稅&二代健保費的金額）")%></p>
                                           
                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                            
                                                    <aspxform:XLabel ID="XLabel31" runat="server" Text="付款條件"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtInternalConsPaymentTerms" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                           
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                       
                                                    <aspxform:XLabel ID="XLabel32" runat="server" Text="期間，起"></aspxform:XLabel>
                                                    <%--<aspxform:XDateTimePicker ID="dtpInternalConsStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                                                <aspxform:XTextBox ID="txtInternalConsStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel33" runat="server" Text="，迄"></aspxform:XLabel>
                                                    <%--<aspxform:XDateTimePicker ID="dtpInternalConsEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                                             <aspxform:XTextBox ID="txtInternalConsEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" id="div_2CIndustryUniversityCooperation" style="display: none;">
                            <div class="col-2 Title bg-gray Border-right">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IndustryUniversityCooperation", "產學合作")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel10" runat="server" Text="計畫名稱"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopProjectName" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_UploadProjec", "（上傳計畫書）")%></p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel37" runat="server" Text="「含稅」總費用"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopTotalCost" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel39" runat="server" Text="付款條件"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopPaymentTerms" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row  Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel40" runat="server" Text="期間，起"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                    <aspxform:XLabel ID="XLabel41" runat="server" Text="，迄"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />

                                                </div>
                                            </div>

                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <aspxform:XLabel ID="XLabel42" runat="server" Text="成果的智財權"></aspxform:XLabel>
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XTextBox ID="hidIndustryUnivCoopIPRType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblIndustryUnivCoopIPRId" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Value="1" id="rblIndustryUnivCoopIPRId_1" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬學校，我方需另支付授權金才可利用計畫成果"></asp:ListItem>
                                                        <asp:ListItem Value="2" id="rblIndustryUnivCoopIPRId_2" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬學校，但我方可無償自行利用"></asp:ListItem>
                                                        <asp:ListItem Value="3" id="rblIndustryUnivCoopIPRId_3" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬我方"></asp:ListItem>
                                                        <asp:ListItem Value="4" id="rblIndustryUnivCoopIPRId_4" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="其他約定方式"></asp:ListItem>
                                                    </aspxform:XRadioButtonList>
                                                </div>
                                                <aspxform:XTextBox ID="txtIndustryUnivCoopIPR_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtIndustryUnivCoopIPRStyle position-absolute bottom-0 start-0 translate-middle-y "></aspxform:XTextBox>

                                            </div>

                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" id="div_2COTHER" style="display:none;">
                            <div class="col-2 Title bg-gray Border-right">
                                <div>
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("EForm106_OurOrderContentOTHER", "其他發包內容")%>
                                    <p style="color: #831E16"><%=PageLangs.Get("EForm106_Uploadx3", "（上傳報價單、採購單和我方採購單）")%></p>

                                </div>
                            </div>
                            <div class="col-10">
                                <div class="col-12 ContentA AlignL">
                                    <div>
                                        <span class="TableText font-red">*</span>
                                        <%=PageLangs.Get("EForm106_OurOrderContentOTHER", "其他發包內容")%>
                                    </div>
                                    <div class="col-10 ContentA AlignL">
                                        <aspxform:XTextBox ID="txtOtherContent" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc2C" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（3 + D）區塊 </h2>
                    <div class="table-responsive" id="div_3D" style="display: none;">
                        <!--名細區塊（3 + d）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_SubjectMatter", "租賃標的物")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidLeaseSubjectMatter" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblLeaseSubjectMatterId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblLeaseSubjectMatterId_1" type="radio" name="LeaseSubjectMatterIdOptions" Text="不動產"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblLeaseSubjectMatterId_2" type="radio" name="LeaseSubjectMatterIdOptions" Text="設備"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblLeaseSubjectMatterId_3" type="radio" name="LeaseSubjectMatterIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidLeaseSubjectMatterId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtLeaseSubjectMatterAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtLeaseSubjectMatterAddressStyle position-absolute bottom-0 start-0 translate-middle-x"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtLeaseSubjectMatter_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="txtLeaseSubjectMatter_OtherDescStyle position-absolute bottom-0 start-0 translate-middle-x"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="div_3DLeasePurpose" style="display: none;">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_LeasePurpose", "不動產承租目的")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidLeasePurpose" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblLeasePurposeId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblLeasePurposeId_1" type="radio" name="LeasePurposeIdOptions" Text="辦公場所"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblLeasePurposeId_2" type="radio" name="LeasePurposeIdOptions" Text="員工宿舍"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblLeasePurposeId_3" type="radio" name="LeasePurposeIdOptions" Text="倉庫"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblLeasePurposeId_4" type="radio" name="LeasePurposeIdOptions" Text="門市"></asp:ListItem>
                                    <asp:ListItem Value="5" id="rblLeasePurposeId_5" type="radio" name="LeasePurposeIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtLeasePurpose_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_MonthlyRent", "每月租金")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="col-2 ContentA AlignL">
                                                    <%=PageLangs.Get("EForm106_MonthlyRent", "月租金")%>
                                                </div>
                                                <div class="col-4 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtMonthlyRent" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>
                                                <div class="col-6 ContentA AlignL">
                                                     <p style="color: #831E16"><%=PageLangs.Get("EForm106_REMARK2C", "（請填「含」營業稅、代扣繳所得稅&二代健保費的金額）")%></p>
                                                </div>
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <div class="col-2 ContentA AlignL">
                                                    <%=PageLangs.Get("EForm106_TotalRent", "契約期間總租金")%>
                                                </div>
                                                <div class="col-8 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtMonthlyRentTotalRent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_Deposit", "押金")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDeposit" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_OtherFee", "物業、管理等其他費用")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherFee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_LeaseDate", "租賃期間")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtLeaseStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc3D" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                            </div>
                        </div>

                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（4 + E）區塊 </h2>
                    <div class="table-responsive" id="div_4E" style="display: none;">
                        <!--名細區塊（4 + E）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_TypeId", "類型")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidType4E" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblTypeId4E" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblTypeId4E_1" type="radio" name="TypeId4EOptions" Text="銀行-授信銀行"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTypeId4E_2" type="radio" name="TypeId4EOptions" Text="銀行-非授信銀行"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTypeId4E_3" type="radio" name="TypeId4EOptions" Text="投資相關"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                            </div>
                        </div>

                        <div class="row TBborder" id="div_4EBankTrusting" style="display: none;">
                            <div class="col-2 Title bg-gray Border-right">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_BankTrusting", "銀行-授信銀行")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel45" runat="server" Text="授信額度"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCreditBankLineofCredit" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel34" runat="server" Text="授信期間，起"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCreditBankStartDate" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel36" runat="server" Text="，迄"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="txtCreditBankEndDate" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>

                                                </div>
                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel43" runat="server" Text="擔保"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="hidCreditBankGuar" runat="server" HiddenInput="true" class="form-check-input"></aspxform:XTextBox>
                                                    <aspxform:XCheckBoxList ID="chkCreditBankGuarId" runat="server" RepeatDirection="Vertical">
                                                        <asp:ListItem Text="連帶保證人" Value="1" />
                                                        <asp:ListItem Text="本票" Value="2" />
                                                        <asp:ListItem Text="無" Value="3" />
                                                        <asp:ListItem Text="其他" Value="4" />
                                                    </aspxform:XCheckBoxList>
                                                    <aspxform:XTextBox ID="txtCreditBankGuar_JointGuarantor" style="display: none;" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt4E_CreditBankGuarStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="txtCreditBankGuar_OtherDesc" style="display: none;" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="txt4E_OtherDescStyle position-absolute top-0 start-0"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel73" runat="server" Text="財務申請背書保證額度"></aspxform:XLabel>
                                                    <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true" class="form-check-input"></aspxform:XTextBox>
                                                    <aspxform:XRadioButtonList ID="rblIsApplyEndGuaranteeAmount" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="rblIsApplyEndGuaranteeAmount_Y" type="radio" name="IsApplyEndGuaranteeAmountOptions" Text="已申請"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblIsApplyEndGuaranteeAmount_N" type="radio" name="IsApplyEndGuaranteeAmountOptions" Text="未申請"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" id="div_4ENonAccredited" style="display: none;">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_NonAccredited", "銀行-非授信銀行")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-2 ContentA AlignL">
                                    <%=PageLangs.Get("EForm106_NonAccreditedBankDesc", "需求說明")%>
                                </div>
                                <div class="col-10 ContentA AlignL">
                                    <aspxform:XTextBox ID="txtNonAccreditedBankDesc" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder" id="div_4EInvestmentRelated" style="display: none;">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_InvestmentRelated", "投資相關")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-2 ContentA AlignL">
                                    <%=PageLangs.Get("EForm106_InvestmentRelatedDesc", "投資條件及架構")%>
                                </div>
                                <div class="col-10 ContentA AlignL">
                                    <aspxform:XTextBox ID="txtInvestmentRelatedDesc" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--<div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_IsApplyEndGuaranteeAmount", "財務申請背書保證額度")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsApplyEndGuaranteeAmount" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="rblIsApplyEndGuaranteeAmount_Y" type="radio" name="IsApplyEndGuaranteeAmountOptions" Text="已申請"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblIsApplyEndGuaranteeAmount_N" type="radio" name="IsApplyEndGuaranteeAmountOptions" Text="未申請"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>--%>

                        </div>
                        
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc4E" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>


                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（5 + A）區塊 </h2>
                    <div class="table-responsive" id="div_5A" style="display: none;">
                        <!--名細區塊（5 + A）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_TransPattern", "交易態樣")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidTransPattern5A" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblTransPatternId5A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblTransPatternId5A_1" type="radio" name="TransPatternId5AOptions" Text="現品銷售(賣斷)"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTransPatternId5A_2" type="radio" name="TransPatternId5AOptions" Text="寄賣"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTransPatternId5A_3" type="radio" name="TransPatternId5AOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtTransPattern5A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ProductsOnTheShelves", "上架通路的產品")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductsOnTheShelves" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_AccessType", "通路類型")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidAccessType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkAccessTypeId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="實體" Value="1" />
                                    <asp:ListItem Text="電商" Value="2" />
                                </aspxform:XCheckBoxList>

                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_Extraction", "通路抽成")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtChannelExtraction" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_InvoiceObject", "我方發票開立對象")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="hidOurInvoiceObject" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblOurInvoiceObjectId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblOurInvoiceObjectId_1" type="radio" name="OurInvoiceObjectIdOptions" Text="通路商"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblOurInvoiceObjectId_2" type="radio" name="OurInvoiceObjectIdOptions" Text="消費者"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblOurInvoiceObjectId_3" type="radio" name="OurInvoiceObjectIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtOurInvoiceObject_OtherDesc" CssClass="txtOurInvoiceObjectStyle position-absolute bottom-0 start-0 translate-middle-x" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PaymentTerms", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms5A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_YNIsSetLimitofOurTotalLiability", "是否設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability5A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability5A_N" type="radio" name="IsSetLimitofOurTotalLiability5AOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability5A_Y" type="radio" name="IsSetLimitofOurTotalLiability5AOptions" Text="是"></asp:ListItem>
                                    
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl11_5A" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc5A" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl12_5A" runat="server"></aspxform:XLabel></br>
                            </div>
                        </div>

                        
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc5A" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>


                    <h2 class="SubTitle" style="display: none;">名細區塊（16 + K）區塊 </h2>
                    <div class="table-responsive" id="div_16k" style="display: none;">
                        <!--名細區塊（1~6 + k）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ExpectedCooperationContent", "雙方預期合作內容")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtExpectedCooperationContent" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_OurInfo", "我方可能提供的資訊")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOurInfo" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_OtherPartyInfo", "對方可能提供的資訊")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherPartyInfo" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_Notice5a", "我方需否將收到的資訊提供第三人（例如客戶、供應商等）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsProvidedToThirdParty" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="N" id="rblIsProvidedToThirdParty_N" type="radio" name="IsProvidedToThirdPartyOptions" Text="否"></asp:ListItem>
                                    <asp:ListItem Value="Y" id="rblIsProvidedToThirdParty_Y" type="radio" name="IsProvidedToThirdPartyOptions" Text="是"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtProvidedToThirdParty" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_ConfidentialityPeriod", "保密期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtConfidentialityPeriodStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDescK" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <h2 class="SubTitle" style="display: none;">名細區塊（ALL）區塊 </h2>
                    <div class="table-responsive" id="div_all" style="display: none;">
                        <!--名細區塊（任何不在上開組合的情況）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_BackgroundFactDesc", "背景事實說明")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtBackgroundFactDesc" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_TwowayCooperation", "雙方合作模式")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtTwowayCooperationModel" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="TableText font-red">*</span>
                                <%=PageLangs.Get("EForm106_PaymentTerms", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_OtherDesc", "其他說明事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>






                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" HasOption="true"></uc3:ucSelectCoSign>--%>
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>

                    </div>
                </div>

            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfContractCode" runat="server">
            </div>

            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>

    </form>
        <script type="text/javascript">
            $(document).ready(function () {
                valueText = {
                    titleFolioText: '<%= PageLangs.Get("eform106_titleFolioText", "合約撰擬及審閱單 - ")%>',
                    OtherSideFullNameValueText: '<%= PageLangs.Get("eform106_OtherSideFullNameValueText", "保密合約")%>',
                    ConfidentialValueText: '<%= PageLangs.Get("eform106_ConfidentialValueText", "保密")%>',
                    ContractNameNOTKValueText: '<%= PageLangs.Get("eform106_ContractNameNOTKValueText", "非保密合約")%>',
                    NeedText: '<%= PageLangs.Get("eform205_MoreAccounts_YES", "需要")%>',
                    NotNeedText: '<%= PageLangs.Get("eform205_MoreAccounts_NO", "不需要")%>',
                    errorSalesmanEmpNoOnChangeValue: '<%= PageLangs.Get("eform106_errorSalesmanEmpNoOnChangeValue", "請選擇正確的負責業務")%>',

                };
                //必填欄位
                validateMsg = {
                    AttachFilesValue: '<%= PageLangs.Get("EForm106_SalesmanEmpNoValue","測試附件數量") %>',
                    AttachFilesValue_1A: '<%= PageLangs.Get("EForm106_AttachFilesValue_1A","「交期、價格」選擇單次交易合約：請上傳報價單和訂單!」") %>',
                    AttachFilesValue_1B: '<%= PageLangs.Get("EForm106_AttachFilesValue_1B","「請上傳 業主訂單、得標通知 和報價單!」") %>',
                    AttachFilesValue_1C: '<%= PageLangs.Get("EForm106_AttachFilesValue_1C","「有選擇「我方工作內容」：請上傳報價單和訂單!」") %>',
                    AttachFilesValue_2A1: '<%= PageLangs.Get("EForm106_AttachFilesValue_2A1","「現品經銷」選擇約定客戶：請上傳客戶名單!」") %>',
                    AttachFilesValue_2A2: '<%= PageLangs.Get("EForm106_AttachFilesValue_2A2","「佣金代理」選擇約定客戶：請上傳客戶名單!」") %>',
                    AttachFilesValue_2B: '<%= PageLangs.Get("EForm106_AttachFilesValue_2B","「有填寫「發包內容」：請上傳報採購單和報價單!」") %>',
                    AttachFilesValue_2C1: '<%= PageLangs.Get("EForm106_AttachFilesValue_2C1","「有填寫「我方接單後的發包內容」：請上傳 客戶訂單或合約、報價單和我方採購單!」") %>',
                    AttachFilesValue_2C2: '<%= PageLangs.Get("EForm106_AttachFilesValue_2C2","「有填寫「計畫名稱」：請上傳計畫書!」") %>',
                    AttachFilesValue_2C3: '<%= PageLangs.Get("EForm106_AttachFilesValue_2C3","選擇其他發包內容：上傳報價單、採購單和我方採購單!") %>',
                    AttachFilesValue_3D: '<%= PageLangs.Get("EForm106_AttachFilesValue_3D","「租賃標的物」選擇不動產：請上傳謄本、產權證明!」") %>',
                    rblLeasePurposeIdValue: '<%= PageLangs.Get("EForm106_LeasePurposeIdValue","請選擇不動產承租目的") %>',
                    txtLeasePurpose_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',

                    AttachFilesValue_5A: '<%= PageLangs.Get("EForm106_AttachFilesValue_5A","「請上傳 報價單/商品提報單!」") %>',
                    atcLegalEmpNoValue: '<%= PageLangs.Get("EForm106_SalesmanEmpNoValue","請選擇法務承辦") %>',
                    Notice2Value: '<%= PageLangs.Get("EForm106_Notice2","「其他人仍有上傳附檔，按同意後申請人可能忽視意見，直接歸檔，確定要按同意?」") %>',
                    Notice3Value: '<%= PageLangs.Get("EForm106_Notice3","「租賃標的物」選擇不動產：請上傳謄本、產權證明!") %>',

                    atcSalesmanEmpNoValue: '<%= PageLangs.Get("EForm106_SELECTEmpNoValue","請選擇負責業務") %>',
                    chkOurSideItemIdAValue: '<%= PageLangs.Get("EForm106_OurSideItemIdAValue","正確未勾選") %>',
                    txtOurSideItemDescValue: '<%= PageLangs.Get("EForm106_OurSideItemDescValueValue","勾選關企共簽欄位必填") %>',
                    txtContractEffectiveDateValue: '<%= PageLangs.Get("EForm106_ContractEffectiveDateValue","合約生效日必填") %>',
                    txtOurSideIdentityIdValue: '<%= PageLangs.Get("EForm106_OurSideIdentityIdValue","請選擇對方身分") %>',
                    txtOurSideIdentity_OtherDescValue: '<%= PageLangs.Get("EForm106_OurSideIdentity_OtherDescValue","請填寫對方身分的其它") %>',
                    alertMsgValue: '<%= PageLangs.Get("EForm106_alertMsgValue","請上傳原約") %>',
                    txtContractNameValue: '<%= PageLangs.Get("EForm106_ContractNameValue","選擇非保密合約，請填寫名稱") %>',
                    txtContractTargetIdValue: '<%= PageLangs.Get("EForm106_ContractTargetIdValue","選擇非保密合約，標的為必填") %>',
                    txtContractTarget_OtherDescValue: '<%= PageLangs.Get("EForm106_ContractTarget_OtherDescValue","標的其他欄位必填") %>',
                    chkContractTypeValue: '<%= PageLangs.Get("EForm106_chkContractTypeValue","請選擇文件") %>',

                //1A
                    rblTransPatternId1AValue: '<%= PageLangs.Get("EForm106_TransPatternId1AValue","請選擇交易態樣") %>',
                    TransPattern1A_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    txtProductName1AValue: '<%= PageLangs.Get("EForm106_ProductName1AValue","產品名（大類通稱，非料號）為必填") %>',
                    txtSupplierValue: '<%= PageLangs.Get("EForm106_SupplierValue","供應商為必填") %>',
                    rblDeliveryDateAndPriceIdValue: '<%= PageLangs.Get("EForm106_DeliveryDateAndPriceIdValue","交期、價格為必填") %>',
                    dtpDeliveryDateAndPriceDeliveryDateValue: '<%= PageLangs.Get("EForm106_DeliveryDateAndPriceDeliveryDateValue","選擇單次交易請填寫交貨日") %>',
                    txtDeliveryDateAndPriceExtaxPriceValue: '<%= PageLangs.Get("EForm106_DeliveryDateAndPriceExtaxPriceValue","選擇單次交易請填寫未稅金額") %>',
                    txtDeliveryDateAndPrice_OtherDescValue: '<%= PageLangs.Get("EForm106_DeliveryDateAndPrice_OtherDescValue","請填寫其他") %>',
                    chkOurResponsibilitiesId1AValue: '<%= PageLangs.Get("EForm106_OurResponsibilitiesId1AValue","請選擇我方責任事項") %>',
                    OtherDesc: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',

                    dtpOurResponsibilitiesStartDate1AValue: '<%= PageLangs.Get("EForm106_OurResponsibilitiesStartDate1AValue","請填寫起算點、保固期間") %>',
                    chkQualityBasisId1AValue: '<%= PageLangs.Get("EForm106_QualityBasisId1AValue","請選擇品質依據") %>',
                    txtQualityBasis1A_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    rblIsHasCustomerUsePeriodValue: '<%= PageLangs.Get("EForm106_IsHasCustomerUsePeriodValue","請選擇如為寄庫交易，客戶領用期限") %>',
                    rblIsSetLimitofOurTotalLiability1AValue: '<%= PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability1AValue","請選擇是否設定我方總賠償責任上限") %>',


                    txtCustomerUsePeriodAfterDeliveryDescValue: '<%= PageLangs.Get("EForm106_CustomerUsePeriodAfterDeliveryDesc","請填寫客戶領用期限") %>',
                    txtLimitofOurTotalLiabilityDesc1AValue: '<%= PageLangs.Get("EForm106_LimitofOurTotalLiabilityDesc1A","請填寫上限") %>',
                    //1B
                    txtProjectNameValue: '<%= PageLangs.Get("EForm106_ProjectNameValue","請填寫工程名稱") %>',
                    rblIsJointBiddingOrContractingValue: '<%= PageLangs.Get("EForm106_IsJointBiddingOrContractingValue","請選擇是否為共同投標、聯合承攬") %>',
                    chkOurResponsibilitiesId1BValue: '<%= PageLangs.Get("EForm106_OurResponsibilitiesId1AValue","請選擇我方責任事項") %>',
                    DateRange: '<%= PageLangs.Get("EForm106_DateRange","請選擇期間") %>',
                    dtpStartDate1BValue: '<%= PageLangs.Get("EForm106_StartDate1BValue","請填寫完整工期") %>',
                    checkAllDate: '<%= PageLangs.Get("EForm106_checkAllDateValue","請確認工期，完工日、試車期、預計驗收通過日不可早於開工日") %>',
                    txtCurrentProjectProgressValue: '<%= PageLangs.Get("EForm106_CurrentProjectProgressValue","請填寫目前工程進度") %>',
                    txtExtaxTotalPrice1BValue: '<%= PageLangs.Get("EForm106_ExtaxTotalPrice1BValue","請填寫「未稅」總價") %>',
                    rblPricingModelIdValue: '<%= PageLangs.Get("EForm106_PricingModelIdValue","請選擇計價模式") %>',
                    txtPricingModel_OtherDesc: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    rblIsHasOwnerPaymentItemValue: '<%= PageLangs.Get("EForm106_IsHasOwnerPaymentItemValue","請選擇業主付款項目") %>',
                    txtOwnerPaymentItemDescValue: '<%= PageLangs.Get("EForm106_IsHasOwnerPaymentItem1Value","選擇否，請說明業主付款項目") %>',

                    chkPerfBondIdValue: '<%= PageLangs.Get("EForm106_PerfBondIdValueValue","請選擇履約擔保") %>',
                    txtPerfBondProjectPeriodQuotaValue: '<%= PageLangs.Get("EForm106_PerfBondProjectPeriodQuotaValue","請填寫工程期間額度") %>',
                    txtPerfBondWarrantyQuotaValue: '<%= PageLangs.Get("EForm106_PerfBondWarrantyQuotaValue","請填寫保固額度") %>',
                    txtPerfBond_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    chkPerfBondProjectPeriodValue: '<%= PageLangs.Get("EForm106_PerfBondProjectPeriodValueValue","請選擇工程期間方式") %>',
                    chkPerfBondWarrantyValue: '<%= PageLangs.Get("EForm106_chkPerfBondWarrantyValue","請選擇保固方式") %>',
                    txtPerfBondProjectPeriod_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    txtPerfBondWarranty_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    
                    rblIsAgreeLiquidatedDamagesValue: '<%= PageLangs.Get("EForm106_IsAgreeLiquidatedDamagesValue","請選擇是否同意逾期違約金") %>',
                    txtAgreeLiquidatedDamagesDaysValue: '<%= PageLangs.Get("EForm106_AgreeLiquidatedDamagesDaysValue","同意逾期違約金，請填寫天數") %>',
                    txtAgreeLiquidatedDamagesDaysPerthValue: '<%= PageLangs.Get("EForm106_AgreeLiquidatedDamagesDaysPerthValue","同意逾期違約金，請填寫‰") %>',
                    txtAgreeLiquidatedDamagesCumUpperLimitPerth: '<%= PageLangs.Get("EForm106_AgreeLiquidatedDamagesCumUpperLimitPerth","同意逾期違約金，請填寫累計上限‰") %>',
                    rblIsSetLimitofOurTotalLiability1BValue: '<%= PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability1BValue","請選擇是否設定我方總賠償責任上限") %>',
                    txtLimitofOurTotalLiabilityDesc1BValue: '<%= PageLangs.Get("EForm106_LimitofOurTotalLiabilityDesc1BValue","請填寫上限") %>',

                    //1C
                    rblOurWorkContentIdValue: '<%= PageLangs.Get("EForm106_OurWorkContentIdValueValue","請選擇我方工作內容") %>',
                    txtOurWorkContentDeviceName: '<%= PageLangs.Get("EForm106_OurWorkContentDeviceName","請填寫設備名稱") %>',
                    txtOurWorkContentCaseFullName: '<%= PageLangs.Get("EForm106_OurWorkContentCaseFullName","請填寫案場全名") %>',
                    txtOurWorkContentCapacity: '<%= PageLangs.Get("EForm106_OurWorkContentCapacity","請填寫容量或廠址") %>',
                    txtOurWorkContentCorTreatmentPlant: '<%= PageLangs.Get("EForm106_OurWorkContentCorTreatmentPlant","請填寫對應處理場") %>',
                    AttachFilesValue_1COurWorkContentId: '<%= PageLangs.Get("EForm106_AttachFilesValue_1COurWorkContentId","「我方工作內容」選擇廢棄物清除：請上傳處理場許可證!") %>',

                    txtOurWorkContent_OtherDescValue: '<%= PageLangs.Get("EForm106_allOtherDescValue","請填寫其他說明") %>',
                    dtpStartDate1CValue: '<%= PageLangs.Get("EForm106_StartDate1CValue","請選擇日期") %>',
                    checkdateSE: '<%= PageLangs.Get("EForm106_checkdateSEValue","日期結束日不可小於起始日") %>',
                    txtExtaxTotalPrice1CValue: '<%= PageLangs.Get("EForm106_ExtaxTotalPrice1CValue","請填寫總價（未稅）") %>',
                    allPaymentTermsValue: '<%= PageLangs.Get("EForm106_allPaymentTermsValue","請填寫付款條件") %>',
                    rblIsSetLimitofOurTotalLiability1CValue: '<%= PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability1CValue","請選擇設定我方總賠償責任上限") %>',
                    txtLimitofOurTotalLiabilityDesc1CValue: '<%= PageLangs.Get("EForm106_LimitofOurTotalLiabilityDesc1CValue","請填寫上限") %>',

                    //2A
                    rblTransPatternId2AValue: '<%= PageLangs.Get("EForm106_TransPatternId2AValue","請選擇交易態樣") %>',
                    allOtherDescValue: '<%= PageLangs.Get("EForm106_allOtherDescValue","請填寫其他說明") %>',
                    txtSpotDistributionAuthArea_OtherDescValue: '<%= PageLangs.Get("EForm106_allOtherDescValue","請填寫其他說明") %>',

                    txtProductName2AValue: '<%= PageLangs.Get("EForm106_ProductName2AValue","請填寫產品名（大類通稱，非料號）") %>',
                    txtPaymentTerms2AValue: '<%= PageLangs.Get("EForm106_PaymentTerms2AValue","請選擇付款條件") %>',
                    txtProductOriginalFactoryOrMfrValue: '<%= PageLangs.Get("EForm106_ProductOriginalFactoryOrMfrValue","請填寫產品原廠製造商（如簽約對象非原廠)") %>',


                    chkQualityBasis2AIdValue: '<%= PageLangs.Get("EForm106_QualityBasis2AIdValue","請選擇品質依據") %>',
                    chkSpotDistributionAuthAreaIdValue: '<%= PageLangs.Get("EForm106_SpotDistributionAuthAreaIdValue","請選擇授權區域") %>',
                    rblIsSpotDistributionExclusiveValue: '<%= PageLangs.Get("EForm106_IsSpotDistributionExclusiveValue","請填寫現品經銷是否獨家") %>',
                    rblSpotDistributionExclusiveItemIdValue: '<%= PageLangs.Get("EForm106_SpotDistributionExclusiveItemIdValue","現品經銷若是獨家請選擇") %>',
                    alertSpotDistributionExclusiveItem_Y1Desc: '<%= PageLangs.Get("EForm106_alertSpotDistributionExclusiveItem_Y1Desc","現品經銷若是獨家並選擇部分區域請填寫說明欄位") %>',

                    rblIsSpotDistributionOperateCompetProdValue: '<%= PageLangs.Get("EForm106_IsSpotDistributionOperateCompetProdValue","請選擇我方可否經營競爭性商品") %>',
                    txtSpotDistributionOperateCompetProdDescValue: '<%= PageLangs.Get("EForm106_OperateCompetProdDescValue","不可，請說明同意受限原因") %>',

                    rblIsCommAgencyOperateCompetitiveProdValue: '<%= PageLangs.Get("EForm106_DescValue","請選擇我方可否經營競爭性商品") %>',
                    rblCommAgencyTaxCommIdValue: '<%= PageLangs.Get("EForm106_CommAgencyTaxCommIdValue","請選擇含稅未稅") %>',
                    CommAgencyExtaxOrderAmountValue: '<%= PageLangs.Get("EForm106_CommAgencyExtaxOrderAmountValue","請填寫未稅訂單金額%") %>',
                    CommAgencyTaxOrderAmountValue: '<%= PageLangs.Get("EForm106_CommAgencyTaxOrderAmountValue","請填寫含稅訂單金額%") %>',

                    rblCommAgencyPaymentTermId2AValue: '<%= PageLangs.Get("EForm106_PaymentTerms2AValue","請選擇付款條件") %>',
                    txtCommAgencyPaymentTerm2A_OtherDescValue: '<%= PageLangs.Get("EForm106_CommAgencyPaymentTerm2A_OtherDescValue","佣金代理付款條件請填寫其他") %>',
                    txtCommAgencyEffectValue: '<%= PageLangs.Get("EForm106_CommAgencyEffectValue","如對方隱匿客戶訂單，效果") %>',
                    rblProcurementOrOEMDeliveryDateIdValue: '<%= PageLangs.Get("EForm106_ProcurementOrOEMDeliveryDateIdValue","請選擇交期") %>',
                    dtpProcurementOrOEMDeliveryDateValue: '<%= PageLangs.Get("EForm106_ProcurementOrOEMDeliveryDateValue","請填寫交貨日") %>',
                    rblProcurementOrOEMPriceItemIdValue: '<%= PageLangs.Get("EForm106_ProcurementOrOEMPriceItemIdValue","請選擇價格") %>',
                    txtProcurementOrOEMUntaxedAmount: '<%= PageLangs.Get("EForm106_ProcurementOrOEMUntaxedAmount","請填寫單次交易合約,「未稅」金額") %>',
                    rblIsSetLiquidatedDamagesValue: '<%= PageLangs.Get("EForm106_IsSetLiquidatedDamagesValue","請選擇是否需設定逾期違約金") %>',
                    txtLiquidatedDamagesDailyPercentValue: '<%= PageLangs.Get("EForm106_LiquidatedDamagesDailyPercentValue","請填寫每日多少百分比") %>',
                    chkOtherSideResponsibilitiesIdValue: '<%= PageLangs.Get("EForm106_OtherSideResponsibilitiesIdValue","請選擇對方責任事項") %>',
                    check12A: '<%= PageLangs.Get("EForm106_check12AValue","請填寫交貨幾個月內製造產品") %>',
                    check22A: '<%= PageLangs.Get("EForm106_check22AValue","請填寫驗收後幾個月保固") %>',
                    check32A: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',

                    //2b
                    txtOwnerProjectNameValue: '<%= PageLangs.Get("EForm106_OwnerProjectNameValue","請填寫對應業主工程名稱") %>',
                    txtOwnerProjectContentValue: '<%= PageLangs.Get("EForm106_OwnerProjectContentValue","請填寫發包內容") %>',
                    txtSupAgreedItemsValue: '<%= PageLangs.Get("EForm106_SupAgreedItemsValue","請填寫採購單以外，需再另以合約補充約定的事項") %>',
                    //2c
                    rblTypeId2CValue: '<%= PageLangs.Get("EForm106_TypeId2CValue","請選擇類型") %>',
                    rblNonOrderTypeIdValue: '<%= PageLangs.Get("EForm106_NonOrderTypeIdValue","類型已選擇非接單後的發包，請選取內部顧問、產學合作、其他") %>',
                    txtOurOrderContentValue: '<%= PageLangs.Get("EForm106_OurOrderContentValue","類型選擇「我方接單後的發包」請填寫發包內容") %>',
                    txtInternalConsMattersValue: '<%= PageLangs.Get("EForm106_InternalConsMattersValue","請填寫顧問事項") %>',
                    txtInternalConsFeeValue: '<%= PageLangs.Get("EForm106_InternalConsFeeValue","請填寫顧問費") %>',
                    txtIndustryUnivCoopProjectNameValue: '<%= PageLangs.Get("EForm106_IndustryUnivCoopProjectNameValue","請填寫計畫名稱") %>',
                    txtIndustryUnivCoopTotalCostValue: '<%= PageLangs.Get("EForm106_IndustryUnivCoopTotalCostValue","請填寫「含稅」總費用") %>',
                    rblIndustryUnivCoopIPRIdValue: '<%= PageLangs.Get("EForm106_IndustryUnivCoopIPRIdValue","請選擇成果的智財權") %>',
                    txtIndustryUnivCoopIPR_OtherDescValue: '<%= PageLangs.Get("EForm106_IndustryUnivCoopIPR_OtherDescValue","請填寫其他約定方式") %>',
                    txtOtherContentValue: '<%= PageLangs.Get("EForm106_OtherContentValue","請填寫發包內容") %>',

                    //3D
                    rblLeaseSubjectMatterIdValue: '<%= PageLangs.Get("EForm106_LeaseSubjectMatterIdValue","請選擇租賃標的物") %>',
                    txtLeaseSubjectMatterAddressValue: '<%= PageLangs.Get("EForm106_LeaseSubjectMatterAddressValue","請填寫地址") %>',
                    txtLeaseSubjectMatter_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',

                    rblLeasePurposeIdValue: '<%= PageLangs.Get("EForm106_LeasePurposeIdValueValue","請選擇承租目的") %>',
                    txtMonthlyRentValue: '<%= PageLangs.Get("EForm106_MonthlyRentValue","月租金為必填") %>',
                    txtMonthlyRentTotalRentValue: '<%= PageLangs.Get("EForm106_MonthlyRentTotalRentValueValue","契約期間總租金為必填") %>',
                    txtDepositValue: '<%= PageLangs.Get("EForm106_DepositValue","押金為必填") %>',
                    txtOtherFeeValue: '<%= PageLangs.Get("EForm106_OtherFeeValue","物業、管理等其他費用為必填") %>',
                    dtpLeaseStartDateValue: '<%= PageLangs.Get("EForm106_LeaseStartDateValue","請選擇租賃起始日") %>',
                    //dtpLeaseEndDateValue: '<%= PageLangs.Get("EForm106_LeaseEndDateValue","請選擇租賃結束日") %>',

                    //4E
                    rblTypeId4EValue: '<%= PageLangs.Get("EForm106_TypeId4EValue","請選擇類型") %>',
                    txtCreditBankLineofCreditValue: '<%= PageLangs.Get("EForm106_CreditBankLineofCreditValue","請填寫授信額度") %>',
                    chkCreditBankGuarIdValue: '<%= PageLangs.Get("EForm106_CreditBankGuarIdValue","請選擇擔保") %>',
                    txtCreditBankGuar_OtherDescValue: '<%= PageLangs.Get("EForm106_QualityBasis1A_OtherDescValue","請填寫其他") %>',
                    txtCreditBankGuar_JointGuarantorValue: '<%= PageLangs.Get("EForm106_CreditBankGuar_JointGuarantorValue","連帶保證人欄位必填") %>',
                    txtNonAccreditedBankDescValue: '<%= PageLangs.Get("EForm106_NonAccreditedBankDescValue","請填寫需求說明") %>',
                    txtInvestmentRelatedDescValue: '<%= PageLangs.Get("EForm106_InvestmentRelatedDescValue","請填寫投資條件及架構") %>',
                    IsApplyEndGuaranteeAmountValue: '<%= PageLangs.Get("EForm106_IsApplyEndGuaranteeAmountValue","請選擇財務申請背書保證額度") %>',
                    //5A
                    rblTransPatternId5AValue: '<%= PageLangs.Get("EForm106_TransPatternId5AValue","請選擇交易態樣") %>',
                    chkAccessTypeIdValue: '<%= PageLangs.Get("EForm106_AccessTypeIdValue","請選擇通路類型") %>',
                    txtChannelExtractionValue: '<%= PageLangs.Get("EForm106_ChannelExtractionValue","請填寫通路抽成") %>',
                    rblOurInvoiceObjectIdValue: '<%= PageLangs.Get("EForm106_OurInvoiceObjectIdValue","請選擇我方發票開立對象") %>',
                    rblIsSetLimitofOurTotalLiability5AValue: '<%= PageLangs.Get("EForm106_IsSetLimitofOurTotalLiability5AValue","是否設定我方總賠償責任上限") %>',
                    txtLimitofOurTotalLiabilityDesc5AValue: '<%= PageLangs.Get("EForm106_LimitofOurTotalLiabilityDesc5A","請填寫我方總賠償責任上限") %>',
                    txtProductsOnTheShelvesValue: '<%= PageLangs.Get("EForm106_ProductsOnTheShelvesValue","請填寫上架通路的產品") %>',
                    //16k保密合約
                    txtExpectedCooperationContentValue: '<%= PageLangs.Get("EForm106_ExpectedCooperationContentValue","請填寫雙方預期合作內容") %>',
                    txtOurInfoValue: '<%= PageLangs.Get("EForm106_OurInfoValue","請填寫我方可能提供的資訊") %>',
                    txtOtherPartyInfoValue: '<%= PageLangs.Get("EForm106_OtherPartyInfoValue","請填寫對方可能提供的資訊") %>',
                    rblIsProvidedToThirdPartyValue: '<%= PageLangs.Get("EForm106_IsProvidedToThirdPartyValue","我方需否將收到的資訊提供第三人（例如客戶、供應商等）") %>',
                    txtProvidedToThirdPartyValue: '<%= PageLangs.Get("EForm106_ProvidedToThirdPartyValue","我方需否將收到的資訊提供第三人（例如客戶、供應商等）選擇是，請填寫後面欄位") %>',
                    dtpConfidentialityDateRange: '<%= PageLangs.Get("EForm106_ConfidentialityDateRangeValue","請填寫保密期") %>',
                    
                    //all
                    txtBackgroundFactDescValue: '<%= PageLangs.Get("EForm106_BackgroundFactDescValue","請填寫背景事實說明") %>',
                    txtTwowayCooperationModelValue: '<%= PageLangs.Get("EForm106_TwowayCooperationModelValue","請填寫雙方合作模式") %>',                 


                    //d1表
                    txtOtherSideCompilationValue: '<%= PageLangs.Get("EForm106_OtherSideCompilationValue","請填寫統編/統一社會信用代碼/身分證") %>',
                    txtOtherSideFullNameValue: '<%= PageLangs.Get("EForm106_OtherSideFullNameValue","請填寫全名") %>',
                    frm106d1rowNULL: '<%= PageLangs.Get("EForm106_frm106d1rowNULL","請新增明細") %>',
                };

                //debugger;
                //// 禁用
                //var ddlPriority = document.getElementById('ext-element-6');
                //if (ddlPriority !== null) {
                //    ddlPriority.disabled = true;
                //}
            });

            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                debugger;
                return applyDoTransaction(data,0);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                debugger;
                //送件前事件
                var bpStation = $("#hfBpStation").val();
                var ContractRequirementId = data.FormData.FRM106.ContractRequirementId;
                
                //formdata在關卡b handlers抓無ContractRequirementId值
                if (bpStation == "B" && ContractRequirementId == "2") {
                    var Title = data.FormData.FRM106.ContractName;
                    var CoCode = data.FormData.APP_EFORM_COMMON.Cocode;
                    var LegalTaker = data.FormData.FRM106.LegalEmpNo;
                    var LegalTakerName = data.FormData.FRM106.LegalEmpName;
                    toDOupdateCONTRACT(Title, CoCode, LegalTaker, LegalTakerName);
                }
                
                return applyDoTransaction(data, 1);
                

            }
            //TOPCO.FnAfterRecedeApply = function (data) {
            //    //退件給申請人事件
            //    //寫主旨
            //    return folioValInsert(data);

            //};
            TOPCO.FnsReady.push(function (data) {//退件
                //表單pageload載入後事件
                debugger;
                var tid = $("#hfDataTid").val();
                var bpStation = $("#hfBpStation").val();
                if (tid != "" && tid != undefined) {
                    if (bpStation != 'B' && bpStation != 'C' && bpStation != 'D') {
                        lockReadOnlyEnableFileUpload(); //20240529新增退件唯獨但啟用附加檔案
                    }
                }
                
                
                //TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
                $('#uceFormApplyInfoHR1_ddlPriority select').attr('disabled', true);

                atcSelectEmpnoOnChange();

                fillCosignUsers();//抓會簽
                //TOPCO.allowFormReadForm();//禁止/開放開啟附加表單
                getCosignUsers();//取得當前會簽人員資料

            });
        </script>
</body>
</html>
