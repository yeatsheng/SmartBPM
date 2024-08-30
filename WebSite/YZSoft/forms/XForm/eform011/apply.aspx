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
        var formData = GetFormData<Form011Data>();
        var masterTable = "FRM011";
        var srv = new FRM011Service(_dbSrv);

        // 多國語處理
        InitializeLang();

        ddlPrintValue.XDataBind = ddlPrintValue.GetBPMBindingString(masterTable);
        hidPrintText.XDataBind = hidPrintText.GetBPMBindingString(masterTable);
        ddlPrintQty.XDataBind = ddlPrintQty.GetBPMBindingString(masterTable);
        lblPrintQtyTip.XDataBind = lblPrintQtyTip.GetBPMBindingString(masterTable);
        hidPrintQtyTipTitleKey.XDataBind = hidPrintQtyTipTitleKey.GetBPMBindingString(masterTable);
        hidGroupForm.XDataBind = hidGroupForm.GetBPMBindingString(masterTable);
        lblEmpNameC.XDataBind = lblEmpNameC.GetBPMBindingString(masterTable);
        lblDutyScriptC.XDataBind = lblDutyScriptC.GetBPMBindingString(masterTable);
        lblDeptNameC.XDataBind = lblDeptNameC.GetBPMBindingString(masterTable);
        atcCompanyAddressC.XDataBindText = atcCompanyAddressC.GetBPMBindingString(tableName: masterTable, colName: "CompanyAddressC");
        atcCompanyAddressC.XDataBindValue = atcCompanyAddressC.GetBPMBindingString(tableName: masterTable, colName: "CompanyAddressC");
        atcCompanyTelephone.XDataBindText = atcCompanyTelephone.GetBPMBindingString(tableName: masterTable, colName: "CompanyTelephone");
        atcCompanyTelephone.XDataBindValue = atcCompanyTelephone.GetBPMBindingString(tableName: masterTable, colName: "CompanyTelephone");
        txtExtn.XDataBind = txtExtn.GetBPMBindingString(masterTable);
        txtFixTel.XDataBind = txtFixTel.GetBPMBindingString(masterTable);
        atcCompanyFax.XDataBindText = atcCompanyFax.GetBPMBindingString(tableName: masterTable, colName: "CompanyFax");
        atcCompanyFax.XDataBindValue = atcCompanyFax.GetBPMBindingString(tableName: masterTable, colName: "CompanyFax");
        lblEMail.XDataBind = lblEMail.GetBPMBindingString(masterTable);
        txtMobilephone.XDataBind = txtMobilephone.GetBPMBindingString(masterTable);

        txtEmpNameE.XDataBind = txtEmpNameE.GetBPMBindingString(masterTable);
        lblDutyScriptE.XDataBind = lblDutyScriptE.GetBPMBindingString(masterTable);
        lblDeptNameE.XDataBind = lblDeptNameE.GetBPMBindingString(masterTable);
        atcCompanyAddressE.XDataBindText = atcCompanyAddressE.GetBPMBindingString(tableName: masterTable, colName: "CompanyAddressE");
        atcCompanyAddressE.XDataBindValue = atcCompanyAddressE.GetBPMBindingString(tableName: masterTable, colName: "CompanyAddressE");
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        txtEmpNameE.HiddenExpress = string.Format("javascript('showEng',{0})", ddlPrintValue.XDataBind);
        hidPrintText.Express = string.Format("javascript('PrintValueChange',{0})", ddlPrintValue.XDataBind);
        hidPrintText.HiddenExpress = string.Format("javascript('PrintValueChange',{0})", ddlPrintValue.XDataBind);

        IsPrintQRCodeTitle.Text = PageLangs.Get("EForm011_IsPrintQRCodeTitle", "印製QRCode");
        hidIsPrintQRCode.XDataBind = hidIsPrintQRCode.GetBPMBindingString(masterTable);
        hidQRCodeC.XDataBind = hidQRCodeC.GetBPMBindingString(masterTable);
        hidQRCodeE.XDataBind = hidQRCodeE.GetBPMBindingString(masterTable);

        if (formData != null && formData.APP_EFORM_COMMON.IsBatchHandler == true)
        {
            hidIsBatchHandler.Text = "true";
            uceFormApply.HasSave = true;
            uceFormApply.HasApprove = false;
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }

        hidTempData.Value = formData != null ? formData.FRM011.PrintText : "";
        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        hidPreSiteURL.Value = preSiteURL;
        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM011Service srv)
    {
        atcCompanyAddressC.DataSource = srv.GetCompanyAddress(LoginUser.CoCode);
        atcCompanyAddressC.DataBind();
        atcCompanyTelephone.DataSource = srv.GetCompanyTelephone(LoginUser.CoCode);
        atcCompanyTelephone.DataBind();
        atcCompanyFax.DataSource = srv.GetCompanyFax(LoginUser.CoCode);
        atcCompanyFax.DataBind();
        atcCompanyAddressE.DataSource = srv.GetCompanyAddress(LoginUser.CoCode);
        atcCompanyAddressE.DataBind();

        var listCoabbv = srv.GetCoabbv(LoginUser.CoCode);
        hidCoabbvC.Text = listCoabbv.Select(x => x.COABBV).FirstOrDefault() ?? "";
        hidCoabbvE.Text = listCoabbv.Select(x => x.COABBVE).FirstOrDefault() ?? "";

    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform011_FormName", "名片印製申請表");
        lblCompanyAddressCTitle.Text = PageLangs.Get("EForm011_CompanyAddressC", "中文地址");
        lblCompanyTelephoneTitle.Text = PageLangs.Get("EForm011_CompanyTelephone", "公司電話");
        lblCompanyFaxTitle.Text = PageLangs.Get("EForm011_CompanyFax", "傳真");
        lblEmpNameETitle.Text = PageLangs.Get("EForm011_EmpNameE", "英文姓名");
        lblCompanyAddressETitle.Text = PageLangs.Get("EForm011_CompanyAddressE", "英文地址");
        foreach (ListItem listItem in ddlPrintValue.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform011_PrintValue_{0}", listItem.Value), listItem.Text);
        }
        foreach (AutoCompleteColumn column in atcCompanyAddressC.Columns)
        {
            column.Title = PageLangs.Get("EForm011_CompanyAddressC", column.Title);
        }
        foreach (AutoCompleteColumn column in atcCompanyTelephone.Columns)
        {
            column.Title = PageLangs.Get("EForm011_CompanyTelephone", column.Title);
        }
        foreach (AutoCompleteColumn column in atcCompanyFax.Columns)
        {
            column.Title = PageLangs.Get("EForm011_CompanyFax", column.Title);
        }
        foreach (AutoCompleteColumn column in atcCompanyAddressE.Columns)
        {
            column.Title = PageLangs.Get("EForm011_CompanyAddressE", column.Title);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform011.js?20240829002"></script>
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_PrintValue", "印製版本")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XDropDownList ID="ddlPrintValue" runat="server">
                                <asp:ListItem Value="1" Text="中、英文"></asp:ListItem>
                                <asp:ListItem Value="2" Text="中文"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidPrintText" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidGroupForm" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_PrintQty", "印製數量")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XDropDownList ID="ddlPrintQty" runat="server" CssClass="w-25">
                                <asp:ListItem Value="2" Text="2"></asp:ListItem>
                                <asp:ListItem Value="5" Text="5"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XLabel ID="lblPrintQtyTip" runat="server" CssClass="font-red w-100"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidPrintQtyTipTitleKey" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="IsPrintQRCodeTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">

                            <div name="divL" class="col-12 tr-box AlignL pl-2">
                                <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                    <input class="form-check-input" type="radio" value="Y" id="rblIsPrintQRCodeY" name="rblIsPrintQRCode">
                                    <label class="form-check-label" for="rblIsPrintQRCodeY" id="rblIsPrintQRCodeYTitle">
                                        <%= PageLangs.Get("eform011_rblIsPrintQRCodeValueY", "是") %>
                                    </label>
                                </div>
                                <div class="form-check form-check-inline m-1 d-flex align-items-center">
                                    <input class="form-check-input" type="radio" value="N" id="rblIsPrintQRCodeN" name="rblIsPrintQRCode">
                                    <label class="form-check-label" for="rblIsPrintQRCodeN" id="rblIsPrintQRCodeNTitle">
                                        <%= PageLangs.Get("eform011_rblIsPrintQRCodeN", "否") %>
                                    </label>
                                </div>
                                <aspxform:XTextBox ID="hidIsPrintQRCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidQRCodeC" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidQRCodeE" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCoabbvC" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCoabbvE" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>

                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_EmpNameC", "中文姓名")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEmpNameC" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_DutyScriptC", "中文職稱")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDutyScriptC" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_DeptNameC", "中文部門")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblDeptNameC" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblCompanyAddressCTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <cc1:AutoComplete ID="atcCompanyAddressC" runat="server" ValueField="CompanyAddressC" TextField="CompanyAddressC" SearchField="CompanyAddressC">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="CompanyAddressC" Title="中文地址" Width="700px" />
                                </Columns>
                            </cc1:AutoComplete>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblCompanyTelephoneTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                            <cc1:AutoComplete ID="atcCompanyTelephone" runat="server" ValueField="CompanyTelephone" TextField="CompanyTelephone" SearchField="CompanyTelephone">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="CompanyTelephone" Title="公司電話" Width="300px" />
                                </Columns>
                            </cc1:AutoComplete>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_Extn", "分機")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtExtn" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_FixTel", "專線電話")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtFixTel" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblCompanyFaxTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                            <cc1:AutoComplete ID="atcCompanyFax" runat="server" ValueField="CompanyFax" TextField="CompanyFax" SearchField="CompanyFax">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="CompanyFax" Title="傳真" Width="300px" />
                                </Columns>
                            </cc1:AutoComplete>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            E-Mail
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEMail" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_Mobilephone", "手機")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtMobilephone" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div>
                        <div class="row TBborder mt-4">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblEmpNameETitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtEmpNameE" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm011_DutyScriptE", "英文職稱")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblDutyScriptE" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm011_DeptNameE", "英文部門")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblDeptNameE" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblCompanyAddressETitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <cc1:AutoComplete ID="atcCompanyAddressE" runat="server" ValueField="CompanyAddressE" TextField="CompanyAddressE" SearchField="CompanyAddressE">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="CompanyAddressE" Title="英文地址" Width="700px" />
                                    </Columns>
                                </cc1:AutoComplete>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_Remark", "其他說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform011_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform011_Exp1", "1.請申請同仁確認無誤後，按「送件」予總務，反映意見，由總務「歸檔」。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform011_Exp2", "2.交貨天數：一般3～5天，緊急1～3天(排版確認回覆後之工作天)。")%>
                            </p>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidTempData" runat="server">
                <input type="hidden" id="hidPreSiteURL" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data, false);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data, true);
            }

            TOPCO.FnsReady.push(function () {
                if ($('#hidTempData').val() == '' || $('#hidTempData').val() == undefined)
                    ShowUserData();
                if ($('#hidIsBatchHandler input').val() != 'true')
                    TOPCO.lockRejectForm();
                else if ($('#hidIsBatchHandler input').val() == 'true') {
                    $('#Custom_Approve_XButton').removeClass('d-none');
                }
                initRadioButton();
            });
            validateMsg = {
                atcCompanyAddressCValue: '<%= PageLangs.Get("eform011_validate_atcCompanyAddressC","中文地址為必填！") %>',
                atcCompanyTelephoneValue: '<%= PageLangs.Get("eform011_validate_CompanyTelephone","公司電話為必填！") %>',
                atcCompanyFaxValue: '<%= PageLangs.Get("eform011_validate_CompanyFax","傳真為必填！") %>',
                txtEmpNameEValue: '<%= PageLangs.Get("eform011_validate_EmpNameE","英文姓名為必填！") %>',
                atcCompanyAddressEValue: '<%= PageLangs.Get("eform011_validate_CompanyAddressE","英文地址為必填！") %>',
                rblIsPrintQRCodeValue: '<%= PageLangs.Get("eform011_validate_rblIsPrintQRCodeValue","印製QRCode為必填！") %>',
            };

        </script>
    </form>
</body>
</html>
