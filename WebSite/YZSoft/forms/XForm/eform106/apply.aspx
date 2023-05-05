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
        var srv = new FRM106Service(_dbSrv);
        var formName = PageLangs.Get("eform106_FormName", "合約撰擬及審閱單");
        Title = formName;
        uceFormHeader.FormName = formName;

       



        chkOurSideItemId.XDataBind = chkOurSideItemId.GetBPMBindingString(masterTable);//正確 （沒點無法發出表單
        //txtOurSideItemDesc.XDataBind = txtOurSideItemDesc.GetBPMBindingString(masterTable);//企業共簽說明

        //txtOtherSideCompilation.XDataBind = txtOtherSideCompilation.GetBPMBindingString(masterTable);//統編/統一社會信用代碼/身分證d1表
        //txtOtherSideFullName.XDataBind = txtOtherSideFullName.GetBPMBindingString(masterTable);//全名d1表
        ddlSalesmanEmpNo.XDataBind = ddlSalesmanEmpNo.GetBPMBindingString(masterTable);//負責業務
        rblContractRequirementId.XDataBind = rblContractRequirementId.GetBPMBindingString(masterTable);//需求
        rblOurSideIdentityId.XDataBind = rblOurSideIdentityId.GetBPMBindingString(masterTable);//對方身分
        rblContractTypeId.XDataBind = rblContractTypeId.GetBPMBindingString(masterTable);//文件
        rblContractTargetId.XDataBind = rblContractTargetId.GetBPMBindingString(masterTable);//標的
        //（1 + A）區塊
        rblTransPatternId1A.XDataBind = rblTransPatternId1A.GetBPMBindingString(masterTable);//交易態樣
        txtTransPattern1A_OtherDesc.XDataBind = txtTransPattern1A_OtherDesc.GetBPMBindingString(masterTable);
        txtProductName1A.XDataBind = txtProductName1A.GetBPMBindingString(masterTable);
        txtSupplier.XDataBind = txtSupplier.GetBPMBindingString(masterTable);
        rblDeliveryDatePriceId.XDataBind = rblDeliveryDatePriceId.GetBPMBindingString(masterTable);
        txtPaymentTerms1A.XDataBind = txtPaymentTerms1A.GetBPMBindingString(masterTable);//付款條件
        chkQualityBasisId1A.XDataBind = chkQualityBasisId1A.GetBPMBindingString(masterTable);//品質依據
        txtQualityBasis1A_OtherDesc.XDataBind = txtQualityBasis1A_OtherDesc.GetBPMBindingString(masterTable);
        rblIsHasCustomerUsePeriod.XDataBind = rblIsHasCustomerUsePeriod.GetBPMBindingString(masterTable);
        txtCustomerUsePeriodAfterDeliveryDesc.XDataBind = txtCustomerUsePeriodAfterDeliveryDesc.GetBPMBindingString(masterTable);
        chkOurResponsibilitiesId1A.XDataBind = chkOurResponsibilitiesId1A.GetBPMBindingString(masterTable);//我方責任事項
        txtQualityBasis1A_OtherDesc.XDataBind = txtQualityBasis1A_OtherDesc.GetBPMBindingString(masterTable);//品質依據其他說名
        rblIsSetLimitofOurTotalLiability1A.XDataBind = rblIsSetLimitofOurTotalLiability1A.GetBPMBindingString(masterTable);//是否設定我方總賠償責任上限
        txtOtherDesc1A.XDataBind = txtOtherDesc1A.GetBPMBindingString(masterTable);//其他說明事項
        //（1 + B）區塊
        txtProjectName.XDataBind = txtProjectName.GetBPMBindingString(masterTable);//工程名稱
        rblIsJointBiddingOrContracting.XDataBind = rblIsJointBiddingOrContracting.GetBPMBindingString(masterTable);
        chkOurResponsibilitiesId1B.XDataBind = chkOurResponsibilitiesId1B.GetBPMBindingString(masterTable);//我方責任事項
        dtpStartDate1B.XDataBind = dtpStartDate1B.GetBPMBindingString(masterTable);
        dtpEndDate1B.XDataBind = dtpEndDate1B.GetBPMBindingString(masterTable);
        dtpTrialPeriodStartDate.XDataBind = dtpTrialPeriodStartDate.GetBPMBindingString(masterTable);
        dtpTrialPeriodEndDate.XDataBind = dtpTrialPeriodEndDate.GetBPMBindingString(masterTable);
        dtpEstimatedAccDate.XDataBind = dtpEstimatedAccDate.GetBPMBindingString(masterTable);
        txtCurrentProjectProgress.XDataBind = txtCurrentProjectProgress.GetBPMBindingString(masterTable);
        txtExtaxTotalPrice1B.XDataBind = txtExtaxTotalPrice1B.GetBPMBindingString(masterTable);//「未稅」總價(欄位id問題Ex-taxTotalPrice1B)
        rblPricingModelId.XDataBind = rblPricingModelId.GetBPMBindingString(masterTable);//計價模式
        txtPricingModel_OtherDesc.XDataBind = txtPricingModel_OtherDesc.GetBPMBindingString(masterTable);//計價模式說明
        txtPaymentTerms1B.XDataBind = txtPaymentTerms1B.GetBPMBindingString(masterTable);//付款條件
        rblIsHasOwnerPaymentItem.XDataBind = rblIsHasOwnerPaymentItem.GetBPMBindingString(masterTable);//業主付款項目(無/有)
        rblIsOwnerPaymentItemNotedInTheQuotation.XDataBind = rblIsOwnerPaymentItemNotedInTheQuotation.GetBPMBindingString(masterTable);//業主付款項目(是/否)
        chkPerfBondId.XDataBind = chkPerfBondId.GetBPMBindingString(masterTable);//履約擔保
        chkPerfBondProjectPeriodId.XDataBind = chkPerfBondProjectPeriodId.GetBPMBindingString(masterTable);//履約擔保(工程方式)
        chkPerfBondWarrantyId.XDataBind = chkPerfBondWarrantyId.GetBPMBindingString(masterTable);//履約擔保(保固方式)
        txtPerfBond_OtherDesc.XDataBind = txtPerfBond_OtherDesc.GetBPMBindingString(masterTable);//履約擔保其他
        IsAgreeLiquidatedDamages.XDataBind = IsAgreeLiquidatedDamages.GetBPMBindingString(masterTable);//是否同意逾期違約金
        txtAgreeLiquidatedDamagesDays.XDataBind = txtAgreeLiquidatedDamagesDays.GetBPMBindingString(masterTable);//每日
        txtAgreeLiquidatedDamagesDaysPerth.XDataBind = txtAgreeLiquidatedDamagesDaysPerth.GetBPMBindingString(masterTable);//違約金：___‰
        txtAgreeLiquidatedDamagesCumUpperLimitPerth.XDataBind = txtAgreeLiquidatedDamagesCumUpperLimitPerth.GetBPMBindingString(masterTable);//累計上限___‰
        rblIsSetLimitofOurTotalLiability1B.XDataBind = rblIsSetLimitofOurTotalLiability1B.GetBPMBindingString(masterTable);//設定我方總賠償責任上限
        txtLimitofOurTotalLiabilityDesc1B.XDataBind = txtLimitofOurTotalLiabilityDesc1B.GetBPMBindingString(masterTable);//上限text
        txtOtherDesc1B.XDataBind = txtOtherDesc1B.GetBPMBindingString(masterTable);//其他說明事項
        //（1 + C）區塊
        rblOurWorkContentId.XDataBind = rblOurWorkContentId.GetBPMBindingString(masterTable);//我方工作內容
        dtpStartDate1C.XDataBind = dtpStartDate1C.GetBPMBindingString(masterTable);//期間
        dtpPaymentTerms1C.XDataBind = dtpPaymentTerms1C.GetBPMBindingString(masterTable);//期間
        txtPaymentTerms1C.XDataBind = txtPaymentTerms1C.GetBPMBindingString(masterTable);//付款條件
        txtExtaxTotalPrice1C.XDataBind = txtExtaxTotalPrice1C.GetBPMBindingString(masterTable);//總價（未稅）
        rblIsSetLimitofOurTotalLiability1C.XDataBind = rblIsSetLimitofOurTotalLiability1C.GetBPMBindingString(masterTable);//總賠償責任上限
        txtOtherDesc1C.XDataBind = txtOtherDesc1C.GetBPMBindingString(masterTable);//其他說明事項

        #region BPM綁定主表資料欄位
        //（2 + A）區塊
        rblTransPatternId2A.XDataBind = rblTransPatternId2A.GetBPMBindingString(masterTable);//交易態樣
        hidTransPattern2A.XDataBind = hidTransPattern2A.GetBPMBindingString(masterTable);
        chkQualityBasis2AId.XDataBind = chkQualityBasis2AId.GetBPMBindingString(masterTable);//品質依據
        hidQualityBasis2A.XDataBind = hidQualityBasis2A.GetBPMBindingString(masterTable);
        chkOtherSideResponsibilitiesId.XDataBind = chkOtherSideResponsibilitiesId.GetBPMBindingString(masterTable);//對方責任事項
        hidOtherSideResponsibilities.XDataBind = hidOtherSideResponsibilities.GetBPMBindingString(masterTable);
            

        hidQualityBasis2A.Express = string.Format("javascript('QualityBasis2AIdValueChange',{0})", chkQualityBasis2AId.XDataBind);
        hidQualityBasis2A.HiddenExpress = string.Format("javascript('QualityBasis2AIdValueChange',{0})", chkQualityBasis2AId.XDataBind);

        txtTransPattern2A_OtherDesc.XDataBind = txtTransPattern2A_OtherDesc.GetBPMBindingString(masterTable);
        txtProductName2A.XDataBind = txtProductName2A.GetBPMBindingString(masterTable);
        txtProductOriginalFactoryOrMfr.XDataBind = txtProductOriginalFactoryOrMfr.GetBPMBindingString(masterTable);
        txtPaymentTerms2A.XDataBind = txtPaymentTerms2A.GetBPMBindingString(masterTable);
        txtQualityBasis2A_OtherDesc.XDataBind = txtQualityBasis2A_OtherDesc.GetBPMBindingString(masterTable);//品質依據-其他
        rblIsSetLiquidatedDamages.XDataBind = rblIsSetLiquidatedDamages.GetBPMBindingString(masterTable);//是否需設定逾期違約金(Y/N)
        txtOtherDesc2A.XDataBind = txtOtherDesc2A.GetBPMBindingString(masterTable);//其他說明事項

        //測試2c Non-OrderTypeId(db欄位) 有-無法儲存
        rblNon_OrderTypeId.XDataBind = rblNon_OrderTypeId.GetBPMBindingString(masterTable);


        //dtpAcceptDate.XDataBind = dtpAcceptDate.GetBPMBindingString(masterTable);
        //atcFromName.XDataBindText = atcFromName.GetBPMBindingString(tableName: masterTable, colName: "FromName");
        //atcFromName.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform112_deptno", "部門簡稱") });
        //atcFromName.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform112_deptabbv", "部門中文")});
        #endregion


        //（2 + B）區塊
        txtOwnerProjectName.XDataBind = txtOwnerProjectName.GetBPMBindingString(masterTable);
        txtOwnerProjectContent.XDataBind = txtOwnerProjectContent.GetBPMBindingString(masterTable);
        txtSupAgreedItems.XDataBind = txtSupAgreedItems.GetBPMBindingString(masterTable);
        //（2 + C）區塊
        rblTypeId2C.XDataBind = rblTypeId2C.GetBPMBindingString(masterTable);//類型
        rblNon_OrderTypeId.XDataBind = rblNon_OrderTypeId.GetBPMBindingString(masterTable);//內部顧問 、產學合作、其他
        txtNon_Order_OtherDesc.XDataBind = txtNon_Order_OtherDesc.GetBPMBindingString(masterTable);
        txtOurOrderContent.XDataBind = txtOurOrderContent.GetBPMBindingString(masterTable);
        txtInternalConsFee.XDataBind = txtInternalConsFee.GetBPMBindingString(masterTable);
        txtInternalConsPaymentTerms.XDataBind = txtInternalConsPaymentTerms.GetBPMBindingString(masterTable);
        dtpInternalConsStartDate.XDataBind = dtpInternalConsStartDate.GetBPMBindingString(masterTable);//期間起
        dtpInternalConsEndDate.XDataBind = dtpInternalConsEndDate.GetBPMBindingString(masterTable);//期間迄
        txtIndustryUnivCoopProjectName.XDataBind = txtIndustryUnivCoopProjectName.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopTotalCost.XDataBind = txtIndustryUnivCoopTotalCost.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopPaymentTerms.XDataBind = txtIndustryUnivCoopPaymentTerms.GetBPMBindingString(masterTable);
        dtpIndustryUnivCoopStartDate.XDataBind = dtpIndustryUnivCoopStartDate.GetBPMBindingString(masterTable);
        dtpIndustryUnivCoopEndDate.XDataBind = dtpIndustryUnivCoopEndDate.GetBPMBindingString(masterTable);
        rblIndustryUnivCoopIPRId.XDataBind = rblIndustryUnivCoopIPRId.GetBPMBindingString(masterTable);
        txtIndustryUnivCoopIPR_OtherDesc.XDataBind = txtIndustryUnivCoopIPR_OtherDesc.GetBPMBindingString(masterTable);
        txtOtherContent.XDataBind = txtOtherContent.GetBPMBindingString(masterTable);
        txtOtherDesc2C.XDataBind = txtOtherDesc2C.GetBPMBindingString(masterTable);

        //（3 + D）區塊
        rblLeaseSubjectMatterId.XDataBind = rblLeaseSubjectMatterId.GetBPMBindingString(masterTable);
        hidLeaseSubjectMatterId.XDataBind = hidLeaseSubjectMatterId.GetBPMBindingString(masterTable);
        txtLeaseSubjectMatter_OtherDesc.XDataBind = txtLeaseSubjectMatter_OtherDesc.GetBPMBindingString(masterTable);
        rblLeasePurposeId.XDataBind = rblLeasePurposeId.GetBPMBindingString(masterTable);
        hidLeasePurpose.XDataBind = hidLeasePurpose.GetBPMBindingString(masterTable);
        txtLeasePurpose_OtherDesc.XDataBind = txtLeasePurpose_OtherDesc.GetBPMBindingString(masterTable);
        txtMonthlyRent.XDataBind = txtMonthlyRent.GetBPMBindingString(masterTable);
        txtMonthlyRentTotalRent.XDataBind = txtMonthlyRentTotalRent.GetBPMBindingString(masterTable);
        txtDeposit.XDataBind = txtDeposit.GetBPMBindingString(masterTable);//押金
        txtOtherFee.XDataBind = txtOtherFee.GetBPMBindingString(masterTable);//物業、管理等其他費用
        dtpLeaseStartDate.XDataBind = dtpLeaseStartDate.GetBPMBindingString(masterTable);
        dtpLeaseEndDate.XDataBind = dtpLeaseEndDate.GetBPMBindingString(masterTable);
        txtOtherDesc3D.XDataBind = txtOtherDesc3D.GetBPMBindingString(masterTable);


         // 多國語處理
        //InitializeLang();
        lblTitl1.Text= PageLangs.Get("EForm006_DescContent", "每");
        lblTitl2.Text= PageLangs.Get("EForm006_DescContent", "日");
        lblTitl3.Text= PageLangs.Get("EForm006_DescContent", "累計上限");
        lblTitl4.Text= PageLangs.Get("EForm006_DescContent", "以");
        lblTitl5.Text= PageLangs.Get("EForm006_DescContent", "為上限");
        lblTitl6.Text= PageLangs.Get("EForm006_DescContent", "以");
        lblTitl7.Text= PageLangs.Get("EForm006_DescContent", "為上限");
        lblTitl8.Text= PageLangs.Get("EForm006_DescContent", "以");
        lblTitl9.Text= PageLangs.Get("EForm006_DescContent", "為上限");
        lblTitl10.Text= PageLangs.Get("EForm006_DescContent", "每日");
        foreach (ListItem listItem in chkQualityBasis2AId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm106_Require_{0}", listItem.Value), listItem.Text);
        }

        chkQualityBasis2AId.Text = PageLangs.Get("EForm106_Require", "品質依據");

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM106Service srv)
    {
        //LoginUser.CoCode = "";
        ////委託人function
        //atcDelegate.DataSource = srv.GetDelegate();//service裡面的sql
        //atcDelegate.DataBind();
        ////值星主管function
        //atcOD.DataSource = srv.GetOD(LoginUser.UserID);
        //atcOD.DataBind();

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
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br/>

                    <!--主要欄位-->
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_DutyDate", "負責業務")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlSalesmanEmpNo" runat="server" >
                                <%--<asp:ListItem Value="0" Text="請選擇"></asp:ListItem>
                                <asp:ListItem Value="1" Text="停車位申請單"></asp:ListItem>
                                <asp:ListItem Value="2" Text="台北汽車臨停申請單"></asp:ListItem>--%>
                                
                            </aspxform:XDropDownList>
                        </div>
                        
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm012_DutyArea", "系統自動帶出分機")%>
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "需求")%>
                        </div>
                        <div class="col-10 ContentB" id="divCarClassRadio">
                            <aspxform:XTextBox ID="disContractRequirementId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblContractRequirementId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="2" id="rblContractRequirementId_2" type="radio" name="ContractRequirementIdOptions" Text="既有合約（續約、增補）" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="1" id="rblContractRequirementId_1" type="radio" name="ContractRequirementIdOptions" Text="新約審閱、新約撰寫"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_DutyArea", "簽約人")%>
                        </div>
                        <div class="col-10 ContentB " >           
                 
                            <table class="table table-bordered">
                                <tr>
                                    <th style="width: 10%; background-color: #DCDCDC"><%=PageLangs.Get("EForm012_DutyArea", "我方")%></th>
                                    <th><%=PageLangs.Get("EForm012_DutyArea", "(系統依表單別自動帶入)")%></th>

                                    <th colspan="4">
                                        <%--<aspxform:XCheckBoxList ID="chkOurSideItem_2" runat="server"></aspxform:XCheckBoxList>關企共簽</th>--%>
                                        <aspxform:XCheckBoxList ID="chkOurSideItemId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Text="正確" Value="1" />
                                            <asp:ListItem Text="關企共簽" Value="2" />
                                        </aspxform:XCheckBoxList>
                                        <%-- <aspxform:XTextBox ID="txtOurSideItemDesc" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>--%>
                                </tr>


                                <tr>
                                    <td rowspan="3" style="background-color: #DCDCDC">對方</td>
                                    <td>統編/統一社會信用代碼/身分證</td>
                                    <td>全名</td>
                                    <td>對方身分</td>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XTextBox ID="txtOtherSideCompilation" runat="server" Rows="5" cols="20" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtOtherSideFullName" runat="server" Rows="5" cols="20" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XRadioButtonList ID="rblOurSideIdentityId" runat="server" BorderColor="#DCDCDC" BorderWidth="1">
                                            <asp:ListItem Value="1" id="rblOurSideIdentityId_1" type="radio" name="OurSideIdentityOptions" Text="客戶、業主、總包" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblOurSideIdentityId_2" type="radio" name="OurSideIdentityOptions" Text="供應商、原廠、下包"></asp:ListItem>
                                            <asp:ListItem Value="3" id="rblOurSideIdentityId_3" type="radio" name="OurSideIdentityOptions" Text="租賃權利人（房東、設備所有權人）"></asp:ListItem>
                                            <asp:ListItem Value="4" id="rblOurSideIdentityId_4" type="radio" name="OurSideIdentityOptions" Text="銀行、投資相關"></asp:ListItem>
                                            <asp:ListItem Value="5" id="rblOurSideIdentityId_5" type="radio" name="OurSideIdentityOptions" Text="通路商"></asp:ListItem>
                                            <asp:ListItem Value="6" id="rblOurSideIdentityId_6" type="radio" name="OurSideIdentityOptions" Text="其他"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                    </td>

                                </tr>
                                <tr>
                                    <td colspan="3">(對方多人時，自增欄位)</td>
                                </tr>

                            </table>
           
                       </div>
                    </div>
                  
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "文件")%>
                        </div>
                        <div class="col-10 ContentB" id="divContractTypeId">
                            <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblContractTypeId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblContractTypeId_1" type="radio" name="ContractTypeIdOptions" Text="保密合約" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblContractTypeId_2" type="radio" name="ContractTypeIdOptions" Text="非保密合約，請填寫完整正確合約名稱"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                            <aspxform:XTextBox ID="txtContractName" runat="server"  BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                        </div>

                    </div>


                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" >
                            <%=PageLangs.Get("EForm054_CarClass", "標的")%>
                        </div>
                        <div class="col-10 ContenC" id="divContractTargetId" >
                            <aspxform:XRadioButtonList ID="rblContractTargetId" runat="server" RepeatDirection="Vertical" >                              
                                <asp:ListItem Value="A" id="rblContractTargetId_1" type="radio" name="ContractTargetOptions" Text="產品、材料、設備" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="B" id="rblContractTargetId_2" type="radio" name="ContractTargetOptions" Text="工程（包括拆分的材料包）"></asp:ListItem>
                                <asp:ListItem Value="C" id="rblContractTargetId_3" type="radio" name="ContractTargetOptions" Text="顧問、勞務（例如環評環測、物流倉儲、廢棄物清除、維護保養、產學合作等）" ></asp:ListItem>
                                <asp:ListItem Value="D" id="rblContractTargetId_4" type="radio" name="ContractTargetOptions" Text="租賃建物、土地、設備等"></asp:ListItem>
                                <asp:ListItem Value="E" id="rblContractTargetId_5" type="radio" name="ContractTargetOptions" Text="銀行、投資相關" ></asp:ListItem>
                                <asp:ListItem Value="F" id="rblContractTargetId_6" type="radio" name="ContractTargetOptions" Text="其他" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
