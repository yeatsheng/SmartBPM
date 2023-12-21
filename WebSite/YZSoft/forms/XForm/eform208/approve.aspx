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
        lblComplainDate.XDataBind = lblComplainDate.GetBPMBindingString(masterTable);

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
        lblExpiryDate.XDataBind = lblExpiryDate.GetBPMBindingString(masterTable);

        lblOtherTitle.Text = PageLangs.Get("eform208_lblOtherTitle", "其他");
        lblOther.XDataBind = lblOther.GetBPMBindingString(masterTable);

        lblDescriptionTitle.Text = PageLangs.Get("eform208_lblDescriptionTitle", "反映事項說明(須完整詳述)");
        lblDescription.XDataBind = lblDescription.GetBPMBindingString(masterTable);


        //品保主管分案區塊-B關卡顯示autoComplete
        if (Array.IndexOf(new string[] { "B" }, GetBPstation()) != -1)
        {

        }
        else//autoComlete
        {

        }

        lblQALeaderTitle.Text = PageLangs.Get("eform208_lblQALeaderTitle", "品保主管分案");
        //lblDivisionInfo姓名(工號)
        lblDivisionHandlerTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerTitle", "分案指定人員工號");
        hidDivisionHandler.XDataBind = hidDivisionHandler.GetBPMBindingString(masterTable);//分案指定人員工號 
        hidDivisionHandlerName.XDataBind = hidDivisionHandlerName.GetBPMBindingString(masterTable);//分案指定人員姓名
        atcQA.XDataBindText = atcQA.GetBPMBindingString(tableName: masterTable, colName: "EMPNAMEC");
        atcQA.XDataBindValue = atcQA.GetBPMBindingString(tableName: masterTable, colName: "EMPNO");
        //姓名(工號)hiddem
        //lblDivisionInfo.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidBG_Amt.XDataBind);

        //分案指定人員分析區塊
        if (Array.IndexOf(new string[] { "C" }, GetBPstation()) != -1)
        {

        }//C – 品保人員 textArea顯示
        else
        {

        }
        lblDivisionHandlerDetailTitle.Text = PageLangs.Get("eform208_lblDivisionHandlerDetailTitle", "分案指定人員分析");
        lblQuestionDescTitle.Text = PageLangs.Get("eform208_lblQuestionDescTitle", "反映事項問題分析");
        lblQuestionDesc.XDataBind = lblQuestionDesc.GetBPMBindingString(masterTable);
        txtQuestionDesc.XDataBind = txtQuestionDesc.GetBPMBindingString(masterTable);
        atcGlobalUser.XDataBindText = atcQA.GetBPMBindingString(tableName: masterTable, colName: "EMPNAMEC");//指派權責單位主管
        atcGlobalUser.XDataBindValue = atcQA.GetBPMBindingString(tableName: masterTable, colName: "EMPNO");
        //姓名(工號)hiddem
        //lblUnitDirectorInfo.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidBG_Amt.XDataBind);

        //權責單位主管回覆區塊 	I – 申請人
        if (Array.IndexOf(new string[] { "I" }, GetBPstation()) != -1)
        {

        }
        else { }
        lblUnitDirectorTitle.Text = PageLangs.Get("eform208_lblUnitDirectorTitle", "指派權責單位主管");
        hidUnitDirector.XDataBind = hidUnitDirector.GetBPMBindingString(masterTable);
        hidUnitDirectorName.XDataBind = hidUnitDirectorName.GetBPMBindingString(masterTable);

        lblUnitDirectorReplyTitle.Text = PageLangs.Get("eform208_lblUnitDirectorReplyTitle", "權責單位主管回覆");
        lblQuestionResponseTitle.Text = PageLangs.Get("eform208_lblQuestionResponseTitle", "反映事項回覆(須含原因分析及矯正預防措施)");
        lblQuestionResponse.XDataBind = lblQuestionResponse.GetBPMBindingString(masterTable);
        txtQuestionResponse.XDataBind = txtQuestionResponse.GetBPMBindingString(masterTable);

        //申請人員回覆區塊
        if (Array.IndexOf(new string[] { "D" }, GetBPstation()) != -1)// D – 分案權責單位主管
        {

        }
        else { }
        lblApplicantsReplyTitle.Text = PageLangs.Get("eform208_lblApplicantsReplyTitle", "申請人員回覆");
        lblCustomerFeedbackTitle.Text = PageLangs.Get("eform208_lblCustomerFeedbackTitle", "客戶回饋");
        lblCustomerFeedback.XDataBind = lblCustomerFeedback.GetBPMBindingString(masterTable);
        txtCustomerFeedback.XDataBind = txtCustomerFeedback.GetBPMBindingString(masterTable);

        //結案區塊
        if (Array.IndexOf(new string[] { "L" }, GetBPstation()) != -1)//L – 品保人員
        {

        }
        else { }
        lblFinishCaseTitle.Text = PageLangs.Get("eform208_lblFinishCaseTitle", "結案");
        lblExceptionHandlingTitle.Text = PageLangs.Get("eform208_lblExceptionHandlingTitle", "異常處理");
        lblExceptionHandling.XDataBind = lblExceptionHandling.GetBPMBindingString(masterTable);
        rblExceptionHandling.XDataBind = rblExceptionHandling.GetBPMBindingString(masterTable);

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

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            //uceFormComment.Visible = false;
        }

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
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblApplicantsNewTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--受理日期--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblComplainDateTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblComplainDate" runat="server"></aspxform:XLabel>
                                <%--<aspxform:XDateTimePicker ID="dtpComplainDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                            </div>
                        </div>
                        <%--客戶名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblCustomerNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblCustomerName" runat="server"></aspxform:XLabel>
                                <%--<aspxform:XTextBox ID="txtCustomerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--產品資料--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblProductDataTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-12 p-1">
                                    <%--產品名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray ">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblProductNameTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductName" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--產品規格--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray ">
                                            <aspxform:XLabel ID="lblProductSpecTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductSpec" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--產品批號--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray ">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblProductBatchNoTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblProductBatchNo" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XTextBox ID="txtProductBatchNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        </div>
                                    </div>
                                    <%--有效日期--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray ">
                                            <aspxform:XLabel ID="lblExpiryDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblExpiryDate" runat="server"></aspxform:XLabel>
                                            <%--<aspxform:XDateTimePicker ID="dtpExpiryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />--%>
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray ">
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
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblDescriptionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="lblDescription" runat="server" />
                                <%--<aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>

                    </div>

                    <%--品保主管分案--%>
                    <div class="mt-4">
                        <%--品保主管分案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblQALeaderTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--分案指定人員--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblDivisionHandlerTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcQA" TextField="EMPNAMEC" ValueField="EMPNAMEC"
                                    runat="server" SearchField="EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcQAValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="COCODE" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="120px" Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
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
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblDivisionHandlerDetailTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--反映事項問題分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblQuestionDescTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblQuestionDesc" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtQuestionDesc" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--指派指定人員分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblUnitDirectorTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcGlobalUser" TextField="EMPNAMEC" ValueField="EMPNO"
                                    runat="server" SearchField="EMPNO,EMPNAMEC,EMPNAMEE" OnClientSelectedValueChanged="atcGlobalUserValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="120px" Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="100px" Title="姓名" />
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEE" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                    </Columns>
                                </cc1:AutoComplete>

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
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblUnitDirectorReplyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--反映事項回覆(須含原因分析及矯正預防措施)--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblQuestionResponseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblQuestionResponse" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtQuestionResponse" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--申請人員回覆--%>
                    <div class="mt-4">
                        <%--申請人員回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblApplicantsReplyTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--客戶回覆--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblCustomerFeedbackTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblCustomerFeedback" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtCustomerFeedback" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--結案--%>
                    <div class="mt-4 mb-4">
                        <%--結案--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblFinishCaseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center bg-gray">
                            </div>
                        </div>
                        <%--異常處理--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblExceptionHandlingTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--ExceptionHandling 異常處理，0：否；1：是--%>
                                <%--CaseNo 異常處理_案件編號--%>
                                <%-- <label>
                                    <input type="radio" class="form-check-input" id="" value="0" />否
                                </label>
                                <label>
                                    <input type="radio" class="form-check-input" id="" value="1" />是
                                </label>--%>
                                <aspxform:XRadioButtonList ID="rblExceptionHandling" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblExceptionHandling_1" type="radio" name="ExceptionHandling" Text="是，案件編號:(BPM)" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="0" id="rblExceptionHandling_2" type="radio" name="ExceptionHandling" Text="否(BPM)"></asp:ListItem>
                                </aspxform:XRadioButtonList>

                                <%--  <div class="col-12 tr-box">
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeedlessT" value="Needless" checked>
                                        <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm029_InstalSoftWare_Needless", "是，案件編號：")%></label>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeed" value="Need">
                                        <label class="form-check-label" for="rbNeed"><%=PageLangs.Get("EForm029_InstalSoftWare_Need", " 否")%></label>
                                    </div>
                                </div>--%>


                                <uc3:ucHtmlText ID="lblExceptionHandling" runat="server" />
                            </div>
                        </div>
                        <%--問題分類--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblQuestionTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">

                                <div class="col-12 p-1">
                                    <%--原物料採購--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblPurchasingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PurchasingValue
                                                PurchasingName
                                                PurchasingDesc--%>
                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkPurchasingValue1" name="chkPurchasing">
                                                            <label class="form-check-label" for="chkPurchasingValue1">
                                                                <%= PageLangs.Get("eform208_chkPurchasingValue1","原料") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkPurchasingValue2" name="chkPurchasing">
                                                            <label class="form-check-label" for="chkPurchasingValue2">
                                                                <%= PageLangs.Get("eform208_chkPurchasingValue2","包材") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkPurchasingValue0" name="chkPurchasing">
                                                            <label class="form-check-label" for="chkPurchasingValue0">
                                                                <%= PageLangs.Get("eform208_chkPurchasingValue","其他") %>
                                                            </label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <aspxform:XLabel ID="lblPurchasingName" runat="server"></aspxform:XLabel>

                                            <%--<uc3:ucHtmlText ID="lblPurchasingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--生產製程--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblPMPTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--PMPValue
                                                PMPName
                                                PMPDesc--%>
                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkPMPValue1">
                                                            <label class="form-check-label" for="chkPMPValue1">
                                                                <%= PageLangs.Get("eform208_chkPMPValue1","破損/失真空") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkPMPValue2">
                                                            <label class="form-check-label" for="chkPMPValue2">
                                                                <%= PageLangs.Get("eform208_chkPMPValue2","變質") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkPMPValue3">
                                                            <label class="form-check-label" for="chkPMPValue3">
                                                                <%= PageLangs.Get("eform208_chkPMPValue3","異物") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkPMPValue0">
                                                            <label class="form-check-label" for="chkPMPValue0">
                                                                <%= PageLangs.Get("eform208_chkPMPValue0","原料") %>
                                                            </label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <aspxform:XLabel ID="lblPMPName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblPMPName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--人員操作--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblOperationTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OperationValue
                                                OperationName
                                                OperationDesc--%>

                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkOperationValue1">
                                                            <label class="form-check-label" for="chkOperationValue1">
                                                                <%= PageLangs.Get("eform208_chkOperationValue1","規格") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkOperationValue2">
                                                            <label class="form-check-label" for="chkOperationValue2">
                                                                <%= PageLangs.Get("eform208_chkOperationValue2","包裝") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkOperationValue3">
                                                            <label class="form-check-label" for="chkOperationValue3">
                                                                <%= PageLangs.Get("eform208_chkOperationValue3","產品標籤") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="4" id="chkOperationValue4">
                                                            <label class="form-check-label" for="chkOperationValue4">
                                                                <%= PageLangs.Get("eform208_chkOperationValue4","數量") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkOperationValue0">
                                                            <label class="form-check-label" for="chkOperationValue0">
                                                                <%= PageLangs.Get("eform208_chkOperationValue0","其他") %>
                                                            </label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <aspxform:XLabel ID="lblOperationName" runat="server" CssClass=""></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblOperationName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--系統作業--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblSytemTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--SytemValue
                                                SytemName
                                                SytemDesc--%>
                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkSytemValue1">
                                                            <label class="form-check-label" for="chkSytemValue1">
                                                                <%= PageLangs.Get("eform208_chkSytemValue1","文件") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkSytemValue2">
                                                            <label class="form-check-label" for="chkSytemValue2">
                                                                <%= PageLangs.Get("eform208_chkSytemValue2","產品標籤") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkSytemValue0">
                                                            <label class="form-check-label" for="chkSytemValue0">
                                                                <%= PageLangs.Get("eform208_chkSytemValue0","其他") %>
                                                            </label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <aspxform:XLabel ID="lblSytemName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblSytemName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--出貨運輸--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblShippingTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--ShippingValue
                                                ShippingName
                                                ShippingDesc--%>
                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkShippingValue1">
                                                            <label class="form-check-label" for="chkShippingValue1">
                                                                <%= PageLangs.Get("eform208_chkShippingValue1","失溫") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="2" id="chkShippingValue2">
                                                            <label class="form-check-label" for="chkShippingValue2">
                                                                <%= PageLangs.Get("eform208_chkShippingValue2","破損/失真空") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="3" id="chkShippingValue3">
                                                            <label class="form-check-label" for="chkShippingValue3">
                                                                <%= PageLangs.Get("eform208_chkShippingValue3","逾期") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="4" id="chkShippingValue4">
                                                            <label class="form-check-label" for="chkShippingValue4">
                                                                <%= PageLangs.Get("eform208_chkShippingValue4","提早") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="5" id="chkShippingValue5">
                                                            <label class="form-check-label" for="chkShippingValue5">
                                                                <%= PageLangs.Get("eform208_chkShippingValue5","分批出貨") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkShippingValue0">
                                                            <label class="form-check-label" for="chkShippingValue0">
                                                                <%= PageLangs.Get("eform208_chkShippingValue0","其他") %>
                                                            </label>
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>

                                            <aspxform:XLabel ID="lblShippingName" runat="server"></aspxform:XLabel>
                                            <%--<uc3:ucHtmlText ID="lblShippingName" runat="server" />--%>
                                        </div>
                                    </div>
                                    <%--其他--%>
                                    <div class="row TBborder " runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblOtherTitle2" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB d-flex align-items-center">
                                            <%--OtherValue
                                                OtherName
                                                OtherDesc--%>

                                            <div class="container d-flex align-items-start">
                                                <!-- 使用 Bootstrap 的 Row 和 Col 元素 -->
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="1" id="chkOtherValue1">
                                                            <label class="form-check-label" for="chkOtherValue1">
                                                                <%= PageLangs.Get("eform208_chkOtherValue1","顧客建議") %>
                                                            </label>
                                                        </div>
                                                        <div class="form-check form-check-inline">
                                                            <input class="form-check-input" type="checkbox" value="0" id="chkOtherValue0">
                                                            <label class="form-check-label" for="chkOtherValue0">
                                                                <%= PageLangs.Get("eform208_chkOtherValue0","其他") %>
                                                            </label>
                                                        </div>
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
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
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
                    ddlApplyTypeValue: '<%= PageLangs.Get("eform022_validate_ddlApplyType", "申請類別為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform022_validate_txtTopic", "主旨為必填！") %>',

                    txtContentValue: '<%= PageLangs.Get("eform022_validate_txtContent", "說明為必填！") %>',

                    atcAsNoTitleValue: '<%= PageLangs.Get("eform022_validate_atcAsNoTitleValue", "資產編號為必填！") %>',
                    ddlAsTypeValue: '<%= PageLangs.Get("eform022_validate_ddlAsTypeValue", "資產類別為必填！") %>',

                    txtLeeamtIsNaNValue: '<%= PageLangs.Get("eform022_validate_txtLeeamtIsNaN", "殘值需為整數！") %>',
                    txtLeeamtValue: '<%= PageLangs.Get("eform022_validate_txtLeeamt", "整數只支援9位數！") %>',

                    D1Error1_1Value: '<%= PageLangs.Get("eform022_validate_D1Error1_1Value", "第") %>',
                    D1Error1_2_1Value: '<%= PageLangs.Get("eform022_validate_D1Error1_2_1Value", "資產類別已重複！") %>',
                    D1Error1_2_2Value: '<%= PageLangs.Get("eform022_validate_D1Error1_2_2Value", "編號已重複！") %>',
                    D1Error1_3Value: '<%= PageLangs.Get("eform022_validate_D1Error1_3Value", "請將附加檔案裡的資產類別加入至資產細目！") %>',

                    D1Error2Value: '<%= PageLangs.Get("eform022_validate_D1Error2Value", "請選擇會簽資產新保管者！") %>',
                    D1Error3Value: '<%= PageLangs.Get("eform022_validate_D1Error3Value", "需提供報廢前之照片給會計承辦人員向國稅局申請報備！") %>',
                    D1Error4Value: '<%= PageLangs.Get("eform022_validate_D1Error4Value", "是否有收到報廢前照片，是否已向國稅局申請報備！") %>',

                };
                //綁定blur事件
                $("input:checkbox[name^='chkPurchasing']").on('click', function () {
                    GetB2BAccountList();
                })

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
