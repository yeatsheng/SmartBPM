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
        var masterTable = "FRM175";

        var srv = new FRM175Service(_dbSrv);
        var CoAbbv = LoginUser.CoAbbv;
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
        rdoTradeOnceOption1.Text = PageLangs.Get("eform095_ApplyType1", "否");
        rdoTradeOnceOption2.Text = PageLangs.Get("eform095_ApplyType2", "是");
        lblTradeOnceRemark.InnerText = PageLangs.Get("eform095_ApplyType1", "請說明");
         #endregion
        #region 階段2(負責業務)
        lblTitle2.InnerText = PageLangs.Get("eform175_Purpose", "階段2(負責業務)");
        lblTitle2farther.InnerText = PageLangs.Get("eform175_Purpose", "務必提供 a. 供應商基本資料表 b. ISO9001\\14001\\45001認證文件 c. CSR回簽」");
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
        lblContractDemandTitle.InnerText = PageLangs.Get("eform175_illustrate", "合約需求");
        rdoContractDemandOption1.Text = PageLangs.Get("eform095_ApplyType1", "已簽約");
        rdoContractDemandOption2.Text = PageLangs.Get("eform095_ApplyType2", "需簽約, 合約簽訂進行中");
        rdoContractDemandOption3.Text = PageLangs.Get("eform095_ApplyType2", "無需簽約");
        lblContractDemandRemark1.InnerText = PageLangs.Get("eform175_illustrate", "合約性質說明");
        lblContractDemandRemark2.InnerText = PageLangs.Get("eform175_illustrate", "原因說明");
        lblContractDemandRemark3.InnerText = PageLangs.Get("eform175_illustrate", "(合約性質 e.g. 採購合約、代理合約、保密協定NDA、合作備忘錄MOU、誠信交易聲明書)");
        lblSupplierCSRTitle.InnerText = PageLangs.Get("eform175_illustrate", "供應商『企業社會責任CSR』相關策略導入");
        rdoSupplierCSR1.Text = PageLangs.Get("eform175_ApplyType1", "是");
        rdoSupplierCSR2.Text = PageLangs.Get("eform175_ApplyType2", "否");
        lblCSRfarther1.InnerText = PageLangs.Get("eform175_ApplyType1", "請提供");
        lblCSRfarther2.InnerText = PageLangs.Get("eform175_ApplyType1", "(網址，或相關訊息於附加檔案中新增)");
        lblCSRfarther3.InnerText = PageLangs.Get("eform175_ApplyType1", "請回簽『企業社會責任宣言』(CSR宣言簽回並於附加檔案中新增)");
        lblCSRfarther4.InnerText = PageLangs.Get("eform175_ApplyType1", "企業社會責任宣言 下載路徑「知識管理 > eKM > 可下載專區 > 崇越集團 > 企業社會責任宣言」");
         #endregion
        #region 階段3(品管中心)
        lblTitle3.InnerText = PageLangs.Get("eform175_Purpose", "階段3(品管中心)");
        lblEvalMemoTitle.InnerText = PageLangs.Get("eform175_illustrate", "評估說明");
        lblDocIDsTitle.InnerText = PageLangs.Get("eform175_illustrate", "補充評估文件");
        lblEvalOptionTitle.InnerText = PageLangs.Get("eform175_illustrate", "業務單位補充作業");
        rdoEvalOption1.Text = PageLangs.Get("eform175_ApplyType1", "無");
        rdoEvalOption2.Text = PageLangs.Get("eform175_ApplyType2", "請業務單位補充評估說明之要求及提供評估文件");
         #endregion
        #region 階段4(負責業務)
        lblTitle4.InnerText = PageLangs.Get("eform175_Purpose", "階段4(負責業務)");
        lblSupplementaryDocTitle.InnerText = PageLangs.Get("eform175_illustrate", "業務單位補充文件及說明");
         #endregion
        #region 階段5(品管中心)
        lblTitle5.InnerText = PageLangs.Get("eform175_Purpose", "階段5(品管中心)");
        lblInfoOptionTitle.InnerText = PageLangs.Get("eform175_illustrate", "資訊通知");
        rdoInfoOption1.Text = PageLangs.Get("eform175_ApplyType1", "無");
        rdoInfoOption2.Text = PageLangs.Get("eform175_ApplyType2", "評估資訊通知相關單位");
         #endregion
        #region 階段6(品管中心)
        lblTitle6.InnerText = PageLangs.Get("eform175_Purpose", "階段6(品管中心)");
        lblTitle6_1.InnerText = PageLangs.Get("eform175_Purpose", "評鑑結果及說明");
        lblEvalRecommendTitle.InnerText = PageLangs.Get("eform175_illustrate", "評估建議");
        lblAuditNeedTitle.InnerText = PageLangs.Get("eform175_illustrate", "稽核需求");
        rdoAuditNeed1.Text = PageLangs.Get("eform175_ApplyType1", "有");
        rdoAuditNeed2.Text = PageLangs.Get("eform175_ApplyType2", "無");
        lblAuditMethodTitle.InnerText = PageLangs.Get("eform175_illustrate", "稽核方式");
        rdoAuditMethod1.Text = PageLangs.Get("eform175_ApplyType1", "文件稽核");
        rdoAuditMethod2.Text = PageLangs.Get("eform175_ApplyType2", "實地稽核");
        lblAuditIntervalTitle.InnerText = PageLangs.Get("eform175_illustrate", "稽核期間");
        rdoAuditInterval1.Text = PageLangs.Get("eform175_ApplyType1", "每季");
        rdoAuditInterval2.Text = PageLangs.Get("eform175_ApplyType2", "半年");
        rdoAuditInterval3.Text = PageLangs.Get("eform175_ApplyType1", "一年");
        rdoAuditInterval4.Text = PageLangs.Get("eform175_ApplyType2", "不定期稽核");
         #endregion

        ////資料綁定
        #region 階段1(發起人)
        //--評鑑類型
        ddlEvalCate.XDataBind = ddlEvalCate.GetBPMBindingString(masterTable);
        txtEvalCateName.XDataBind = txtEvalCateName.GetBPMBindingString(masterTable);
        txtEvalCateFormId.XDataBind = txtEvalCateFormId.GetBPMBindingString(masterTable);
        ddlEvalCate.Items.Add(new ListItem("",""));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "新供應商，導入新產品"),"1"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有供應商，導入新產品"),"2"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有產品類別，導入新供應商"),"3"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "交易模式由佣金轉現品"),"4"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "供應商停用後再重新啟用"),"5"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "既有供應商新增交易據點(子公司,關係企業…)"),"6"));
        ddlEvalCate.Items.Add(new ListItem(PageLangs.Get("eform175_FormName", "送樣測試再次評鑑"),"7"));
        lblEvalCateExplanation.Text = PageLangs.Get("eform175_ApplyType1", "(填入前次評鑑單號)");       
         
        //--產品開發現況
        rdoProdDvptStatus1.XDataBind = rdoProdDvptStatus1.GetBPMBindingString(masterTable);
        rdoProdDvptStatus2.XDataBind = rdoProdDvptStatus2.GetBPMBindingString(masterTable);
        hidProdDvptStatus.XDataBind = hidProdDvptStatus.GetBPMBindingString(masterTable);
        hidProdDvptStatusName.XDataBind = hidProdDvptStatusName.GetBPMBindingString(masterTable);
        //--交易模式
        rdoTradePatternOption1.XDataBind = rdoTradePatternOption1.GetBPMBindingString(masterTable);
        rdoTradePatternOption2.XDataBind = rdoTradePatternOption2.GetBPMBindingString(masterTable);
        hidTradePatternOption.XDataBind = hidTradePatternOption.GetBPMBindingString(masterTable);
        //--一次性交易
        rdoTradeOnceOption1.XDataBind = rdoTradeOnceOption1.GetBPMBindingString(masterTable);
        rdoTradeOnceOption2.XDataBind = rdoTradeOnceOption2.GetBPMBindingString(masterTable);
        hidTradeOnceOption.XDataBind = hidTradeOnceOption.GetBPMBindingString(masterTable);
        txtTradeOnceText.XDataBind = txtTradeOnceText.GetBPMBindingString(masterTable);
        //負責業務
        atcSalesEmpno.XDataBindText = atcSalesEmpno.GetBPMBindingString(tableName: masterTable, colName: "SalesEmpName");
        atcSalesEmpno.XDataBindValue = atcSalesEmpno.GetBPMBindingString(tableName: masterTable, colName: "SalesEmpno");
        hidSalesDeptno.XDataBind = hidSalesDeptno.GetBPMBindingString(masterTable);
        hidSalesDeptName.XDataBind = hidSalesDeptName.GetBPMBindingString(masterTable);
        #endregion
        #region 階段2
        //--供應商名稱
        txtSupplierName.XDataBind = txtSupplierName.GetBPMBindingString(masterTable);
        //--所在地國家
        atcSupplierCountry.XDataBindText = atcSupplierCountry.GetBPMBindingString(tableName: masterTable, colName: "SupplierCountry");
        atcSupplierCountry.XDataBindValue = atcSupplierCountry.GetBPMBindingString(tableName: masterTable, colName: "SupplierCountryCode");
        //--資本額
        txtSupplierCapital.XDataBind = txtSupplierCapital.GetBPMBindingString(masterTable);
        //--供應商員工人數
        txtSupplierEmployeeNumber.XDataBind = txtSupplierEmployeeNumber.GetBPMBindingString(masterTable);
        //--供應商若是代理商、經銷商的製造商名稱
        txtManufacturerName.XDataBind = txtManufacturerName.GetBPMBindingString(masterTable);
        //--產品名稱
        txtProductName.XDataBind = txtProductName.GetBPMBindingString(masterTable);
        //--產品用途
        txtProductApplication.XDataBind = txtProductApplication.GetBPMBindingString(masterTable);
        //--產品特性
        txtProductFeature.XDataBind = txtProductFeature.GetBPMBindingString(masterTable);
        //--產品特性
        txtTargetCustomers.XDataBind = txtTargetCustomers.GetBPMBindingString(masterTable);
        //--交易流程
        txtTradingPattern.XDataBind = txtTradingPattern.GetBPMBindingString(masterTable);
        //--合約需求
        rdoContractDemandOption1.XDataBind = rdoContractDemandOption1.GetBPMBindingString(masterTable);
        rdoContractDemandOption2.XDataBind = rdoContractDemandOption2.GetBPMBindingString(masterTable);
        rdoContractDemandOption3.XDataBind = rdoContractDemandOption3.GetBPMBindingString(masterTable);
        hidContractDemand.XDataBind = hidContractDemand.GetBPMBindingString(masterTable);
        txtContractDemandRemark.XDataBind = txtContractDemandRemark.GetBPMBindingString(masterTable);
        //--供應商『企業社會責任CSR』相關策略導入
        rdoSupplierCSR1.XDataBind = rdoSupplierCSR1.GetBPMBindingString(masterTable);
        rdoSupplierCSR2.XDataBind = rdoSupplierCSR2.GetBPMBindingString(masterTable);
        hidSupplierCSR.XDataBind= hidSupplierCSR.GetBPMBindingString(masterTable);
        txtSupplierCSRRemark.XDataBind= txtSupplierCSRRemark.GetBPMBindingString(masterTable);
         #endregion

        ////偵測動作
        #region 階段1(發起人)
         //--評鑑類型
        txtEvalCateName.Express = string.Format("javascript('EvalCateChange',{0})", ddlEvalCate.XDataBind);
         //--產品開發現況
        hidProdDvptStatus1.Express = string.Format("javascript('ProdDvptStatusChange',{0})", rdoProdDvptStatus1.XDataBind);
        hidProdDvptStatus2.Express = string.Format("javascript('ProdDvptStatusChange',{0})", rdoProdDvptStatus2.XDataBind);
        //--交易模式
        hidTradePatternOption1.Express = string.Format("javascript('TradePatternOptionChange',{0})", rdoTradePatternOption1.XDataBind);
        hidTradePatternOption2.Express = string.Format("javascript('TradePatternOptionChange',{0})", rdoTradePatternOption2.XDataBind);
        //--一次性交易
        hidTradeOnceOption1.Express = string.Format("javascript('TradeOnceOptionChange',{0})", rdoTradeOnceOption1.XDataBind);
        hidTradeOnceOption2.Express = string.Format("javascript('TradeOnceOptionChange',{0})", rdoTradeOnceOption2.XDataBind); 
        #endregion
        #region 階段2
        //--合約需求
        hidContractDemandOption1.Express = string.Format("javascript('ContractDemandChange',{0})", rdoContractDemandOption1.XDataBind);
        hidContractDemandOption2.Express = string.Format("javascript('ContractDemandChange',{0})", rdoContractDemandOption2.XDataBind);
        hidContractDemandOption3.Express = string.Format("javascript('ContractDemandChange',{0})", rdoContractDemandOption3.XDataBind);
        //--供應商『企業社會責任CSR』相關策略導入
        hidSupplierCSR1.Express = string.Format("javascript('SupplierCSRChange',{0})", rdoSupplierCSR1.XDataBind);
        hidSupplierCSR2.Express = string.Format("javascript('SupplierCSRChange',{0})", rdoSupplierCSR2.XDataBind);
        #endregion

        ChkBind(srv);//補充評估文件資料綁定
        Bind(srv);//負責業務資料綁定autoComplete
        CountryBind(srv);//所在地國家資料綁定autoComplete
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
 /// 負責業務資料繫結
 /// </summary>
 private void Bind(FRM175Service srv)
 {
     atcSalesEmpno.DataSource = srv.GetSalesEmpno(LoginUser.CoCode);
     atcSalesEmpno.DataBind();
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
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform175.js?2024404453445351445444454242322323334333454554754334444147"></script>

    <style>
        .radio-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .radio-item {
            display: flex;
            align-items: center;
        }
        .input-group {
            display: flex;
            align-items: center;
            margin-left: 10px;
        }
        .input-group label {
            margin-right: 5px;
        }
         .checkbox-container {
            display: block;
            margin: 5px 0;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                     <!-- 階段1 -->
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
                            <span class="font-red">*</span>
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
                            <span class="font-red">*</span>
                            <label id="lblProdDvptStatusTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                                <aspxform:XRadioButton ID="rdoProdDvptStatus1" runat="server" />&nbsp;
                                <aspxform:XRadioButton ID="rdoProdDvptStatus2" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblTradePatternOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoTradePatternOption1" runat="server" />&nbsp;
                            <aspxform:XRadioButton ID="rdoTradePatternOption2" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblTradeOnceOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB BrText">
                             <div class="w100-btn" style="margin: 1% 0 1% 0">
                            <aspxform:XRadioButton ID="rdoTradeOnceOption1" runat="server" />&nbsp;
                            <aspxform:XRadioButton ID="rdoTradeOnceOption2" runat="server" />
                                 </div>
                             <div id="TradeOnceFarther" class="w100-btn d-none">
                                    <label id="lblTradeOnceRemark" runat="server"/>&nbsp;：&nbsp;
                                    <aspxform:XTextBox ID="txtTradeOnceText" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="w-75"   />
                                 </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblSalesTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-3 text-left" style="padding-top:5px;padding-left: 0px">
                                <cc1:AutoComplete ID="atcSalesEmpno" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec,deptabbv" OnClientSelectedValueChanged="atcSalesValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="100px" />
                                         <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="100px" />
                                         <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="100px" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                                     <aspxform:XTextBox ID="hidSalesDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="hidSalesDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                      <!-- 階段2 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray BrText AlignL">
                            <label id="lblTitle2" runat="server" class="w-100" />
                            <label id="lblTitle2farther" class="font-red w-100" runat="server"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle2_1" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblSupplierNameTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                             <aspxform:XTextBox ID="txtSupplierName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblSupplierCountryTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                             <cc1:AutoComplete ID="atcSupplierCountry" runat="server" ValueField="country" TextField="country_name" SearchField="country,country_name"> <%--OnClientSelectedValueChanged="atcSupplierCountryChange">--%>
                                  <Columns>
                                      <cc1:AutoCompleteColumn BaseFieldName="country" Title="代碼" Width="100px" />
                                      <cc1:AutoCompleteColumn BaseFieldName="country_name" Title="國家" Width="250px" />
                                  </Columns>
                              </cc1:AutoComplete>
                           
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblSupplierCapitalTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtSupplierCapital" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblSupplierEmployeeNumberTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtSupplierEmployeeNumber" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                        <div class="col-2 Title bg-gray justify-content-start">
                            <span class="font-red"></span>
                            <div>
                            <label id="lblManufacturerName1Title" runat="server" />
                            <label id="lblManufacturerName2Title" runat="server" class="font-red"/>
                            </div>
                        </div>
                        <div class="col-4 ContentB">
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
                            <span class="font-red"></span>
                            <label id="lblProductNameTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblProductApplicationTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtProductApplication" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblProductFeatureTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtProductFeature" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblTargetCustomersTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtTargetCustomers" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblTradingPatternTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtTradingPattern" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblContractDemandTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                 <aspxform:XRadioButton ID="rdoContractDemandOption1" runat="server" />&nbsp;
                                 <aspxform:XRadioButton ID="rdoContractDemandOption2" runat="server" />&nbsp;
                                 <aspxform:XRadioButton ID="rdoContractDemandOption3" runat="server" />
                            </div>
                             <div id="DemandFarther1" class="col-12 tr-box AlignL d-none">
                                 <label id="lblContractDemandRemark1" runat="server" />
                                 <label id="lblContractDemandRemark2" runat="server"/>&nbsp;：&nbsp;
                                 <aspxform:XTextBox ID="txtContractDemandRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" />
                                 
                             </div>
                                <div id="DemandFarther2" class="col-12 tr-box AlignL d-none">
                                     <label id="lblContractDemandRemark3" runat="server"/>
                              </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red"></span>
                            <label id="lblSupplierCSRTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                             <div class="col-12 tr-box">
                                  <aspxform:XRadioButton ID="rdoSupplierCSR1" runat="server" />&nbsp;
                                  <aspxform:XRadioButton ID="rdoSupplierCSR2" runat="server" />                             
                             </div>
                             <div id="CSRFarther1" class="col-12 tr-box AlignL d-none">                                
                                      <label id="lblCSRfarther1" runat="server" />&nbsp;&nbsp;
                                     <aspxform:XTextBox ID="txtSupplierCSRRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" />&nbsp;
                                      <label id="lblCSRfarther2" runat="server" />
                               </div>
                                 <div id="CSRFarther2"  class="col-12 tr-box AlignL d-none">
                                     <label id="lblCSRfarther3" runat="server" />                                 
                                </div>
                                <div id="CSRFarther3"  class="col-12 tr-box AlignL">
                                      <label id="lblCSRfarther4" runat="server" class="font-red"/>
                                </div>
                        </div>
                    </div>

                      <!-- 階段3 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle3" runat="server" />
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblEvalMemoTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEvalMemo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblDocIDsTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <asp:Repeater ID="rptDocIDsItem" runat="server">
                                <ItemTemplate>
                                     <div class="col-12 tr-box AlignL">                                 
                                         <input type="checkbox" id="chkDocIDs<%# Container.ItemIndex %>" name="chkDocIDsItem" value="<%#Eval("DocID") %>" disabled />
                                         <label for="chkDocIDs<%# Container.ItemIndex %>"><%#Eval("DocName")  %></label><br />
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            <aspxform:XTextBox ID="txtDocIDs" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtDocIDsName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblEvalOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoEvalOption1" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                            <aspxform:XRadioButton ID="rdoEvalOption2" runat="server"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>
                      <!-- 階段4 -->
                     <div class="row TBborder mt-4">
                         <div class="col-12 Title bg-gray">
                             <label id="lblTitle4" runat="server" />
                         </div>
                     </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblSupplementaryDocTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtSupplementaryDoc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>

                      <!-- 階段5 -->
                     <div class="row TBborder mt-4">
                         <div class="col-12 Title bg-gray">
                             <label id="lblTitle5" runat="server" />
                         </div>
                     </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblInfoOptionTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoInfoOption1" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                            <aspxform:XRadioButton ID="rdoInfoOption2" runat="server"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>
                      <!-- 階段6 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle6" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <label id="lblTitle6_1" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblEvalRecommendTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEvalRecommend" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAuditNeedTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoAuditNeed1" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                             <aspxform:XRadioButton ID="rdoAuditNeed2" runat="server"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblAuditMethodTitle" runat="server" />

                         </div>
                         <div class="col-10 ContentB align-items-center">
                             <aspxform:XRadioButton ID="rdoAuditMethod1" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                             <aspxform:XRadioButton ID="rdoAuditMethod2" runat="server"  DisableExpress="Global.StepName == '開始'"/>
                         </div>
                     </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAuditIntervalTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <aspxform:XRadioButton ID="rdoAuditInterval1" runat="server"  DisableExpress="Global.StepName == '開始'" />&nbsp;
                            <aspxform:XRadioButton ID="rdoAuditInterval2" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                            <aspxform:XRadioButton ID="rdoAuditInterval3" runat="server"  DisableExpress="Global.StepName == '開始'"/>&nbsp;
                            <aspxform:XRadioButton ID="rdoAuditInterval4" runat="server"  DisableExpress="Global.StepName == '開始'"/>
                        </div>
                    </div>

                    <aspxform:XTextBox ID="hidProdDvptStatus1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidProdDvptStatus2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidProdDvptStatus" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidProdDvptStatusName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidTradePatternOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidTradePatternOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidTradePatternOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                    <aspxform:XTextBox ID="hidTradeOnceOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidTradeOnceOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidTradeOnceOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                   
                     <aspxform:XTextBox ID="hidContractDemand" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidContractDemandOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidContractDemandOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidContractDemandOption3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidSupplierCSR" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidSupplierCSR1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidSupplierCSR2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate4" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate5" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate6" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidEvalCate7" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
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
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoEvalCateValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","評鑑類型為必填！") %>',
                NoProdDvptStatusValue: '<%= PageLangs.Get("eform206_validate_NoInternalLoginValue","產品開放現況為必填！") %>',
                NoTradePatternOptionValue: '<%= PageLangs.Get("eform206_validate_NoNoticeDateValue","交易模式為必填！") %>',
                NoTradeOnceOptionValue: '<%= PageLangs.Get("eform005_validate_txtTopic","一般性交易為必填！") %>',
                NoSalesEmpnoValue: '<%= PageLangs.Get("eform206_validate_NoPlatNameValue","負責業務為必填！") %>',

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
                NoContractDemandValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","合約需求為必填！") %>',
                NoSupplierCSRValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","供應商『企業社會責任CSR』相關策略導入為必填！") %>',
         };
        </script>
    </form>
</body>
</html>