<%--                            <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-10" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>
                        </div>
                    </div>

                     <h2></h2>       
                    
                    <div class="table-responsive" id="div_1A" style="display:none;">
                    <!--名細區塊（1 + A）區塊-->
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "交易態樣")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="XTextBox2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblTransPatternId1A" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblTransPatternId1A_1" type="radio" name="TransPatternId1AOptions" Text="現品銷售" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblTransPatternId1A_2" type="radio" name="TransPatternId1AOptions" Text="寄售"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblTransPatternId1A_3" type="radio" name="TransPatternId1AOptions" Text="代工"></asp:ListItem>
                                <asp:ListItem Value="4" id="rblTransPatternId1A_4" type="radio" name="TransPatternId1AOptions" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtTransPattern1A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "產品名（大類通稱，非料號）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductName1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "供應商")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtSupplier" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        
                            <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "交期、價格")%>
                        </div>
                         <div class="col-10 ContentB" >
                             <aspxform:XRadioButtonList ID="rblDeliveryDatePriceId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblDeliveryDatePriceId_1" type="radio" name="ContractRequirementIdOptions" Text="長期合約，依各訂單" Selected="True"></asp:ListItem>
                                 <asp:ListItem Value="2" id="rblDeliveryDatePriceId_2" type="radio" name="ContractRequirementIdOptions" Text="單次交易合約，交貨日">                                 </asp:ListItem>
                            <asp:ListItem Value="3" id="rblDeliveryDatePriceId_3" type="radio" name="DeliveryDatePriceIdOptions" Text="其他" >                            </asp:ListItem>
                            </aspxform:XRadioButtonList>
                             <aspxform:XTextBox ID="txtDeliveryDatePriceId_1" BorderWidth="1" BorderColor="#DCDCDC" runat="server" AssociatedControlID="rblDeliveryDatePriceId_1" />
                             <aspxform:XTextBox ID="txtDeliveryDatePriceId_2" BorderWidth="1" BorderColor="#DCDCDC" runat="server" AssociatedControlID="rblDeliveryDatePriceId_1" Enabled="false"/>

                         </div>
                    </div>
                
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB"> 
                                <aspxform:XTextBox ID="txtPaymentTerms1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "我方責任事項 ")%>
                            </div>
                            <div class="col-10 ContentB BrText AlignL">
                            <aspxform:XCheckBoxList ID="chkOurResponsibilitiesId1A" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="交貨" Value="1" />
                                        <asp:ListItem Text="安裝" Value="2" />
                                        <asp:ListItem Text="保固（期間" Value="3" />
                                        <asp:ListItem Text="其他" Value="4" />
                                     </aspxform:XCheckBoxList>
                        </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "品質依據")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkQualityBasisId1A" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="規格書" Value="1" />
                                        <asp:ListItem Text="訂單" Value="2" />
                                        <asp:ListItem Text="其他" Value="3" />
                                     </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtQualityBasis1A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "如為寄庫交易，客戶領用期限")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsHasCustomerUsePeriod" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsHasCustomerUsePeriod_Y" type="radio" name="IsHasCustomerUsePeriodOptions" Text="有，交貨有，交貨後___" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsHasCustomerUsePeriod_N" type="radio" name="IsHasCustomerUsePeriodOptions" Text="無"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtCustomerUsePeriodAfterDeliveryDesc" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "是否設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1A" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1A_Y" type="radio" name="IsSetLimitofOurTotalLiability1AOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1A_N" type="radio" name="IsSetLimitofOurTotalLiability1AOptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl6" runat="server"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl7" runat="server"></aspxform:XLabel></br>
                        </div>

                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc1A" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                            </div>
                        </div>


                    </div>

                    <div class="table-responsive" id="div_1B" style="display:none;">
                    <!--名細區塊（1 + B）區塊-->
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "工程名稱")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtProjectName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "共同投標、聯合承攬")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblIsJointBiddingOrContracting" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsJointBiddingOrContracting_Y" type="radio" name="IsJointBiddingOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsJointBiddingOrContracting_N" type="radio" name="IsJointBiddingOptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <span class="font-red">*<%=PageLangs.Get("EForm106_CarClass", "提醒向財務申請背書保證額度")%></span>
                        </div>
                    </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "業主訂單、得標通知")%>
                        </div>
                        <div class="col-10 ContentB" >
                            [上傳欄位]
                        </div>
                    </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "我方責任事項（可複選）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkOurResponsibilitiesId1B" runat="server" RepeatDirection="Horizontal" >
                                        <asp:ListItem Text="設計" Value="1" />
                                        <asp:ListItem Text="材料採購 " Value="2" />
                                        <asp:ListItem Text="施工" Value="3" />
                                        <asp:ListItem Text="太陽能核備作業辦理" Value="4" />
                                        <asp:ListItem Text="保固（期間_______）" Value="5" />
                                     </aspxform:XCheckBoxList>
                                    <aspxform:XLabel ID="XLabel1" runat="server" Text="[上傳報價單]"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "工期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="XLabel3" runat="server" Text="開工日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="dtpStartDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="完工日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="dtpEndDate1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel4" runat="server" Text="試車期"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="dtpTrialPeriodStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" /></br>
                                <aspxform:XDateTimePicker ID="dtpTrialPeriodEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel5" runat="server" Text="預計驗收通過日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="dtpEstimatedAccDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                    
                            </div>
                        </div>


                         <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "目前工程進度")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtCurrentProjectProgress" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                        </div>
                    </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "「未稅」總價")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtExtaxTotalPrice1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "計價模式")%>
                        </div>
                        <div class="col-10 ContentB" >                        
                            <aspxform:XRadioButtonList ID="rblPricingModelId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblPricingModelId_1" type="radio" name="PricingModelIdOptions" Text="固定總價" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblPricingModelId_2" type="radio" name="PricingModelIdOptions" Text="固定單價＋實作實算"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblPricingModelId_3" type="radio" name="PricingModelIdOptions" Text="實際發包成本＋管理利潤"></asp:ListItem>
                                <asp:ListItem Value="4" id="rblPricingModelId_4" type="radio" name="PricingModelIdOptions" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtPricingModel_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "付款條件 ")%>
                        </div>
                        <div class="col-10 ContentB" >  
                            <aspxform:XTextBox ID="txtPaymentTerms1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "業主付款項目")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblIsHasOwnerPaymentItem" runat="server" RepeatDirection="Vertical">
                                <asp:ListItem Value="NO" id="rblIsHasOwnerPaymentItem_N" type="radio" name="IsHasOwnerPaymentItemOptions" Text="無" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="YES" id="rblIsHasOwnerPaymentItem_Y" type="radio" name="IsHasOwnerPaymentItemOptions" Text="有=>是否已註記在報價單中"></asp:ListItem>   
                            </aspxform:XRadioButtonList>
                            <aspxform:XRadioButtonList ID="rblIsOwnerPaymentItemNotedInTheQuotation" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="NO" id="rblIsOwnerPaymentItemNotedInTheQuotation_Y" type="radio" name="IsOwnerPaymentItemNotedInTheQuotationOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="YES" id="rblIsOwnerPaymentItemNotedInTheQuotation_N" type="radio" name="IsOwnerPaymentItemNotedInTheQuotationOptions" Text="否，請說明業主付款項目"></asp:ListItem>   
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtOwnerPaymentItemDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                      <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "履約擔保")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkPerfBondId" runat="server" RepeatDirection="Vertical">
                                        <asp:ListItem Text="工程期間，額度 ____________，方式" Value="1" />
                                        <asp:ListItem Text="保固 ，額度 ____________，方式" Value="2" />
                                        <asp:ListItem Text="其他" Value="3" />
                                     </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtPerfBond_OtherDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                         
                            <aspxform:XCheckBoxList ID="chkPerfBondProjectPeriodId" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="銀行保函" Value="1" />
                                        <asp:ListItem Text="票據" Value="2" />
                                        <asp:ListItem Text="其他" Value="3" />
                                     </aspxform:XCheckBoxList>
                                <aspxform:XCheckBoxList ID="chkPerfBondWarrantyId" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="銀行保函" Value="1" />
                                        <asp:ListItem Text="票據" Value="2" />
                                        <asp:ListItem Text="其他" Value="3" />
                                     </aspxform:XCheckBoxList>
                            </div>
                        </div>
                        <div class="row TBborder" >
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm054_CarClass", "是否同意逾期違約金")%>
                            </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="IsAgreeLiquidatedDamages" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsAgreeLiquidatedDamages_Y" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="IsAgreeLiquidatedDamages_N" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XLabel ID="lblTitl1" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesDays" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblTitl2" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesDaysPerth" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XLabel ID="XLabel9" runat=server text="‰ ,"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTitl3" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtAgreeLiquidatedDamagesCumUpperLimitPerth" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XLabel ID="XLabel7" runat=server text="‰"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "設定我方總賠償責任上限")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1B" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1B_Y" type="radio" name="IsSetLimitofOurTotalLiability1BOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1B_N" type="radio" name="IsSetLimitofOurTotalLiability1BOptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XLabel ID="lblTitl4" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblTitl5" runat="server"></aspxform:XLabel></br>
                        </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有)")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc1B" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>



                        </div>

                    
                    <div class="table-responsive" id="div_1C" style="display:none;">
                    <!--名細區塊（1 + C）區塊-->
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" >
                            <%=PageLangs.Get("EForm106_CarClass", "我方工作內容")%>
                        </div>
                        <div class="col-10 ContenC" >
                            <aspxform:XRadioButtonList ID="rblOurWorkContentId" runat="server" RepeatDirection="Vertical" >                              
                                <asp:ListItem Value="1" id="rblOurWorkContentId_1" type="radio" name="OurWorkContentIdOptions" Text="設備相關服務（設備名稱" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblOurWorkContentId_2" type="radio" name="OurWorkContentIdOptions" Text="環境評估、監測"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblOurWorkContentId_3" type="radio" name="OurWorkContentIdOptions" Text="太陽能維運" ></asp:ListItem>
                                <asp:ListItem Value="4" id="rblOurWorkContentId_4" type="radio" name="OurWorkContentIdOptions" Text="廢棄物清除"></asp:ListItem>
                                <asp:ListItem Value="5" id="rblOurWorkContentId_5" type="radio" name="OurWorkContentIdOptions" Text="運動服務" ></asp:ListItem>
                                <asp:ListItem Value="6" id="rblOurWorkContentId_6" type="radio" name="OurWorkContentIdOptions" Text="其他" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
