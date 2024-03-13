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
        //3.	批次發起的表單，隱藏“暫存”按鈕
        if (formData != null && formData.APP_EFORM_COMMON.IsBatchHandler == true)
        {
            uceFormApply.HasSave = false;
        }
        //處理URL
        if (formData != null && formData.FRM027.FlowType != null && formData.FRM027.PreFormType != null && formData.FRM027.PreFormInstId != null)
        {

            System.Data.DataTable dt1 = new System.Data.DataTable();
            if (formData.FRM027.PreFormType == "K2")
            {
                dt1 = srv.GetK2Url(formData.FRM027.CoCode, formData.FRM027.PreFormInstId);
            }
            else if (formData.FRM027.PreFormType == "BPM")
            {
                dt1 = srv.GetBPMUrl(formData.FRM027.CoCode, formData.FRM027.PreFormInstId);
            }
            string url = "";
            string FormInstID = "";
            foreach (System.Data.DataRow row in dt1.Rows)
            {
                url = row["Link"].ToString();
                FormInstID = row["FormInstID"].ToString();
            }
            urlForm.HRef = url;
            urlForm.InnerText = FormInstID;
        }

        ////2.1.客訴狀況分類區塊////
        //"客訴狀況分類(請3擇1)
        lblFlowTypeTitle.Text = PageLangs.Get("eform027_lblFlowTypeTitle", "客訴狀況分類(請3擇1)");
        hidFlowTypeName.XDataBind = hidFlowTypeName.GetBPMBindingString(masterTable);

        //參考客訴處理紀錄表
        lblPreFormTypeTitle.Text = PageLangs.Get("eform027_lblPreFormTypeTitle", "參考客訴處理紀錄表：");
        ddlPreFormInstId.XDataBind = ddlPreFormInstId.GetBPMBindingString(masterTable);
        hidPreFormType.XDataBind = hidPreFormType.GetBPMBindingString(masterTable);
        hidPreFormName.XDataBind = hidPreFormName.GetBPMBindingString(masterTable);
        hidPreFormName.HiddenExpress = string.Format("javascript('PreFormTypeValueChange',{0})", ddlPreFormInstId.XDataBind);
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


        lblCustomerTitle.Text = PageLangs.Get("eform027_lblCustomerTitle", "客戶名稱");
        lblCustomerName.XDataBind = lblCustomerName.GetBPMBindingString(masterTable);

        atcCustomer.XDataBindText = atcCustomer.GetBPMBindingString(tableName: masterTable, colName: "CustomerName");
        atcCustomer.XDataBindValue = atcCustomer.GetBPMBindingString(tableName: masterTable, colName: "CustomerCode");


        atcCustomer.DataSource = srv.GetCustomerData(LoginUser.CoCode);
        atcCustomer.DataBind();

        lblPoNoTitle.Text = PageLangs.Get("eform027_lblPoNoTitle", "客戶PO NO");
        lblPoNo.XDataBind = lblPoNo.GetBPMBindingString(masterTable);
        txtPoNo.XDataBind = txtPoNo.GetBPMBindingString(masterTable);

        lblProductNoTitle.Text = PageLangs.Get("eform027_lblProductNoTitle", "料號");
        lblProductNo.XDataBind = lblProductNo.GetBPMBindingString(masterTable);
        atcProduct.XDataBindText = atcProduct.GetBPMBindingString(tableName: masterTable, colName: "ProductNo");
        atcProduct.XDataBindValue = atcProduct.GetBPMBindingString(tableName: masterTable, colName: "ProductNo");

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


        lblTscPoNoTitle.Text = PageLangs.Get("eform027_lblTscPoNoTitle", "內部PO NO");
        lblTscPoNo.XDataBind = lblTscPoNo.GetBPMBindingString(masterTable);
        txtTscPoNo.XDataBind = txtTscPoNo.GetBPMBindingString(masterTable);

        lblSupplierTitle.Text = PageLangs.Get("eform027_lblSupplierTitle", "供應商");
        lblSupplierName.XDataBind = lblSupplierName.GetBPMBindingString(masterTable);
        atcSupplier.XDataBindText = atcSupplier.GetBPMBindingString(tableName: masterTable, colName: "SupplierName");
        atcSupplier.XDataBindValue = atcSupplier.GetBPMBindingString(tableName: masterTable, colName: "Supplier");

        atcSupplier.DataSource = srv.GetSupplierData(LoginUser.CoCode);
        atcSupplier.DataBind();

        lblProductClassTitle.Text = PageLangs.Get("eform027_lblProductClassTitle", "品管分類");
        lblProductClass.XDataBind = lblProductClass.GetBPMBindingString(masterTable);
        lblProductClassName.XDataBind = lblProductClassName.GetBPMBindingString(masterTable);
        System.Data.DataTable dtProductClass = srv.GetProductClassData(LoginUser.CoCode);
        lblProductClassSub.Text = PageLangs.Get("eform027_lblProductClassSub", "品名類別，");
        lblProductClassNameSub.Text = PageLangs.Get("eform027_lblProductClassNameSub", "品名名稱，");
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
        txtProductQualityDesc.XDataBind = txtProductQualityDesc.GetBPMBindingString(masterTable);

        lblWorkQualityTitle.Text = PageLangs.Get("eform027_lblWorkQualityTitle", "作業品質");
        txtWorkQualityDesc.XDataBind = txtWorkQualityDesc.GetBPMBindingString(masterTable);

        lblDeliveryIssueTitle.Text = PageLangs.Get("eform027_lblDeliveryIssueTitle", "交期問題");
        txtDeliveryIssueDesc.XDataBind = txtDeliveryIssueDesc.GetBPMBindingString(masterTable);

        lblPoorServiceTitle.Text = PageLangs.Get("eform027_lblPoorServiceTitle", "服務不良");
        txtPoorServiceDesc.XDataBind = txtPoorServiceDesc.GetBPMBindingString(masterTable);
        //客戶是否有開出矯正措施要求單(CAR)：
        lblIsCarTitle.Text = PageLangs.Get("eform027_lblStage1Title", "客戶是否有開出矯正措施要求單(CAR)：");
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
        hidOrderDisposalName.XDataBind = hidOrderDisposalName.GetBPMBindingString(masterTable);

        lblProductDisposalTitle.Text = PageLangs.Get("eform027_lblProductDisposalTitle", "產品處置");
        hidProductDisposalName.XDataBind = hidProductDisposalName.GetBPMBindingString(masterTable);


        lblQtyTitle.Text = PageLangs.Get("eform027_lblQtyTitle", "數量");
        txtQty.XDataBind = txtQty.GetBPMBindingString(masterTable);

        lblWhUnitTitle.Text = PageLangs.Get("eform027_lblWhUnitTitle", "單位：");
        lblWhUnit.XDataBind = lblWhUnit.GetBPMBindingString(masterTable);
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

        #region 2024 控制C、F關卡與其他關卡的讀寫關係
        if (Array.IndexOf(new string[] { "C", "F" }, GetBPstation()) != -1)
        {
            //受理日期
            lblComplainDate.Visible = false;
            dtpComplainDate.Visible = true;
            //受理方式
            lblComplainWayName.Visible = false;
            ddlComplainWay.Visible = true;
            hidComplainWayName.HiddenExpress = string.Format("javascript('ComplainWayValueChange',{0})", ddlComplainWay.XDataBind);
            //客戶名稱
            lblCustomerName.Visible = false;
            atcCustomer.Visible = true;
            //客戶PO NO
            lblPoNo.Visible = false;
            txtPoNo.Visible = true;
            //料號
            lblProductNo.Visible = false;
            atcProduct.Visible = true;
            //發票號碼
            lblInvoice.Visible = false;
            txtInvoice.Visible = true;
            //銷售方式
            lblSalesTypeName.Visible = false;
            ddlSalesType.Visible = true;
            hidSalesTypeName.HiddenExpress = string.Format("javascript('SalesTypeValueChange',{0})", ddlSalesType.XDataBind);
            //內部PO NO
            lblTscPoNo.Visible = false;
            txtTscPoNo.Visible = true;
            //供應商
            lblSupplierName.Visible = false;
            atcSupplier.Visible = true;
            //單號：
            lblCarNo.Visible = false;
            txtCarNo.Visible = true;
            //第一階段受理情況說明區塊
            uctAnomaly.Visible = false;
            txtAnomaly.Visible = true;
            lblQty.Visible = false;
            txtQty.Visible = true;
            lblWhUnit.Visible = false;
            txtWhUnit.Visible = true;
            lblQtyDesc.Visible = false;
            txtQtyDesc.Visible = true;
        }
        else
        {
            //受理日期
            lblComplainDate.Visible = true;
            dtpComplainDate.Visible = false;
            //受理方式
            lblComplainWayName.Visible = true;
            ddlComplainWay.Visible = false;
            //客戶名稱
            lblCustomerName.Visible = true;
            atcCustomer.Visible = false;
            //客戶PO NO
            lblPoNo.Visible = true;
            txtPoNo.Visible = false;
            //料號
            lblProductNo.Visible = true;
            atcProduct.Visible = false;
            //發票號碼
            lblInvoice.Visible = true;
            txtInvoice.Visible = false;
            //銷售方式
            lblSalesTypeName.Visible = true;
            ddlSalesType.Visible = false;
            //內部PO NO
            lblTscPoNo.Visible = true;
            txtTscPoNo.Visible = false;
            //供應商
            lblSupplierName.Visible = true;
            atcSupplier.Visible = false;
            //單號：
            lblCarNo.Visible = true;
            txtCarNo.Visible = false;
            //第一階段受理情況說明區塊
            uctAnomaly.Visible = true;
            txtAnomaly.Visible = false;
            lblQty.Visible = true;
            txtQty.Visible = false;
            lblWhUnit.Visible = true;
            txtWhUnit.Visible = false;
            lblQtyDesc.Visible = true;
            txtQtyDesc.Visible = false;
            hidQty.XDataBind = hidQty.GetBPMBindingString(masterTable);
            lblQty.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidQty.XDataBind);
        }
        #endregion

        #region 2024 控制會簽人員、附加檔案、第二階段、第三階段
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
        if (formData != null && formData.FRM027.FlowType != null)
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
        //	E – 會簽人員
        else if (Array.IndexOf(new string[] { "E" }, GetBPstation()) != -1 && FlowType == "1")
        {
            uceFormFileUpload.ReadOnly = false;//附加檔案
        }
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
                            <div name="divL" class="col-12 AlignL pl-2 ">
                                <%--<div name="divL" class="col-12 tr-box">--%>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="1" id="rblFlowType1" name="rblFlowType" onclick="FlowTypeValueChange(this)">
                                    <label class="form-check-label" for="rblFlowType1" id="rblFlowType1Title">
                                        <%= PageLangs.Get("eform027_rblFlowTypeValue11","一般客訴處理（表單分四階段填寫及簽核）。") %>
                                    </label>
                                </div>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="2" id="rblFlowType2" name="rblFlowType" onclick="FlowTypeValueChange(this)">
                                    <label class="form-check-label" for="rblFlowType2" id="rblFlowType2Title">
                                        <%= PageLangs.Get("eform027_rblFlowTypeValue12","客訴受理時並同取具矯正與預防措施之資訊，第一及第二階段併同提報。") %>
                                    </label>
                                </div>
                                <div class="form-check m-1 text-left">
                                    <input class="form-check-input" type="radio" value="3" id="rblFlowType3" name="rblFlowType" onclick="FlowTypeValueChange(this)">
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
                                <aspxform:XDropDownList ID="ddlPreFormInstId" runat="server" CssClass="w-25 d-none">
                                </aspxform:XDropDownList>
                                <a runat="server" id="urlForm"></a>
                                <aspxform:XTextBox ID="hidPreFormType" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidPreFormName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divFlowTypeTitle2" class="row TBborder border-0 d-none pl-2" runat="server">
                            <aspxform:XLabel ID="lblFlowTypeTitle2" runat="server">敬請主管核示，本客訴事件已依上述客訴處理紀錄表執行處理。</aspxform:XLabel>
                        </div>
                        <aspxform:XLabel ID="lblPreFormInstId3Value1" runat="server" CssClass="d-none">                                              
                        </aspxform:XLabel>
                        <aspxform:XLabel ID="lblPreFormInstId3Value2" runat="server" CssClass="d-none">                                          
                        </aspxform:XLabel>
                    </div>

                    <%--資料來源區塊--%>
                    <div class="mt-4">
                        <%--資料來源區塊--%>
                        <div class="row TBborder " runat="server">
                            <%--資料來源--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblDataSourceTitle" runat="server">資料來源</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblDataSource" runat="server" CssClass="d-none"></aspxform:XLabel>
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
                                <%--   <aspxform:XTextBox ID="hidCustomerCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCustomerName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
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
                                <%-- <aspxform:XTextBox ID="hidProductNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidProductName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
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

                                <%--   <aspxform:XTextBox ID="hidSupplier" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidSupplierName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                            </div>
                            <%--品管分類--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblProductClassTitle" runat="server">品管分類</aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB d-flex align-items-center">
                                <div class="container pl-0">
                                    <div class="row">
                                        <div class="col-auto text-break">
                                            <aspxform:XLabel ID="lblProductClassSub" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                        <div class="col-auto  text-break">
                                            <aspxform:XLabel ID="lblProductClass" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-auto text-break">

                                            <aspxform:XLabel ID="lblProductClassNameSub" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                        <div class="col-auto text-break">
                                            <aspxform:XLabel ID="lblProductClassName" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row TBborder " runat="server">
                            <%--客訴原因--%>
                            <div class="col-12 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblComplaintTitle" runat="server" CssClass="fw-bold">客訴原因</aspxform:XLabel>
                            </div>
                            <div class="row TBborder " runat="server">
                                <%--產品品質--%>
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblProductQualityTitle" runat="server">產品品質</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="1" id="chkProductQualityValue1" name="chkProductQuality">
                                                <label class="form-check-label" for="chkProductQualityValue1">
                                                    <%= PageLangs.Get("eform027_chkProductQualityValue1","規格") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="2" id="chkProductQualityValue2" name="chkProductQuality">
                                                <label class="form-check-label" for="chkProductQualityValue2">
                                                    <%= PageLangs.Get("eform027_chkProductQualityValue2","包裝") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="3" id="chkProductQualityValue3" name="chkProductQuality">
                                                <label class="form-check-label" for="chkProductQualityValue3">
                                                    <%= PageLangs.Get("eform027_chkProductQualityValue3","破損/變質") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="5" id="chkProductQualityValue5" name="chkProductQuality">
                                                <label class="form-check-label" for="chkProductQualityValue5">
                                                    <%= PageLangs.Get("eform027_chkProductQualityValue5","運送問題") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="4" id="chkProductQualityValue4" name="chkProductQuality" onclick="GetOtherTextBox('chkProductQualityValue4','txtProductQualityDesc')">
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
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="1" id="chkWorkQualityValue1" name="chkWorkQuality">
                                                <label class="form-check-label" for="chkWorkQualityValue1">
                                                    <%= PageLangs.Get("eform027_chkWorkQualityValue1","文件") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="2" id="chkWorkQualityValue2" name="chkWorkQuality">
                                                <label class="form-check-label" for="chkWorkQualityValue2">
                                                    <%= PageLangs.Get("eform027_chkWorkQualityValue2","數量") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="3" id="chkWorkQualityValue3" name="chkWorkQuality">
                                                <label class="form-check-label" for="chkWorkQualityValue3">
                                                    <%= PageLangs.Get("eform027_chkWorkQualityValue3","配合度") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="4" id="chkWorkQualityValue4" name="chkWorkQuality" onclick="GetOtherTextBox('chkWorkQualityValue4','txtWorkQualityDesc')">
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
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="1" id="chkDeliveryIssueValue1" name="chkDeliveryIssue">
                                                <label class="form-check-label" for="chkDeliveryIssueValue1">
                                                    <%= PageLangs.Get("eform027_chkDeliveryIssueValue1","逾期") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="2" id="chkDeliveryIssueValue2" name="chkDeliveryIssue">
                                                <label class="form-check-label" for="chkDeliveryIssueValue2">
                                                    <%= PageLangs.Get("eform027_chkDeliveryIssueValue2","提早") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="3" id="chkDeliveryIssueValue3" name="chkDeliveryIssue">
                                                <label class="form-check-label" for="chkDeliveryIssueValue3">
                                                    <%= PageLangs.Get("eform027_chkDeliveryIssueValue3","分批出貨") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="4" id="chkDeliveryIssueValue4" name="chkDeliveryIssue" onclick="GetOtherTextBox('chkDeliveryIssueValue4','txtDeliveryIssueDesc')">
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
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="1" id="chkPoorServiceValue1" name="chkPoorService">
                                                <label class="form-check-label" for="chkPoorServiceValue1">
                                                    <%= PageLangs.Get("eform027_chkPoorServiceValue1","速度") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="2" id="chkPoorServiceValue2" name="chkPoorService">
                                                <label class="form-check-label" for="chkPoorServiceValue2">
                                                    <%= PageLangs.Get("eform027_chkPoorServiceValue2","態度") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="3" id="chkPoorServiceValue3" name="chkPoorService">
                                                <label class="form-check-label" for="chkPoorServiceValue3">
                                                    <%= PageLangs.Get("eform027_chkPoorServiceValue3","滿意度") %>
                                                </label>
                                            </div>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <div class="d-flex justify-content-center align-items-center divh">
                                                <input class="form-check-input" type="checkbox" value="4" id="chkPoorServiceValue4" name="chkPoorService" onclick="GetOtherTextBox('chkPoorServiceValue4','txtPoorServiceDesc')">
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
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <div class="container pl-3">
                                        <div class="row">
                                            <div class="col-auto p-0">
                                                <aspxform:XLabel ID="lblIsCarTitle" runat="server">客戶是否有開出矯正措施要求單(CAR)：</aspxform:XLabel>
                                            </div>
                                            <div class="col-auto p-0 d-flex align-items-center">
                                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                                        <input class="form-check-input" type="radio" value="1" id="rblIsCar1" name="rblIsCar" onclick="IsCarValueChange(this)">
                                                        <label class="form-check-label" for="rblIsCar1" id="rblIsCar1Title">
                                                            <%= PageLangs.Get("eform027_rblIsCarValue1","是") %>
                                                        </label>
                                                    </div>
                                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                                        <input class="form-check-input" type="radio" value="0" id="rblIsCar0" name="rblIsCar" onclick="IsCarValueChange(this)">
                                                        <label class="form-check-label" for="rblIsCar0" id="rblIsCar0Title">
                                                            <%= PageLangs.Get("eform027_rblIsCarValue0","否") %>
                                                        </label>
                                                    </div>

                                                    <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-auto p-0">
                                                <aspxform:XLabel ID="lblCarNoTitle" runat="server">單號</aspxform:XLabel>
                                            </div>
                                            <div class="col-auto p-0 text-break">
                                                <aspxform:XLabel ID="lblCarNo" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="txtCarNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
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
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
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
                                <div class="col-10 ContentB d-flex align-items-center" id="divWhUnit">
                                    <div class="col-2 pl-2 text-left">
                                        <aspxform:XTextBox ID="txtQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblQty" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidQty" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                    <div class="col-5 pl-2 text-left">
                                        <aspxform:XLabel ID="lblWhUnitTitle" runat="server">單位：</aspxform:XLabel>
                                        <aspxform:XLabel ID="lblWhUnit" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="txtWhUnit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                            <div id="divQtyDesc" class="row TBborder d-none" runat="server">
                                <%--說明原因--%>
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblQtyDescTitle" runat="server">說明原因</aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblQtyDesc" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtQtyDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100 d-none"></aspxform:XTextBox>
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
                                </div>
                                <%-- <div class="col-0 ContentB d-flex align-items-center bg-gray">
                            </div>--%>
                            </div>
                            <%--結案確認--%>
                            <div class="row TBborder " runat="server">
                                <%--     <div class="col-2 Title bg-gray">
                            </div>--%>
                                <div class="col-12 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctCloseCase" runat="server" />
                                    <aspxform:XTextBox ID="txtCloseCase" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </div>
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

                    <h2 class="SubTitle"><%= PageLangs.Get("eform027_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText1","1.本表單簽核流程分4階段：") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText2","第一階段：業務填「受理情況說明」→ 主管審核 → 會簽品管中心") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText3","第二階段：業務填「提出矯正與預防措施」→ 主管審核 → 會簽品管中心 → 品管中心主管審核") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText4","第三階段：業務填「結案確認」→ 主管審核 → 會簽品管中心 → 品管中心主管審核") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText5","第四階段：業務歸檔。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText6","若填寫第一階段「受理情況說明」時，已取具第二階段「提出矯正與預防措施」相關資訊，或是需緊急提報「矯正與預防措施」呈主管核准後執行，可選擇同時填寫第一階段及第二階段。") %></p>
                    <p></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText7","2.第二階段請詳述我方及供應商的處理作法。系統自動會簽品管中心，知會客訴資訊。第三階段結案確認，系統自動會簽品管中心確認結案。") %></p>
                    <p></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText8","3.第一～三階段若有相關處理文件，請附檔提供。") %></p>
                    <p></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText9","4.若一張銷貨退回/銷貨折讓來自多筆銷貨，自動帶出欄位以來源表單的第1筆資料為顯示代表。完整資訊請參閱來源表單。") %></p>
                    <p></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText10","5.本表單重覆發送之處理：") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText11","(1)產生原因：") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText12","新增［銷貨退回單／銷貨折讓單／待驗移退單］且屬品質不良者，系統會自動發送客訴處理記錄表。下列狀況將導致本表單重覆發送：") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText13","A.同一客訴事件拆成多張［銷貨退回單／銷貨折讓單／待驗移退單］時，則會發送多張本表單。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText14","B.同一客訴事件，業務於受理客訴、尚無［銷貨退回單／銷貨折讓單／待驗移退單］時，即手動發起本表單。爾後登打［銷貨退回單／銷貨折讓單／待驗移退單］時，系統又自動發送本表單。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText15","(2)處理方式：") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText16","A.請業務先填寫一張完整的客訴處理記錄表。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform027_label_ListText17","B.其他重覆發送之客訴處理記錄表，得以挑選對應的客訴處理記錄表，以茲說明，供主管檢核。") %></p>

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" IsValidateRecedeBackReason="true"></uc3:uceFormApply>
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

            .td-flex {
                display: flex;
                flex-wrap: wrap;
            }

            .tbAuto {
                /*height: 38.6px !important;*/
                padding-left: 0.4rem !important
            }

            .rtnMemo {
                white-space: pre-line;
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

                    IsCarValue: '<%= PageLangs.Get("eform027_validate_RtnTypeValue2","請附上客戶矯正措施要求單") %>',
                    StartValue: '<%= PageLangs.Get("Start","@@") %>'
                };
                ////初始化
                batchInit();//初始化批次表單 2024 test
                initRadioButton();
                initCheckBox();

                //initReturnSteps(); //2024 測試指定退件人篩選

                //範例:保留關卡有 "開始"、"C"，預設選取"C"關卡
                var start = ['退回發起人', '开始', 'Start'];//開始節點
                setReturnSteps(start.concat('C'), ['C']);


                if ($('#hidBpStation').val() == 'F' && agent.FormTablesByName['FRM027'].Rows[0].IsCar == '1') {//請附上客戶矯正措施要求單
                    alert(validateMsg['IsCarValue']);
                }

                //檢核Qty欄位
                $('#txtQty input').on('blur', function () {
                    $('#divQtyDesc').addClass('d-none');
                    $('#txtQtyDesc').addClass('d-none');

                    var $Qty = $('#txtQty input').val();
                    if ($Qty == undefined) return;

                    if ($Qty.length > 0 && checkNumber($Qty) == false) {
                        alert(validateMsg['lblQtyTitleValue1'] + '\n')
                    } else if ($Qty.length > 0 && $Qty == '0') {
                        $('#divQtyDesc').removeClass('d-none');
                        $('#txtQtyDesc').removeClass('d-none');
                    } else if ($Qty.length > 15) {
                        alert(validateMsg['lblQtyTitleValue2'] + '\n')
                    }

                });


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
