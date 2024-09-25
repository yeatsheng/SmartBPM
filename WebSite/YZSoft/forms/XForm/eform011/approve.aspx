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
        var formData = GetFormData<Form011Data>();
        var masterTable = "FRM011";
        var srv = new FRM011Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform011_FormName", "名片印製申請表");

        lblPrintText.XDataBind = lblPrintText.GetBPMBindingString(masterTable);
        hidPrintValue.XDataBind = hidPrintValue.GetBPMBindingString(masterTable);
        lblPrintQty.XDataBind = lblPrintQty.GetBPMBindingString(masterTable);
        lblPrintQtyTip.XDataBind = lblPrintQtyTip.GetBPMBindingString(masterTable);
        lblEmpNameC.XDataBind = lblEmpNameC.GetBPMBindingString(masterTable);
        lblDutyScriptC.XDataBind = lblDutyScriptC.GetBPMBindingString(masterTable);
        lblDeptNameC.XDataBind = lblDeptNameC.GetBPMBindingString(masterTable);
        lblCompanyAddressC.XDataBind = lblCompanyAddressC.GetBPMBindingString(masterTable);
        lblCompanyTelephone.XDataBind = lblCompanyTelephone.GetBPMBindingString(masterTable);
        lblExtn.XDataBind = lblExtn.GetBPMBindingString(masterTable);
        lblFixTel.XDataBind = lblFixTel.GetBPMBindingString(masterTable);
        lblCompanyFax.XDataBind = lblCompanyFax.GetBPMBindingString(masterTable);
        lblEMail.XDataBind = lblEMail.GetBPMBindingString(masterTable);
        lblMobilephone.XDataBind = lblMobilephone.GetBPMBindingString(masterTable);
        lblEmpNameE.XDataBind = lblEmpNameE.GetBPMBindingString(masterTable);
        lblDutyScriptE.XDataBind = lblDutyScriptE.GetBPMBindingString(masterTable);
        lblDeptNameE.XDataBind = lblDeptNameE.GetBPMBindingString(masterTable);
        lblCompanyAddressE.XDataBind = lblCompanyAddressE.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);

        lblEmpNameE.HiddenExpress = string.Format("javascript('showEng',{0})", hidPrintValue.XDataBind);
        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        hidPreSiteURL.Value = preSiteURL;

        lblIsPrintQRCode.Text = PageLangs.Get("eform011_rblIsPrintQRCodeN", "否");
        if (formData != null && formData.FRM011.IsPrintQRCode == "Y")
        {
            lblIsPrintQRCode.Text = PageLangs.Get("eform011_rblIsPrintQRCodeValueY", "是");
        }

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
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
    <script src="../../scripts/eForm/eform011.js?20240829001"></script>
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_PrintValue", "印製版本")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblPrintText" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidPrintValue" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_PrintQty", "印製數量")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblPrintQty" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblPrintQtyTip" runat="server" CssClass="font-red pl-3"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_IsPrintQRCodeTitle", "印製QRCode")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblIsPrintQRCode" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidQRCodeC" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidQRCodeE" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div id="divQRCode" class="row TBborder d-none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_QRCodeCTitle", "中文QRCode")%>
                        </div>
                        <div id="divQRCodeC" class="col-4 ContentB">
                            <a id="aQRCodeC">
                                <img id="imgQRCodeC"></img>
                            </a>
                        </div>
                        <div id="divQRCodeETitle" class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_QRCodeETitle", "英文QRCode")%>
                        </div>
                        <div id="divQRCodeE" class="col-4 ContentB">
                            <a id="aQRCodeE">
                                <img id="imgQRCodeE"></img>
                            </a>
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
                            <%=PageLangs.Get("EForm011_CompanyAddressC", "中文地址")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCompanyAddressC" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_CompanyTelephone", "公司電話")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblCompanyTelephone" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_Extn", "分機")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblExtn" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_FixTel", "專線電話")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblFixTel" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_CompanyFax", "傳真")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblCompanyFax" runat="server"></aspxform:XLabel>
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
                            <aspxform:XLabel ID="lblMobilephone" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div>
                        <div class="row TBborder mt-4">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm011_EmpNameE", "英文姓名")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblEmpNameE" runat="server"></aspxform:XLabel>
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
                                <%=PageLangs.Get("EForm011_CompanyAddressE", "英文地址")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblCompanyAddressE" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm011_Remark", "其他說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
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
                <input type="hidden" id="hidPreSiteURL" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data, false);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data, false);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                if (agent.FormTablesByName['FRM011'].Rows.length > 0 && ['', 'FINISH'].some(value => $('#hidBpStation').val() == value)) {
                    if (agent.FormTablesByName['FRM011'].Rows[0].IsPrintQRCode == 'Y') {
                        $('#divQRCode').removeClass('d-none');
                        var targetUrl = $('#hidPreSiteURL').val();
                        $('#imgQRCodeC').attr('src', targetUrl + agent.FormTablesByName['FRM011'].Rows[0].QRCodeC);
                        $('#aQRCodeC').attr('href', targetUrl + agent.FormTablesByName['FRM011'].Rows[0].QRCodeC);
                        $('#imgQRCodeE').attr('src', targetUrl + agent.FormTablesByName['FRM011'].Rows[0].QRCodeE);
                        $('#aQRCodeE').attr('href', targetUrl + agent.FormTablesByName['FRM011'].Rows[0].QRCodeE);

                        if (agent.FormTablesByName['FRM011'].Rows[0].PrintValue == '2') {
                            $('#divQRCodeC').removeClass('col-4').addClass('col-10');
                            $('#divQRCodeETitle').addClass('d-none');
                            $('#divQRCodeE').addClass('d-none');
                        }

                    }
                }
            });
        </script>
    </form>
</body>
</html>
