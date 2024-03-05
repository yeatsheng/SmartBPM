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
        var masterTable = "FRM027";
        var srv = new FRM027Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform027_FormName", "客訴處理紀錄表");
        hidFormName.Value = PageLangs.Get("eform027_FormName", "客訴處理紀錄表");

        var formData = GetFormData<Form027Data>();


        ////2.1.客訴狀況分類區塊////
        //"客訴狀況分類(請3擇1)
        lblFlowTypeTitle.Text = PageLangs.Get("eform027_lblFlowTypeTitle", "客訴狀況分類(請3擇1)");
        hidFlowTypeName.XDataBind = hidFlowTypeName.GetBPMBindingString(masterTable);

        //參考客訴處理紀錄表
        lblPreFormTypeTitle.Text = PageLangs.Get("eform027_lblPreFormTypeTitle", "參考客訴處理紀錄表：");
        lblPreFormInstId.XDataBind = lblPreFormInstId.GetBPMBindingString(masterTable);
        //2024 C
        ddlPreFormInstId.XDataBind = ddlPreFormInstId.GetBPMBindingString(masterTable);
        hidPreFormType.XDataBind = hidPreFormType.GetBPMBindingString(masterTable);
        hidPreFormName.XDataBind = hidPreFormName.GetBPMBindingString(masterTable);
        hidPreFormName.HiddenExpress = string.Format("javascript('PreFormTypeValueChange',{0})", ddlPreFormInstId.XDataBind);

        //2024 C End
        lblFlowTypeTitle2.Text = PageLangs.Get("eform027_lblFlowTypeTitle2", "敬請主管核示，本客訴事件已依上述客訴處理紀錄表執行處理。");


        //System.Data.DataTable dt = srv.GetPreFormTypeData(LoginUser.CoCode, LoginUser.UserID);
        System.Data.DataTable dt = srv.GetPreFormTypeData(LoginUser.CoCode, "01446");
        foreach (System.Data.DataRow row in dt.Rows)
        {
            ListItem item = new ListItem(row["name"].ToString(), row["value"].ToString());
            item.Attributes["Type"] = row["type"].ToString();
            ddlPreFormInstId.Items.Add(item);
        }
        ddlPreFormInstId.Items.Insert(0, new ListItem(PageLangs.Get("eform027_lblFlowTypeTitle", "請選擇..."), ""));


        ////2.2.資料來源區塊////
        #region 資料來源區塊
        lblDataSourceTitle.Text = PageLangs.Get("eform027_lblDataSourceTitle", "資料來源");
        lblDataSource.XDataBind = lblDataSource.GetBPMBindingString(masterTable);
        lblDataSourceName.XDataBind = lblDataSourceName.GetBPMBindingString(masterTable);
        hidDataSource.XDataBind = hidDataSource.GetBPMBindingString(masterTable);
        lblDataSourceName.Text = PageLangs.Get("eform027_lblDataSourceName", "手填表單");
        lblDataSource.Value = "0";

        lblTransTypeTitle.Text = PageLangs.Get("eform027_lblTransTypeTitle", "來源表單");
        rblTransType.XDataBind = rblTransType.GetBPMBindingString(masterTable);
        rblTransType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblTransTypeValue{0}", "CA"), "銷貨退回"), "CA"));
        rblTransType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblTransTypeValue{0}", "FA"), "銷貨折讓"), "FA"));
        rblTransType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblTransTypeValue{0}", "W5"), "待驗移退"), "W5"));
        hidTransTypeName.XDataBind = hidTransTypeName.GetBPMBindingString(masterTable);

        lblDocTypeTitle.Text = PageLangs.Get("eform027_lblDocTypeTitle", "來源單號");
        lblDocNo.XDataBind = lblDocNo.GetBPMBindingString(masterTable);
        lblDocNos.XDataBind = lblDocNos.GetBPMBindingString(masterTable);
        lblDocType.XDataBind = lblDocType.GetBPMBindingString(masterTable);

        lblDocTitle.Text = PageLangs.Get("eform027_lblDocTypeTitle", "來源單號");

        lblDocNoTitle.Text = PageLangs.Get("eform027_lblTransTypeTitle", "單號：");
        lblDocNo.XDataBind = lblDocNo.GetBPMBindingString(masterTable);

        lblDocNosTitle.Text = PageLangs.Get("eform027_lblTransTypeTitle", "序號：");
        lblDocNos.XDataBind = lblDocNos.GetBPMBindingString(masterTable);

        lblDocTypeTitle.Text = PageLangs.Get("eform027_lblTransTypeTitle", "單別：");
        lblDocType.XDataBind = lblDocType.GetBPMBindingString(masterTable);

        lblRtnMemoTitle.Text = PageLangs.Get("eform027_lblRtnMemoTitle", "原因");
        lblRtnMemo.XDataBind = lblRtnMemo.GetBPMBindingString(masterTable);
        #endregion

        //2.3.受理區塊
        #region 受理區塊
        lblComplainDateTitle.Text = PageLangs.Get("eform027_lblComplainDateTitle", "受理日期");
        dtpComplainDate.XDataBind = dtpComplainDate.GetBPMBindingString(masterTable);

        hidComplainDate.XDataBind = hidComplainDate.GetBPMBindingString(masterTable);


        lblComplainDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidComplainDate.XDataBind);

        lblComplainWayTitle.Text = PageLangs.Get("eform027_lblComplainWayTitle", "受理方式");
        ddlComplainWay.XDataBind = ddlComplainWay.GetBPMBindingString(masterTable);
        lblComplainWayName.XDataBind = lblComplainWayName.GetBPMBindingString(masterTable);
        hidComplainWayName.XDataBind = hidComplainWayName.GetBPMBindingString(masterTable);
        ddlComplainWay.Items.Add("");
        ddlComplainWay.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_ddlComplainWay_{0}", 1), "電話/口頭"), "1"));
        ddlComplainWay.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_ddlComplainWay_{0}", 2), "傳真/電郵"), "2"));
        hidComplainWayName.HiddenExpress = string.Format("javascript('ComplainWayValueChange',{0})", ddlComplainWay.XDataBind);

        lblCustomerTitle.Text = PageLangs.Get("eform027_lblCustomerTitle", "客戶名稱");
        lblCustomerName.XDataBind = lblCustomerName.GetBPMBindingString(masterTable);

        atcCustomer.XDataBindText = atcCustomer.GetBPMBindingString(tableName: masterTable, colName: "abbv_c");
        atcCustomer.XDataBindValue = atcCustomer.GetBPMBindingString(tableName: masterTable, colName: "cuno");

        hidCustomerCode.XDataBind = hidCustomerCode.GetBPMBindingString(masterTable);//2024 待確認是否變更欄位名稱
        hidCustomerName.XDataBind = hidCustomerName.GetBPMBindingString(masterTable);//2024 待確認是否變更欄位名稱

        atcCustomer.DataSource = srv.GetCustomerData(LoginUser.CoCode);
        atcCustomer.DataBind();

        lblPoNoTitle.Text = PageLangs.Get("eform027_lblPoNoTitle", "客戶PO NO");
        lblPoNo.XDataBind = lblPoNo.GetBPMBindingString(masterTable);
        txtPoNo.XDataBind = txtPoNo.GetBPMBindingString(masterTable);

        lblProductNoTitle.Text = PageLangs.Get("eform027_lblProductNoTitle", "料號");
        lblProductNo.XDataBind = lblProductNo.GetBPMBindingString(masterTable);
        atcProduct.XDataBindText = atcProduct.GetBPMBindingString(tableName: masterTable, colName: "itemno");
        atcProduct.XDataBindValue = atcProduct.GetBPMBindingString(tableName: masterTable, colName: "itemno");
        hidProductNo.XDataBind = hidProductNo.GetBPMBindingString(masterTable);//2024 待確認是否變更欄位名稱

        atcProduct.DataSource = srv.GetProductNoData(LoginUser.CoCode);
        atcProduct.DataBind();

        lblInvoiceTitle.Text = PageLangs.Get("eform027_lblInvoiceTitle", "發票號碼");
        lblInvoice.XDataBind = lblInvoice.GetBPMBindingString(masterTable);
        txtInvoice.XDataBind = txtInvoice.GetBPMBindingString(masterTable);


        lblProductNameTitle.Text = PageLangs.Get("eform027_lblProductNameTitle", "品名");
        lblProductName.XDataBind = lblProductName.GetBPMBindingString(masterTable);

        lblSalesTypeTitle.Text = PageLangs.Get("eform027_lblSalesTypeTitle", "銷售方式");
        lblSalesTypeName.XDataBind = lblSalesTypeName.GetBPMBindingString(masterTable);
        ddlSalesType.XDataBind = ddlSalesType.GetBPMBindingString(masterTable);
        hidSalesTypeName.XDataBind = hidSalesTypeName.GetBPMBindingString(masterTable);
        ddlSalesType.Items.Add("");
        ddlSalesType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_ddlSalesType_{0}", 1), "佣金"), "1"));
        ddlSalesType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_ddlSalesType_{0}", 2), "現品"), "2"));
        hidSalesTypeName.HiddenExpress = string.Format("javascript('SalesTypeValueChange',{0})", ddlSalesType.XDataBind);


        lblTscPoNoTitle.Text = PageLangs.Get("eform027_lblTscPoNoTitle", "內部PO NO");
        lblTscPoNo.XDataBind = lblTscPoNo.GetBPMBindingString(masterTable);
        txtTscPoNo.XDataBind = txtTscPoNo.GetBPMBindingString(masterTable);

        lblSupplierTitle.Text = PageLangs.Get("eform027_lblSupplierTitle", "供應商");
        lblSupplierName.XDataBind = lblSupplierName.GetBPMBindingString(masterTable);
        atcSupplier.XDataBindText = atcSupplier.GetBPMBindingString(tableName: masterTable, colName: "abbv_c");
        atcSupplier.XDataBindValue = atcSupplier.GetBPMBindingString(tableName: masterTable, colName: "cuno");
        hidSupplier.XDataBind = hidSupplier.GetBPMBindingString(masterTable);
        hidSupplierName.XDataBind = hidSupplierName.GetBPMBindingString(masterTable);

        atcSupplier.DataSource = srv.GetSupplierData(LoginUser.CoCode);
        atcSupplier.DataBind();


        lblProductClassTitle.Text = PageLangs.Get("eform027_lblProductClassTitle", "品管分類");
        lblProductClass.XDataBind = lblProductClass.GetBPMBindingString(masterTable);
        lblProductClassName.XDataBind = lblProductClassName.GetBPMBindingString(masterTable);
        System.Data.DataTable dtProductClass = srv.GetProductClassData(LoginUser.CoCode);
        lblProductClassSub.Text = PageLangs.Get("eform027_lblProductClassSub", "品名類別，");//2024 test
        lblProductClassNameSub.Text = PageLangs.Get("eform027_lblProductClassNameSub", "品名名稱，");//2024 test
        if (dtProductClass.Rows.Count > 0)
        {
            lblProductClassSub.Visible = true;//資料筆數大於0，顯示此欄位
            lblProductClass.Visible = true;//資料筆數大於0，顯示此欄位
            lblProductClassNameSub.Visible = true;//資料筆數大於0，顯示此欄位
            lblProductClassName.Visible = true;//資料筆數大於0，顯示此欄位
        }
        #endregion

        //客訴原因-標題
        lblComplaintTitle.Text = PageLangs.Get("eform027_lblComplaintTitle", "客訴原因");
        #region 客訴原因區塊
        lblProductQualityTitle.Text = PageLangs.Get("eform027_lblProductQualityTitle", "產品品質");
        //chkProductQuality.XDataBind = chkProductQuality.GetBPMBindingString(masterTable);
        txtProductQualityDesc.XDataBind = txtProductQualityDesc.GetBPMBindingString(masterTable);

        //chkProductQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkProductQualityValue1", "規格"), "1"));
        //chkProductQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkProductQualityValue2", "包裝"), "2"));
        //chkProductQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkProductQualityValue3", "破損/變質"), "3"));
        //chkProductQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkProductQualityValue5", "運送問題"), "5"));
        //chkProductQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkProductQualityValue4", "其他"), "4"));

        lblWorkQualityTitle.Text = PageLangs.Get("eform027_lblWorkQualityTitle", "作業品質");
        //chkWorkQuality.XDataBind = chkWorkQuality.GetBPMBindingString(masterTable);
        txtWorkQualityDesc.XDataBind = txtWorkQualityDesc.GetBPMBindingString(masterTable);

        //chkWorkQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkWorkQualityValue1", "文件"), "1"));
        //chkWorkQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkWorkQualityValue2", "數量"), "2"));
        //chkWorkQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkWorkQualityValue3", "配合度"), "3"));
        //chkWorkQuality.Items.Add(new ListItem(PageLangs.Get("eform027_chkWorkQualityValue4", "其他"), "4"));

        lblDeliveryIssueTitle.Text = PageLangs.Get("eform027_lblDeliveryIssueTitle", "交期問題");
        //chkDeliveryIssue.XDataBind = chkDeliveryIssue.GetBPMBindingString(masterTable);
        txtDeliveryIssueDesc.XDataBind = txtDeliveryIssueDesc.GetBPMBindingString(masterTable);

        //chkDeliveryIssue.Items.Add(new ListItem(PageLangs.Get("eform027_chkDeliveryIssueValue1", "逾期"), "1"));
        //chkDeliveryIssue.Items.Add(new ListItem(PageLangs.Get("eform027_chkDeliveryIssueValue2", "提早"), "2"));
        //chkDeliveryIssue.Items.Add(new ListItem(PageLangs.Get("eform027_chkDeliveryIssueValue3", "分批出貨"), "3"));
        //chkDeliveryIssue.Items.Add(new ListItem(PageLangs.Get("eform027_chkDeliveryIssueValue4", "其他"), "4"));

        lblPoorServiceTitle.Text = PageLangs.Get("eform027_lblPoorServiceTitle", "服務不良");
        //chkPoorService.XDataBind = chkPoorService.GetBPMBindingString(masterTable);
        txtPoorServiceDesc.XDataBind = txtPoorServiceDesc.GetBPMBindingString(masterTable);

        //chkPoorService.Items.Add(new ListItem(PageLangs.Get("eform027_chkPoorServiceValue1", "速度"), "1"));
        //chkPoorService.Items.Add(new ListItem(PageLangs.Get("eform027_chkPoorServiceValue2", "態度"), "2"));
        //chkPoorService.Items.Add(new ListItem(PageLangs.Get("eform027_chkPoorServiceValue3", "滿意度"), "3"));
        //chkPoorService.Items.Add(new ListItem(PageLangs.Get("eform027_chkPoorServiceValue4", "其他"), "4"));

        //客戶是否有開出矯正措施要求單(CAR)：
        lblIsCarTitle.Text = PageLangs.Get("eform027_lblStage1Title", "客戶是否有開出矯正措施要求單(CAR)：");
        rblIsCar.XDataBind = rblIsCar.GetBPMBindingString(masterTable);
        rblIsCar.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblIsCarValue{0}", "1"), "是"), "1"));
        rblIsCar.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblIsCarValue{0}", "0"), "否"), "0"));
        rblIsCar.DisableExpress = string.Format("javascript('IsCarValueChange',{0})", rblIsCar.XDataBind);
        lblCarNoTitle.Text = PageLangs.Get("eform027_lblCarNoTitle", "單號：");
        lblCarNo.XDataBind = lblCarNo.GetBPMBindingString(masterTable);
        txtCarNo.XDataBind = txtCarNo.GetBPMBindingString(masterTable);

        #endregion


        //2.4.第一階段受理情況說明區塊
        #region 2.4.第一階段受理情況說明區塊

        lblStage1Title.Text = PageLangs.Get("eform027_lblStage1Title", "第一階段：受理情況說明");
        uctAnomaly.XDataBind = uctAnomaly.GetBPMBindingString(masterTable);//受理情況說明
        txtAnomaly.XDataBind = txtAnomaly.GetBPMBindingString(masterTable);//受理情況說明

        lblOrderDisposalTitle.Text = PageLangs.Get("eform027_lblOrderDisposalTitle", "訂單處置");
        //rblOrderDisposal.XDataBind = rblOrderDisposal.GetBPMBindingString(masterTable);//受理情況說明
        //rblOrderDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblOrderDisposalValue{0}", "1"), "折讓/退發票"), "1"));
        //rblOrderDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblOrderDisposalValue{0}", "2"), "銷貨退回"), "2"));
        //rblOrderDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblOrderDisposalValue{0}", "3"), "取消訂單"), "3"));
        //rblOrderDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblOrderDisposalValue{0}", "4"), "不做任何處置"), "4"));
        hidOrderDisposalName.XDataBind = hidOrderDisposalName.GetBPMBindingString(masterTable);
        ////hidOrderDisposalName.HiddenExpress = string.Format("javascript('OrderDisposalValueChange',{0})", rblOrderDisposal.XDataBind);

        lblProductDisposalTitle.Text = PageLangs.Get("eform027_lblProductDisposalTitle", "產品處置");
        //rblProductDisposal.XDataBind = rblProductDisposal.GetBPMBindingString(masterTable);//受理情況說明
        //rblProductDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblProductDisposalValue{0}", "6"), "退貨"), "6"));
        //rblProductDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblProductDisposalValue{0}", "7"), "不退貨"), "7"));
        //rblProductDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblProductDisposalValue{0}", "3"), "修理"), "3"));
        //rblProductDisposal.Items.Add(new ListItem(PageLangs.Get(string.Format("eform027_rblProductDisposalValue{0}", "5"), "不做任何處置"), "5"));
        hidProductDisposalName.XDataBind = hidProductDisposalName.GetBPMBindingString(masterTable);
        ////hidProductDisposalName.HiddenExpress = string.Format("javascript('ProductDisposalValueChange',{0})", rblProductDisposal.XDataBind);


        lblQtyTitle.Text = PageLangs.Get("eform027_lblQtyTitle", "數量");
        hidQty.XDataBind = hidQty.GetBPMBindingString(masterTable);
        txtQty.XDataBind = txtQty.GetBPMBindingString(masterTable);

        lblWhUnitTitle.Text = PageLangs.Get("eform027_lblWhUnitTitle", "單位：");
        lblWhUnit.XDataBind = lblWhUnit.GetBPMBindingString(masterTable);
        lblQty.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidQty.XDataBind);
        txtWhUnit.XDataBind = txtWhUnit.GetBPMBindingString(masterTable);

        lblQtyDescTitle.Text = PageLangs.Get("eform027_lblQtyDescTitle", "說明原因");
        lblQtyDesc.XDataBind = lblQtyDesc.GetBPMBindingString(masterTable);
        txtQtyDesc.XDataBind = txtQtyDesc.GetBPMBindingString(masterTable);
        #endregion

        //2.5.第二階段提出矯正與預防措施區塊
        #region 2.5.第二階段提出矯正與預防措施區塊
        lblPrecautionTitle.Text = PageLangs.Get("eform027_lblPrecautionTitle", "公司");
        lblPrecautionSupplierTitle.Text = PageLangs.Get("eform027_lblPrecautionSupplierTitle", "供應商");
    
        txtPrecaution.XDataBind = txtPrecaution.GetBPMBindingString(masterTable);
        txtPrecautionSupplier.XDataBind = txtPrecautionSupplier.GetBPMBindingString(masterTable);
        uctPrecaution.XDataBind = uctPrecaution.GetBPMBindingString(masterTable);
        uctPrecautionSupplier.XDataBind = uctPrecautionSupplier.GetBPMBindingString(masterTable);

        #endregion

        //2.6.第三階段結案確認區塊
        #region 2.6.第三階段結案確認區塊
        txtCloseCase.XDataBind = txtCloseCase.GetBPMBindingString(masterTable);
        uctCloseCase.XDataBind = uctCloseCase.GetBPMBindingString(masterTable);

        #endregion


        #region 2024 新判斷
        //簽核頁預設都唯讀
        ucSelectCoSign.ReadOnly = true;//會簽人員-1
        ucSelectCoSign2.ReadOnly = true;//包含F-發起人關閉
        uceFormFileUpload.ReadOnly = true;//附加檔案

        //預設第二階段都是關閉填寫
        uctPrecaution.Visible = true;
        uctPrecautionSupplier.Visible = true;
        txtPrecaution.Visible = false;
        txtPrecautionSupplier.Visible = false;
        //預設第三階段都是關閉填寫
        uctCloseCase.Visible = true;
        txtCloseCase.Visible = false;

        string FlowType = "";
        if (formData != null)
        {
            FlowType = formData.FRM027.FlowType;
        }
        //1.1.5.	C – 發起人_一般客訴處理
        if (Array.IndexOf(new string[] { "C" }, GetBPstation()) != -1 && FlowType == "1")
        {
            ucSelectCoSign.ReadOnly = true;//會簽人員-1
            ucSelectCoSign2.ReadOnly = false;//會簽人員-2
            //第二階段開放填寫
            uctPrecaution.Visible = false;
            uctPrecautionSupplier.Visible = false;
            txtPrecaution.Visible = true;
            txtPrecautionSupplier.Visible = true;
            //開放附加檔案
            uceFormFileUpload.ReadOnly = false;//附加檔案
        }
        //1.1.6.	F – 發起人_一般客訴處理
        else if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1 && FlowType == "1")
        {
            //第三階段開放填寫
            uctCloseCase.Visible = false;
            txtCloseCase.Visible = true;
            uceFormFileUpload.ReadOnly = false;//附加檔案
        }
        //1.1.7.	F – 發起人_客訴受理時並同取矯正與預防措施之資訊
        else if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1 && FlowType == "2")
        {
            //第三階段開放填寫
            uctCloseCase.Visible = false;
            txtCloseCase.Visible = true;
            uceFormFileUpload.ReadOnly = false;//附加檔案
        }

        #endregion

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }


        uceFormFileUpload.IsShowUploader = true;
        uceFormFileUpload.IsShowUploadTime = true;

        //if (Request["tid"] != null && Request["pid"] != null)//退件時關閉附加檔案、附加表單功能
        //{
        //    uceFormFileUpload.ReadOnly = true;
        //    ucUsereFormHistory.ReadOnly = true;
        //}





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
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform027.js?20240112002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <%--客訴狀況分類(請3擇1)--%>
                    <div class="mt-4 border p-2">
                        <%--客訴狀況分類(請3擇1)--%>
                        <div class="row TBborder border-0" runat="server">
                            <aspxform:XLabel ID="lblFlowTypeTitle" runat="server" CssClass="pl-1">客訴狀況分類(請3擇1)</aspxform:XLabel>
                            <%--          <aspxform:XRadioButtonList ID="rblFlowType" runat="server" RepeatDirection="Vertical" Enabled="false">
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="hidFlowTypeName" runat="server" HiddenInput="false" CssClass="d-none"></aspxform:XTextBox>--%>

                            <div name="divL" class="col-12 AlignL pl-2 ">
                                <%--<div name="divL" class="col-12 tr-box">--%>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="1" id="rblFlowType1" name="rblFlowType" onclick="FlowTypeValueChange(this)" disabled>
                                    <label class="form-check-label" for="rblFlowType1" id="rblFlowType1Title">
                                        <%= PageLangs.Get("eform027_rblFlowTypeValue11","一般客訴處理（表單分四階段填寫及簽核）。") %>
                                    </label>
                                </div>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="2" id="rblFlowType2" name="rblFlowType" onclick="FlowTypeValueChange(this)" disabled>
                                    <label class="form-check-label" for="rblFlowType2" id="rblFlowType2Title">
                                        <%= PageLangs.Get("eform027_rblFlowTypeValue12","客訴受理時並同取具矯正與預防措施之資訊，第一及第二階段併同提報。") %>
                                    </label>
                                </div>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="3" id="rblFlowType3" name="rblFlowType" onclick="FlowTypeValueChange(this)" disabled>
                                    <label class="form-check-label" for="rblFlowType3" id="rblFlowType3Title">
                                        <%= PageLangs.Get("eform027_rblFlowTypeValue13","本客訴事件已發送【客訴處理記錄表】。") %>
                                    </label>
                                </div>

                                <aspxform:XTextBox ID="hidFlowTypeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>


                        </div>
                        <div class="row TBborder border-0" runat="server">
                            <div class="col-12 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblPreFormTypeTitle" runat="server">參考客訴處理紀錄表</aspxform:XLabel>
                                <aspxform:XLabel ID="lblPreFormInstId" runat="server"></aspxform:XLabel>
                                <aspxform:XDropDownList ID="ddlPreFormInstId" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>

                                <aspxform:XTextBox ID="hidPreFormType" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidPreFormName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divFlowTypeTitle2" class="row TBborder border-0 d-none" runat="server">
                            <aspxform:XLabel ID="lblFlowTypeTitle2" runat="server">敬請主管核示，本客訴事件已依上述客訴處理紀錄表執行處理。</aspxform:XLabel>
                        </div>
                    </div>

                    <%--資料來源區塊--%>
                    <div class="mt-4">
                        <%--資料來源區塊--%>
                        <div class="row TBborder " runat="server">
                            <%--<div class="col-6 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="XLabel1" runat="server" CssClass="fw-bold">第三階段：結案確認(請上船或說明客戶確認)之回覆及客戶矯正措施要求單-CAR</aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div-->%>
                        <%--資料來源--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblDataSourceTitle" runat="server">資料來源</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblDataSource" runat="server">ts</aspxform:XLabel>
                                    <aspxform:XLabel ID="lblDataSourceName" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidDataSource" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--來源表單--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblTransTypeTitle" runat="server">來源表單</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XRadioButtonList ID="rblTransType" runat="server" RepeatDirection="Horizontal">
                                        <%--  <asp:ListItem Value="CA" id="rblTransType_1" type="radio" name="TransTypeOptions" Text="銷貨退回" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="FA" id="rblTransType_2" type="radio" name="TransTypeOptions" Text="銷貨折讓"></asp:ListItem>
                                        <asp:ListItem Value="W5" id="rblTransType_3" type="radio" name="TransTypeOptions" Text="待驗移退"></asp:ListItem>--%>
                                    </aspxform:XRadioButtonList>
                                    <aspxform:XTextBox ID="hidTransTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--來源單號--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblDocTitle" runat="server">來源單號</aspxform:XLabel>
                                </div>
                                <div class="col-2 ContentB d-flex align-items-center text-break">
                                    <aspxform:XLabel ID="lblDocNoTitle" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblDocNo" runat="server"></aspxform:XLabel>
                                </div>
                                <div class="col-2 ContentB d-flex align-items-center text-break">
                                    <aspxform:XLabel ID="lblDocNosTitle" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblDocNos" runat="server"></aspxform:XLabel>
                                </div>
                                <div class="col-2 ContentB d-flex align-items-center text-break">
                                    <aspxform:XLabel ID="lblDocTypeTitle" runat="server"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblDocType" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                            <%--原因--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblRtnMemoTitle" runat="server">原因</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblRtnMemo" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                    </div>

                    <%--初始區塊--%>
                    <div class="mt-4">
                        <%--初始區塊--%>
                        <%--     <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray">
                                <aspxform:XLabel ID="lblQALeaderTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>--%>
                        <div class="row TBborder " runat="server">
                            <%--受理日期--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblComplainDateTitle" runat="server">受理日期</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblComplainDate" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidComplainDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XDateTimePicker ID="dtpComplainDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50" />
                            </div>
                            <%--受理方式--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblComplainWayTitle" runat="server">受理方式</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblComplainWayName" runat="server"></aspxform:XLabel>

                                <aspxform:XDropDownList ID="ddlComplainWay" runat="server" CssClass="w-100">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidComplainWayName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--客戶名稱--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCustomerTitle" runat="server">客戶名稱</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center" id="divAtcCustomer">
                                <aspxform:XLabel ID="lblCustomerName" runat="server"></aspxform:XLabel>
                                <cc1:AutoComplete ID="atcCustomer" TextField="abbv_c" ValueField="cuno"
                                    runat="server" SearchField="cuno,abbv_c" OnClientSelectedValueChanged="atcCustomerValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cuno" HorizontalAlign="Center" Width="100px" Title="客戶代碼" />
                                        <cc1:AutoCompleteColumn BaseFieldName="abbv_c" HorizontalAlign="Center" Width="120px" Title="客戶名稱" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="hidCustomerCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCustomerName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--客戶PO NO--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPoNoTitle" runat="server">客戶PO NO</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblPoNo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtPoNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--料號--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductNoTitle" runat="server">料號</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center" id="divAtcProduct">
                                <aspxform:XLabel ID="lblProductNo" runat="server"></aspxform:XLabel>
                                <cc1:AutoComplete ID="atcProduct" TextField="itemno" ValueField="itemno"
                                    runat="server" SearchField="itemno" OnClientSelectedValueChanged="atcProductValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="itemno" HorizontalAlign="Center" Width="100px" Title="料號" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="hidProductNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidProductName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--發票號碼--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblInvoiceTitle" runat="server">發票號碼</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblInvoice" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtInvoice" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--品名--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductNameTitle" runat="server">品名</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblProductName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--銷售方式--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblSalesTypeTitle" runat="server">銷售方式</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblSalesTypeName" runat="server"></aspxform:XLabel>

                                <aspxform:XDropDownList ID="ddlSalesType" runat="server" CssClass="w-100">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidSalesTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--內部PO NO--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblTscPoNoTitle" runat="server">內部PO NO</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblTscPoNo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtTscPoNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--供應商--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblSupplierTitle" runat="server">供應商</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center" id="divAtcSupplier">
                                <aspxform:XLabel ID="lblSupplierName" runat="server"></aspxform:XLabel>
                                <cc1:AutoComplete ID="atcSupplier" TextField="abbv_c" ValueField="cuno"
                                    runat="server" SearchField="cuno,abbv_c" OnClientSelectedValueChanged="atcSupplierValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cuno" HorizontalAlign="Center" Width="100px" Title="供應商代碼" />
                                        <cc1:AutoCompleteColumn BaseFieldName="abbv_c" HorizontalAlign="Center" Width="120px" Title="供應商名稱" />
                                    </Columns>
                                </cc1:AutoComplete>

                                <aspxform:XTextBox ID="hidSupplier" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidSupplierName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <%--品管分類--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductClassTitle" runat="server">品管分類</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblProductClassSub" runat="server" Visible="false"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblProductClass" runat="server" Visible="false"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblProductClassNameSub" runat="server" Visible="false"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblProductClassName" runat="server" Visible="false"></aspxform:XLabel>
                            </div>
                        </div>

                        <div class="row TBborder " runat="server">
                            <%--客訴原因--%>
                            <div class="col-12 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblComplaintTitle" runat="server" CssClass="fw-bold">客訴原因</aspxform:XLabel>
                            </div>
                            <%--  <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="XLabel26" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="XTextBox23" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="XTextBox24" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>--%>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--產品品質--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductQualityTitle" runat="server">產品品質</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--   <aspxform:XCheckBoxList ID="chkProductQuality" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtProductQualityDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                --%>            <%--<aspxform:XTextBox ID="hidProductQualityName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="1" id="chkProductQualityValue1" name="chkProductQuality" disabled>
                                            <label class="form-check-label" for="chkProductQualityValue1">
                                                <%= PageLangs.Get("eform027_chkProductQualityValue1","規格") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="2" id="chkProductQualityValue2" name="chkProductQuality" disabled>
                                            <label class="form-check-label" for="chkProductQualityValue2">
                                                <%= PageLangs.Get("eform027_chkProductQualityValue2","包裝") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="3" id="chkProductQualityValue3" name="chkProductQuality" disabled>
                                            <label class="form-check-label" for="chkProductQualityValue3">
                                                <%= PageLangs.Get("eform027_chkProductQualityValue3","破損/變質") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="5" id="chkProductQualityValue5" name="chkProductQuality" disabled>
                                            <label class="form-check-label" for="chkProductQualityValue5">
                                                <%= PageLangs.Get("eform027_chkProductQualityValue5","運送問題") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="4" id="chkProductQualityValue4" name="chkProductQuality" onclick="GetOtherTextBox('chkProductQualityValue4','txtProductQualityDesc')" disabled>
                                            <label class="form-check-label pr-2" for="chkProductQualityValue4" id="chkProductQualityValue4Title">
                                                <%= PageLangs.Get("eform027_chkProductQualityValue4","其他") %>
                                            </label>
                                            <aspxform:XTextBox ID="txtProductQualityDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--作業品質--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblWorkQualityTitle" runat="server">作業品質</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%-- <aspxform:XCheckBoxList ID="chkWorkQuality" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtWorkQualityDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>--%>
                                <%--<aspxform:XTextBox ID="hidWorkQualityName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>

                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="1" id="chkWorkQualityValue1" name="chkWorkQuality" disabled>
                                            <label class="form-check-label" for="chkWorkQualityValue1">
                                                <%= PageLangs.Get("eform027_chkWorkQualityValue1","文件") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="2" id="chkWorkQualityValue2" name="chkWorkQuality" disabled>
                                            <label class="form-check-label" for="chkWorkQualityValue2">
                                                <%= PageLangs.Get("eform027_chkWorkQualityValue2","數量") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="3" id="chkWorkQualityValue3" name="chkWorkQuality" disabled>
                                            <label class="form-check-label" for="chkWorkQualityValue3">
                                                <%= PageLangs.Get("eform027_chkWorkQualityValue3","配合度") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="4" id="chkWorkQualityValue4" name="chkWorkQuality" onclick="GetOtherTextBox('chkWorkQualityValue4','txtWorkQualityDesc')" disabled>
                                            <label class="form-check-label pr-2" for="chkWorkQualityValue4" id="chkWorkQualityValue4Title">
                                                <%= PageLangs.Get("eform027_chkWorkQualityValue4","其他") %>
                                            </label>
                                            <aspxform:XTextBox ID="txtWorkQualityDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>


                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--交期問題--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblDeliveryIssueTitle" runat="server">交期問題</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--                <aspxform:XCheckBoxList ID="chkDeliveryIssue" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtDeliveryIssueDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>--%>
                                <%--<aspxform:XTextBox ID="hidDeliveryIssueName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>

                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="1" id="chkDeliveryIssueValue1" name="chkDeliveryIssue" disabled>
                                            <label class="form-check-label" for="chkDeliveryIssueValue1">
                                                <%= PageLangs.Get("eform027_chkDeliveryIssueValue1","逾期") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="2" id="chkDeliveryIssueValue2" name="chkDeliveryIssue" disabled>
                                            <label class="form-check-label" for="chkDeliveryIssueValue2">
                                                <%= PageLangs.Get("eform027_chkDeliveryIssueValue2","提早") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="3" id="chkDeliveryIssueValue3" name="chkDeliveryIssue" disabled>
                                            <label class="form-check-label" for="chkDeliveryIssueValue3">
                                                <%= PageLangs.Get("eform027_chkDeliveryIssueValue3","分批出貨") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="4" id="chkDeliveryIssueValue4" name="chkDeliveryIssue" onclick="GetOtherTextBox('chkDeliveryIssueValue4','txtDeliveryIssueDesc')" disabled>
                                            <label class="form-check-label pr-2" for="chkDeliveryIssueValue4" id="chkDeliveryIssueValue4Title">
                                                <%= PageLangs.Get("eform027_chkDeliveryIssueValue4","其他") %>
                                            </label>
                                            <aspxform:XTextBox ID="txtDeliveryIssueDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>


                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--服務不良--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPoorServiceTitle" runat="server">服務不良</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--   <aspxform:XCheckBoxList ID="chkPoorService" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XCheckBoxList>
                                <aspxform:XTextBox ID="txtPoorServiceDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>--%>
                                <%--<aspxform:XTextBox ID="hidPoorServiceName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>


                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="1" id="chkPoorServiceValue1" name="chkPoorService" disabled>
                                            <label class="form-check-label" for="chkPoorServiceValue1">
                                                <%= PageLangs.Get("eform027_chkPoorServiceValue1","速度") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="2" id="chkPoorServiceValue2" name="chkPoorService" disabled>
                                            <label class="form-check-label" for="chkPoorServiceValue2">
                                                <%= PageLangs.Get("eform027_chkPoorServiceValue2","態度") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="3" id="chkPoorServiceValue3" name="chkPoorService" disabled>
                                            <label class="form-check-label" for="chkPoorServiceValue3">
                                                <%= PageLangs.Get("eform027_chkPoorServiceValue3","滿意度") %>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <div class="d-flex justify-content-center align-items-center divh">
                                            <input class="form-check-input" type="checkbox" value="4" id="chkPoorServiceValue4" name="chkPoorService" onclick="GetOtherTextBox('chkPoorServiceValue4','txtPoorServiceDesc')" disabled>
                                            <label class="form-check-label pr-2" for="chkPoorServiceValue4" id="chkPoorServiceValue4Title">
                                                <%= PageLangs.Get("eform027_chkPoorServiceValue4","其他") %>
                                            </label>
                                            <aspxform:XTextBox ID="txtPoorServiceDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>


                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--矯正措施要求單--%>
                            <div class="col-2 Title bg-gray">
                                <%--<aspxform:XLabel ID="lblIsCarTitle" runat="server"></aspxform:XLabel>--%>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <div class="container pl-3">
                                    <div class="row">
                                        <div class="col-auto p-0">
                                            <aspxform:XLabel ID="lblIsCarTitle" runat="server">客戶是否有開出矯正措施要求單(CAR)：</aspxform:XLabel>
                                        </div>
                                        <div class="col-auto p-0 d-flex align-items-center">
                                            <aspxform:XRadioButtonList ID="rblIsCar" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                            </aspxform:XRadioButtonList>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-auto p-0">
                                            <aspxform:XLabel ID="lblCarNoTitle" runat="server">單號</aspxform:XLabel>
                                        </div>
                                        <div class="col-auto p-0">
                                            <aspxform:XLabel ID="lblCarNo" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="txtCarNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <%--第一階段受理情況說明區塊--%>
                    <div class="mt-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-6 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblStage1Title" runat="server" CssClass="fw-bold">第一階段：受理情況說明</aspxform:XLabel>
                            </div>
                            <div class="col-6 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--受理情況說明--%>
                            <%-- <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="XLabel38" runat="server"></aspxform:XLabel>
                            </div>--%>
                            <div class="col-12 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctAnomaly" runat="server" />
                                <aspxform:XTextBox ID="txtAnomaly" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--訂單處置--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblOrderDisposalTitle" runat="server">訂單處置</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--               <aspxform:XRadioButtonList ID="rblOrderDisposal" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XRadioButtonList>--%>
                                <%--<aspxform:XTextBox ID="hidOrderDisposalName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>

                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <%--<div name="divL" class="col-12 tr-box">--%>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblOrderDisposal1" name="rblOrderDisposal" onclick="OrderDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblOrderDisposal1" id="rblOrderDisposal1Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue1","折讓/退發票") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="2" id="rblOrderDisposal2" name="rblOrderDisposal" onclick="OrderDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblOrderDisposal2" id="rblOrderDisposal2Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue2","銷貨退回") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="3" id="rblOrderDisposal3" name="rblOrderDisposal" onclick="OrderDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblOrderDisposal3" id="rblOrderDisposal3Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue3","取消訂單") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="4" id="rblOrderDisposal4" name="rblOrderDisposal" onclick="OrderDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblOrderDisposal4" id="rblOrderDisposal4Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue4","不做任何處置") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidOrderDisposalName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>


                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--產品處置--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductDisposalTitle" runat="server">產品處置</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <%--        <aspxform:XRadioButtonList ID="rblProductDisposal" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XRadioButtonList>--%>
                                <%--<aspxform:XTextBox ID="hidProductDisposalName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>

                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <%--<div name="divL" class="col-12 tr-box">--%>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="6" id="rblProductDisposal6" name="rblProductDisposal" onclick="ProductDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblProductDisposal6" id="rblProductDisposal6Title">
                                            <%= PageLangs.Get("eform027_rblProductDisposalValue16","退貨") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="7" id="rblProductDisposal7" name="rblProductDisposal" onclick="ProductDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblProductDisposal7" id="rblProductDisposal7Title">
                                            <%= PageLangs.Get("eform027_rblProductDisposalValue7","不退貨") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="3" id="rblProductDisposal3" name="rblProductDisposal" onclick="ProductDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblProductDisposal3" id="rblProductDisposal3Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue3","修理") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="5" id="rblProductDisposal5" name="rblProductDisposal" onclick="ProductDisposalValueChange(this)" disabled>
                                        <label class="form-check-label" for="rblProductDisposal5" id="rblProductDisposal5Title">
                                            <%= PageLangs.Get("eform027_rblOrderDisposalValue5","不做任何處置") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidProductDisposalName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>


                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--數量--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblQtyTitle" runat="server">數量</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center" id="divWhUnit">
                                <aspxform:XTextBox ID="txtQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblQty" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidQty" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                <aspxform:XLabel ID="lblWhUnitTitle" runat="server">單位：</aspxform:XLabel>
                                <aspxform:XLabel ID="lblWhUnit" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtWhUnit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--說明原因--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblQtyDescTitle" runat="server">說明原因</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblQtyDesc" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtQtyDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Visible="false"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--第二階段提出矯正與預防措施區塊--%>
                    <div class="mt-4">
                        <%--品保主管分案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start">
                                <div class="align-self-center">
                                    <span id="lblStage2Title2" class="pt-1 pb-1 fw-bold">
                                        <%=PageLangs.Get("eform027_lblStage2Title2", "第二階段：提出矯正與預防措施")%> <font id="lblStage2Title1" style="color: red"><%=PageLangs.Get("eform022_lblStage2Title1", "(請上傳供應商提供之具體處理文件)")%></font>
                                    </span>
                                </div>

                                <%--<aspxform:XLabel ID="lblStage2Title1" runat="server" CssClass="fw-bold">第二階段：提出矯正與預防措施(請上傳供應商提供之具體)處理文件</aspxform:XLabel>--%>
                            </div>
                            <%--  <div class="col-0 ContentB d-flex align-items-center bg-gray">
                            </div>--%>
                        </div>
                        <%--公司--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPrecautionTitle" runat="server">公司</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctPrecaution" runat="server" />
                                <aspxform:XTextBox ID="txtPrecaution" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--供應商--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPrecautionSupplierTitle" runat="server">供應商</aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctPrecautionSupplier" runat="server" />
                                <aspxform:XTextBox ID="txtPrecautionSupplier" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <%--第三階段結案確認區塊--%>
                    <div class="mt-4 mb-4">
                        <%--第三階段結案確認區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start">
                                <div class="align-self-center">
                                    <span id="lblStage3Title2" class="pt-1 pb-1 fw-bold">
                                        <%=PageLangs.Get("eform027_lblStage3Title2", "第三階段：結案確認")%> <font id="lblStage3Title1" style="color: red"><%=PageLangs.Get("eform022_lblStage3Title1", "(請上傳或說明客戶確認)之回覆及客戶矯正措施要求單-CAR)")%></font>
                                    </span>
                                </div>

                                <%--<aspxform:XLabel ID="XLabel50" runat="server" CssClass="fw-bold">第三階段：結案確認(請上傳或說明客戶確認)之回覆及客戶矯正措施要求單-CAR</aspxform:XLabel>--%>
                            </div>
                            <%-- <div class="col-0 ContentB d-flex align-items-center bg-gray">
                            </div>--%>
                        </div>
                        <%--結案確認--%>
                        <div class="row TBborder " runat="server">
                            <%--     <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCloseCaseTitle" runat="server">結案確認</aspxform:XLabel>
                            </div>--%>
                            <div class="col-12 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctCloseCase" runat="server" />
                                <aspxform:XTextBox ID="txtCloseCase" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>



















                    <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>--%>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false"></uc3:ucSelectCoSign>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign2" runat="server" XDataBindTable="FRM027_D1" ReadOnly="true"></uc3:ucSelectCoSign>

                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <style>
            .aaa label {
                opacity: 1;
            }
        </style>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {
                    rblFlowTypeValue: '<%= PageLangs.Get("eform027_validate_rblFlowTypeValue","請選擇客訴狀況分類！") %>',
                    ddlPreFormInstIdValue: '<%= PageLangs.Get("eform027_validate_ddlPreFormInstIdValue","請選擇客訴處理記錄表！") %>',

                    dtpComplainDateValue: '<%= PageLangs.Get("eform027_validate_dtpComplainDateValue","受理日期為必填！") %>',
                    ddlComplainWayValue: '<%= PageLangs.Get("eform027_validate_ddlComplainWayValue","受理方式為必填！") %>',
                    atcCustomerTitleValue: '<%= PageLangs.Get("eform027_validate_atcCustomerTitleValue","客戶名稱為必填！") %>',
                    txtPoNoValue: '<%= PageLangs.Get("eform027_validate_txtPoNoValue","客戶 PO NO為必填！") %>',
                    txtInvoiceValue: '<%= PageLangs.Get("eform027_validate_txtInvoiceValue","發票號碼為必填！") %>',
                    ddlSalesTypeValue: '<%= PageLangs.Get("eform027_validate_ddlSalesTypeValue","銷售方式為必填！") %>',
                    txtTscPoNoValue: '<%= PageLangs.Get("eform027_validate_txtTscPoNoValue","內部PO NO為必填！") %>',
                    atcSupplierValue: '<%= PageLangs.Get("eform027_validate_atcSupplierValue","供應商為必填！") %>',
                    rblIsCarValue: '<%= PageLangs.Get("eform027_validate_rblIsCarValue","客戶是否有開出矯正措施要求單(CAR)為必填！") %>',

                    lblProductClassValue: '<%= PageLangs.Get("eform027_validate_lblProductClassValue","請選擇正確料號！") %>',

                    lblComplaintTitleValue1: '<%= PageLangs.Get("eform027_validate_lblComplaintTitleValue1","請至少點選一個！") %>',
                    lblComplaintTitleValue2: '<%= PageLangs.Get("eform027_validate_lblComplaintTitleValue2","請填寫其他原因！") %>',

                    lblIsCarTitleValue: '<%= PageLangs.Get("eform027_validate_lblIsCarTitleValue","請輸入矯正措施要求單(CAR)單號！") %>',

                    txtAnomalyValue: '<%= PageLangs.Get("eform027_validate_txtAnomalyValue","受理情況說明為必填！") %>',
                    rblOrderDisposalValue: '<%= PageLangs.Get("eform027_validate_rblOrderDisposalValue","訂單處置為必填！") %>',
                    rblProductDisposalValue: '<%= PageLangs.Get("eform027_validate_rblProductDisposalValue","產品處置為必填！") %>',

                    lblQtyDescTitleValue: '<%= PageLangs.Get("eform027_validate_lblQtyDescTitleValue","當數量為0時，說明原因必填！") %>',



                    lblQtyTitleValue1: '<%= PageLangs.Get("eform027_validate_lblQtyTitleValue1","數量需為整數或小數！") %>',
                    lblQtyTitleValue2: '<%= PageLangs.Get("eform027_validate_lblQtyTitleValue2","整數只支援15位數！") %>',


                    txtPrecautionValue: '<%= PageLangs.Get("eform027_validate_txtPrecautionValue","公司為必填！") %>',
                    txtPrecautionSupplierValue: '<%= PageLangs.Get("eform027_validate_txtPrecautionSupplierValue","供應商為必填！") %>',

                    txtCloseCaseValue: '<%= PageLangs.Get("eform027_validate_txtCloseCaseValue","結案確認為必填！") %>',

                    ddlPreFormInstId3Value1: '<%= PageLangs.Get("eform027_validate_ddlPreFormInstId3Value1","本客訴事件已處理過並已發送過客訴處理記錄表。處理方式請參考") %>',
                    ddlPreFormInstId3Value2: '<%= PageLangs.Get("eform027_validate_ddlPreFormInstId3Value2","客訴處理記錄表。") %>',

                    RtnTypeValue1: '<%= PageLangs.Get("eform027_validate_RtnTypeValue1","貨品退回 - 產品議題(品質、規格、外觀、標籤、檢測等)") %>',
                    RtnTypeValue2: '<%= PageLangs.Get("eform027_validate_RtnTypeValue2","產品議題(品質、規格、外觀、標籤、檢測等)") %>',

                    IsCarValue: '<%= PageLangs.Get("eform027_validate_RtnTypeValue2","請附上客戶矯正措施要求單") %>'
                };
                ////初始化
                init();
                batchInit();//2024 test

                initRadioButton();
                initCheckBox();

                if ($('#hidBpStation').val() == 'F' && agent.FormTablesByName['FRM027'].Rows[0].IsCar == '1') {//請附上客戶矯正措施要求單
                    //var TransType = agent.FormTablesByName['FRM027'].Rows[0].TransType;
                    alert(validateMsg['IsCarValue']);
                }
                //4.	C – 發起人, F – 發起人, FINISH – 發起人：隱藏“退件”按鈕
                if (Array("C", "F", "FINISH").indexOf($('#hidBpStation').val()) != -1) {
                    $('#Custom_RecedeBack_XButton').addClass('d-none');
                } else {
                    $('#Custom_RecedeBack_XButton').removeClass('d-none');
                }
            });
            //檔案刪除控制
            TOPCO.FnAttachmentsReady = function () {

                TOPCO.showAllAttachDel(false);
            }
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
