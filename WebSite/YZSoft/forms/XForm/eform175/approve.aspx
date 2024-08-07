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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM175";
        var formData = GetFormData<Form175Data>();
        var srv = new FRM175Service(_dbSrv);
        var CoAbbv = formData.APP_EFORM_COMMON.CoAbbv;
        uceFormHeader.FormName = PageLangs.Get("eform175_FormName", "新產品(供應商)暨交易變更評鑑表");

        //Title
        #region 階段1(發起人)
        lblTitle1.InnerText = PageLangs.Get("eform175_Purpose", "階段1(發起人)");
        lblCocodeTitle.InnerText = PageLangs.Get("eform175_illustrate", "申請評鑑公司");
        lblCocodeName.Text = CoAbbv;
        lblEvalCateTitle.InnerText = PageLangs.Get("eform175_illustrate", "評鑑類型");
        lblProdDvptStatusTitle.InnerText = PageLangs.Get("eform175_illustrate", "產品開放現況");
        lblTradePatternOptionTitle.InnerText = PageLangs.Get("eform175_illustrate", "交易模式");
        lblTradeOnceOptionTitle.InnerText = PageLangs.Get("eform175_illustrate", "一般性交易");
        lblSalesTitle.InnerText = PageLangs.Get("eform175_illustrate", "負責業務");
        rdoProdDvptStatus1.Text = PageLangs.Get("eform095_ApplyType1", "送樣測試");
        rdoProdDvptStatus2.Text = PageLangs.Get("eform095_ApplyType2", "驗證通過，正式交易");
        rdoTradePatternOption1.Text = PageLangs.Get("eform095_ApplyType1", "現品");
        rdoTradePatternOption2.Text = PageLangs.Get("eform095_ApplyType2", "佣金");
        rdoTradeOnceOptionN.Text = PageLangs.Get("eform095_ApplyType1", "否");
        rdoTradeOnceOptionY.Text = PageLangs.Get("eform095_ApplyType2", "是");
        lblTradeOnceRemark.InnerText = PageLangs.Get("eform095_ApplyType1", "請說明");
        #endregion
        #region 階段2(負責業務)
        lblTitle2.InnerText = PageLangs.Get("eform175_Purpose", "階段2(負責業務)");
        lblTitle2farther.InnerText = PageLangs.Get("eform175_Purpose", "務必提供 a. 供應商基本資料表 b. ISO9001\\14001\\45001認證文件 c. ESG作業擇一提供」");
        lblTitle2_1.InnerText = PageLangs.Get("eform175_Purpose", "供應商資訊");
        lblSupplierNameTitle.InnerText = PageLangs.Get("eform175_illustrate", "供應商名稱");
        lblSupplierCountryTitle.InnerText = PageLangs.Get("eform175_illustrate", "所在地國家");
        lblSupplierCapitalTitle.InnerText = PageLangs.Get("eform175_illustrate", "資本額");
        lblSupplierEmployeeNumberTitle.InnerText = PageLangs.Get("eform175_illustrate", "供應商員工人數");
        lblManufacturerName1Title.InnerText = PageLangs.Get("eform175_illustrate", "供應商若是代理商、經銷商。請填");
        lblManufacturerName2Title.InnerText = PageLangs.Get("eform175_illustrate", "製造商名稱");
        lblTitle2_2.InnerText = PageLangs.Get("eform175_Purpose", "產品資訊");
        lblProductNameTitle.InnerText = PageLangs.Get("eform175_illustrate", "產品名稱");
        lblProductApplicationTitle.InnerText = PageLangs.Get("eform175_illustrate", "產品用途");
        lblProductFeatureTitle.InnerText = PageLangs.Get("eform175_illustrate", "產品特性");
        lblTargetCustomersTitle.InnerText = PageLangs.Get("eform175_illustrate", "預定客戶");
        lblTradingPatternTitle.InnerText = PageLangs.Get("eform175_illustrate", "交易流程");

        lblESGTitle1.InnerText = PageLangs.Get("eform175_ApplyType1", "ESG永續作業");
        lblESGTitle2.InnerText = PageLangs.Get("eform175_ApplyType1", "擇一提供即可");
        chkESGItem1.InnerText = PageLangs.Get("eform175_ApplyType1", "公開永續報告書，網址");
        chkESGItem2.InnerText = PageLangs.Get("eform175_ApplyType1", "導入企業社會責任，網址");
        chkESGItem3.InnerText = PageLangs.Get("eform175_ApplyType1", "企業社會責任宣言回簽");
        lblESGfarther3.InnerText = PageLangs.Get("eform175_ApplyType1", "下載路徑「知識管理 > eKM > 可下載專區 > 崇越集團 > 企業社會責任宣言」");

        #endregion
        #region 階段3(品管中心)
        lblTitle3.InnerText = PageLangs.Get("eform175_Purpose", "階段3(品管中心)");
        lblEvalMemoTitle.InnerText = PageLangs.Get("eform175_illustrate", "評估說明");
        lblDocIDsTitle.InnerText = PageLangs.Get("eform175_illustrate", "補充評估文件");
        lblEvalOptionTitle.InnerText = PageLangs.Get("eform175_illustrate", "業務單位補充作業");
        rdoEvalOption0.Text = PageLangs.Get("eform175_ApplyType1", "無");
        rdoEvalOption1.Text = PageLangs.Get("eform175_ApplyType2", "請業務單位補充評估說明之要求及提供評估文件");
        hidCoSignValue2.Value = PageLangs.Get("eform027_validate_ucSelectCoSign2Value", "品管中心會簽");
        #endregion
        #region 階段4(負責業務)
        lblTitle4.InnerText = PageLangs.Get("eform175_Purpose", "階段4(負責業務)");
        lblSupplementaryDocTitle.InnerText = PageLangs.Get("eform175_illustrate", "業務單位補充文件及說明");
        #endregion
        #region 階段5(品管中心)
        lblTitle5.InnerText = PageLangs.Get("eform175_Purpose", "階段5(品管中心)");
        lblEvalResultsTitle.InnerText = PageLangs.Get("eform175_illustrate", "評鑑結果及說明");
        lblESGTextTitle.InnerText = PageLangs.Get("eform175_illustrate", "ESG文件");
        rdoESGText1.Text = PageLangs.Get("eform175_ApplyType1", "永續報告書");
        rdoESGText2.Text = PageLangs.Get("eform175_ApplyType2", "導入CSR");
        rdoESGText3.Text = PageLangs.Get("eform175_ApplyType1", "CSR宣言回簽");
        rdoESGText4.Text = PageLangs.Get("eform175_ApplyType2", "後補");
        rdoESGText5.Text = PageLangs.Get("eform175_ApplyType1", "不提供 ");
        lblVerificationTextTitle.InnerText = PageLangs.Get("eform175_illustrate", "驗證文件");
        rdoVerificationText1.Text = PageLangs.Get("eform175_ApplyType2", "ISO9001/IATF 16949");
        rdoVerificationText2.Text = PageLangs.Get("eform175_ApplyType2", "ISO14001");
        rdoVerificationText3.Text = PageLangs.Get("eform175_ApplyType2", "ISO45001");
        rdoVerificationText4.Text = PageLangs.Get("eform175_ApplyType2", "其他說明");
        lblBusinessTypeTitle.InnerText = PageLangs.Get("eform175_illustrate", "營業型態");
        rdoBusinessType1.Text = PageLangs.Get("eform175_ApplyType2", "製造商");
        rdoBusinessType2.Text = PageLangs.Get("eform175_ApplyType2", "代理商");
        rdoBusinessType3.Text = PageLangs.Get("eform175_ApplyType2", "貿易商/經銷商");
        rdoBusinessType4.Text = PageLangs.Get("eform175_ApplyType2", "其他說明");
        lblAdditionalRemarkTitle.InnerText = PageLangs.Get("eform175_illustrate", "補充說明");
        #endregion

        //資料綁定
        #region 階段1(發起人)
        //--評鑑類型
        ddlEvalCate.XDataBind = ddlEvalCate.GetBPMBindingString(masterTable);
        txtEvalCateName.XDataBind = txtEvalCateName.GetBPMBindingString(masterTable);
        txtEvalCateFormId.XDataBind = txtEvalCateFormId.GetBPMBindingString(masterTable);
        ddlEvalCate.Items.Add(new ListItem("", ""));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "新供應商，導入新產品"), "1"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有供應商，導入新產品"), "2"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有產品類別，導入新供應商"), "3"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "供應商停用後再重新啟用"), "5"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有供應商新增交易據點(子公司,關係企業…)"), "6"));


        //--產品開發現況
        hidProdDvptStatus.XDataBind = hidProdDvptStatus.GetBPMBindingString(masterTable);

        //--交易模式
        hidTradePatternOption.XDataBind = hidTradePatternOption.GetBPMBindingString(masterTable);
        //--一次性交易
        hidTradeOnceOption.XDataBind = hidTradeOnceOption.GetBPMBindingString(masterTable);
        txtTradeOnceText.XDataBind = txtTradeOnceText.GetBPMBindingString(masterTable);
        //--負責業務
        lblSalesEmpName.XDataBind = lblSalesEmpName.GetBPMBindingString(masterTable);
        hidSalesEmpno.XDataBind = hidSalesEmpno.GetBPMBindingString(masterTable);
        hidSalesDeptno.XDataBind = hidSalesDeptno.GetBPMBindingString(masterTable);
        #endregion

        #region 階段2
        //--供應商名稱
        txtSupplierName.XDataBind = txtSupplierName.GetBPMBindingString(masterTable);
        lblSupplierName.XDataBind = lblSupplierName.GetBPMBindingString(masterTable);
        //--所在地國家
        atcSupplierCountry.XDataBindText = atcSupplierCountry.GetBPMBindingString(tableName: masterTable, colName: "SupplierCountry");
        atcSupplierCountry.XDataBindValue = atcSupplierCountry.GetBPMBindingString(tableName: masterTable, colName: "SupplierCountryCode");
        lblSupplierCountry.XDataBind = lblSupplierCountry.GetBPMBindingString(masterTable);
        //--資本額
        txtSupplierCapital.XDataBind = txtSupplierCapital.GetBPMBindingString(masterTable);
        lblSupplierCapital.XDataBind = lblSupplierCapital.GetBPMBindingString(masterTable);
        //--供應商員工人數
        txtSupplierEmployeeNumber.XDataBind = txtSupplierEmployeeNumber.GetBPMBindingString(masterTable);
        lblSupplierEmployeeNumber.XDataBind = lblSupplierEmployeeNumber.GetBPMBindingString(masterTable);
        //--供應商若是代理商、經銷商的製造商名稱
        txtManufacturerName.XDataBind = txtManufacturerName.GetBPMBindingString(masterTable);
        lblManufacturerName.XDataBind = lblManufacturerName.GetBPMBindingString(masterTable);
        //--產品名稱
        txtProductName.XDataBind = txtProductName.GetBPMBindingString(masterTable);
        lblProductName.XDataBind = lblProductName.GetBPMBindingString(masterTable);
        //--產品用途
        txtProductApplication.XDataBind = txtProductApplication.GetBPMBindingString(masterTable);
        lblProductApplication.XDataBind = lblProductApplication.GetBPMBindingString(masterTable);
        //--產品特性
        txtProductFeature.XDataBind = txtProductFeature.GetBPMBindingString(masterTable);
        lblProductFeature.XDataBind = lblProductFeature.GetBPMBindingString(masterTable);
        //--產品特性
        txtTargetCustomers.XDataBind = txtTargetCustomers.GetBPMBindingString(masterTable);
        lblTargetCustomers.XDataBind = lblTargetCustomers.GetBPMBindingString(masterTable);
        //--交易流程
        txtTradingPattern.XDataBind = txtTradingPattern.GetBPMBindingString(masterTable);
        uctTradingPattern.XDataBind = uctTradingPattern.GetBPMBindingString(masterTable);
        //--ESG永續作業
        hidESGIDText.XDataBind = hidESGIDText.GetBPMBindingString(masterTable);

        #endregion

        #region 階段3
        txtEvalMemo.XDataBind = txtEvalMemo.GetBPMBindingString(masterTable);
        uctEvalMemo.XDataBind = uctEvalMemo.GetBPMBindingString(masterTable);
        hidDocIDs.XDataBind = hidDocIDs.GetBPMBindingString(masterTable);
        rdoEvalOption0.XDataBind = rdoEvalOption0.GetBPMBindingString(masterTable);
        rdoEvalOption1.XDataBind = rdoEvalOption1.GetBPMBindingString(masterTable);
        hidEvalOption.XDataBind = hidEvalOption.GetBPMBindingString(masterTable);
        #endregion
        #region 階段4
        txtSupplementaryDoc.XDataBind = txtSupplementaryDoc.GetBPMBindingString(masterTable);
        uctSupplementaryDoc.XDataBind = uctSupplementaryDoc.GetBPMBindingString(masterTable);

        #endregion
         #region 階段5
        //--ESG文件
        rdoESGText1.XDataBind = rdoESGText1.GetBPMBindingString(masterTable);
        rdoESGText2.XDataBind = rdoESGText2.GetBPMBindingString(masterTable);
        rdoESGText3.XDataBind = rdoESGText3.GetBPMBindingString(masterTable);
        rdoESGText4.XDataBind = rdoESGText4.GetBPMBindingString(masterTable);
        rdoESGText5.XDataBind = rdoESGText5.GetBPMBindingString(masterTable);
        hidESGFile.XDataBind = hidESGFile.GetBPMBindingString(masterTable);
        //--驗證文件
        rdoVerificationText1.XDataBind = rdoVerificationText1.GetBPMBindingString(masterTable);
        rdoVerificationText2.XDataBind = rdoVerificationText2.GetBPMBindingString(masterTable);
        rdoVerificationText3.XDataBind = rdoVerificationText3.GetBPMBindingString(masterTable);
        rdoVerificationText4.XDataBind = rdoVerificationText4.GetBPMBindingString(masterTable);
        hidVerificationFile.XDataBind = hidVerificationFile.GetBPMBindingString(masterTable);
        txtVerificationRemark.XDataBind = txtVerificationRemark.GetBPMBindingString(masterTable);
       // lblVerificationRemark.XDataBind = lblVerificationRemark.GetBPMBindingString(masterTable);
        //--營業型態
        rdoBusinessType1.XDataBind = rdoBusinessType1.GetBPMBindingString(masterTable);
        rdoBusinessType2.XDataBind = rdoBusinessType2.GetBPMBindingString(masterTable);
        rdoBusinessType3.XDataBind = rdoBusinessType3.GetBPMBindingString(masterTable);
        rdoBusinessType4.XDataBind = rdoBusinessType4.GetBPMBindingString(masterTable);
        hidBusinessType.XDataBind = hidBusinessType.GetBPMBindingString(masterTable);
        txtBusinessTypeRemark.XDataBind = txtBusinessTypeRemark.GetBPMBindingString(masterTable);
        //lblBusinessTypeRemark.XDataBind = lblBusinessTypeRemark.GetBPMBindingString(masterTable);
        //--補充說明
        txtAdditionalRemark.XDataBind = txtAdditionalRemark.GetBPMBindingString(masterTable);
        #endregion
        
        //偵測動作
        #region 階段3
        //--業務單位補充作業
        hidEvalOption0.Express = string.Format("javascript('EvalOptionChange',{0})", rdoEvalOption0.XDataBind);
        hidEvalOption1.Express = string.Format("javascript('EvalOptionChange',{0})", rdoEvalOption1.XDataBind);
        #endregion
         #region 階段5
         //--評鑑結果及說明
         hidESGText1.Express = string.Format("javascript('ESGTextChange',{0})", rdoESGText1.XDataBind);
         hidESGText2.Express = string.Format("javascript('ESGTextChange',{0})", rdoESGText2.XDataBind);
         hidESGText3.Express = string.Format("javascript('ESGTextChange',{0})", rdoESGText3.XDataBind);
         hidESGText4.Express = string.Format("javascript('ESGTextChange',{0})", rdoESGText4.XDataBind);
         hidESGText5.Express = string.Format("javascript('ESGTextChange',{0})", rdoESGText5.XDataBind);

         hidVerificationText1.Express = string.Format("javascript('VerificationTextChange',{0})", rdoVerificationText1.XDataBind);
         hidVerificationText2.Express = string.Format("javascript('VerificationTextChange',{0})", rdoVerificationText2.XDataBind);
         hidVerificationText3.Express = string.Format("javascript('VerificationTextChange',{0})", rdoVerificationText3.XDataBind);
         hidVerificationText4.Express = string.Format("javascript('VerificationTextChange',{0})", rdoVerificationText4.XDataBind);

         hidBusinessType1.Express = string.Format("javascript('BusinessTypeChange',{0})", rdoBusinessType1.XDataBind);
         hidBusinessType2.Express = string.Format("javascript('BusinessTypeChange',{0})", rdoBusinessType2.XDataBind);
         hidBusinessType3.Express = string.Format("javascript('BusinessTypeChange',{0})", rdoBusinessType3.XDataBind);
         hidBusinessType4.Express = string.Format("javascript('BusinessTypeChange',{0})", rdoBusinessType4.XDataBind);
         #endregion
        ChkBind(srv);//補充評估文件資料綁定

        hidBpStation.Value = GetBPstation();
        var Station = GetBPstation();
        if (Station=="B")
        {
            CountryBind(srv);//所在地國家資料綁定autoComplete
        }
        if (Station!="A" && Station!="B" && Station!="C" && Station!="D")
        {
            ucSelectCoSign2.ReadOnly = true;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
    }
    /// <summary>
    /// 補充評估文件資料繫結
    /// </summary>
    private void ChkBind(FRM175Service srv)
    {
        rptDocIDsItem.DataSource = srv.GetSupplementaryDoc(LoginUser.CoCode);
        rptDocIDsItem.DataBind();
    }
    /// <summary>
    /// 所在地國家資料繫結
    /// </summary>
    private void CountryBind(FRM175Service srv)
    {
        atcSupplierCountry.DataSource = srv.GetSupplierCountry();
        atcSupplierCountry.DataBind();
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
     <script src="../../scripts/eForm/eform175.js?2023323434443353343334333333442037"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <%--階段1--%>
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle1" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblCocodeTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCocodeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblEvalCateTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="w100-btn" style="margin: 1% 0 1% 0">
                                <aspxform:XDropDownList ID="ddlEvalCate" runat="server" CssClass="w-100" />
                            </div>
                            <aspxform:XTextBox ID="txtEvalCateName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <div id="EvalCateFarther" class="w100-btn d-none">
                                <aspxform:XTextBox ID="txtEvalCateFormId" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25" />&nbsp;
             <aspxform:XLabel ID="lblEvalCateExplanation" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblProdDvptStatusTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoProdDvptStatus1" runat="server" />&nbsp;
                             <aspxform:XRadioButton ID="rdoProdDvptStatus2" runat="server" />
                        </div>
                         
                          <aspxform:XTextBox ID="hidProdDvptStatus" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTradePatternOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoTradePatternOption1" runat="server" />&nbsp;
                            <aspxform:XRadioButton ID="rdoTradePatternOption2" runat="server" />
                        </div>
                          
                           <aspxform:XTextBox ID="hidTradePatternOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTradeOnceOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="w100-btn" style="margin: 1% 0 1% 0">
                                <aspxform:XRadioButton ID="rdoTradeOnceOptionN" runat="server" />&nbsp;
                                <aspxform:XRadioButton ID="rdoTradeOnceOptionY" runat="server" />
                            </div>
                            <div id="TradeOnceFarther" class="w100-btn d-none">
                                <label id="lblTradeOnceRemark" runat="server" />
                                &nbsp;：&nbsp;
                            <aspxform:XTextBox ID="txtTradeOnceText" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-75" />
                            </div>

                              
                                <aspxform:XTextBox ID="hidTradeOnceOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblSalesTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSalesEmpName" runat="server"></aspxform:XLabel>
                            
                        </div>
                        <aspxform:XTextBox ID="hidSalesEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                         <aspxform:XTextBox ID="hidSalesDeptno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    </div>
                    <%--階段2--%>
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray BrText AlignL">
                            <label id="lblTitle2" runat="server" class="w-100" />
                            <label id="lblTitle2farther" class="font-red w-100" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle2_1" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblSupplierNameTitle" runat="server" />

                        </div>
                         <div class="col-10 ContentB" name="Stage2_2">
                             <aspxform:XLabel ID="lblSupplierName" runat="server"></aspxform:XLabel>
    
                         </div>
                          <div class="col-10 ContentB" name="Stage2_1">
                             <aspxform:XTextBox ID="txtSupplierName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                          </div>
                       
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblSupplierCountryTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB" name="Stage2_2">
                           <aspxform:XLabel ID="lblSupplierCountry" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB" name="Stage2_1">
                            
                            <cc1:AutoComplete ID="atcSupplierCountry" runat="server" ValueField="country" TextField="country_name" SearchField="country,country_name">
                                  <Columns>
                                      <cc1:AutoCompleteColumn BaseFieldName="country" Title="代碼" Width="100px" />
                                      <cc1:AutoCompleteColumn BaseFieldName="country_name" Title="國家" Width="250px" />
                                  </Columns>
                              </cc1:AutoComplete>

                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblSupplierCapitalTitle" runat="server" />

                        </div>
                         <div class="col-4 ContentB" name="Stage2_2">
                              <aspxform:XLabel ID="lblSupplierCapital" runat="server"></aspxform:XLabel>  
                         </div>
                         <div class="col-4 ContentB" name="Stage2_1">
                              <aspxform:XTextBox ID="txtSupplierCapital" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                         </div>                  
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblSupplierEmployeeNumberTitle" runat="server" />

                        </div>
                         <div class="col-4 ContentB" name="Stage2_2">
                              <aspxform:XLabel ID="lblSupplierEmployeeNumber" runat="server"></aspxform:XLabel>
                         </div>
                        <div class="col-4 ContentB" name="Stage2_1">
                            
                             <aspxform:XTextBox ID="txtSupplierEmployeeNumber" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                        <div class="col-2 Title bg-gray justify-content-start">
                            <span class="font-red" name="Stage2_Star"></span>
                            <div>
                                <label id="lblManufacturerName1Title" runat="server" />
                                <label id="lblManufacturerName2Title" runat="server" class="font-red" />
                            </div>
                        </div>
                         <div class="col-4 ContentB" name="Stage2_2">
                              <aspxform:XLabel ID="lblManufacturerName" runat="server"></aspxform:XLabel>
                         </div>
                        <div class="col-4 ContentB" name="Stage2_1">                         
                             <aspxform:XTextBox ID="txtManufacturerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle2_2" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblProductNameTitle" runat="server" />

                        </div>
                         <div class="col-10 ContentB" name="Stage2_2">
                           <aspxform:XLabel ID="lblProductName" runat="server"></aspxform:XLabel>
                         </div>
                        <div class="col-10 ContentB" name="Stage2_1">                          
                            <aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblProductApplicationTitle" runat="server" />

                        </div>
                         <div class="col-10 ContentB" name="Stage2_2">
                          <aspxform:XLabel ID="lblProductApplication" runat="server"></aspxform:XLabel>
                     </div>
                        <div class="col-10 ContentB" name="Stage2_1">                          
                             <aspxform:XTextBox ID="txtProductApplication" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblProductFeatureTitle" runat="server" />

                        </div>
                          <div class="col-10 ContentB" name="Stage2_2">
                              <aspxform:XLabel ID="lblProductFeature" runat="server"></aspxform:XLabel>
                          </div>
                        <div class="col-10 ContentB" name="Stage2_1">                        
                            <aspxform:XTextBox ID="txtProductFeature" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblTargetCustomersTitle" runat="server" />

                        </div>
                         <div class="col-10 ContentB" name="Stage2_2">
                           <aspxform:XLabel ID="lblTargetCustomers" runat="server"></aspxform:XLabel>
                         </div>
                        <div class="col-10 ContentB" name="Stage2_1">                        
                           <aspxform:XTextBox ID="txtTargetCustomers" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage2_Star"></span>
                            <label id="lblTradingPatternTitle" runat="server" />

                        </div>
                         <div class="col-10 ContentB" name="Stage2_2">
                             <uc3:ucHtmlText ID="uctTradingPattern" runat="server" />
                         </div>
                        <div class="col-10 ContentB" name="Stage2_1">                           
                            <aspxform:XTextBox ID="txtTradingPattern" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray justify-content-start">

                            <div>
                                <span class="font-red" name="Stage2_Star"></span>
                                <label id="lblESGTitle1" runat="server" />
                                <label id="lblESGTitle2" runat="server" class="font-red" />
                            </div>
                        </div>
                          <div class="col-10">
                          <div class="table-responsive">
                              <table class="table table-borderless"> 
             
                                  <tbody>
                                  <tr class="bg-white">
                                      <td>
                                           <div class="col-12 tr-box AlignL">
                                           <input type="checkbox" id="chkESG1" name="chkESGItem" value="1" />
                                           <label for="chkESG1" id="chkESGItem1" runat="server"></label>
                                           <aspxform:XTextBox ID="txtESGItem1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" /><br />
                                            </div>
                                      </td>
                                  </tr>
                                 <tr class="bg-white">
                                     <td>
                                          <div class="col-12 tr-box AlignL">
                                           <input type="checkbox" id="chkESG2" name="chkESGItem" value="2" />
                                           <label for="chkESG2" id="chkESGItem2" runat="server"></label>
                                           <aspxform:XTextBox ID="txtESGItem2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" /><br />
                                           </div>
                                     </td>
                                 </tr>
                                 <tr class="bg-white">
                                     <td>
                                          <div class="col-12 tr-box AlignL">
                                           <input type="checkbox" id="chkESG3" name="chkESGItem" value="3" />
                                             <label for="chkESG3" id="chkESGItem3" runat="server"></label>
                                             <br />
                                          </div>
                                     </td>
                                 </tr>
                                 <tr class="bg-white">
                                     <td>
                                          <div class="col-12 tr-box AlignL">
                                          <label id="lblESGfarther3" runat="server" class="font-red" />
                                          </div>
                                     </td>
                                 </tr>
                                  </tbody>
                              </table>
                       <%-- <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <input type="checkbox" id="chkESG1" name="chkDocIDsItem" value="1" />
                                <label for="chkESG1" id="chkESGItem1" runat="server"></label>
                                <aspxform:XTextBox ID="txtESGItem1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" /><br />
                            </div>
                            <div class="col-12 tr-box AlignL">
                                <input type="checkbox" id="chkESG2" name="chkDocIDsItem" value="2" />
                                <label for="chkESG2" id="chkESGItem2" runat="server"></label>
                                <aspxform:XTextBox ID="txtESGItem2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" /><br />
                            </div>
                            <div class="col-12 tr-box AlignL">
                                <input type="checkbox" id="chkESG3" name="chkDocIDsItem" value="3" />
                                <label for="chkESG3" id="chkESGItem3" runat="server"></label>
                                <br />
                            </div>
                            <div id="CSRFarther3" class="col-12 tr-box AlignL">
                                <label id="lblESGfarther3" runat="server" class="font-red" />
                            </div>
                            <aspxform:XTextBox ID="hidESGIDText" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>--%>
                    </div>
                          <aspxform:XTextBox ID="hidESGIDText" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                          </div>
                    </div>
                    <%--階段3--%>
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle3" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red" name="Stage3_Star"></span>
                            <label id="lblEvalMemoTitle" runat="server" />

                        </div>
                            <div class="col-10 ContentB" name="Stage3_2">
                                <uc3:ucHtmlText ID="uctEvalMemo" runat="server" />
                            </div>
                           <div class="col-10 ContentB" name="Stage3_1">                           
                               <aspxform:XTextBox ID="txtEvalMemo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6" />
                           </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage3_Star"></span>
                            <label id="lblDocIDsTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText AlignL">

                             <table  class="table table-borderless">
                                 <tbody>
                                     <asp:Repeater ID="rptDocIDsItem" runat="server">
                                        <ItemTemplate>
                                            <tr class="bg-white" name="DocIDsItem">
                                                <td>
                                                   <div class="col-12 tr-box AlignL" name="GroupItem">
                                                    <input type="checkbox" id="chkDocIDs<%# Container.ItemIndex %>" name="chkDocIDsItem" value="<%#Eval("DocID") %>" disabled />
                                                    <label style="text-align:left;word-wrap: break-word;flex: 1;" for="chkDocIDs<%# Container.ItemIndex %>"><%#Eval("DocName")  %></label>
                                                   </div>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                     <aspxform:XTextBox ID="hidDocIDs" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    <%--<tr class="bg-white">
                                        <td>
                                           <div class="col-12 tr-box AlignL">
                                            <input type="checkbox" id="chkDocIDs<%# Container.ItemIndex %>" name="chkDocIDsItem" value="<%#Eval("DocID") %>" disabled />
                                            <label for="chkDocIDs<%# Container.ItemIndex %>"><%#Eval("DocName")  %></label>
                                           </div>
                                        </td>
                                    </tr>--%>
                                </tbody>
                             </table>




                          <%--  <asp:Repeater ID="rptDocIDsItem" runat="server">
                                <ItemTemplate>
                                    <div class="col-12 tr-box AlignL">
                                        <input type="checkbox" id="chkDocIDs<%# Container.ItemIndex %>" name="chkDocIDsItem" value="<%#Eval("DocID") %>" disabled />
                                        <label for="chkDocIDs<%# Container.ItemIndex %>"><%#Eval("DocName")  %></label><br />
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>--%>
                           <%-- <aspxform:XTextBox ID="txtDocIDs" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtDocIDsName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>--%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" name="Stage3_Star"></span>
                            <label id="lblEvalOptionTitle" runat="server" />

                        </div>
                        <div class="col-10">
                             <div class="table-responsive">
                                 <table class="table table-borderless">         
                                     <tbody>
                                         <tr class="bg-white">
                                             <td>
                                                  <div class="col-12 tr-box AlignL">
                                                 <aspxform:XRadioButton ID="rdoEvalOption0" runat="server"  />&nbsp;
                                                 <aspxform:XRadioButton ID="rdoEvalOption1" runat="server"  />
                                                   </div>
                                                 <aspxform:XTextBox ID="hidEvalOption0" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                 <aspxform:XTextBox ID="hidEvalOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                 <aspxform:XTextBox ID="hidEvalOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                             </td>
                                         </tr>
                                     </tbody>
                                 </table>
                            </div>
                       </div>
                      <%--  <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoEvalOption1" runat="server"  />&nbsp;
                            <aspxform:XRadioButton ID="rdoEvalOption2" runat="server"  />
                        </div>--%>
                    </div>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign2" runat="server" XDataBindTable="FRM175_D1" ReadOnly="false"></uc3:ucSelectCoSign>
                    <input type="hidden" id="hidCoSignValue2" runat="server">
                    <%--階段4--%>
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle4" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblSupplementaryDocTitle" runat="server" />

                        </div>
                          <div class="col-10 ContentB" name="Stage4_2">
                              <uc3:ucHtmlText ID="uctSupplementaryDoc" runat="server" />
                          </div>
                         <div class="col-10 ContentB" name="Stage4_1">                           
                             <aspxform:XTextBox ID="txtSupplementaryDoc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6" />
                         </div>
                      
                    </div>
                    <%--階段5--%>
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle5" runat="server" />
                        </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red" name="Stage5_Star"></span>
                                <label id="lblEvalResultsTitle" runat="server" />

                            </div>
                            <div class="col-10">

                                <div class="table-responsive">
                                    <table class="table table-bordered"> 
                                       
                                        <tbody>
                                        <tr class="bg-white">
                                            <td>
                                                <div class="col-12 tr-box AlignL">
                                                 <label id="lblESGTextTitle" runat="server" />
                                                 ：
                                                 <aspxform:XRadioButton ID="rdoESGText1" runat="server"/>&nbsp;
                                                 <aspxform:XRadioButton ID="rdoESGText2" runat="server"/>&nbsp;
                                                 <aspxform:XRadioButton ID="rdoESGText3" runat="server"/>&nbsp;
                                                 <aspxform:XRadioButton ID="rdoESGText4" runat="server"/>&nbsp;
                                                 <aspxform:XRadioButton ID="rdoESGText5" runat="server"/>
                                                    </div>
                                                <aspxform:XTextBox ID="hidESGFile" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                            </td>
                                           
                                        </tr>
                                        <tr class="bg-white">
                                            <td>
                                                <div class="col-12 tr-box AlignL">
                                                <label id="lblVerificationTextTitle" runat="server"/>
                                                ：
                                                <aspxform:XRadioButton ID="rdoVerificationText1" runat="server"/>&nbsp;
                                                <aspxform:XRadioButton ID="rdoVerificationText2" runat="server"/>&nbsp;
                                                <aspxform:XRadioButton ID="rdoVerificationText3" runat="server"/>&nbsp;
                                                <aspxform:XRadioButton ID="rdoVerificationText4" runat="server"/>&nbsp;
                                                   
                                                    <div>
                                                        <aspxform:XTextBox ID="txtVerificationRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                                                    </div>
                                                
                                                </div>
                                                <aspxform:XTextBox ID="hidVerificationFile" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                            </td>
                                          
                                        </tr>
                                         <tr class="bg-white">
                                             <td>
                                                 <div class="col-12 tr-box AlignL">
                                                  <label id="lblBusinessTypeTitle" runat="server" />
                                                     ：
                                                    <aspxform:XRadioButton ID="rdoBusinessType1" runat="server"/>&nbsp;
                                                    <aspxform:XRadioButton ID="rdoBusinessType2" runat="server"/>&nbsp;
                                                    <aspxform:XRadioButton ID="rdoBusinessType3" runat="server"/>&nbsp;
                                                    <aspxform:XRadioButton ID="rdoBusinessType4" runat="server"/>&nbsp;
                                                     
                                                     <div>
                                                         <aspxform:XTextBox ID="txtBusinessTypeRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                                                     </div>                                                 
                                                  </div>
                                                  <aspxform:XTextBox ID="hidBusinessType" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                             </td>
   
                                         </tr>
                                         <tr class="bg-white">
                                             <td>
                                                 <div class="col-12 tr-box AlignL">
                                                  <label id="lblAdditionalRemarkTitle" runat="server" />
                                                         ：                       
                                                          <div class="w-75">  
                                                          <aspxform:XTextBox ID="txtAdditionalRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"/>
                                                          </div>
                                                 </div>
                                             </td>
   
                                         </tr>
                                        </tbody>
                                    </table>
                                </div>

                            </div>
                            <%--<div class="col-10 ContentB BrText AlignL">
                                <div class="col-12 tr-box AlignL">
                                    <label id="lblESGTextTitle" runat="server" />
                                    ：
                                    <aspxform:XRadioButton ID="rdoESGText1" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoESGText2" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoESGText3" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoESGText4" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoESGText5" runat="server"/>
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <label id="lblVerificationTextTitle" runat="server"/>
                                    ：
                                    <aspxform:XRadioButton ID="rdoVerificationText1" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoVerificationText2" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoVerificationText3" runat="server"/>&nbsp;
                                    <aspxform:XRadioButton ID="rdoVerificationText4" runat="server"/>&nbsp;
                                    <div>
                                         <aspxform:XTextBox ID="txtVerificationText4Caption" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                                    </div>                      
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <label id="lblBusinessTypeTitle" runat="server" />
                                    ：
                                   <aspxform:XRadioButton ID="rdoBusinessType1" runat="server"/>&nbsp;
                                   <aspxform:XRadioButton ID="rdoBusinessType2" runat="server"/>&nbsp;
                                   <aspxform:XRadioButton ID="rdoBusinessType3" runat="server"/>&nbsp;
                                   <aspxform:XRadioButton ID="rdoBusinessType4" runat="server"/>&nbsp;
                                    <div>
                                        <aspxform:XTextBox ID="txtBusinessType4Caption" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                                    </div>
                                    
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <label id="lblAdditionalRemarkTitle" runat="server" />
                                    ：
                                      <div name="Stage5_2">
                                        <aspxform:XLabel ID="lblAdditionalRemark" runat="server"></aspxform:XLabel>
                                      </div>
                                     <div  name="Stage5_1">  
                                     <aspxform:XTextBox ID="txtAdditionalRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"/>
                                     </div>
                                </div>
                            </div>--%>

                    </div>

                    <aspxform:XTextBox ID="hidESGText1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidESGText2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidESGText3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidESGText4" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidESGText5" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidVerificationText1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidVerificationText2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidVerificationText3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidVerificationText4" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidBusinessType1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidBusinessType2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidBusinessType3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidBusinessType4" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                      <input type="hidden" id="hidBpStation" runat="server">
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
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
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件   
            if (data.success === false) return false;
            if (agent.StepName.split('-')[0] === 'FINISH') {
                return FinishHandle(TOPCO.tempData);
            }
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
            };
           validateMsg = {
               NoSupplierNameValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","供應商名稱為必填！") %>',
               NoSupplierCountryValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","所在地國家為必填！") %>',
               NoSupplierCapitalValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","資本額為必填！") %>',
               NoSupplierEmployeeNumberValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","供應商員工人數為必填！") %>',
               NoManufacturerNameValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","供應商若是代理商、經銷商的製造商名稱為必填！") %>',
               NoProductNameValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","產品名稱為必填！") %>',
               NoProductApplicationValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","產品用途為必填！") %>',
               NoProductFeatureValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","產品特性為必填！") %>',
               NoTargetCustomersValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","預定客戶為必填！") %>',
               NoTradingPatternValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","交易流程為必填！") %>',
               NoESGValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","ESG永續作業擇一提供即可為必填！") %>',

               NoEvalMemoValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","評估說明為必填！") %>',
               NoDocIDsValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","補充評估文件為必填！") %>',
               NoEvalOptionValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","業務單位補充作業為必填！") %>',
               NoFileValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","評鑑結果及說明為必填！") %>',
           };
        </script>
    </form>
</body>
</html>
