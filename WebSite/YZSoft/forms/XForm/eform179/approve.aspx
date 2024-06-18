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
        var masterTable = "FRM179";
        var srv = new FRM179Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform179_FormName", "安永客戶服務(客訴)紀錄表");

        string CoCode = "";
        string HandleManagerEmpNo = "";
        var formData = GetFormData<Form179Data>();
        if (formData != null)
        {
            CoCode = formData.APP_EFORM_COMMON.Cocode;
            HandleManagerEmpNo = formData.FRM179.HandleManagerEmpNo;
            hidIsAYCSstaff.Value = formData.FRM179.IsAYCSstaff;

        }
        ////判斷是否為客服人員
        ////string isCustomer = "";
        //hidIsAYCSstaff.XDataBind = hidIsAYCSstaff.GetBPMBindingString(masterTable);
        ////System.Data.DataTable dtCustomer = srv.GetAYCSstaffData(LoginUser.CoCode, LoginUser.UserID);
        ////isCustomer = dtCustomer.Rows.Count > 0 ? "Y" : "N";
        ////hidIsAYCSstaff.Text = isCustomer.ToString();


        #region 進案
        lblCaseTitle.Text = PageLangs.Get("eform179_lblCaseTitle", "進案");
        lblQuestionTitle.Text = PageLangs.Get("eform179_lblQuestionTitle", "問題分類");
        hidQuestionType.XDataBind = hidQuestionType.GetBPMBindingString(masterTable);
        lblQuestionTypeName.XDataBind = lblQuestionTypeName.GetBPMBindingString(masterTable);

        lblCaseSourceTitle.Text = PageLangs.Get("eform179_lblCaseSourceTitle", "進案來源");
        hidCaseSourceName.XDataBind = hidCaseSourceName.GetBPMBindingString(masterTable);
        hidSubCaseSource.XDataBind = hidSubCaseSource.GetBPMBindingString(masterTable);
        lblCaseSourceNameInfo.DisableExpress = string.Format("javascript('SourceNameInfoValueChange',{0},{1})", hidCaseSourceName.XDataBind, hidSubCaseSource.XDataBind);

        lblChannelTitle.Text = PageLangs.Get("eform179_lblChannelTitle", "購買通路");
        hidChannelName.XDataBind = hidChannelName.GetBPMBindingString(masterTable);
        hidSubChannelName.XDataBind = hidSubChannelName.GetBPMBindingString(masterTable);
        lblChannelNameInfo.DisableExpress = string.Format("javascript('ChannelNameInfoValueChange',{0},{1})", hidChannelName.XDataBind, hidSubChannelName.XDataBind);


        lblCompanyNameTitle.Text = PageLangs.Get("eform179_lblCompanyNameTitle", "公司行號");
        lblCompanyName.XDataBind = lblCompanyName.GetBPMBindingString(masterTable);

        lblCustomerNameTitle.Text = PageLangs.Get("eform179_lblCustomerNameTitle", "客戶姓名");
        lblCustomerName.XDataBind = lblCustomerName.GetBPMBindingString(masterTable);

        lblCustomerGenderTitle.Text = PageLangs.Get("eform179_lblCustomerGenderTitle", "客戶性別");
        lblCustomerGenderName.XDataBind = lblCustomerGenderName.GetBPMBindingString(masterTable);

        lblContactTitle1.Text = PageLangs.Get("eform179_lblContactTitle1", "聯絡方式");
        lblContactTitle2.Text = PageLangs.Get("eform179_lblContactTitle2", "(四擇一必填)");
        lblMobileTitle.Text = PageLangs.Get("eform179_lblMobileTitle", "手機");
        lblMobile.XDataBind = lblMobile.GetBPMBindingString(masterTable);

        lblTelTitle.Text = PageLangs.Get("eform179_lblTelTitle", "市話");
        lblTel.XDataBind = lblTel.GetBPMBindingString(masterTable);

        lblEmailTitle.Text = PageLangs.Get("eform179_lblEmailTitle", "Email");
        lblEmail.XDataBind = lblEmail.GetBPMBindingString(masterTable);

        lblAddressTitle.Text = PageLangs.Get("eform179_lblAddressTitle", "地址");
        lblAddress.XDataBind = lblAddress.GetBPMBindingString(masterTable);

        lblQdescTitle.Text = PageLangs.Get("eform179_lblQdescTitle", "問題說明");
        uctQdesc.XDataBind = uctQdesc.GetBPMBindingString(masterTable);

        lblProductTitle.Text = PageLangs.Get("eform179_lblProductTitle", "產品資料");
        lblProductCunoTitle1.Text = PageLangs.Get("eform179_lblProductCunoTitle1", "料號/條碼");
        lblProductCunoTitle2.Text = PageLangs.Get("eform179_lblProductCunoTitle2", "(擇一填寫)");
        lblProductCuno.XDataBind = lblProductCuno.GetBPMBindingString(masterTable);

        lblProductNameTitle.Text = PageLangs.Get("eform179_lblProductNameTitle", "名稱");
        lblProductName.XDataBind = lblProductName.GetBPMBindingString(masterTable);

        lblProductSpecTitle.Text = PageLangs.Get("eform179_lblProductSpecTitle", "規格");
        lblProductSpec.XDataBind = lblProductSpec.GetBPMBindingString(masterTable);

        lblProductQtyTitle.Text = PageLangs.Get("eform179_lblProductQtyTitle", "數量");
        lblProductQty.XDataBind = lblProductQty.GetBPMBindingString(masterTable);

        lblProductCompanyNameTitle.Text = PageLangs.Get("eform179_lblProductCompanyNameTitle", "廠商名稱");
        lblProductCompanyName.XDataBind = lblProductCompanyName.GetBPMBindingString(masterTable);

        lblCaseDateTimeTitle.Text = PageLangs.Get("eform179_lblCaseDateTimeTitle", "受理時間");
        //dtpCaseDateTime.XDataBind = dtpCaseDateTime.GetBPMBindingString(masterTable);
        lblCaseDateTime.XDataBind = lblCaseDateTime.GetBPMBindingString(masterTable);

        lblCaseStatusTitle.Text = PageLangs.Get("eform179_lblCaseStatusTitle", "案件狀況");
        //hidCaseStatusName.XDataBind = hidCaseStatusName.GetBPMBindingString(masterTable);
        hidCaseStatus.XDataBind = hidCaseStatus.GetBPMBindingString(masterTable);
        hidCaseStatusName.XDataBind = hidCaseStatusName.GetBPMBindingString(masterTable);
        //lblCaseStatusNameInfo.DisableExpress = string.Format("javascript('CaseStatusNameInfoValueChange',{0},{1})", hidCaseStatus.XDataBind, hidCaseStatusName.XDataBind);
        #endregion

        #region 分案區塊

        lblComplainTitle.Text = PageLangs.Get("eform179_lblComplainTitle", "分案");
        lblComplainTypeTitle.Text = PageLangs.Get("eform179_lblChannelTitle", "分類明細");
        lblComplainTypeName.XDataBind = lblComplainTypeName.GetBPMBindingString(masterTable);
        ddlComplainType.XDataBind = ddlComplainType.GetBPMBindingString(masterTable);
        hidComplainTypeName.HiddenExpress = string.Format("javascript('ComplainTypeValueChange',{0})", ddlComplainType.XDataBind);
        //hidComplainTypeName.XDataBind = hidComplainTypeName.GetBPMBindingString(masterTable);
        ////System.Data.DataTable dtQuestionType = srv.GetQuestionTypeData();
        ////foreach (System.Data.DataRow row in dtChannel.Rows)
        ////{
        ////    row["ComplainTypeName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ComplainTypeName"].ToString());
        ////}
        ////ddlChannel.DataTextField = "ComplainTypeName";
        ////ddlChannel.DataValueField = "ComplainType";
        ////ddlChannel.DataSource = dtChannel;
        ////ddlChannel.DataBind();
        ////ddlChannel.Items.Insert(0, new ListItem("", ""));
        ////ddlComplainType.Items.Insert(0, new ListItem(PageLangs.Get("eform179_ddlComplainType", "請選擇..."), ""));

        lblHandleManagerEmpNoTitle.Text = PageLangs.Get("eform179_lblHandleManagerEmpNoTitle", "權責單位主管");
        lblHandleManagerEmpName.XDataBind = lblHandleManagerEmpName.GetBPMBindingString(masterTable);
        //ddlHandleManagerEmpNo.XDataBind = ddlHandleManagerEmpNo.GetBPMBindingString(masterTable);
        //hidHandleManagerEmpName.HiddenExpress = string.Format("javascript('HandleManagerValueChange',{0})", ddlHandleManagerEmpNo.XDataBind);
        //hidHandleManagerEmpName.XDataBind = hidHandleManagerEmpName.GetBPMBindingString(masterTable);
        ////System.Data.DataTable dt = srv.GetPreFormTypeData(CoCode, UserID);
        ////foreach (System.Data.DataRow row in dt.Rows)
        ////{
        ////    ListItem item = new ListItem(row["name"].ToString(), row["value"].ToString());
        ////    item.Attributes["Type"] = row["type"].ToString();
        ////    ddlChannel.Items.Add(item);
        ////}
        //ddlHandleManagerEmpNo.Items.Insert(0, new ListItem(PageLangs.Get("eform179_ddlHandleManagerEmpNo", "請選擇..."), ""));


        lblComplainGradeTitle.Text = PageLangs.Get("eform179_lblComplainGradeTitle", "申訴等級");
        lblComplainGradeName.XDataBind = lblComplainGradeName.GetBPMBindingString(masterTable);
        ddlComplainGrade.XDataBind = ddlComplainGrade.GetBPMBindingString(masterTable);
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "1"), "第一級緊急事件"), "1"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "2"), "第二級緊急事件"), "2"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "3"), "第三級緊急事件"), "3"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "4"), "非緊急事件"), "4"));

        hidComplainGradeName.HiddenExpress = string.Format("javascript('ComplainGradeValueChange',{0})", ddlComplainGrade.XDataBind);
        hidComplainGradeName.XDataBind = hidComplainGradeName.GetBPMBindingString(masterTable);

        #endregion

        #region 指派區塊
        lblDelegationTitle.Text = PageLangs.Get("eform179_lblDelegationTitle", "指派");
        lblHandleEmpNoTitle.Text = PageLangs.Get("eform179_lblHandleEmpNoTitle", "處理人員");
        atcHandleEmpNo.XDataBindText = atcHandleEmpNo.GetBPMBindingString(tableName: masterTable, colName: "HandleEmpName");
        atcHandleEmpNo.XDataBindValue = atcHandleEmpNo.GetBPMBindingString(tableName: masterTable, colName: "HandleEmpNo");

        atcHandleEmpNo.DataSource = srv.GetAllEmpNpData(CoCode, HandleManagerEmpNo);
        atcHandleEmpNo.DataBind();
        foreach (AutoCompleteColumn column in atcHandleEmpNo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform179_atcHandleEmpNo_{0}", column.BaseFieldName), column.Title);
        }
        if (Array.IndexOf(new string[] { "C" }, GetBPstation()) == -1)
        {
            lblHandleEmpName.XDataBind = lblHandleEmpName.GetBPMBindingString(masterTable);
        }

        #endregion

        #region 處理區塊
        lblHandleTitle.Text = PageLangs.Get("eform179_lblHandleTitle", "處理");
        lblHandleDaysTitle.Text = PageLangs.Get("eform179_lblHandleDaysTitle", "處理天數");
        txtHandleDays.XDataBind = txtHandleDays.GetBPMBindingString(masterTable);
        if (Array.IndexOf(new string[] { "D" }, GetBPstation()) == -1)
        {
            lblHandleDays.XDataBind = lblHandleDays.GetBPMBindingString(masterTable);
        }
        lblDaysTitle.Text = PageLangs.Get("eform179_lblDaysTitle", "天");

        lblHandleDescTitle.Text = PageLangs.Get("eform179_lblHandleDescTitle", "處理說明");
        txtHandleDesc.XDataBind = txtHandleDesc.GetBPMBindingString(masterTable);
        uctHandleDesc.XDataBind = uctHandleDesc.GetBPMBindingString(masterTable);

        lblCauseAnalysisTitle.Text = PageLangs.Get("eform179_lblCauseAnalysisTitle", "原因分析");
        txtCauseAnalysis.XDataBind = txtCauseAnalysis.GetBPMBindingString(masterTable);
        uctCauseAnalysis.XDataBind = uctCauseAnalysis.GetBPMBindingString(masterTable);

        lblCaseRemarksTitle.Text = PageLangs.Get("eform179_lblCaseRemarksTitle", "備註");
        txtCaseRemarks.XDataBind = txtCaseRemarks.GetBPMBindingString(masterTable);
        uctCaseRemarks.XDataBind = uctCaseRemarks.GetBPMBindingString(masterTable);


        #endregion

        #region	回覆與結案區塊

        lblReplyTitle.Text = PageLangs.Get("eform179_lblReplyTitle", "回覆與結案");
        lblSatisfactionTitle.Text = PageLangs.Get("eform179_lblSatisfactionTitle", "滿意度");
        lblSatisfactionName.XDataBind = lblSatisfactionName.GetBPMBindingString(masterTable);
        hidSatisfactionName.XDataBind = hidSatisfactionName.GetBPMBindingString(masterTable);

        lblClosedCaseMemoTitle.Text = PageLangs.Get("eform179_lblClosedCaseMemoTitle", "結案說明");
        txtClosedCaseMemo.XDataBind = txtClosedCaseMemo.GetBPMBindingString(masterTable);
        uctClosedCaseMemo.XDataBind = uctClosedCaseMemo.GetBPMBindingString(masterTable);

        #endregion

        #region 矯正預防區塊

        lblPreventTitle.Text = PageLangs.Get("eform179_lblPreventTitle", "矯正預防");
        lblPreventMemoTitle.Text = PageLangs.Get("eform179_lblCauseAnalysisTitle", "矯正預防措施");
        txtPreventMemo.XDataBind = txtPreventMemo.GetBPMBindingString(masterTable);
        uctPreventMemo.XDataBind = uctPreventMemo.GetBPMBindingString(masterTable);
        #endregion

        if (Array.IndexOf(new string[] { "E" }, GetBPstation()) != -1)
        {
            ucSelectCoSign.ReadOnly = false;//E–客服人員：開啟可編輯 
        }
        if (Array.IndexOf(new string[] { "A", "F" }, GetBPstation()) != -1)
        {
            uceFormFileUpload.ReadOnly = false;//附加檔案
        }
        //顯示瞭解按鈕
        if (Array.IndexOf(new string[] { "H" }, GetBPstation()) != -1)
        {
            uceFormApply.HasUnderstand = true;
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        uceFormFileUpload.IsShowUploader = true;
        uceFormFileUpload.IsShowUploadTime = true;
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
    <script src="../../scripts/eForm/eform179.js?20240319023"></script>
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

                    <%--進案區塊--%>
                    <div class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<span   class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblCaseTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--問題分類--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblQuestionTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="hidQuestionType" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblQuestionTypeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--進案來源--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblCaseSourceTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%-- <aspxform:XDropDownList ID="ddlCaseSource" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidCaseSourceName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtSubCaseSource" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25 ml-3 mr-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblSubCaseSourceTitle" runat="server" ForeColor="Blue" CssClass="text-break"></aspxform:XLabel>--%>
                                <aspxform:XLabel ID="lblCaseSourceNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidCaseSourceName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidSubCaseSource" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--購買通路--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblChannelTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%-- <aspxform:XDropDownList ID="ddlChannel" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidChannelName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtSubChannelName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25 ml-3 mr-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblSubChannelNameTitle" runat="server" ForeColor="Blue" CssClass="text-break"></aspxform:XLabel>--%>
                                <aspxform:XLabel ID="lblChannelNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidChannelName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidSubChannelName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--公司行號--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCompanyNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblCompanyName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <%--<aspxform:XTextBox ID="txtCompanyName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--客戶姓名--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCustomerNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--<aspxform:XTextBox ID="txtCustomerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                <aspxform:XLabel ID="lblCustomerName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--客戶性別--%>
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCustomerGenderTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--<div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="M" id="rblCustomerGenderM" name="rblCustomerGender" onclick="CustomerGenderValueChange(this)">
                                        <label class="form-check-label" for="rblCustomerGenderM" id="rblCustomerGenderMTitle">
                                            <%= PageLangs.Get("eform179_rblCustomerGenderValueM", "男") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="F" id="rblCustomerGenderF" name="rblCustomerGender" onclick="CustomerGenderValueChange(this)">
                                        <label class="form-check-label" for="rblCustomerGenderF" id="rblCustomerGenderFTitle">
                                            <%= PageLangs.Get("eform179_rblCustomerGenderValueF", "女") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidCustomerGenderName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>--%>
                                <aspxform:XLabel ID="lblCustomerGenderName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>

                        <%--聯絡方式--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <div class="row-auto">
                                    <aspxform:XLabel ID="lblContactTitle1" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <div class="row">
                                        <aspxform:XLabel ID="lblContactTitle2" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </div>
                                </div>

                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-12 p-1">
                                    <%--手機--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblMobileTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtMobile" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblMobile" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--市話--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblTelTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtTel" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblTel" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--Email--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblEmailTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtEmail" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblEmail" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--地址--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblAddressTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblAddress" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>

                                </div>

                            </div>
                        </div>
                        <%--問題說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblQdescTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctQdesc" runat="server" />
                                <%--<aspxform:XTextBox ID="txtQdesc" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>

                        <%--產品資料--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblProductTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-12 p-1">
                                    <%--料號/條碼(擇一填寫)--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <div class="row-auto">
                                                <aspxform:XLabel ID="lblProductCunoTitle1" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                <div class="row">
                                                    <aspxform:XLabel ID="lblProductCunoTitle2" runat="server" CssClass="text-break"></aspxform:XLabel>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtProductCuno" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblProductCuno" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblProductName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--規格--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductSpecTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtProductSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblProductSpec" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--數量--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductQtyTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtProductQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblProductQty" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <%--廠商名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductCompanyNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <%--<aspxform:XTextBox ID="txtProductCompanyName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                            <aspxform:XLabel ID="lblProductCompanyName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                        <%--受理時間--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCaseDateTimeTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--<aspxform:XDateTimePicker ID="dtpCaseDateTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25" />--%>
                                <%--<aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                <%--<aspxform:XDateTimePicker ID="dptUseDate" runat="server" Type="TimeMinutes" DisplayOnly="false" />--%>
                                <aspxform:XLabel ID="lblCaseDateTime" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--案件狀況--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblCaseStatusTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--  <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblCaseStatus1" name="rblCaseStatus" onclick="CaseStatusValueChange(this)">
                                        <label class="form-check-label" for="rblCaseStatus1" id="rblCaseStatus1Title">
                                            <%= PageLangs.Get("eform179_rblCaseStatusValue1", "新進案") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="2" id="rblCaseStatus2" name="rblCaseStatus" onclick="CaseStatusValueChange(this)">
                                        <label class="form-check-label" for="rblCaseStatus2" id="rblCaseStatus2Title">
                                            <%= PageLangs.Get("eform179_rblCaseStatusValue2", "處理中") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="3" id="rblCaseStatus3" name="rblCaseStatus" onclick="CaseStatusValueChange(this)">
                                        <label class="form-check-label" for="rblCaseStatus3" id="rblCaseStatus3Title">
                                            <%= PageLangs.Get("eform179_rblCaseStatusValue3", "結案") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidCaseStatusName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>--%>
                                <aspxform:XLabel ID="lblCaseStatusNameInfo" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidCaseStatus" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCaseStatusName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>


                    </div>

                    <%--分案區塊--%>
                    <div id="divComplain" class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <span id="spanComplain" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblComplainTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>

                        <%--分類明細--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanComplainType" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblComplainTypeTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlComplainType" runat="server" CssClass="w-50">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidComplainTypeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblComplainTypeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--權責單位主管--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblHandleManagerEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlHandleManagerEmpNo" runat="server" CssClass="w-50">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidHandleManagerEmpName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblHandleManagerEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--申訴等級--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblComplainGradeTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlComplainGrade" runat="server" CssClass="w-50">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidComplainGradeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblComplainGradeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>

                    </div>

                    <%--指派區塊--%>
                    <div id="divDelegation" class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<span   class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblDelegationTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>

                        <%--處理人員--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanHandleEmpNoTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblHandleEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcHandleEmpNo" TextField="EMPNAMEC" ValueField="EMPNO"
                                    runat="server" SearchField="EMPNO,EMPNAMEC "
                                    OnClientSelectedValueChanged="atcHandleEmpValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="130px" Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="130px" Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XLabel ID="lblHandleEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>

                            </div>
                        </div>

                    </div>

                    <%--處理區塊--%>
                    <div id="divHandle" class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<span   class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblHandleTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--處理天數--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanHandleDaysTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblHandleDaysTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblHandleDays" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="txtHandleDays" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblDaysTitle" runat="server" CssClass="text-break d-none"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--處理說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanHandleDescTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblHandleDescTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctHandleDesc" runat="server" />
                                <aspxform:XTextBox ID="txtHandleDesc" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--原因分析--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanCauseAnalysisTitle" class="font-red">*</span>
                                <aspxform:XLabel ID="lblCauseAnalysisTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctCauseAnalysis" runat="server" />
                                <aspxform:XTextBox ID="txtCauseAnalysis" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--備註--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCaseRemarksTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctCaseRemarks" runat="server" />
                                <aspxform:XTextBox ID="txtCaseRemarks" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>


                    </div>

                    <%--回覆與結案區塊--%>
                    <div id="divReply" class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <span id="spanReplyTitle" class="font-red">*</span>
                                <aspxform:XLabel ID="lblReplyTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--滿意度--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblSatisfactionTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblSatisfactionName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <div id="divSatisfaction" name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="5" id="rblSatisfaction5" name="rblSatisfaction" onclick="SatisfactionValueChange(this)">
                                        <label class="form-check-label" for="rblSatisfaction5" id="rblSatisfaction5Title">
                                            <%= PageLangs.Get("eform179_rblSatisfactionValue5", "非常滿意") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="4" id="rblSatisfaction4" name="rblSatisfaction" onclick="SatisfactionValueChange(this)">
                                        <label class="form-check-label" for="rblSatisfaction4" id="rblSatisfaction4Title">
                                            <%= PageLangs.Get("eform179_rblSatisfactionValue4", "滿意") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="3" id="rblSatisfaction3" name="rblSatisfaction" onclick="SatisfactionValueChange(this)">
                                        <label class="form-check-label" for="rblSatisfaction3" id="rblSatisfaction3Title">
                                            <%= PageLangs.Get("eform179_rblSatisfactionValue3", "普通") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="2" id="rblSatisfaction2" name="rblSatisfaction" onclick="SatisfactionValueChange(this)">
                                        <label class="form-check-label" for="rblSatisfaction2" id="rblSatisfaction2Title">
                                            <%= PageLangs.Get("eform179_rblSatisfactionValue2", "不滿意") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblSatisfaction1" name="rblSatisfaction" onclick="SatisfactionValueChange(this)">
                                        <label class="form-check-label" for="rblSatisfaction1" id="rblSatisfaction1Title">
                                            <%= PageLangs.Get("eform179_rblSatisfactionValue1", "非常不滿意") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidSatisfactionName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>

                            </div>
                        </div>
                        <%--結案說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblClosedCaseMemoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctClosedCaseMemo" runat="server" />
                                <aspxform:XTextBox ID="txtClosedCaseMemo" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                    </div>

                    <%--矯正預防區塊--%>
                    <div id="divPrevent" class="mt-4 mb-4">
                        <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <span id="spanPreventTitle" class="font-red">*</span>
                                <aspxform:XLabel ID="lblPreventTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--矯正預防措施--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblPreventMemoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uctPreventMemo" runat="server" />
                                <aspxform:XTextBox ID="txtPreventMemo" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                <input type="hidden" id="hidIsAYCSstaff" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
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
                    rblQuestionTypeValue: '<%= PageLangs.Get("eform179_validate_rblQuestionTypeValue", "問題分類為必填！") %>',
                    ddlCaseSourceValue: '<%= PageLangs.Get("eform179_validate_ddlCaseSourceValue", "進案來源為必填！") %>',
                    ddlChannelValue: '<%= PageLangs.Get("eform179_validate_ddlChannelValue", "客戶姓名為必填！") %>',
                    rblCustomerGenderValue: '<%= PageLangs.Get("eform179_validate_rblCustomerGenderValue", "客戶性別為必填！") %>',
                    lblContactTitle1Value: '<%= PageLangs.Get("eform179_validate_lblContactTitle1Value", "聯絡方式為必填！") %>',
                    txtQdescValue: '<%= PageLangs.Get("eform179_validate_txtQdescValue", "問題說明為必填！") %>',

                    txtProductCunoValue: '<%= PageLangs.Get("eform179_validate_txtProductCunoValue", "料號/條碼(擇一填寫)為必填！") %>',
                    txtProductNameValue: '<%= PageLangs.Get("eform179_validate_txtProductNameValue", "名稱為必填！") %>',
                    txtProductSpecValue: '<%= PageLangs.Get("eform179_validate_txtProductSpecValue", "規格為必填！") %>',
                    txtProductQtyValue: '<%= PageLangs.Get("eform179_validate_txtProductQtyValue", "數量為必填！") %>',
                    txtProductCompanyNameValue: '<%= PageLangs.Get("eform179_validate_txtProductCompanyNameValue", "廠商名稱為必填！") %>',

                    atcHandleEmpNoNameValue: '<%= PageLangs.Get("eform179_validate_atcHandleEmpNoNameValue", "處理人員為必填！") %>',

                    txtHandleDaysValue: '<%= PageLangs.Get("eform179_validate_txtHandleDaysValue", "處理天數為必填！") %>',
                    txtHandleDescValue: '<%= PageLangs.Get("eform179_validate_txtHandleDescValue", "處理說明為必填！") %>',
                    txtCauseAnalysisValue: '<%= PageLangs.Get("eform179_validate_txtCauseAnalysisValue", "原因分析為必填！") %>',

                    rblSatisfactionValue: '<%= PageLangs.Get("eform179_validate_rblSatisfactionValue", "滿意度為必填！") %>',
                    txtClosedCaseMemoValue: '<%= PageLangs.Get("eform179_validate_txtClosedCaseMemoValue", "結案說明為必填！") %>',

                    txtPreventMemoValue: '<%= PageLangs.Get("eform179_validate_txtPreventMemoValue", "矯正預防措施為必填！") %>',
                    HandleDaysValue: '<%= PageLangs.Get("eform179_validate_HandleDaysValue", "處理天數請填入數字！") %>',


                    eform027_FormName: '<%= PageLangs.Get("eform179_FormName", "@!@!@！") %>',


                };
                //檢核Qty欄位
                $('#txtHandleDays input').on('blur', function () {
                    checkHandleDaysData();
                });
                console.log('hidIsAYCSstaff:' + $('#hidIsAYCSstaff').val());
                console.log('hidBpStation:' + $('#hidBpStation').val());
                ////////console.log('<%= PageLangs.Get("eform179_FormName", "@@@！") %>');
                console.log('<%= PageLangs.Get("eform179_ComplainType_1_1", "@@@！") %>');
                init('approve');
                initRadioButton();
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
                console.log('退件給申請人');
                if (data.success === false) return;
                //if (agent.StepName.split('-')[0] === 'FINISH') {
                console.log('退件給申請人:' + TOPCO.tempData);
                var dResult = RejectHandle(data, TOPCO.tempData);
                return dResult;
                //}
                //$('#hidCaseStatus ').val('2');
                //$('#hidCaseStatusName ').val('處理中');//2024 test
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
