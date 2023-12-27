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
        var masterTable = "FRM208";
        var srv = new FRM208Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform208_FormName", "顧客反映事項處理表");
        hidFormName.Value = PageLangs.Get("eform208_FormName", "顧客反映事項處理表");


        lblApplicantsNewTitle.Text = PageLangs.Get("eform208_lblNoticeImportantTitle", "申請人員進案");

        //申請人員進案區塊
        lblComplainDateTitle.Text = PageLangs.Get("eform208_lblComplainDateTitle", "受理日期");
        lblComplainDateInfo.XDataBind = lblComplainDateInfo.GetBPMBindingString(masterTable);
        hidComplainDate.XDataBind = hidComplainDate.GetBPMBindingString(masterTable);
        lblComplainDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidComplainDate.XDataBind);

        lblCustomerNameTitle.Text = PageLangs.Get("eform208_lblCustomerNameTitle", "客戶名稱");
        lblCustomerName.XDataBind = lblCustomerName.GetBPMBindingString(masterTable);

        lblProductDataTitle.Text = PageLangs.Get("eform208_lblProductDataTitle", "產品資料");
        lblProductNameTitle.Text = PageLangs.Get("eform208_lblProductNameTitle", "產品名稱");
        lblProductName.XDataBind = lblProductName.GetBPMBindingString(masterTable);

        lblProductSpecTitle.Text = PageLangs.Get("eform208_lblProductSpecTitle", "產品規格");
        lblProductSpec.XDataBind = lblProductSpec.GetBPMBindingString(masterTable);

        lblProductBatchNoTitle.Text = PageLangs.Get("eform208_lblProductBatchNoTitle", "產品批號");
        lblProductBatchNo.XDataBind = lblProductBatchNo.GetBPMBindingString(masterTable);

        lblExpiryDateTitle.Text = PageLangs.Get("eform208_lblExpiryDateTitle", "有效日期");
        hidExpiryDate.XDataBind = hidExpiryDate.GetBPMBindingString(masterTable);
        lblExpiryDateInfo.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidExpiryDate.XDataBind);

        lblOtherTitle.Text = PageLangs.Get("eform208_lblOtherTitle", "其他");
        lblOther.XDataBind = lblOther.GetBPMBindingString(masterTable);

        lblDescriptionTitle1.Text = PageLangs.Get("eform208_lblDescriptionTitle1", "反映事項說明");
        lblDescriptionTitle2.Text = PageLangs.Get("eform208_lblDescriptionTitle2", "(須完整詳述)");
        lblDescription.XDataBind = lblDescription.GetBPMBindingString(masterTable);
        //單位主管A –單位主管
        if (Array.IndexOf(new string[] { "A" }, GetBPstation()) != -1)
        {
        }

        //品保主管分案區塊-B關卡顯示autoComplete
        if (Array.IndexOf(new string[] { "B" }, GetBPstation()) != -1)
        {
            atcQA.XDataBindText = atcQA.GetBPMBindingString(tableName: masterTable, colName: "DivisionHandlerName");
            atcQA.XDataBindValue = atcQA.GetBPMBindingString(tableName: masterTable, colName: "DivisionHandler");

            divB.Visible = true;//顯示
            atcQA.Visible = true;//自動完成-顯示
            lblDivisionInfo.Visible = false;//姓名(工號)-不顯示
        }
        else
        {
            hidDivisionHandler.XDataBind = hidDivisionHandler.GetBPMBindingString(masterTable);//分案指定人員工號 
            hidDivisionHandlerName.XDataBind = hidDivisionHandlerName.GetBPMBindingString(masterTable);//分案指定人員姓名

            //姓名(工號)hiddem
            lblDivisionInfo.HiddenExpress = string.Format("javascript('GetEmpInfo',{0},{1})", hidDivisionHandler.XDataBind, hidDivisionHandlerName.XDataBind);

            divB.Visible = false;//不顯示
            atcQA.Visible = false;//自動完成-不顯示
            lblDivisionInfo.Visible = true;//姓名(工號)-顯示
        }

        lblQALeaderTitle.Text = PageLangs.Get("eform208_lblQALeaderTitle", "品保主管分案");
        //lblDivisionInfo姓名(工號)
        lblDivisionHandlerTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerTitle", "分案指定人員");



        //分案指定人員分析區塊
        if (Array.IndexOf(new string[] { "C" }, GetBPstation()) != -1)
        {
            atcGlobalUser.XDataBindText = atcGlobalUser.GetBPMBindingString(tableName: masterTable, colName: "UnitDirectorName");//指派權責單位主管
            atcGlobalUser.XDataBindValue = atcGlobalUser.GetBPMBindingString(tableName: masterTable, colName: "UnitDirector");
            txtQuestionDesc.XDataBind = txtQuestionDesc.GetBPMBindingString(masterTable);

            divC.Visible = true;//顯示
            atcGlobalUser.Visible = true; //顯示
            txtQuestionDesc.Visible = true; //顯示
            lblQuestionDesc.Visible = false; //不顯示
            lblUnitDirectorInfo.Visible = false;//不顯示
        }//C – 品保人員 textArea顯示
        else
        {
            hidUnitDirector.XDataBind = hidUnitDirector.GetBPMBindingString(masterTable);
            hidUnitDirectorName.XDataBind = hidUnitDirectorName.GetBPMBindingString(masterTable);
            //姓名(工號)hiddem
            lblUnitDirectorInfo.HiddenExpress = string.Format("javascript('GetEmpInfo',{0},{1})", hidUnitDirector.XDataBind, hidUnitDirectorName.XDataBind);
            lblQuestionDesc.XDataBind = lblQuestionDesc.GetBPMBindingString(masterTable);

            divC.Visible = false;//不顯示
            atcGlobalUser.Visible = false; //不顯示
            txtQuestionDesc.Visible = false; //不顯示
            lblQuestionDesc.Visible = true; //顯示
            lblUnitDirectorInfo.Visible = true;//顯示
        }
        lblDivisionHandlerDetailTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerDetailTitle", "分案指定人員分析");
        lblQuestionDescTitle.Text = PageLangs.Get("eform208_lblQuestionDescTitle", "反映事項問題分析");

        lblUnitDirectorTitle.Text = PageLangs.Get("eform208_lblUnitDirectorTitle", "指派權責單位主管");



        //權責單位主管回覆區塊 D – 分案權責單位主管
        if (Array.IndexOf(new string[] { "D" }, GetBPstation()) != -1)
        {
            txtQuestionResponse.XDataBind = txtQuestionResponse.GetBPMBindingString(masterTable);
            txtQuestionResponse.Visible = true; //顯示
            lblQuestionResponse.Visible = false; //不顯示
        }
        else
        {
            lblQuestionResponse.XDataBind = lblQuestionResponse.GetBPMBindingString(masterTable);
            txtQuestionResponse.Visible = false; //不顯示
            lblQuestionResponse.Visible = true; //顯示
        }

        lblUnitDirectorReplyTitle.Text = PageLangs.Get("eform208_lblUnitDirectorReplyTitle", "權責單位主管回覆");
        lblQuestionResponseTitle1.Text = PageLangs.Get("eform208_lblQuestionResponseTitle1", "反映事項回覆");
        lblQuestionResponseTitle2.Text = PageLangs.Get("eform208_lblQuestionResponseTitle2", "(須含原因分析及矯正預防措施)");


        if (Array.IndexOf(new string[] { "E" }, GetBPstation()) != -1) ucSelectCoSign.ReadOnly = false;//	E – 品保人員：開啟可編輯

        //申請人員回覆區塊 	I – 申請人
        if (Array.IndexOf(new string[] { "I" }, GetBPstation()) != -1)// I – 申請人
        {
            txtCustomerFeedback.XDataBind = txtCustomerFeedback.GetBPMBindingString(masterTable);
            uceFormFileUpload.ReadOnly = true;
            txtCustomerFeedback.Visible = true; //顯示
            lblCustomerFeedback.Visible = false; //不顯示
            uceFormFileUpload.ReadOnly = true;
        }
        else
        {
            lblCustomerFeedback.XDataBind = lblCustomerFeedback.GetBPMBindingString(masterTable);
            txtCustomerFeedback.Visible = false; //不顯示
            lblCustomerFeedback.Visible = true; //顯示
        }
        lblApplicantsReplyTitle.Text = PageLangs.Get("eform208_lblApplicantsReplyTitle", "申請人員回覆");
        lblCustomerFeedbackTitle.Text = PageLangs.Get("eform208_lblCustomerFeedbackTitle", "客戶回饋");

        //結案區塊
        if (Array.IndexOf(new string[] { "L" }, GetBPstation()) != -1)//L – 品保人員
        {
            txtCaseNo.XDataBind = txtCaseNo.GetBPMBindingString(masterTable);//案件編號
        }
        else
        {
            lblExceptionHandlingMSG.Text = PageLangs.Get("eform208_ExceptionHandlingMSG", "案件編號：");
            lblCaseNo.XDataBind = lblCaseNo.GetBPMBindingString(masterTable);//案件編號
        }

        lblFinishCaseTitle.Text = PageLangs.Get("eform208_lblFinishCaseTitle", "結案");
        lblExceptionHandlingTitle.Text = PageLangs.Get("eform208_lblExceptionHandlingTitle", "異常處理");

        lblQuestionTitle.Text = PageLangs.Get("eform208_lblQuestionTitle", "問題分類");

        lblPurchasingTitle.Text = PageLangs.Get("eform208_lblPurchasingTitle", "原物料採購");
        lblPurchasingName.XDataBind = lblPurchasingName.GetBPMBindingString(masterTable);
        txtPurchasingDesc.XDataBind = txtPurchasingDesc.GetBPMBindingString(masterTable);


        lblPMPTitle.Text = PageLangs.Get("eform208_lblPMPTitle", "生產製程");
        lblPMPName.XDataBind = lblPMPName.GetBPMBindingString(masterTable);
        txtPMPDesc.XDataBind = txtPMPDesc.GetBPMBindingString(masterTable);


        lblOperationTitle.Text = PageLangs.Get("eform208_lblOperationTitle", "人員操作");
        lblOperationName.XDataBind = lblOperationName.GetBPMBindingString(masterTable);
        txtOperationDesc.XDataBind = txtOperationDesc.GetBPMBindingString(masterTable);


        lblSytemTitle.Text = PageLangs.Get("eform208_lblSytemTitle", "系統作業");
        lblSytemName.XDataBind = lblSytemName.GetBPMBindingString(masterTable);
        txtSytemDesc.XDataBind = txtSytemDesc.GetBPMBindingString(masterTable);

        lblShippingTitle.Text = PageLangs.Get("eform208_lblShippingTitle", "出貨運輸");
        lblShippingName.XDataBind = lblShippingName.GetBPMBindingString(masterTable);
        txtShippingDesc.XDataBind = txtShippingDesc.GetBPMBindingString(masterTable);

        lblOtherTitle2.Text = PageLangs.Get("eform208_lblOtherTitle2", "其他");
        lblOtherName.XDataBind = lblOtherName.GetBPMBindingString(masterTable);
        txtOtherDesc.XDataBind = txtOtherDesc.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            //uceFormComment.Visible = false;
        }
        uceFormFileUpload.IsShowUploader = true;//顯示上傳者
        uceFormFileUpload.IsShowUploadTime = true;//顯示上傳時間

        Bind(srv);//資料綁定autoComplete


    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM208Service srv)
    {
        atcQA.DataSource = srv.GetQAData("01669");
        atcQA.DataBind();
        atcGlobalUser.DataSource = srv.GetGlobalUsersData();
        atcGlobalUser.DataBind();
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
    <script src="../../scripts/eForm/eform208.js?20231204010"></script>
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


                    <%--申請人員進案--%>
                    <div class="mt-4">
                        <%--申請人員進案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblApplicantsNewTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--受理日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblComplainDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblComplainDateInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidComplainDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <%--<aspxform:XDateTimePicker ID="dtpComplainDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            </div>
                        </div>
                        <%--客戶名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblCustomerNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblCustomerName" runat="server"></aspxform:XLabel>
                                <%--<aspxform:XTextBox ID="txtCustomerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--產品資料--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblProductDataTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-12 p-1">
                                    <%--產品名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span id="spanProductNameTitle" class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblProductNameTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductName" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--產品規格--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblProductSpecTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductSpec" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--產品批號--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span id="spanProductBatchNoTitle" class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblProductBatchNoTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductBatchNo" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductBatchNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--有效日期--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblExpiryDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblExpiryDateInfo" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidExpiryDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            <%--<aspxform:XDateTimePicker ID="dtpExpiryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblOtherTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblOther" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtOther" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                        <%--反映事項說明(須完整詳述)--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <div class="row-auto">
                                    <aspxform:XLabel ID="lblDescriptionTitle1" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    <div class="row">
                                        <aspxform:XLabel ID="lblDescriptionTitle2" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    </div>
                                </div>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblDescription" runat="server" />
                                <%--<aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>

                    </div>

                    <%--品保主管分案--%>
                    <div class="mt-4">
                        <%--品保主管分案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblQALeaderTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--分案指定人員--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanDivisionHandlerTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblDivisionHandlerTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <div id="divB" runat="server" class="w-15">
                                    <cc1:AutoComplete ID="atcQA" TextField="EMPNAMEC" ValueField="EMPNO"
                                        runat="server" SearchField="EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcQAValueChange">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="COCODE" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="120px" Title="工號" />
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                </div>
                                <aspxform:XLabel ID="lblDivisionInfo" runat="server" CssClass="text-left"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidDivisionHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidDivisionHandlerName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--分案指定人員分析區塊--%>
                    <div class="mt-4">
                        <%--分案指定人員分析區塊--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblDivisionHandlerDetailTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--反映事項問題分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanQuestionDescTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblQuestionDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblQuestionDesc" runat="server" />
                                <%--<aspxform:XLabel ID="lblQuestionDesc" runat="server"></aspxform:XLabel>--%>
                                <aspxform:XTextBox ID="txtQuestionDesc" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--指派指定人員分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanUnitDirectorTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblUnitDirectorTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <div id="divC" runat="server" class="w-15">
                                    <cc1:AutoComplete ID="atcGlobalUser" TextField="EMPNAMEC" ValueField="EMPNO"
                                        runat="server" SearchField="EMPNO,EMPNAMEC,EMPNAMEE" OnClientSelectedValueChanged="atcGlobalUserValueChange">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="120px" Title="工號" />
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                            <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEE" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                </div>
                                <aspxform:XLabel ID="lblUnitDirectorInfo" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidUnitDirector" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidUnitDirectorName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--權責單位主管回覆--%>
                    <div class="mt-4">
                        <%--權責單位主管回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblUnitDirectorReplyTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--反映事項回覆(須含原因分析及矯正預防措施)--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanQuestionResponseTitle" class="font-red d-none">*</span>
                                <div class="row">
                                    <aspxform:XLabel ID="lblQuestionResponseTitle1" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    <div class="row-auto">
                                        <aspxform:XLabel ID="lblQuestionResponseTitle2" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    </div>
                                </div>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblQuestionResponse" runat="server" />
                                <%--<aspxform:XLabel ID="lblQuestionResponse" runat="server"></aspxform:XLabel>--%>
                                <aspxform:XTextBox ID="txtQuestionResponse" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--申請人員回覆--%>
                    <div class="mt-4">
                        <%--申請人員回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblApplicantsReplyTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--客戶回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanCustomerFeedbackTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblCustomerFeedbackTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblCustomerFeedback" runat="server" />
                                <%--<aspxform:XLabel ID="lblCustomerFeedback" runat="server"></aspxform:XLabel>--%>
                                <aspxform:XTextBox ID="txtCustomerFeedback" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--結案--%>
                    <div class="mt-4 mb-4">
                        <%--結案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblFinishCaseTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--異常處理--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanExceptionHandlingTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblExceptionHandlingTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--ExceptionHandling 異常處理，0：否；1：是--%>
                                <%--CaseNo 異常處理_案件編號--%>
                                <div name="divL" class="col-12 tr-box">
                                    <div class="form-check form-check-inline m-0 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblExceptionHandling1" name="rblExceptionHandling" onclick="GetExceptionHandling()">
                                        <label class="form-check-label" for="rblExceptionHandling1" id="rblExceptionHandling1Title">
                                            <%= PageLangs.Get("eform208_rblExceptionHandling1","是，案件編號：") %>
                                        </label>
                                        <aspxform:XTextBox ID="txtCaseNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                    </div>
                                    <div class="form-check form-check-inline m-0 pl-5 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblExceptionHandling0" name="rblExceptionHandling" onclick="GetExceptionHandling()">
                                        <label class="form-check-label" for="rblExceptionHandling0">
                                            <%= PageLangs.Get("eform208_rblExceptionHandling0","否") %>
                                        </label>
                                    </div>
                                </div>

                                <aspxform:XLabel ID="lblExceptionHandlingMSG" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblCaseNo" runat="server"></aspxform:XLabel>

                                <%--<uc3:ucHtmlText ID="lblExceptionHandling" runat="server" />--%>
                            </div>
                        </div>
                        <%--問題分類--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <span id="spanQuestionTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblQuestionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">

                                <div class="col-12 p-1">
                                    <%--原物料採購--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblPurchasingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PurchasingValue
                                                PurchasingName
                                                PurchasingDesc--%>

                                            <%--               <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkPurchasingValue1" name="chkPurchasing">
                                                            <label class="form-check-label" for="chkPurchasingValue1">
                                                                <%= PageLangs.Get("eform208_chkPurchasingValue1","原料") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkPurchasingValue2" name="chkPurchasing">
                                                            <label class="form-check-label" for="chkPurchasingValue2">
                                                                <%= PageLangs.Get("eform208_chkPurchasingValue2","包材") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <div class="d-flex align-items-center">
                                                                <input class="form-check-input" type="checkbox" value="0" id="chkPurchasingValue0" name="chkPurchasing" onclick="GetOtherTextBox('chkPurchasingValue0','txtPurchasingDesc')">
                                                                <label class="form-check-label" for="chkPurchasingValue0" id="chkPurchasingValue0Title">
                                                                    <%= PageLangs.Get("eform208_chkPurchasingValue0","其他") %>
                                                                </label>
                                                                <aspxform:XTextBox ID="txtPurchasingDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                            </div>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>--%>

                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkPurchasingValue1" name="chkPurchasing">
                                                        <label class="form-check-label" for="chkPurchasingValue1">
                                                            <%= PageLangs.Get("eform208_chkPurchasingValue1","原料") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="2" id="chkPurchasingValue2" name="chkPurchasing">
                                                        <label class="form-check-label" for="chkPurchasingValue2">
                                                            <%= PageLangs.Get("eform208_chkPurchasingValue2","包材") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkPurchasingValue0" name="chkPurchasing" onclick="GetOtherTextBox('chkPurchasingValue0','txtPurchasingDesc')">
                                                        <label class="form-check-label pr-2" for="chkPurchasingValue0" id="chkPurchasingValue0Title">
                                                            <%= PageLangs.Get("eform208_chkPurchasingValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtPurchasingDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" ></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <aspxform:XLabel ID="lblPurchasingName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblPurchasingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--生產製程--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblPMPTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PMPValue
                                                PMPName
                                                PMPDesc--%>
                                            <%--       <div name="divL" class="pl-2">--%>

                                            <%--                                            <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkPMPValue1" name="chkPMP">
                                                            <label class="form-check-label" for="chkPMPValue1">
                                                                <%= PageLangs.Get("eform208_chkPMPValue1","破損/失真空") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkPMPValue2" name="chkPMP">
                                                            <label class="form-check-label" for="chkPMPValue2">
                                                                <%= PageLangs.Get("eform208_chkPMPValue2","變質") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkPMPValue3" name="chkPMP">
                                                            <label class="form-check-label" for="chkPMPValue3">
                                                                <%= PageLangs.Get("eform208_chkPMPValue3","異物") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkPMPValue0" name="chkPMP" onclick="GetOtherTextBox('chkPMPValue0','txtPMPDesc')">
                                                            <label class="form-check-label" for="chkPMPValue0" id="chkPMPValue0Title">
                                                                <%= PageLangs.Get("eform208_chkPMPValue0","其他") %>
                                                            </label>
                                                        </div>
                                                        <aspxform:XTextBox ID="txtPMPDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                    </td>
                                                </tr>
                                            </table>--%>
                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkPMPValue1" name="chkPMP">
                                                        <label class="form-check-label" for="chkPMPValue1">
                                                            <%= PageLangs.Get("eform208_chkPMPValue1","破損/失真空") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="2" id="chkPMPValue2" name="chkPMP">
                                                        <label class="form-check-label" for="chkPMPValue2">
                                                            <%= PageLangs.Get("eform208_chkPMPValue2","變質") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="3" id="chkPMPValue3" name="chkPMP">
                                                        <label class="form-check-label pr-2" for="chkPMPValue3">
                                                            <%= PageLangs.Get("eform208_chkPMPValue3","異物") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkPMPValue0" name="chkPMP" onclick="GetOtherTextBox('chkPMPValue0','txtPMPDesc')">
                                                        <label class="form-check-label pr-2" for="chkPMPValue0" id="chkPMPValue0Title">
                                                            <%= PageLangs.Get("eform208_chkPMPValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtPMPDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <%--</div>--%>
                                            <%--     </div>
                                            </div>--%>
                                            <aspxform:XLabel ID="lblPMPName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblPMPName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--人員操作--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblOperationTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OperationValue
                                                OperationName
                                                OperationDesc--%>

                                            <%--      <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkOperationValue1" name="chkOperation">
                                                            <label class="form-check-label" for="chkOperationValue1">
                                                                <%= PageLangs.Get("eform208_chkOperationValue1","規格") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkOperationValue2" name="chkOperation">
                                                            <label class="form-check-label" for="chkOperationValue2">
                                                                <%= PageLangs.Get("eform208_chkOperationValue2","包裝") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkOperationValue3" name="chkOperation">
                                                            <label class="form-check-label" for="chkOperationValue3">
                                                                <%= PageLangs.Get("eform208_chkOperationValue3","產品標籤") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="4" id="chkOperationValue4" name="chkOperation">
                                                            <label class="form-check-label" for="chkOperationValue4">
                                                                <%= PageLangs.Get("eform208_chkOperationValue4","數量") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkOperationValue0" name="chkOperation" onclick="GetOtherTextBox('chkOperationValue0','txtOperationDesc')">
                                                            <label class="form-check-label" for="chkOperationValue0" id="chkOperationValue0Title">
                                                                <%= PageLangs.Get("eform208_chkOperationValue0","其他") %>
                                                            </label>
                                                        </div>
                                                        <aspxform:XTextBox ID="txtOperationDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                    </td>
                                                </tr>
                                            </table>--%>

                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkOperationValue1" name="chkOperation">
                                                        <label class="form-check-label" for="chkOperationValue1">
                                                            <%= PageLangs.Get("eform208_chkOperationValue1","規格") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="2" id="chkOperationValue2" name="chkOperation">
                                                        <label class="form-check-label" for="chkOperationValue2">
                                                            <%= PageLangs.Get("eform208_chkOperationValue2","包裝") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="3" id="chkOperationValue3" name="chkOperation">
                                                        <label class="form-check-label" for="chkOperationValue3">
                                                            <%= PageLangs.Get("eform208_chkOperationValue3","產品標籤") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-centekdssssr align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="4" id="chkOperationValue4" name="chkOperation">
                                                        <label class="form-check-label" for="chkOperationValue4">
                                                            <%= PageLangs.Get("eform208_chkOperationValue4","數量") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkOperationValue0" name="chkOperation" onclick="GetOtherTextBox('chkOperationValue0','txtOperationDesc')">
                                                        <label class="form-check-label pr-2" for="chkOperationValue0" id="chkOperationValue0Title">
                                                            <%= PageLangs.Get("eform208_chkOperationValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtOperationDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <aspxform:XLabel ID="lblOperationName" runat="server" CssClass=""></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblOperationName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--系統作業--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblSytemTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--SytemValue
                                                SytemName
                                                SytemDesc--%>

                                            <%--        <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkSytemValue1" name="chkSytem">
                                                            <label class="form-check-label" for="chkSytemValue1">
                                                                <%= PageLangs.Get("eform208_chkSytemValue1","文件") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkSytemValue2" name="chkSytem">
                                                            <label class="form-check-label" for="chkSytemValue2">
                                                                <%= PageLangs.Get("eform208_chkSytemValue2","產品標籤") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkSytemValue0" name="chkSytem" onclick="GetOtherTextBox('chkSytemValue0','txtSytemDesc')">
                                                            <label class="form-check-label" for="chkSytemValue0" id="chkSytemValue0Title">
                                                                <%= PageLangs.Get("eform208_chkSytemValue0","其他") %>
                                                            </label>
                                                        </div>
                                                        <aspxform:XTextBox ID="txtSytemDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                    </td>
                                                </tr>
                                            </table>--%>

                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkSytemValue1" name="chkSytem">
                                                        <label class="form-check-label" for="chkSytemValue1">
                                                            <%= PageLangs.Get("eform208_chkSytemValue1","文件") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="2" id="chkSytemValue2" name="chkSytem">
                                                        <label class="form-check-label" for="chkSytemValue2">
                                                            <%= PageLangs.Get("eform208_chkSytemValue2","產品標籤") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkSytemValue0" name="chkSytem" onclick="GetOtherTextBox('chkSytemValue0','txtSytemDesc')">
                                                        <label class="form-check-label pr-2" for="chkSytemValue0" id="chkSytemValue0Title">
                                                            <%= PageLangs.Get("eform208_chkSytemValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtSytemDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                            </div>

                                            <aspxform:XLabel ID="lblSytemName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblSytemName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--出貨運輸--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblShippingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--ShippingValue
                                                ShippingName
                                                ShippingDesc--%>
                                            <%--    <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkShippingValue1" name="chkShipping">
                                                            <label class="form-check-label" for="chkShippingValue1">
                                                                <%= PageLangs.Get("eform208_chkShippingValue1","失溫") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkShippingValue2" name="chkShipping">
                                                            <label class="form-check-label" for="chkShippingValue2">
                                                                <%= PageLangs.Get("eform208_chkShippingValue2","破損/失真空") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkShippingValue3" name="chkShipping">
                                                            <label class="form-check-label" for="chkShippingValue3">
                                                                <%= PageLangs.Get("eform208_chkShippingValue3","逾期") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="4" id="chkShippingValue4" name="chkShipping">
                                                            <label class="form-check-label" for="chkShippingValue4">
                                                                <%= PageLangs.Get("eform208_chkShippingValue4","提早") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="5" id="chkShippingValue5" name="chkShipping">
                                                            <label class="form-check-label" for="chkShippingValue5">
                                                                <%= PageLangs.Get("eform208_chkShippingValue5","分批出貨") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkShippingValue0" name="chkShipping" onclick="GetOtherTextBox('chkShippingValue0','txtShippingDesc')">
                                                            <label class="form-check-label" for="chkShippingValue0" id="chkShippingValue0Title">
                                                                <%= PageLangs.Get("eform208_chkShippingValue0","其他") %>
                                                            </label>
                                                        </div>
                                                        <aspxform:XTextBox ID="txtShippingDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                    </td>
                                                </tr>
                                            </table>--%>


                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkShippingValue1" name="chkShipping">
                                                        <label class="form-check-label" for="chkShippingValue1">
                                                            <%= PageLangs.Get("eform208_chkShippingValue1","失溫") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="2" id="chkShippingValue2" name="chkShipping">
                                                        <label class="form-check-label" for="chkShippingValue2">
                                                            <%= PageLangs.Get("eform208_chkShippingValue2","破損/失真空") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="3" id="chkShippingValue3" name="chkShipping">
                                                        <label class="form-check-label" for="chkShippingValue3">
                                                            <%= PageLangs.Get("eform208_chkShippingValue3","逾期") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="4" id="chkShippingValue4" name="chkShipping">
                                                        <label class="form-check-label" for="chkShippingValue4">
                                                            <%= PageLangs.Get("eform208_chkShippingValue4","提早") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="5" id="chkShippingValue5" name="chkShipping">
                                                        <label class="form-check-label" for="chkShippingValue5">
                                                            <%= PageLangs.Get("eform208_chkShippingValue5","分批出貨") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkShippingValue0" name="chkShipping" onclick="GetOtherTextBox('chkShippingValue0','txtShippingDesc')">
                                                        <label class="form-check-label pr-2" for="chkShippingValue0" id="chkShippingValue0Title">
                                                            <%= PageLangs.Get("eform208_chkShippingValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtShippingDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                                    </div>
                                                </div>
                                            </div>

                                            <aspxform:XLabel ID="lblShippingName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblShippingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red d-none">*</span>
                                            <aspxform:XLabel ID="lblOtherTitle2" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OtherValue
                                                OtherName
                                                OtherDesc--%>
                                            <%--                                            <table name="divL" class="pl-2">
                                                <tr class="">
                                                    <td>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkOtherValue1" name="chkOther">
                                                            <label class="form-check-label" for="chkOtherValue1">
                                                                <%= PageLangs.Get("eform208_chkOtherValue1","顧客建議") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline m-0">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkOtherValue0" name="chkOther" onclick="GetOtherTextBox('chkOtherValue0','txtOtherDesc')">
                                                            <label class="form-check-label" for="chkOtherValue0" id="chkOtherValue0Title">
                                                                <%= PageLangs.Get("eform208_chkOtherValue0","其他") %>
                                                            </label>
                                                        </div>
                                                        <aspxform:XTextBox ID="txtOtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10" Enabled="false"></aspxform:XTextBox>
                                                    </td>
                                                </tr>
                                            </table>--%>
                                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="1" id="chkOtherValue1" name="chkOther">
                                                        <label class="form-check-label" for="chkOtherValue1">
                                                            <%= PageLangs.Get("eform208_chkOtherValue1","顧客建議") %>
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <div class="d-flex justify-content-center align-items-center divh">
                                                        <input class="form-check-input" type="checkbox" value="0" id="chkOtherValue0" name="chkOther" onclick="GetOtherTextBox('chkOtherValue0','txtOtherDesc')">
                                                        <label class="form-check-label pr-2" for="chkOtherValue0" id="chkOtherValue0Title">
                                                            <%= PageLangs.Get("eform208_chkOtherValue0","其他") %>
                                                        </label>
                                                        <aspxform:XTextBox ID="txtOtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-10"></aspxform:XTextBox>
                                                    </div>
                                                </div>

                                            </div>
                                            <aspxform:XLabel ID="lblOtherName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblOtherName" runat="server" />--%>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>

                    </div>






                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"></uc3:uceFormFileUpload>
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
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -1px !important;
            }
            /*配合原生html與bpm(TextBox)高度*/
            .divh {
                height: 32.55px !important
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
            TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();
                //不能刪 A 
                //if (bpStation == 'G') {
                TOPCO.showAllAttachDel(false);
                //}
            }
            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {

                    lblProductNameValue: '<%= PageLangs.Get("eform208_validate_lblProductName", "產品名稱為必填！") %>',
                    lblProductBatchNoValue: '<%= PageLangs.Get("eform208_validate_lblProductBatchNo", "產品批號為必填！") %>',

                    lblDivisionHandlerValue: '<%= PageLangs.Get("eform208_validate_lblDivisionHandler", "分案指定人員為必填！") %>',

                    lblQuestionDescValue: '<%= PageLangs.Get("eform208_validate_lblQuestionDesc", "反映事項問題分析為必填！") %>',
                    lblUnitDirectorValue: '<%= PageLangs.Get("eform208_validate_lblUnitDirector", "指派權責單位主管為必填！") %>',

                    lblQuestionResponseValue: '<%= PageLangs.Get("eform208_validate_lblQuestionResponse", "反映事項回覆為必填！") %>',

                    lblCustomerFeedbackValue: '<%= PageLangs.Get("eform208_validate_lblCustomerFeedback", "客戶回饋為必填！") %>',


                    lblExceptionHandlingValue: '<%= PageLangs.Get("eform208_validate_lblExceptionHandling", "異常處理為必填！") %>',
                    txtCaseNoValue: '<%= PageLangs.Get("eform208_validate_txtCaseNo", "案件編號為必填！") %>',
                    lblQuestionValue: '<%= PageLangs.Get("eform208_validate_lblQuestion", "問題分類為必填！") %>',

                    txtPurchasingDescValue: '<%= PageLangs.Get("eform208_validate_txtPurchasingDesc", "1其他為必填！") %>',
                    txtPMPDescValue: '<%= PageLangs.Get("eform208_validate_txtPMPDesc", "2其他為必填！") %>',
                    txtOperationDescValue: '<%= PageLangs.Get("eform208_validate_txtOperationDesc", "3其他為必填！") %>',
                    txtSytemDescValue: '<%= PageLangs.Get("eform208_validate_txtSytemDesc", "4其他為必填！") %>',
                    txtShippingDescValue: '<%= PageLangs.Get("eform208_validate_txtShippingDesc", "5其他為必填！") %>',
                    txtOtherDescValue: '<%= PageLangs.Get("eform208_validate_txtOtherDesc", "6其他為必填！") %>',


                };

                console.log('BP:' + $('#hidBpStation').val());

                //初始化UI
                initUI();
                initLoadBP_L();
            });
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