<%--                            <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-10" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>
                        </div>
                            </div>
                        
                        <%--<div class="row TBborder" >
                        <div class="col-2 Title bg-gray" >
                            <%=PageLangs.Get("EForm106_CarClass", "期間")%>
                        </div>
                        <div class="col-10 ContenB" >
                            <aspxform:XDateTimePicker ID="dtpStartDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XDateTimePicker ID="dtpPaymentTerms1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                            </div>--%>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "期間")%>
                        </div>
                        <div class="col-10 ContentA AlignL">                          
                            <aspxform:XDateTimePicker ID="dtpStartDate1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XDateTimePicker ID="dtpPaymentTerms1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            
                            <!--控件對應
                            <aspxform:XDateTimePicker id="dtpValidityDateS" runat="server" Width="200px" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                            <div class="symbol">&nbsp;~&nbsp; 
                            </div>
                            <aspxform:XDateTimePicker id="dtpValidityDateE" runat="server" Width="200px" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>-->
                        </div>
                    </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "總價（未稅）")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtExtaxTotalPrice1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB"> 
                                <aspxform:XTextBox ID="txtPaymentTerms1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblIsSetLimitofOurTotalLiability1C" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsSetLimitofOurTotalLiability1C_Y" type="radio" name="IsSetLimitofOurTotalLiability1COptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsSetLimitofOurTotalLiability1C_N" type="radio" name="IsSetLimitofOurTotalLiability1COptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl8" runat="server"></aspxform:XLabel></br>
                                <aspxform:XTextBox ID="txtLimitofOurTotalLiabilityDesc1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblTitl9" runat="server"></aspxform:XLabel></br>
                            </div>
                        </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有)")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtOtherDesc1C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>
                    </div>

                    <div class="table-responsive" id="div_2A" style="display: block;">
                        <!--名細區塊（2 + A）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "交易態樣")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblTransPatternId2A" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblTransPatternId2A_1" type="radio" name="TransPatternId2AOptions" Text="現品經銷" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblTransPatternId2A_2" type="radio" name="TransPatternId2AOptions" Text="佣金代理"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTransPatternId2A_3" type="radio" name="TransPatternId2AOptions" Text="代工"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblTransPatternId2A_4" type="radio" name="TransPatternId2AOptions" Text="代工"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblTransPatternId2A_5" type="radio" name="TransPatternId2AOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <div style="display: none">
                                    <aspxform:XTextBox ID="hidTransPattern2A" runat="server" HiddenInput="true" Style="text-align: Left; display: none;"></aspxform:XTextBox>
                                </div>
                                <aspxform:XTextBox ID="txtTransPattern2A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "產品名（大類通稱，非料號）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductName2A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "產品原廠製造商（如簽約對象非原廠")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtProductOriginalFactoryOrMfr" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtPaymentTerms2A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "品質依據")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkQualityBasis2AId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="規格書" Value="1" />
                                    <asp:ListItem Text="訂單" Value="2" />
                                    <asp:ListItem Text="其他" Value="3" />
                                </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="hidQualityBasis2A" runat="server" HiddenInput="true"></aspxform:XTextBox>                            
                                <aspxform:XTextBox ID="txtQualityBasis2A_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray Border-right">
                            <%=PageLangs.Get("EForm106_CarClass", "如選 現品經銷")%>                          
                        </div>
                        <div class="col-10">
                        <div class="row TBNOborder">
                            <div class="col-12 Border-right">
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                        <aspxform:XLabel ID="XLabel11" runat="server" Text="授權區域"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">                                     
                                    <aspxform:XCheckBoxList ID="XCheckBoxList1" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="台灣" Value="1" />
                                        <asp:ListItem Text="中國" Value="2" />
                                        <asp:ListItem Text="新加坡" Value="3" />
                                        <asp:ListItem Text="馬來西亞" Value="4" />
                                        <asp:ListItem Text="美國" Value="5" />
                                        <asp:ListItem Text="日本" Value="6" />
                                        <asp:ListItem Text="其他" Value="7" />
                                    </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txtSpotDistributionAuthArea_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                        <aspxform:XLabel ID="XLabel12" runat=server text="獨家"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">
                                            <aspxform:XTextBox ID="XTextBox78" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XRadioButtonList ID="rblIsSpotDistributionExclusive" runat="server" RepeatDirection="Vertical">
                                            <asp:ListItem Value="N" id="rblIsSpotDistributionExclusive_N" type="radio" name="IsSpotDistributionExclusiveOptions" Text="否" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="Y" id="rblIsSpotDistributionExclusive_Y" type="radio" name="IsSpotDistributionExclusiveOptions" Text="是"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                    <aspxform:XRadioButtonList ID="rblSpotDistributionExclusiveItemId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblSpotDistributionExclusiveItemId_1" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="獨家範圍" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblSpotDistributionExclusiveItemId_2" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="全區域"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblSpotDistributionExclusiveItemId_3" type="radio" name="SpotDistributionExclusiveItemIdOptions" Text="約定客戶 上傳客戶名單"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-3 Title">
                                       <aspxform:XLabel ID="XLabel13" runat=server text="我方可否經營競爭性商品"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">
                                            <aspxform:XRadioButtonList ID="rblIsSpotDistributionOperateCompetProd" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y" id="rblIsSpotDistributionOperateCompetProd_Y" type="radio" name="IsSpotDistributionOperateCompetProdOptions" Text="可" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="N" id="rblIsSpotDistributionOperateCompetProd_N" type="radio" name="IsSpotDistributionOperateCompetProdOptions" Text="不可"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                        <aspxform:XLabel ID="XLabel14" runat=server text="，請說明同意受限 原因"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="XTextBox4" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                        </div>
                       </div>
                    </div>

                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray Border-right">
                            <%=PageLangs.Get("EForm106_CarClass", "如選 佣金代理")%>                          
                        </div>
                        <div class="col-10">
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
                                    <aspxform:XTextBox ID="txtCommAgencyAuthorizedArea_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                        <aspxform:XLabel ID="XLabel16" runat=server text="獨家"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">
                                        <aspxform:XRadioButtonList ID="rblIsCommAgencyExclusive" runat="server" RepeatDirection="Vertical">
                                            <asp:ListItem Value="N" id="rblIsCommAgencyExclusive_N" type="radio" name="IsCommAgencyExclusiveOptions" Text="否" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="Y" id="rblIsCommAgencyExclusive_Y" type="radio" name="IsCommAgencyExclusiveOptions" Text="是"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                    <aspxform:XRadioButtonList ID="rblCommAgencyExclusiveItemId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblCommAgencyExclusiveItemId_1" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="獨家範圍" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblCommAgencyExclusiveItemId_2" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="全區域"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblCommAgencyExclusiveItemId_3" type="radio" name="CommAgencyExclusiveItemIdOptions" Text="約定客戶 上傳客戶名單"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                       <aspxform:XLabel ID="XLabel17" runat=server text="我方可否經營競爭性商品"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">
                                            <aspxform:XRadioButtonList ID="rblIsCommAgencyOperateCompetitiveProd" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y" id="rblIsCommAgencyOperateCompetitiveProd_Y" type="radio" name="IsCommAgencyOperateCompetitiveProdOptions" Text="可" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="N" id="rblIsCommAgencyOperateCompetitiveProd_N" type="radio" name="IsCommAgencyOperateCompetitiveProdOptions" Text="不可"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                        <aspxform:XLabel ID="XLabel18" runat=server text="，請說明同意受限 原因"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="txtCommAgencyOperateCompetitiveProdDesc" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                       <aspxform:XLabel ID="XLabel19" runat=server text="「未稅」佣金=客戶"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                    <div class="DownText">
                                        <aspxform:XRadioButtonList ID="rblCommAgencyTaxCommId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblCommAgencyTaxCommId_1" type="radio" name="CommAgencyTaxCommIdOptions" Text="含稅" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblCommAgencyTaxCommId_2" type="radio" name="CommAgencyTaxCommIdOptions" Text="未稅"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                        <aspxform:XLabel ID="XLabel23" runat=server text="未稅訂單金額 X"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="txtCommAgencyTaxOrderAmount" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                              <aspxform:XLabel ID="XLabel20" runat=server text="%"></aspxform:XLabel>
                                        </div>
                                        </div>
                                        </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                        <aspxform:XLabel ID="XLabel22" runat="server" Text="付款條件"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">                                     
                                    <aspxform:XRadioButtonList ID="rblCommAgencyPaymentTermId2A" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblCommAgencyPaymentTermId2A_1" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶下單" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblCommAgencyPaymentTermId2A_2" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="交貨"></asp:ListItem>
                                       <asp:ListItem Value="3" id="rblCommAgencyPaymentTermId2A_3" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="客戶付款" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="4" id="rblCommAgencyPaymentTermId2A_4" type="radio" name="CommAgencyPaymentTermId2AOptions" Text="其他"></asp:ListItem>                                    
                                    </aspxform:XRadioButtonList>
                                    <aspxform:XTextBox ID="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            <aspxform:XLabel ID="XLabel24" runat=server text="後，"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="XTextBox6" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                            <aspxform:XLabel ID="XLabel25" runat=server text="天"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-3 Title">
                                       <aspxform:XLabel ID="XLabel21" runat=server text="如對方隱匿客戶訂單，效果"></aspxform:XLabel>
                                    </div>
                                    <div class="col-9">
                                        <div class="DownText">
                                        <aspxform:XTextBox ID="txtCommAgencyEffect" CssClass="w-100" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>                         
                        </div>
                       </div>
                    </div>

                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray Border-right">
                            <%=PageLangs.Get("EForm106_CarClass", "如選 採購或代工")%>                          
                        </div>
                        <div class="col-10">
                        <div class="row TBNOborder">
                            <div class="col-12 Border-right">
                                <div class="row Border-bottom">
                                    <div class="col-1 Title">
                                        <aspxform:XLabel ID="XLabel26" runat="server" Text="交期"></aspxform:XLabel>
                                    </div>
                                    <div class="col-11">
                                        <div class="DownText">                                     
                                        <aspxform:XRadioButtonList ID="rblProcurementOrOEMDeliveryDateId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblProcurementOrOEMDeliveryDateId_1" type="radio" name="IsSpotDistributionExclusiveOptions" Text="長期合約，依各訂單" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblProcurementOrOEMDeliveryDateId_2" type="radio" name="IsSpotDistributionExclusiveOptions" Text="單次交易合約，交貨日"></asp:ListItem>
                                            <asp:ListItem Value="3" id="rblProcurementOrOEMDeliveryDateId_3" type="radio" name="IsSpotDistributionExclusiveOptions" Text="其他"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                            <aspxform:XDateTimePicker ID="dtpProcurementOrOEMDeliveryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                    <aspxform:XTextBox ID="txtProcurementOrOEMDeliveryDate_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="row Border-bottom">
                                    <div class="col-1 Title">
                                        <aspxform:XLabel ID="XLabel27" runat=server text="價格"></aspxform:XLabel>
                                    </div>
                                    <div class="col-11">
                                        <div class="DownText">
                                            <aspxform:XRadioButtonList ID="rblProcurementOrOEMPriceItemId" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="1" id="rblProcurementOrOEMPriceItemId_1" type="radio" name="IsSpotDistributionExclusiveOptions" Text="長期合約，依各訂單" Selected="True"></asp:ListItem>
                                            <asp:ListItem Value="2" id="rblProcurementOrOEMPriceItemId_2" type="radio" name="IsSpotDistributionExclusiveOptions" Text="單次交易合約，交貨日____"></asp:ListItem>
                                            <asp:ListItem Value="3" id="rblProcurementOrOEMPriceItemId_3" type="radio" name="IsSpotDistributionExclusiveOptions" Text="其他"></asp:ListItem>
                                        </aspxform:XRadioButtonList>
                                            <aspxform:XDateTimePicker ID="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                    <aspxform:XTextBox ID="XTextBox5" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            
                        </div>
                       </div>
                    </div>


                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "對方責任事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkOtherSideResponsibilitiesId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="交貨" Value="1" />
                                    <asp:ListItem Text="安裝" Value="2" />
                                    <asp:ListItem Text="交貨___月內製造產品" Value="3" />
                                    <asp:ListItem Text="保固 ，驗收後個月" Value="4" />
                                    <asp:ListItem Text="其他" Value="5" />
                                </aspxform:XCheckBoxList>
                                <div style="display: none">
                                    <aspxform:XTextBox ID="hidOtherSideResponsibilities" runat="server" HiddenInput="true" Style="text-align: Left; display: none;"></aspxform:XTextBox>
                                </div>
                                <aspxform:XTextBox ID="txtOtherSideResponsibilities_OtherDesc" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "是否需設定逾期違約金")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsSetLiquidatedDamages" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="rblIsSetLiquidatedDamages_Y" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="是" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblIsSetLiquidatedDamages_N" type="radio" name="IsAgreeLiquidatedDamagesOptions" Text="否"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="lblTitl10" runat="server"></aspxform:XLabel></br>
                            <aspxform:XTextBox ID="txtLiquidatedDamagesDailyPercent" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <aspxform:XLabel ID="XLabel8" runat="server">%</aspxform:XLabel></br>
                      
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc2A" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive" id="div_2B" style="display:block;">                   
                    <!--名細區塊（2 + B）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "對應業主工程名稱")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOwnerProjectName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "發包內容")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOwnerProjectContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            [上傳採購單 ] 上傳報價單
                            </div>
                           
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "採購單以外，需再另以合約補充約定的事項")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtSupAgreedItems" runat="server" BorderColor="#DCDCDC" TextMode="MultiLine" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        </div>

                    <div class="table-responsive" id="div_2C" style="display:block;">                   
                    <!--名細區塊（2 + C）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "類型")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblTypeId2C" runat="server" RepeatDirection="Vertical">
                                <asp:ListItem Value="1" id="rblTypeId2C_1" type="radio" name="TypeId2COptions" Text="我方接單後的發包" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblTypeId2C_2" type="radio" name="TypeId2COptions" Text="非接單後的發包"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XLabel ID="XLabel6" runat=server text="("></aspxform:XLabel>
                              <aspxform:XRadioButtonList ID="rblNon_OrderTypeId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="2A" id="rblNon_OrderTypeId_1" type="radio" name="Non-OrderTypeIdOptions" Text="內部顧問" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2B" id="rblNon_OrderTypeId_2" type="radio" name="Non-OrderTypeIdOptions" Text="產學合作"></asp:ListItem>
                                <asp:ListItem Value="2C" id="rblNon_OrderTypeId_3" type="radio" name="Non-OrderTypeIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="txtNon_Order_OtherDesc" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_OurOrderContent", "如選我方接單後的發包")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                          <div class="col-2 ContentA AlignL">
                                              <%=PageLangs.Get("EForm106_OurOrderContent", "發包內容")%>
                                              </div>
                                                <div class="col-10 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtOurOrderContent" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>                                            
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <aspxform:XLabel ID="XLabel35" runat="server" Text="[上傳客戶訂單或合約][上傳報價單] [上傳我方採購單 (optional)]"></aspxform:XLabel>
                                                
                                                </div>

                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_CarClass", "非接單後的發包 內部顧問")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "顧問事項")%>
                                                    <aspxform:XTextBox ID="txtInternalConsMatters" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </div>
                                                    
                                            </div>

                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "顧問費")%>
                                                    <aspxform:XTextBox ID="txtInternalConsFee" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <%=PageLangs.Get("EForm106_CarClass", "（請填「含」營業稅、代扣繳所得稅 二代健保費的金額）")%>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "付款條件")%>
                                                    <aspxform:XTextBox ID="txtInternalConsPaymentTerms" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "期間，起")%>
                                                    <aspxform:XDateTimePicker ID="dtpInternalConsStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                    <%=PageLangs.Get("EForm106_CarClass", "，迄")%>
                                                    <aspxform:XDateTimePicker ID="dtpInternalConsEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_CarClass", "如選非接單後的發包 產學合作")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "計畫名稱")%>
                                                    <aspxform:XTextBox ID="txtIndustryUnivCoopProjectName" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                    <aspxform:XLabel ID="XLabel38" runat="server" Text="上傳計劃書"></aspxform:XLabel>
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

                                        <div class="row  Border-bottom" >
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XLabel ID="XLabel40" runat="server" Text="期間，起"></aspxform:XLabel>
                                                    <aspxform:XDateTimePicker ID="dtpIndustryUnivCoopStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                    <aspxform:XLabel ID="XLabel41" runat="server" Text="，迄"></aspxform:XLabel>
                                                    <aspxform:XDateTimePicker ID="dtpIndustryUnivCoopEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />

                                                </div>
                                            </div>

                                        </div>

                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                    <aspxform:XLabel ID="XLabel42" runat="server" Text="成果的智財權"></aspxform:XLabel>
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <aspxform:XRadioButtonList ID="rblIndustryUnivCoopIPRId" runat="server" RepeatDirection="Vertical">
                                <asp:ListItem Value="1" id="rblIndustryUnivCoopIPRId_1" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬學校，我方需另支付授權金才可利用計畫成果" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblIndustryUnivCoopIPRId_2" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬學校，但我方可無償自行利用"></asp:ListItem>
                                                    <asp:ListItem Value="3" id="rblIndustryUnivCoopIPRId_3" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="歸屬我方"></asp:ListItem>
                                                    <asp:ListItem Value="4" id="rblIndustryUnivCoopIPRId_4" type="radio" name="IndustryUnivCoopIPRIdOptions" Text="其他約定方式"></asp:ListItem>
                                             </aspxform:XRadioButtonList>
                                                    </div>
                                                  <aspxform:XTextBox ID="txtIndustryUnivCoopIPR_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                                                </div>

                                        </div>        

                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_CarClass", "如選非接單後的發包 其他")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                          <div class="col-2 ContentA AlignL">
                                              <%=PageLangs.Get("EForm106_CarClass", "發包內容")%>
                                              </div>
                                                <div class="col-10 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtOtherContent" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>                                            
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <aspxform:XLabel ID="XLabel44" runat="server" Text="[上傳客戶訂單或合約][上傳報價單] [上傳我方採購單 (optional)]"></aspxform:XLabel>
                                                
                                                </div>

                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>

                                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有)")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc2C" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

