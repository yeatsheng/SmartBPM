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
        //var srv = new FRM208Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform208_FormName", "顧客反映事項處理表");
        hidFormName.Value = PageLangs.Get("eform208_FormName", "顧客反映事項處理表");

        lblApplicantsNewTitle.Text = PageLangs.Get("eform208_lblNoticeImportantTitle", "申請人員進案");

        //申請人員進案區塊
        lblComplainDateTitle.Text = PageLangs.Get("eform208_lblComplainDateTitle", "受理日期");
        dtpComplainDate.XDataBind = dtpComplainDate.GetBPMBindingString(masterTable);

        lblCustomerNameTitle.Text = PageLangs.Get("eform208_lblCustomerNameTitle", "客戶名稱");
        txtCustomerName.XDataBind = txtCustomerName.GetBPMBindingString(masterTable);

        lblProductDataTitle.Text = PageLangs.Get("eform208_lblProductDataTitle", "產品資料");
        lblProductNameTitle.Text = PageLangs.Get("eform208_lblProductNameTitle", "產品名稱");
        txtProductName.XDataBind = txtProductName.GetBPMBindingString(masterTable);

        lblProductSpecTitle.Text = PageLangs.Get("eform208_lblProductSpecTitle", "產品規格");
        txtProductSpec.XDataBind = txtProductSpec.GetBPMBindingString(masterTable);

        lblProductBatchNoTitle.Text = PageLangs.Get("eform208_lblProductBatchNoTitle", "產品批號");
        txtProductBatchNo.XDataBind = txtProductBatchNo.GetBPMBindingString(masterTable);

        lblExpiryDateTitle.Text = PageLangs.Get("eform208_lblExpiryDateTitle", "有效日期");
        dtpExpiryDate.XDataBind = dtpExpiryDate.GetBPMBindingString(masterTable);

        lblOtherTitle.Text = PageLangs.Get("eform208_lblOtherTitle", "其他");
        txtOther.XDataBind = txtOther.GetBPMBindingString(masterTable);

        lblDescriptionTitle1.Text = PageLangs.Get("eform208_lblDescriptionTitle1", "反映事項說明");
        lblDescriptionTitle2.Text = PageLangs.Get("eform208_lblDescriptionTitle2", "(須完整詳述)");
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);


        //品保主管分案區塊
        lblQALeaderTitle.Text = PageLangs.Get("eform208_lblQALeaderTitle", "品保主管分案");
        //lblDivisionInfo姓名(工號)
        lblDivisionHandlerTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerTitle", "分案指定人員");
        hidDivisionHandler.XDataBind = hidDivisionHandler.GetBPMBindingString(masterTable);//分案指定人員工號 
        hidDivisionHandlerName.XDataBind = hidDivisionHandlerName.GetBPMBindingString(masterTable);//分案指定人員姓名
        //姓名(工號)hiddem
        lblDivisionInfo.HiddenExpress = string.Format("javascript('GetEmpInfo',{0},{1})", hidDivisionHandler.XDataBind, hidDivisionHandlerName.XDataBind);

        //分案指定人員分析區塊
        lblDivisionHandlerDetailTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerDetailTitle", "分案指定人員分析");
        lblQuestionDescTitle.Text = PageLangs.Get("eform208_lblQuestionDescTitle", "反映事項問題分析");
        lblQuestionDesc.XDataBind = lblQuestionDesc.GetBPMBindingString(masterTable);
        //txtQuestionDesc.XDataBind = txtQuestionDesc.GetBPMBindingString(masterTable);

        //權責單位主管回覆區塊
        lblUnitDirectorTitle.Text = PageLangs.Get("eform208_lblUnitDirectorTitle", "指派權責單位主管");
        hidUnitDirector.XDataBind = hidUnitDirector.GetBPMBindingString(masterTable);
        hidUnitDirectorName.XDataBind = hidUnitDirectorName.GetBPMBindingString(masterTable);
        //姓名(工號)hiddem
        lblUnitDirectorInfo.HiddenExpress = string.Format("javascript('GetEmpInfo',{0},{1})", hidUnitDirector.XDataBind, hidUnitDirectorName.XDataBind);

        lblUnitDirectorReplyTitle.Text = PageLangs.Get("eform208_lblUnitDirectorReplyTitle", "權責單位主管回覆");
        lblQuestionResponseTitle1.Text = PageLangs.Get("eform208_lblQuestionResponseTitle1", "反映事項回覆");
        lblQuestionResponseTitle2.Text = PageLangs.Get("eform208_lblQuestionResponseTitle2", "(須含原因分析及矯正預防措施)");
        lblQuestionResponse.XDataBind = lblQuestionResponse.GetBPMBindingString(masterTable);
        //txtQuestionResponse.XDataBind = txtQuestionResponse.GetBPMBindingString(masterTable);

        //申請人員回覆區塊
        lblApplicantsReplyTitle.Text = PageLangs.Get("eform208_lblApplicantsReplyTitle", "申請人員回覆");
        lblCustomerFeedbackTitle.Text = PageLangs.Get("eform208_lblCustomerFeedbackTitle", "客戶回饋");
        lblCustomerFeedback.XDataBind = lblCustomerFeedback.GetBPMBindingString(masterTable);
        //txtCustomerFeedback.XDataBind = txtCustomerFeedback.GetBPMBindingString(masterTable);

        //結案區塊
        lblFinishCaseTitle.Text = PageLangs.Get("eform208_lblFinishCaseTitle", "結案");
        lblExceptionHandlingTitle.Text = PageLangs.Get("eform208_lblExceptionHandlingTitle", "異常處理");
        //lblExceptionHandling.XDataBind = lblExceptionHandling.GetBPMBindingString(masterTable);
        lblExceptionHandlingMSG.Text = PageLangs.Get("eform208_ExceptionHandlingMSG", "案件編號：");
        lblCaseNo.XDataBind = lblCaseNo.GetBPMBindingString(masterTable);//案件編號

        lblQuestionTitle.Text = PageLangs.Get("eform208_lblQuestionTitle", "問題分類");

        lblPurchasingTitle.Text = PageLangs.Get("eform208_lblPurchasingTitle", "原物料採購");
        lblPurchasingName.XDataBind = lblPurchasingName.GetBPMBindingString(masterTable);


        lblPMPTitle.Text = PageLangs.Get("eform208_lblPMPTitle", "生產製程");
        lblPMPName.XDataBind = lblPMPName.GetBPMBindingString(masterTable);


        lblOperationTitle.Text = PageLangs.Get("eform208_lblOperationTitle", "人員操作");
        lblOperationName.XDataBind = lblOperationName.GetBPMBindingString(masterTable);


        lblSytemTitle.Text = PageLangs.Get("eform208_lblSytemTitle", "系統作業");
        lblSytemName.XDataBind = lblSytemName.GetBPMBindingString(masterTable);

        lblShippingTitle.Text = PageLangs.Get("eform208_lblShippingTitle", "出貨運輸");
        lblShippingName.XDataBind = lblShippingName.GetBPMBindingString(masterTable);

        lblOtherTitle2.Text = PageLangs.Get("eform208_lblOtherTitle2", "其他");
        lblOtherName.XDataBind = lblOtherName.GetBPMBindingString(masterTable);





        //hidNoticeImportantName.XDataBind = hidNoticeImportantName.GetBPMBindingString(masterTable);
        //hidNoticeImportantName.HiddenExpress = string.Format("javascript('NoticeImportantChange',{0})", ddlNoticeImportant.XDataBind);


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        //if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        //{

        //}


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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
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
                                <aspxform:XDateTimePicker ID="dtpComplainDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>
                        <%--客戶名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblCustomerNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtCustomerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblProductNameTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--產品規格--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblProductSpecTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--產品批號--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblProductBatchNoTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductBatchNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--有效日期--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblExpiryDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XDateTimePicker ID="dtpExpiryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblOtherTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtOther" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                                <aspxform:XLabel ID="lblDivisionHandlerTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblDivisionInfo" runat="server"></aspxform:XLabel>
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
                                <aspxform:XLabel ID="lblQuestionDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblQuestionDesc" runat="server" />
                            </div>
                        </div>
                        <%--指派指定人員分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblUnitDirectorTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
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
                                <aspxform:XLabel ID="lblUnitDirectorReplyTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--反映事項回覆(須含原因分析及矯正預防措施)--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <div class="row">
                                    <aspxform:XLabel ID="lblQuestionResponseTitle1" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    <div class="row-auto">
                                        <aspxform:XLabel ID="lblQuestionResponseTitle2" runat="server" CssClass="d-flex justify-content-start"></aspxform:XLabel>
                                    </div>
                                </div>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblQuestionResponse" runat="server" />
                            </div>
                        </div>

                    </div>

                    <%--申請人員回覆--%>
                    <div class="mt-4">
                        <%--申請人員回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblApplicantsReplyTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--客戶回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblCustomerFeedbackTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="lblCustomerFeedback" runat="server" />
                            </div>
                        </div>

                    </div>

                    <%--結案--%>
                    <div class="mt-4 mb-4">
                        <%--結案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblFinishCaseTitle" runat="server" CssClass="fw-bold"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--異常處理--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblExceptionHandlingTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--ExceptionHandling 異常處理，0：否；1：是--%>
                                <%--CaseNo 異常處理_案件編號--%>
                                <aspxform:XLabel ID="lblExceptionHandlingMSG" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblCaseNo" runat="server"></aspxform:XLabel>

                                <%--<uc3:ucHtmlText ID="lblExceptionHandling" runat="server" />--%>
                            </div>
                        </div>
                        <%--問題分類--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray d-flex justify-content-start">
                                <aspxform:XLabel ID="lblQuestionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">

                                <div class="col-12 p-1">
                                    <%--原物料採購--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblPurchasingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PurchasingValue
                                                PurchasingName
                                                PurchasingDesc--%>
                                            <aspxform:XLabel ID="lblPurchasingName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblPurchasingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--生產製程--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblPMPTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PMPValue
                                                PMPName
                                                PMPDesc--%>
                                            <aspxform:XLabel ID="lblPMPName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblPMPName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--人員操作--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblOperationTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OperationValue
                                                OperationName
                                                OperationDesc--%>
                                            <aspxform:XLabel ID="lblOperationName" runat="server" CssClass=""></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblOperationName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--系統作業--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblSytemTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--SytemValue
                                                SytemName
                                                SytemDesc--%>
                                            <aspxform:XLabel ID="lblSytemName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblSytemName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--出貨運輸--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblShippingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--ShippingValue
                                                ShippingName
                                                ShippingDesc--%>
                                            <aspxform:XLabel ID="lblShippingName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblShippingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblOtherTitle2" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OtherValue
                                                OtherName
                                                OtherDesc--%>
                                            <aspxform:XLabel ID="lblOtherName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblOtherName" runat="server" />--%>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>

                    </div>






                    <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>--%>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
                TOPCO.lockRejectForm();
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
        </script>
    </form>
</body>
</html>
