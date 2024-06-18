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

        //判斷是否為客服人員
        string isCustomer = "";
        System.Data.DataTable dtCustomer = srv.GetAYCSstaffData(LoginUser.CoCode, LoginUser.UserID);
        isCustomer = dtCustomer.Rows.Count > 0 ? "Y" : "N";
        hidIsAYCSstaff.Value = isCustomer.ToString();
        hidIsAYCSstaff.Value = "Y".ToString();//2024 tests



        #region 進案
        lblCaseTitle.Text = PageLangs.Get("eform179_lblCaseTitle", "進案");
        lblQuestionTitle.Text = PageLangs.Get("eform179_lblQuestionTitle", "問題分類");
        hidQuestionTypeName.XDataBind = hidQuestionTypeName.GetBPMBindingString(masterTable);

        lblCaseSourceTitle.Text = PageLangs.Get("eform179_lblCaseSourceTitle", "進案來源");
        ddlCaseSource.XDataBind = ddlCaseSource.GetBPMBindingString(masterTable);
        hidCaseSourceName.XDataBind = hidCaseSourceName.GetBPMBindingString(masterTable);
        hidCaseSourceName.HiddenExpress = string.Format("javascript('CaseSourceValueChange',{0})", ddlCaseSource.XDataBind);

        txtSubCaseSource.XDataBind = txtSubCaseSource.GetBPMBindingString(masterTable);
        lblSubCaseSourceTitle.Text = PageLangs.Get("eform179_lblSubCaseSourceTitle", "(請寫出門市、餐廳或網站名稱)");
        System.Data.DataTable dtCaseSource = srv.GetCaseSourceData();
        foreach (System.Data.DataRow row in dtCaseSource.Rows)
        {
            row["CaseSourceName"] = PageLangs.Get(row["TitleKey"].ToString(), row["CaseSourceName"].ToString());
        }
        ddlCaseSource.DataTextField = "CaseSourceName";
        ddlCaseSource.DataValueField = "CaseSource";
        ddlCaseSource.DataSource = dtCaseSource;
        ddlCaseSource.DataBind();
        ddlCaseSource.Items.Insert(0, new ListItem("", ""));

        lblChannelTitle.Text = PageLangs.Get("eform179_lblChannelTitle", "購買通路");
        ddlChannel.XDataBind = ddlChannel.GetBPMBindingString(masterTable);
        hidChannelName.HiddenExpress = string.Format("javascript('ChannelValueChange',{0})", ddlChannel.XDataBind);

        hidChannelName.XDataBind = hidChannelName.GetBPMBindingString(masterTable);
        txtSubChannelName.XDataBind = txtSubChannelName.GetBPMBindingString(masterTable);
        lblSubChannelNameTitle.Text = PageLangs.Get("eform179_lblSubChannelNameTitle", "(請寫出門市、餐廳或網站名稱)");
        System.Data.DataTable dtChannel = srv.GetChannelData();
        foreach (System.Data.DataRow row in dtChannel.Rows)
        {
            row["ChannelName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ChannelName"].ToString());
        }
        ddlChannel.DataTextField = "ChannelName";
        ddlChannel.DataValueField = "Channel";
        ddlChannel.DataSource = dtChannel;
        ddlChannel.DataBind();
        ddlChannel.Items.Insert(0, new ListItem("", ""));

        lblCompanyNameTitle.Text = PageLangs.Get("eform179_lblCompanyNameTitle", "公司行號");
        txtCompanyName.XDataBind = txtCompanyName.GetBPMBindingString(masterTable);

        lblCustomerNameTitle.Text = PageLangs.Get("eform179_lblCustomerNameTitle", "客戶姓名");
        txtCustomerName.XDataBind = txtCustomerName.GetBPMBindingString(masterTable);

        lblCustomerGenderTitle.Text = PageLangs.Get("eform179_lblCustomerGenderTitle", "客戶性別");
        hidCustomerGenderName.XDataBind = hidCustomerGenderName.GetBPMBindingString(masterTable);

        lblContactTitle1.Text = PageLangs.Get("eform179_lblContactTitle1", "聯絡方式");
        lblContactTitle2.Text = PageLangs.Get("eform179_lblContactTitle2", "(四擇一必填)");
        lblMobileTitle.Text = PageLangs.Get("eform179_lblMobileTitle", "手機");
        txtMobile.XDataBind = txtMobile.GetBPMBindingString(masterTable);
        lblTelTitle.Text = PageLangs.Get("eform179_lblTelTitle", "市話");
        txtTel.XDataBind = txtTel.GetBPMBindingString(masterTable);
        lblEmailTitle.Text = PageLangs.Get("eform179_lblEmailTitle", "Email");
        txtEmail.XDataBind = txtEmail.GetBPMBindingString(masterTable);
        lblAddressTitle.Text = PageLangs.Get("eform179_lblAddressTitle", "地址");
        txtAddress.XDataBind = txtAddress.GetBPMBindingString(masterTable);

        lblQdescTitle.Text = PageLangs.Get("eform179_lblQdescTitle", "問題說明");
        txtQdesc.XDataBind = txtQdesc.GetBPMBindingString(masterTable);



        lblProductTitle.Text = PageLangs.Get("eform179_lblProductTitle", "產品資料");
        lblProductCunoTitle1.Text = PageLangs.Get("eform179_lblProductCunoTitle1", "料號/條碼");
        lblProductCunoTitle2.Text = PageLangs.Get("eform179_lblProductCunoTitle2", "(擇一填寫)");
        txtProductCuno.XDataBind = txtProductCuno.GetBPMBindingString(masterTable);
        lblProductNameTitle.Text = PageLangs.Get("eform179_lblProductNameTitle", "名稱");
        txtProductName.XDataBind = txtProductName.GetBPMBindingString(masterTable);
        lblProductSpecTitle.Text = PageLangs.Get("eform179_lblProductSpecTitle", "規格");
        txtProductSpec.XDataBind = txtProductSpec.GetBPMBindingString(masterTable);
        lblProductQtyTitle.Text = PageLangs.Get("eform179_lblProductQtyTitle", "數量");
        txtProductQty.XDataBind = txtProductQty.GetBPMBindingString(masterTable);
        lblProductCompanyNameTitle.Text = PageLangs.Get("eform179_lblProductCompanyNameTitle", "廠商名稱");
        txtProductCompanyName.XDataBind = txtProductCompanyName.GetBPMBindingString(masterTable);

        lblCaseDateTimeTitle.Text = PageLangs.Get("eform179_lblCaseDateTimeTitle", "受理時間");
        dtpCaseDateTime.XDataBind = dtpCaseDateTime.GetBPMBindingString(masterTable);

        lblCaseStatusTitle.Text = PageLangs.Get("eform179_lblCaseStatusTitle", "案件狀況");
        hidCaseStatusName.XDataBind = hidCaseStatusName.GetBPMBindingString(masterTable);
        #endregion

        #region 分案區塊

        lblComplainTitle.Text = PageLangs.Get("eform179_lblComplainTitle", "分案");
        lblComplainTypeTitle.Text = PageLangs.Get("eform179_lblChannelTitle", "分類明細");
        ddlComplainType.XDataBind = ddlComplainType.GetBPMBindingString(masterTable);
        hidComplainTypeName.HiddenExpress = string.Format("javascript('ComplainTypeValueChange',{0})", ddlComplainType.XDataBind);
        hidComplainTypeName.XDataBind = hidComplainTypeName.GetBPMBindingString(masterTable);
        lblComplainTypeName.XDataBind = lblComplainTypeName.GetBPMBindingString(masterTable);

        lblHandleManagerEmpNoTitle.Text = PageLangs.Get("eform179_lblHandleManagerEmpNoTitle", "權責單位主管");
        ddlHandleManagerEmpNo.XDataBind = ddlHandleManagerEmpNo.GetBPMBindingString(masterTable);
        hidHandleManagerEmpName.HiddenExpress = string.Format("javascript('HandleManagerValueChange',{0})", ddlHandleManagerEmpNo.XDataBind);
        hidHandleManagerEmpName.XDataBind = hidHandleManagerEmpName.GetBPMBindingString(masterTable);
        lblHandleManagerEmpName.XDataBind = lblHandleManagerEmpName.GetBPMBindingString(masterTable);

        lblComplainGradeTitle.Text = PageLangs.Get("eform179_lblComplainGradeTitle", "申訴等級");
        ddlComplainGrade.XDataBind = ddlComplainGrade.GetBPMBindingString(masterTable);
        ddlComplainGrade.Items.Insert(0, new ListItem("", ""));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "1"), "第一級緊急事件"), "1"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "2"), "第二級緊急事件"), "2"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "3"), "第三級緊急事件"), "3"));
        ddlComplainGrade.Items.Add(new ListItem(PageLangs.Get(string.Format("eform179_ddlComplainGrade_{0}", "4"), "非緊急事件"), "4"));

        hidComplainGradeName.HiddenExpress = string.Format("javascript('ComplainGradeValueChange',{0})", ddlComplainGrade.XDataBind);
        hidComplainGradeName.XDataBind = hidComplainGradeName.GetBPMBindingString(masterTable);
        lblComplainGradeName.XDataBind = lblComplainGradeName.GetBPMBindingString(masterTable);

        #endregion

        #region 指派區塊
        lblDelegationTitle.Text = PageLangs.Get("eform179_lblDelegationTitle", "指派");
        lblHandleEmpNoTitle.Text = PageLangs.Get("eform179_lblHandleEmpNoTitle", "處理人員");
        //atcHandleEmpNo.XDataBindText = atcHandleEmpNo.GetBPMBindingString(tableName: masterTable, colName: "HandleEmpName");
        //atcHandleEmpNo.XDataBindValue = atcHandleEmpNo.GetBPMBindingString(tableName: masterTable, colName: "HandleEmpNo");

        ////atcHandleEmpNo.DataSource = srv.GetAllEmpNpData(LoginUser.CoCode, "");
        //atcHandleEmpNo.DataBind();
        //foreach (AutoCompleteColumn column in atcHandleEmpNo.Columns)
        //{
        //    column.Title = PageLangs.Get(string.Format("eform179_atcHandleEmpNo_{0}", column.BaseFieldName), column.Title);
        //}
        lblHandleEmpName.XDataBind = lblHandleEmpName.GetBPMBindingString(masterTable);
        #endregion

        #region 處理區塊
        lblHandleTitle.Text = PageLangs.Get("eform179_lblHandleTitle", "處理");
        lblHandleDaysTitle.Text = PageLangs.Get("eform179_lblHandleDaysTitle", "處理天數");
        lblHandleDays.XDataBind = lblHandleDays.GetBPMBindingString(masterTable);
        lblDaysTitle.Text = PageLangs.Get("eform179_lblDaysTitle", "天");

        lblHandleDescTitle.Text = PageLangs.Get("eform179_lblHandleDescTitle", "處理說明");
        uctHandleDesc.XDataBind = uctHandleDesc.GetBPMBindingString(masterTable);

        lblCauseAnalysisTitle.Text = PageLangs.Get("eform179_lblCauseAnalysisTitle", "原因分析");
        uctCauseAnalysis.XDataBind = uctCauseAnalysis.GetBPMBindingString(masterTable);

        lblCaseRemarksTitle.Text = PageLangs.Get("eform179_lblCaseRemarksTitle", "備註");
        uctCaseRemarks.XDataBind = uctCaseRemarks.GetBPMBindingString(masterTable);


        #endregion

        #region	回覆與結案區塊

        lblReplyTitle.Text = PageLangs.Get("eform179_lblReplyTitle", "回覆與結案");
        lblSatisfactionTitle.Text = PageLangs.Get("eform179_lblSatisfactionTitle", "滿意度");
        lblSatisfactionName.XDataBind = lblSatisfactionName.GetBPMBindingString(masterTable);

        lblClosedCaseMemoTitle.Text = PageLangs.Get("eform179_lblClosedCaseMemoTitle", "結案說明");
        uctClosedCaseMemo.XDataBind = uctClosedCaseMemo.GetBPMBindingString(masterTable);

        #endregion

        #region 矯正預防區塊

        lblPreventTitle.Text = PageLangs.Get("eform179_lblPreventTitle", "矯正預防");
        lblPreventMemoTitle.Text = PageLangs.Get("eform179_lblCauseAnalysisTitle", "矯正預防措施");
        uctPreventMemo.XDataBind = uctPreventMemo.GetBPMBindingString(masterTable);
        #endregion


        //2024 test
        for (int i = 0; i < 24; i++)
        {
            string hh = i.ToString().PadLeft(2, '0');
            ddlHH.Items.Add(new ListItem(hh, hh));
        }
        for (int i = 0; i < 60; i++)
        {
            string mm = i.ToString().PadLeft(2, '0');
            ddlMM.Items.Add(new ListItem(mm, mm));
        }
        //2024 test end

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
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
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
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
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblQuestionTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <div name="divL" class="col-12 tr-box AlignL pl-2">
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="1" id="rblQuestionType1" name="rblQuestionType" onclick="QuestionTypeValueChange(this)">
                                        <label class="form-check-label" for="rblQuestionType1" id="rblQuestionType1Title">
                                            <%= PageLangs.Get("eform179_rblQuestionTypeValue1", "客戶諮詢") %>
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                        <input class="form-check-input" type="radio" value="2" id="rblQuestionType2" name="rblQuestionType" onclick="QuestionTypeValueChange(this)">
                                        <label class="form-check-label" for="rblQuestionType2" id="rblQuestionType2Title">
                                            <%= PageLangs.Get("eform179_rblQuestionTypeValue2", "客戶申訴") %>
                                        </label>
                                    </div>
                                    <aspxform:XTextBox ID="hidQuestionTypeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>
                        <%--進案來源--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblCaseSourceTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlCaseSource" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidCaseSourceName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtSubCaseSource" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25 ml-3 mr-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblSubCaseSourceTitle" runat="server" ForeColor="Blue" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--購買通路--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblChannelTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlChannel" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidChannelName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtSubChannelName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25 ml-3 mr-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblSubChannelNameTitle" runat="server" ForeColor="Blue" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--公司行號--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblCompanyNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="txtCompanyName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--客戶姓名--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span id="spanCustomerNameTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblCustomerNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="txtCustomerName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder " runat="server">
                            <%--客戶性別--%>
                            <div class="col-2 Title bg-gray">
                                <span id="spanCustomerGenderTitle" class="font-red d-none">*</span>
                                <aspxform:XLabel ID="lblCustomerGenderTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <div name="divL" class="col-12 tr-box AlignL pl-2">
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
                                </div>
                            </div>
                        </div>

                        <%--聯絡方式--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <div class="row-auto">
                                    <span id="spanContactTitle" class="font-red d-none">*</span>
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
                                            <aspxform:XTextBox ID="txtMobile" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--市話--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblTelTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtTel" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--Email--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblEmailTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtEmail" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--地址--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <aspxform:XLabel ID="lblAddressTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>

                                </div>

                            </div>
                        </div>
                        <%--問題說明--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblQdescTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <%--<uc3:ucHtmlText ID="uctPrecaution" runat="server" />--%>
                                <aspxform:XTextBox ID="txtQdesc" runat="server" Rows="8" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <%--產品資料--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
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
                                            <aspxform:XTextBox ID="txtProductCuno" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--規格--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductSpecTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--數量--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductQtyTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <%--廠商名稱--%>
                                    <div class="row TBborder" runat="server">
                                        <div class="col-2 Title bg-gray d-flex justify-content-start">
                                            <%--<span class="font-red">*</span>--%>
                                            <aspxform:XLabel ID="lblProductCompanyNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtProductCompanyName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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
                                <aspxform:XDateTimePicker ID="dtpCaseDateTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25" />
                                <%--<aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                <aspxform:XDropDownList ID="ddlHH" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>
                                <aspxform:XDropDownList ID="ddlMM" runat="server" CssClass="w-25">
                                </aspxform:XDropDownList>

                                <%--<label for="meeting-time">test</label>--%>
                                <%-- <input
                                    type="datetime-local"
                                    id="meeting-time"
                                    name="meeting-time"
                                    value="2018-06-12T19:30"
                                    min="2018-06-07T00:00"
                                    max="2018-06-14T00:00" />
                            </div>
                            <div>
                                <label for="date-input">日期:</label>
                                <input type="date" id="date-input" name="date">

                                <label for="time-input">時間:</label>
                                <input type="time" id="time-input" name="time">--%>
                            </div>
                            </div>
                            <%--案件狀況--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblCaseStatusTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <div name="divL" class="col-12 tr-box AlignL pl-2">
                                        <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                            <input class="form-check-input" type="radio" value="1" id="rblCaseStatus1" name="rblCaseStatus" onclick="CaseStatusValueChange(this)" disabled>
                                            <label class="form-check-label" for="rblCaseStatus1" id="rblCaseStatus1Title">
                                                <%= PageLangs.Get("eform179_rblCaseStatusValue1", "新進案") %>
                                            </label>
                                        </div>
                                        <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                            <input class="form-check-input" type="radio" value="2" id="rblCaseStatus2" name="rblCaseStatus" onclick="CaseStatusValueChange(this)" disabled>
                                            <label class="form-check-label" for="rblCaseStatus2" id="rblCaseStatus2Title">
                                                <%= PageLangs.Get("eform179_rblCaseStatusValue2", "處理中") %>
                                            </label>
                                        </div>
                                        <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                            <input class="form-check-input" type="radio" value="3" id="rblCaseStatus3" name="rblCaseStatus" onclick="CaseStatusValueChange(this)" disabled>
                                            <label class="form-check-label" for="rblCaseStatus3" id="rblCaseStatus3Title">
                                                <%= PageLangs.Get("eform179_rblCaseStatusValue3", "結案") %>
                                            </label>
                                        </div>
                                        <aspxform:XTextBox ID="hidCaseStatusName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    </div>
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
                                    <aspxform:XLabel ID="lblComplainTypeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <aspxform:XDropDownList ID="ddlComplainType" runat="server" CssClass="w-50 d-none">
                                    </aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidComplainTypeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--權責單位主管--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <span id="spanHandleManagerEmpNo" class="font-red d-none">*</span>
                                    <aspxform:XLabel ID="lblHandleManagerEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblHandleManagerEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <aspxform:XDropDownList ID="ddlHandleManagerEmpNo" runat="server" CssClass="w-50 d-none">
                                    </aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidHandleManagerEmpName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </div>
                            </div>
                            <%--申訴等級--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <span id="spanComplainGrade" class="font-red d-none">*</span>
                                    <aspxform:XLabel ID="lblComplainGradeTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblComplainGradeName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <aspxform:XDropDownList ID="ddlComplainGrade" runat="server" CssClass="w-50 d-none">
                                    </aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidComplainGradeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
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
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblHandleEmpNoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblHandleEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <%-- <cc1:AutoComplete ID="atcHandleEmpNo" TextField="empnamec" ValueField="empno"
                                    runat="server" SearchField="empno,empnamec "
                                    OnClientSelectedValueChanged="atcHandleEmpValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="130px" Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="130px" Title="姓名" />
                                    </Columns>
                                </cc1:AutoComplete>--%>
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
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblHandleDaysTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblHandleDays" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblDaysTitle" runat="server" CssClass="text-break d-none"></aspxform:XLabel>
                                </div>
                            </div>
                            <%--處理說明--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblHandleDescTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctHandleDesc" runat="server" />
                                </div>
                            </div>
                            <%--原因分析--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblCauseAnalysisTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctCauseAnalysis" runat="server" />
                                </div>
                            </div>
                            <%--備註--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <aspxform:XLabel ID="lblCaseRemarksTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctCaseRemarks" runat="server" />
                                </div>
                            </div>


                        </div>

                        <%--回覆與結案區塊--%>
                        <div id="divReply" class="mt-4 mb-4">
                            <div class="row TBborder " runat="server">
                                <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                    <%--<span   class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblReplyTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                                </div>
                            </div>
                            <%--滿意度--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblSatisfactionTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <aspxform:XLabel ID="lblSatisfactionName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                            </div>
                            <%--結案說明--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblClosedCaseMemoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctClosedCaseMemo" runat="server" />
                                </div>
                            </div>

                        </div>

                        <%--矯正預防區塊--%>
                        <div id="divPrevent" class="mt-4 mb-4">
                            <div class="row TBborder " runat="server">
                                <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                    <aspxform:XLabel ID="lblPreventTitle" runat="server" CssClass="text-break fw-bold"></aspxform:XLabel>
                                </div>
                            </div>
                            <%--矯正預防措施--%>
                            <div class="row TBborder " runat="server">
                                <div class="col-2 Title bg-gray">
                                    <%--<span class="font-red">*</span>--%>
                                    <aspxform:XLabel ID="lblPreventMemoTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                </div>
                                <div class="col-10 ContentB d-flex align-items-center">
                                    <uc3:ucHtmlText ID="uctPreventMemo" runat="server" />
                                </div>
                            </div>

                        </div>



                        <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>--%>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <%--<uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>--%>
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
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm();
                validateMsg = {
                    rblQuestionTypeValue: '<%= PageLangs.Get("eform179_validate_rblQuestionTypeValue", "問題分類為必填！") %>',
                    ddlCaseSourceValue: '<%= PageLangs.Get("eform179_validate_ddlCaseSourceValue", "進案來源為必填！") %>',
                    ddlChannelValue: '<%= PageLangs.Get("eform179_validate_ddlChannelValue", "購買通路為必填！") %>',
                    txtCustomerNameTitleValue: '<%= PageLangs.Get("eform179_validate_txtCustomerNameTitleValue", "客戶姓名為必填！") %>',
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

                    ContactValue: '<%= PageLangs.Get("eform179_validate_ContactValue", "請至少填寫一項！") %>',
                    CaseDateTimeErrValue: '<%= PageLangs.Get("eform179_validate_CaseDateTimeErrValue", "受理時間不得晚於申請時間！") %>',
                    HandleManagerEmpNoValue: '<%= PageLangs.Get("eform179_validate_HandleManagerEmpNoValue", "目前無權責單位主管資料，請聯絡客服主管或表單管理員！") %>',
                };
                console.log('hidIsAYCSstaff:' + $('#hidIsAYCSstaff').val());
                console.log('hidBpStation:' + $('#hidBpStation').val());
                var nowVal = formatInputDate(new Date());
                $('#dtpCaseDateTime input').val(nowVal);

                init('apply');
                initRadioButton();
            });
        </script>
    </form>
</body>
</html>