</div>

                    <div class="table-responsive" id="div_3D" style="display:none;">                   
                    <!--名細區塊（3 + d）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "租賃標的物")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblLeaseSubjectMatterId" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="1" id="rblLeaseSubjectMatterId_1" type="radio" name="LeaseSubjectMatterIdOptions" Text="不動產 ，地址 ______________________" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblLeaseSubjectMatterId_2" type="radio" name="LeaseSubjectMatterIdOptions" Text="設備"></asp:ListItem>
                                    <asp:ListItem Value="4" id="rblLeaseSubjectMatterId_3" type="radio" name="LeaseSubjectMatterIdOptions" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidLeaseSubjectMatterId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtLeaseSubjectMatter_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "如選不動產，承租目的")%>
                            </div>
                            <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblLeasePurposeId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblLeasePurposeId_1" type="radio" name="LeasePurposeIdOptions" Text="辦公場所" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblLeasePurposeId_2" type="radio" name="LeasePurposeIdOptions" Text="員工宿舍"></asp:ListItem>
                                 <asp:ListItem Value="3" id="rblLeasePurposeId_3" type="radio" name="LeasePurposeIdOptions" Text="倉庫"></asp:ListItem>
                                <asp:ListItem Value="4" id="rblLeasePurposeId_4" type="radio" name="LeasePurposeIdOptions" Text="門市"></asp:ListItem>
                                <asp:ListItem Value="5" id="rblLeasePurposeId_5" type="radio" name="LeasePurposeIdOptions" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidLeasePurpose" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                                <aspxform:XTextBox ID="txtLeasePurpose_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        </div>                                       

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_OurOrderContent", "租賃標的物")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                          <div class="col-2 ContentA AlignL">
                                              <%=PageLangs.Get("EForm106_OurOrderContent", "月租金")%>
                                              </div>
                                                <div class="col-4 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtMonthlyRent" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                </div>   
                                                <div class="col-6 ContentA AlignL">
                                                    <%=PageLangs.Get("EForm106_CarClass", "（請填「含」營業稅、代扣繳所得稅 二代健保費的金額）")%>                                                  
                                                    </div>
                                            </div>
                                            <div class="col-12 ContentA AlignL">
                                                <div class="col-2 ContentA AlignL">
                                                    <%=PageLangs.Get("EForm106_CarClass", "契約期間總租金")%>
                                                    </div>
                                                <div class="col-8 ContentA AlignL">
                                                    <aspxform:XTextBox ID="txtMonthlyRentTotalRent" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "押金")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDeposit" runat="server" BorderColor="#DCDCDC"  BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "物業、管理等其他費用")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherFee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "租賃期間")%>
                            </div>
                            <div class="col-10 ContentB">                               
                                    <aspxform:XDateTimePicker ID="dtpLeaseStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                     <aspxform:XDateTimePicker ID="dtpLeaseEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtOtherDesc3D" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                            </div>
                        </div>

                        </div>

                    <div class="table-responsive" id="div_4E" style="display:block;">                   
                    <!--名細區塊（4 + E）區塊-->
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "如選不動產，承租目的")%>
                            </div>
                            <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblTypeId4E" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblTypeId4E_1" type="radio" name="TypeId4EOptions" Text="銀行 授信銀行" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblTypeId4E_2" type="radio" name="TypeId4EOptions" Text="銀行 非授信銀行"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblTypeId4E_3" type="radio" name="TypeId4EOptions" Text="投資相關"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidType4E" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                               
                        </div>
                        </div>                                       

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray Border-right">
                                <%=PageLangs.Get("EForm106_CarClass", "如選銀行-授信銀行")%>
                            </div>
                            <div class="col-10">
                                <div class="row TBNOborder">
                                    <div class="col-12 Border-right">
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "授信額度")%>
                                                    <aspxform:XTextBox ID="txtCreditBankLineofCredit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                    </div>
                                                    
                                            </div>

                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "授信期間，起")%>
                                                    <aspxform:XDateTimePicker ID="dtpCreditBankStartDate" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XDateTimePicker>
                                                    <%=PageLangs.Get("EForm106_CarClass", "，迄")%>
                                                    <aspxform:XDateTimePicker ID="dtpCreditBankEndDate" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XDateTimePicker>

                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "擔保")%>

                                                    <aspxform:XTextBox ID="XTextBox15" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row Border-bottom">
                                            <div class="col-12 ContentA AlignL">
                                                <div class="DownText">
                                                    <%=PageLangs.Get("EForm106_CarClass", "期間，起")%>
                                                    <aspxform:XDateTimePicker ID="XDateTimePicker4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                    <%=PageLangs.Get("EForm106_CarClass", "，迄")%>
                                                    <aspxform:XDateTimePicker ID="XDateTimePicker5" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>



                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="XTextBox14" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                            </div>
                        </div>

                        </div>


                    <div class="mt-4">
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>


                

            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="Hidden1" runat="server">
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
                //必填欄位
                validateMsg = {
                    txtFormNameValue: '<%= PageLangs.Get("EFormName_054","停車位申請單/台北汽車臨停申請單") %>',
                txtFormName1Value: '<%= PageLangs.Get("EForm054_FormName1Value","停車位申請單") %>',
                txtFormName2Value: '<%= PageLangs.Get("EForm054_FormName2Value","台北汽車臨停申請單") %>',
                ddlAnnounceRangeValue: '<%= PageLangs.Get("EForm054_AnnounceRangeValue","請選擇申請種類") %>',
                rblCarClassValue: '<%= PageLangs.Get("EForm054_CarClassValue","請選擇車輛類別") %>',
                txtCarTypeValue: '<%= PageLangs.Get("EForm054_CarTypeValue","請填寫車輛型式") %>',
                errCarportType: '<%= PageLangs.Get("EForm054_CarportType","收費停車位，申請時間為每年12月1日~20日或6月1日~20日。") %>',
                errCarportTypeTEST: '<%= PageLangs.Get("EForm054_CarportTypeTEST","測試收費停車日期限制") %>',
                ddlCarTypeValue: '<%= PageLangs.Get("EForm054_CarTypeValue","請選擇車輛型式") %>',
                txtCarCCValue: '<%= PageLangs.Get("EForm054_CarCCValue","請填寫排氣量") %>',
                txtCarNOValue: '<%= PageLangs.Get("EForm054_CarNOValue","請填車輛牌照號碼") %>',
                txtCarColorValue: '<%= PageLangs.Get("EForm054_CarColorValue","請填寫顏色") %>',

            };


        });
        </script>
    <script src="../../scripts/eForm/eform106.js?20230428004"></script>
</body>
</html>
