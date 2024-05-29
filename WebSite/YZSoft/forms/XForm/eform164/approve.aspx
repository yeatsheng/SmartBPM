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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFileDownload.ascx" TagName="ucFileDownload" TagPrefix="uc3" %>

<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var formData = GetFormData<Form164Data>();
        var masterTable = "FRM164";
        var d1Table = "FRM164_D1";
        var srv = new FRM164Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform164_FormName", "商標核駁處理單");
        lblAttachTitle.InnerText = PageLangs.Get("eform164_NewCaseAppForm", "新案申請單");
        lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform164_Applicant", "申請人");
        lblNationNameTitle.InnerText = PageLangs.Get("eform164_Country", "國別");
        lblNameTitle.InnerText = PageLangs.Get("eform164_Trademark", "商標名稱");
        lblInventorTitle.InnerText = PageLangs.Get("eform164_TrademarkColor", "商標顏色");
        lblTM_LogoTitle.InnerText = PageLangs.Get("eform164_Trademark_Graphics", "商標圖形");
        lblTM_ProductsTitle.InnerText = PageLangs.Get("eform164_UseProduct", "使用產品");
        lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform164_ApplicationNumber", "申請案號");
        lblOfficalDocNameTitle.InnerText = PageLangs.Get("eform164_Official_opinion_letter", "官方意見書");
        lblAdminMemoTitle.InnerText = PageLangs.Get("eform164_Opinion", "意見");
        lblROCurrencyTitle.InnerText = PageLangs.Get("eform164_Defense_Option_Currency", "答辯選項幣別");
        lblTM_ROTitle.InnerText = PageLangs.Get("eform164_DefenseOptions", "答辯選項");
        rdoReplyOption1.Text = PageLangs.Get("eform164_ReplyOption1", "放棄答辯，本申請案結案");
        rdoReplyOption2.Text = PageLangs.Get("eform164_ReplyOption2", "同意答辯");
        rdoReplyOption3.Text = PageLangs.Get("eform164_ReplyOption3", "由事務所提供進一步意見");

        lblTM_ApplyEmpName.XDataBind = lblTM_ApplyEmpName.GetBPMBindingString(masterTable);
        lblTM_ApplyCaseNo.XDataBind = lblTM_ApplyCaseNo.GetBPMBindingString(masterTable);
        uctTM_AdminMemo.XDataBind = uctTM_AdminMemo.GetBPMBindingString(masterTable);
        lblTM_ROCurrency.XDataBind = lblTM_ROCurrency.GetBPMBindingString(masterTable);
        rdoReplyOption1.XDataBind = rdoReplyOption1.GetBPMBindingString(masterTable);
        rdoReplyOption2.XDataBind = rdoReplyOption2.GetBPMBindingString(masterTable);
        rdoReplyOption3.XDataBind = rdoReplyOption3.GetBPMBindingString(masterTable);
        hidTM_ReplyOption.XDataBind = hidTM_ReplyOption.GetBPMBindingString(masterTable);
        hidTM_ApplyEmpno.XDataBind = hidTM_ApplyEmpno.GetBPMBindingString(masterTable);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
        hidAttachFRM163CoCode.XDataBind = hidAttachFRM163CoCode.GetBPMBindingString(masterTable);
        hidTM_OfficalDocName.XDataBind = hidTM_OfficalDocName.GetBPMBindingString(masterTable);
        hidTM_Products.XDataBind= hidTM_Products.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind= hidFormUrl.GetBPMBindingString(masterTable);
        hidFormName.XDataBind= hidFormName.GetBPMBindingString(masterTable);
        hidTM_OfficalDocFileID.XDataBind = hidTM_OfficalDocFileID.GetBPMBindingString(masterTable);
        hidFormUrl.HiddenExpress = string.Format("javascript('FormUrlShow',{0})", hidFormUrl.XDataBind);

        tableD1.SetGridAttr(d1Table);
        txt2TM_ROtotalcost.XDataBind = txt2TM_ROtotalcost.GetBPMBindingString(d1Table);
        txt2TM_ROofficialfee.XDataBind = txt2TM_ROofficialfee.GetBPMBindingString(d1Table);
        txt2TM_ROagentfee.XDataBind = txt2TM_ROagentfee.GetBPMBindingString(d1Table);
        txt2TM_ROofficefee.XDataBind = txt2TM_ROofficefee.GetBPMBindingString(d1Table);
        txt2TM_ROotherfee.XDataBind = txt2TM_ROotherfee.GetBPMBindingString(d1Table);
        hidTM_ROtotalcost.XDataBind = hidTM_ROtotalcost.GetBPMBindingString(d1Table);
        hidTM_ROofficialfee.XDataBind = hidTM_ROofficialfee.GetBPMBindingString(d1Table);
        hidTM_ROagentfee.XDataBind = hidTM_ROagentfee.GetBPMBindingString(d1Table);
        hidTM_ROofficefee.XDataBind = hidTM_ROofficefee.GetBPMBindingString(d1Table);
        hidTM_ROotherfee.XDataBind = hidTM_ROotherfee.GetBPMBindingString(d1Table);
        uctTM_ROother.XDataBind = uctTM_ROother.GetBPMBindingString(d1Table);
        var CoCode = "";
        var FormInstID = "";
        var IPR_ID = "";
        if (formData != null && formData.FRM164.AttachFRM163CoCode != "")
        {
            CoCode = formData.FRM164.AttachFRM163CoCode;
        }
        if (formData != null && formData.FRM164.AttachFRM163 != "")
        {
            FormInstID = formData.FRM164.AttachFRM163;
        }
        if (formData != null && formData.FRM164.IPR_ID != "")
        {
            IPR_ID = formData.FRM164.IPR_ID;
        }
        if (formData != null && formData.FRM164.TM_OfficalDocFileID != "")
        {
            ucFileOfficalDownload.Fileid = formData.FRM164.TM_OfficalDocFileID;
        }
        var DB163 = srv.GetAttach(CoCode, FormInstID);
        if (DB163.Rows.Count > 0)
        {
            var row = DB163.Rows[0];
            hidFormUrl.Text = DB163.Rows[0]["FormUrl"].ToString();
            hidFormName.Text = DB163.Rows[0]["FormName"].ToString();

            lblNationName.Text = DB163.Rows[0]["NationName"].ToString();
            lblName.Text = DB163.Rows[0]["TM_Name"].ToString();
            lblColor.Text = DB163.Rows[0]["TM_Color"].ToString();
            hidTM_Products.Text = DB163.Rows[0]["TM_ProductName"].ToString();

        }
        var Logo163 = srv.GetLogo(CoCode, IPR_ID);
        if (Logo163.Rows.Count > 0)
        {
            ucFileDownload.Fileid= Logo163.Rows[0]["TM_LogoFileID"].ToString();
            if(ucFileDownload.Fileid=="")
            {
                Logodx2.Style["display"] = "block";
                lblLogo.NavigateUrl = "/eForm/Common/getUploadFile.aspx?cocode=" + CoCode + "&Category=TM&IPR_ID=" + IPR_ID + "&FileType=TM_Logo";
                lblLogo.Text = Logo163.Rows[0]["FileName"].ToString();
            }
            else
            {
                Logodx1.Style["display"] = "block";
            }
        }
        lblTM_Products.Express = string.Format("javascript('TMProducts',{0})", hidTM_Products.XDataBind);
        if (GetBPstation().Equals("A"))
        {
            hidReplyOption1.Express = string.Format("javascript('ReplyOptionChange',{0})", rdoReplyOption1.XDataBind);
            hidReplyOption2.Express = string.Format("javascript('ReplyOptionChange',{0})", rdoReplyOption2.XDataBind);
            hidReplyOption3.Express = string.Format("javascript('ReplyOptionChange',{0})", rdoReplyOption3.XDataBind);
        }
        else
        {
            rdoReplyOption1.Enabled = false;
            rdoReplyOption2.Enabled = false;
            rdoReplyOption3.Enabled = false;
        }
        hidBpStation.Value = GetBPstation();

        if (hidBpStation.Value.Equals("B") || hidBpStation.Value.Equals("C"))
        {
            uceFormFileUpload.ReadOnly = false;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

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
    <script src="../../scripts/eForm/eform164.js?20240529"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="mt-4">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblAttachTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <a id="lblAttach" runat="server" target="_blank"/>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyEmpnoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblTM_ApplyEmpName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNationNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblNationName" runat="server"></aspxform:XLabel>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblName" runat="server"></aspxform:XLabel>


                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblInventorTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblColor" runat="server"></aspxform:XLabel>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblTM_LogoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div id="Logodx1"  runat="server" style="display:none" >
                                    <uc3:ucFileDownload ID="ucFileDownload" runat="server"></uc3:ucFileDownload>
                                            </div>
                                     <div id="Logodx2"  runat="server" style="display:none" >
                                     <aspxform:XHyperLink ID="lblLogo" runat="server" href="" Target="_blank"></aspxform:XHyperLink>
                                         </div>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblTM_ProductsTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                   <aspxform:XLabel ID="lblTM_Products" runat="server" CssClass="w-100 text-start ml-1 mt-1 text-break"></aspxform:XLabel>
                                     <div class="d-none">
                                            <aspxform:XTextBox ID="hidTM_Products" runat="server" TextMode="MultiLine"></aspxform:XTextBox>
                                        </div>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyCaseNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblTM_ApplyCaseNo" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblOfficalDocNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucFileDownload ID="ucFileOfficalDownload" runat="server"></uc3:ucFileDownload>
                                    <aspxform:XTextBox ID="hidTM_OfficalDocName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblAdminMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="uctTM_AdminMemo" runat="server" />  
                                   

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblROCurrencyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblTM_ROCurrency" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <!------------明細UI---------------------->
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span id="PT_ROStar" runat="server" class="font-red">*</span>
                                    <label id="lblTM_ROTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <table id="tableD1" runat="server" class="table table-bordered">
                                        <thead>
                                            <tr class="text-center table-secondary d-none">

                                                <td class="TBborder align-middle col-4">
                                                    <aspxform:XLabel ID="lblDescName" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td class="TBborder align-middle col-8">
                                                    <aspxform:XLabel ID="lblType" runat="server"></aspxform:XLabel>
                                                </td>


                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr class="bg-white text-center">

                                                <td class="text-center align-middle col-2 bg-LYellow">
                                                    <label name="lblTM_RONOTitle"></label>
                                                </td>
                                                <td class="col-6 bg-min-gray text-left align-middle" style="padding: 0px;">
                                                    <table>
                                                        <tbody>
                                                            <tr class="bg-white text-center">


                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROtotalcostTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2TM_ROtotalcost" name="ROtotalcost" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidTM_ROtotalcost" name="TM_ROtotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2TM_ROofficialfee" name="ROofficialfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidTM_ROofficialfee" name="TM_ROofficialfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2TM_ROagentfee" name="ROagentfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidTM_ROagentfee" name="TM_ROagentfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2TM_ROofficefee" name="ROofficefee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidTM_ROofficefee" name="TM_ROofficefee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2TM_ROotherfee" name="ROotherfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidTM_ROotherfee" name="TM_ROotherfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblTM_ROotherTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <uc3:ucHtmlText ID="uctTM_ROother" runat="server" />

                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>

                                                </td>

                                            </tr>
                                            <tr class="bg-white">
                                                <td colspan="2">
                                                    <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption1" runat="server" />
                                                    </span>&nbsp;
                                                       
                                                    <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption2" runat="server" />
                                                    </span>&nbsp;
                                                       
                                                    <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption3" runat="server" />
                                                    </span>
                                                    <aspxform:XTextBox ID="hidReplyOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="hidReplyOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="hidReplyOption3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                    <aspxform:XTextBox ID="hidTM_ReplyOption" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                </td>

                                            </tr>

                                        </tbody>
                                    </table>

                                </td>
                            </tr>

                        </table>


                    </div>
                     <aspxform:XTextBox ID="hidTM_OfficalDocFileID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidTM_ApplyEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM163CoCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <input type="hidden" id="hidBpStation" runat="server" />
                    <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>




                    <div class="mt-4">

                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();

        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件  
            if (data.success === false) return false;
            if (agent.StepName.split('-')[0] === 'FINISH') {
                return FinishHandle(TOPCO.tempData);
            }
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
            };
        TOPCO.FnAttachmentsReady = function () {
            var bpStation = $("#hidBpStation").val();

            if (bpStation == 'C' || bpStation == 'B') {
                TOPCO.showAllAttachDel(false);
            }
        };

            validateMsg = {
                RONO1Value: '<%= PageLangs.Get("eform164_ReplyOption1","放棄答辯，本申請案結案") %>',
                RONO2Value: '<%= PageLangs.Get("eform164_ReplyOption2","同意答辯") %>',
                RONO3Value: '<%= PageLangs.Get("eform164_ReplyOption3","由事務所提供進一步意見") %>',
                ROtotalcostValue: '<%= PageLangs.Get("eform164_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform164_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform164_Dollar","元") %>',
                ROofficialfeeValue: '<%= PageLangs.Get("eform164_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ROagentfeeValue: '<%= PageLangs.Get("eform164_Agentfee","代理人費用") %>',
                ROofficefeeValue: '<%= PageLangs.Get("eform164_Officefee","事務所費用") %>',
                ROotherfeeValue: '<%= PageLangs.Get("eform164_Otherfee","其他費用") %>',
                ROotherValue: '<%= PageLangs.Get("eform164_Other","其他說明") %>',
            NoSelectValue: '<%= PageLangs.Get("eform164_validate_NoReplyOptionValue","答辯選項未選擇！") %>',
        };
        </script>
    </form>
</body>
</html>
