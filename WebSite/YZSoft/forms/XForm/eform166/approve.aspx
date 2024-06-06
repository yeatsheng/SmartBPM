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
                var formData = GetFormData<Form166Data>();
                var masterTable = "FRM166";
                var d1Table = "FRM166_D1";
                var srv = new FRM166Service(_dbSrv);
                uceFormHeader.FormName = PageLangs.Get("eform166_FormName", "專利核駁處理單");
                lblAttachTitle.InnerText = PageLangs.Get("eform166_NewCaseAppForm", "新案申請單");
                lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform166_Applicant", "申請人");
                lblNationNameTitle.InnerText = PageLangs.Get("eform166_Country", "國別");
                lblNameTitle.InnerText = PageLangs.Get("eform166_Patentname", "專利名稱");
                lblInventorTitle.InnerText = PageLangs.Get("eform166_Inventor", "發明人");
                lblOwnerTitle.InnerText = PageLangs.Get("eform166_Owner", "所有權人");
                lblManualNameTitle.InnerText = PageLangs.Get("eform166_Patent_Specification", "專利說明書");
                lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform166_ApplicationNumber", "申請案號");
                lblOfficalDocNameTitle.InnerText = PageLangs.Get("eform166_Official_opinion_letter", "官方意見書");
                lblAdminMemoTitle.InnerText = PageLangs.Get("eform166_Opinion", "意見");
                lblROCurrencyTitle.InnerText = PageLangs.Get("eform166_Defense_Option_Currency", "答辯選項幣別");
                lblPT_ROTitle.InnerText = PageLangs.Get("eform166_DefenseOptions", "答辯選項");
                rdoReplyOption1.Text = PageLangs.Get("eform166_ReplyOption1", "放棄答辯，本申請案結案");
                rdoReplyOption2.Text = PageLangs.Get("eform166_ReplyOption2", "同意答辯");
                rdoReplyOption3.Text = PageLangs.Get("eform166_ReplyOption3", "由事務所提供進一步意見");
                lblPT_ApplyEmpName.XDataBind = lblPT_ApplyEmpName.GetBPMBindingString(masterTable);
                lblPT_ApplyCaseNo.XDataBind = lblPT_ApplyCaseNo.GetBPMBindingString(masterTable);
                uctPT_AdminMemo.XDataBind = uctPT_AdminMemo.GetBPMBindingString(masterTable);
                lblPT_ROCurrency.XDataBind = lblPT_ROCurrency.GetBPMBindingString(masterTable);
                rdoReplyOption1.XDataBind = rdoReplyOption1.GetBPMBindingString(masterTable);
                rdoReplyOption2.XDataBind = rdoReplyOption2.GetBPMBindingString(masterTable);
                rdoReplyOption3.XDataBind = rdoReplyOption3.GetBPMBindingString(masterTable);
                hidPT_ReplyOption.XDataBind = hidPT_ReplyOption.GetBPMBindingString(masterTable);
                hidPT_ApplyEmpno.XDataBind = hidPT_ApplyEmpno.GetBPMBindingString(masterTable);
                hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
                hidAttachFRM165CoCode.XDataBind = hidAttachFRM165CoCode.GetBPMBindingString(masterTable);  
                hidPT_OfficalDocName.XDataBind = hidPT_OfficalDocName.GetBPMBindingString(masterTable);
                hidFormUrl.XDataBind= hidFormUrl.GetBPMBindingString(masterTable);
                hidFormName.XDataBind= hidFormName.GetBPMBindingString(masterTable);
                hidFormUrl.HiddenExpress = string.Format("javascript('FormUrlShow',{0})", hidFormUrl.XDataBind);
                hidPT_OfficalDocFileID.XDataBind = hidPT_OfficalDocFileID.GetBPMBindingString(masterTable);

                tableD1.SetGridAttr(d1Table);
                txt2PT_ROtotalcost.XDataBind = txt2PT_ROtotalcost.GetBPMBindingString(d1Table);
                txt2PT_ROofficialfee.XDataBind = txt2PT_ROofficialfee.GetBPMBindingString(d1Table);
                txt2PT_ROagentfee.XDataBind = txt2PT_ROagentfee.GetBPMBindingString(d1Table);
                txt2PT_ROofficefee.XDataBind = txt2PT_ROofficefee.GetBPMBindingString(d1Table);
                txt2PT_ROotherfee.XDataBind = txt2PT_ROotherfee.GetBPMBindingString(d1Table);
                hidPT_ROtotalcost.XDataBind = hidPT_ROtotalcost.GetBPMBindingString(d1Table);
                hidPT_ROofficialfee.XDataBind = hidPT_ROofficialfee.GetBPMBindingString(d1Table);
                hidPT_ROagentfee.XDataBind = hidPT_ROagentfee.GetBPMBindingString(d1Table);
                hidPT_ROofficefee.XDataBind = hidPT_ROofficefee.GetBPMBindingString(d1Table);
                hidPT_ROotherfee.XDataBind = hidPT_ROotherfee.GetBPMBindingString(d1Table);
                uctPT_ROother.XDataBind = uctPT_ROother.GetBPMBindingString(d1Table);
                var CoCode = "";
                var FormInstID = "";
                var IPR_ID = "";
                if (formData != null && formData.FRM166.AttachFRM165CoCode != "")
                {
                    CoCode = formData.FRM166.AttachFRM165CoCode;
                    hidAttachFRM165CoCode.Text = CoCode;
                }
                if (formData != null && formData.FRM166.AttachFRM165 != "")
                {
                    FormInstID = formData.FRM166.AttachFRM165;
                }
                if (formData != null && formData.FRM166.IPR_ID != "")
                {
                    IPR_ID = formData.FRM166.IPR_ID;
                    hidIPR_ID.Text = IPR_ID;
                }
                 if (formData != null && formData.FRM166.PT_OfficalDocFileID != "")
                {
                    ucFileOfficalDownload.Fileid = formData.FRM166.PT_OfficalDocFileID;
                }

                var DB165 = srv.GetAttach(CoCode, FormInstID);
                if (DB165.Rows.Count > 0)
                {
                    var row = DB165.Rows[0];
                    hidFormUrl.Text = DB165.Rows[0]["FormUrl"].ToString();
                    hidFormName.Text = DB165.Rows[0]["FormName"].ToString();


                    lblNationName.Text = DB165.Rows[0]["NationName"].ToString();
                    lblName.Text = DB165.Rows[0]["PT_Name"].ToString();
                    lblInventor.Text = DB165.Rows[0]["PT_Inventor"].ToString();
                    lblOwner.Text = DB165.Rows[0]["PT_Owner"].ToString();
                }
                  var Patent165 = srv.GetPatent(CoCode, IPR_ID);
                     if (Patent165.Rows.Count > 0)
                     {
                         ucFileDownload.Fileid= Patent165.Rows[0]["PT_ManualFileID"].ToString();
                         if(ucFileDownload.Fileid=="")
                         {
                             Patentdx2.Style["display"] = "block";
                             lblPatent.NavigateUrl = "/eForm/Common/getUploadFile.aspx?cocode=" + CoCode + "&Category=PT&IPR_ID=" + IPR_ID + "&FileType=PT_Manual";
                             lblPatent.Text = Patent165.Rows[0]["FileName"].ToString();
                         }
                         else
                         {
                             Patentdx1.Style["display"] = "block";
                         }
                     }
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
    <script src="../../scripts/eForm/eform166.js?20240606"></script>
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
                                      <aspxform:XLabel ID="lblPT_ApplyEmpName" runat="server"></aspxform:XLabel>                                    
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
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblInventor" runat="server"></aspxform:XLabel> 
                                   

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblOwnerTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblOwner" runat="server"></aspxform:XLabel> 

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblManualNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                      <div id="Patentdx1"  runat="server" style="display:none" >
                                        <uc3:ucFileDownload ID="ucFileDownload" runat="server"></uc3:ucFileDownload>
                                            </div>
                                        <div id="Patentdx2"  runat="server" style="display:none" >
                                        <aspxform:XHyperLink ID="lblPatent" runat="server" href="" Target="_blank"></aspxform:XHyperLink>
                                            </div>                                 
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyCaseNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblPT_ApplyCaseNo" runat="server"></aspxform:XLabel>  
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblOfficalDocNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                     <uc3:ucFileDownload ID="ucFileOfficalDownload" runat="server"></uc3:ucFileDownload>
                                     <aspxform:XTextBox ID="hidPT_OfficalDocName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblAdminMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="uctPT_AdminMemo" runat="server" />   
                                    
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblROCurrencyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblPT_ROCurrency" runat="server"></aspxform:XLabel> 
                                </td>
                            </tr>
                            <!------------明細UI---------------------->
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span id="PT_ROStar"  runat="server" class="font-red">*</span>
                                    <label id="lblPT_ROTitle" runat="server" />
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
                                                    <label name="lblPT_RONOTitle"></label>
                                                </td>
                                                <td class="col-6 bg-min-gray text-left align-middle" style="padding: 0px;">
                                                    <table>
                                                        <tbody>
                                                            <tr class="bg-white text-center">


                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROtotalcostTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROtotalcost" name="ROtotalcost" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_ROtotalcost" name="PT_ROtotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROofficialfee" name="ROofficialfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                   <aspxform:XTextBox ID="hidPT_ROofficialfee" name="PT_ROofficialfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROagentfee" name="ROagentfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidPT_ROagentfee" name="PT_ROagentfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROofficefee" name="ROofficefee" runat="server"  TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_ROofficefee" name="PT_ROofficefee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROotherfee" name="ROotherfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_ROotherfee" name="PT_ROotherfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROotherTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                     <uc3:ucHtmlText ID="uctPT_ROother" runat="server" />   

                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>

                                                </td>

                                            </tr>
                                             <tr class="bg-white">
                                                 <td colspan="2">
                                                      <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption1" runat="server"   />
                                                        </span>&nbsp;
                                                        <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption2" runat="server" />
                                                        </span>&nbsp;
                                                        <span class="datepicker-toggle" style="top: 3px;">
                                                        <aspxform:XRadioButton ID="rdoReplyOption3" runat="server"/>
                                                        </span>
                                                      <aspxform:XTextBox ID="hidReplyOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                      <aspxform:XTextBox ID="hidReplyOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                      <aspxform:XTextBox ID="hidReplyOption3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                      <aspxform:XTextBox ID="hidPT_ReplyOption" runat="server" HiddenInput="true" CssClass="d-none" ></aspxform:XTextBox>
                                                 </td>
                                                 
                                             </tr>

                                        </tbody>
                                    </table>

                                </td>
                            </tr>

                        </table>


                    </div>
                     <aspxform:XTextBox ID="hidPT_OfficalDocFileID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidPT_ApplyEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165CoCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <input type="hidden" id="hidBpStation" runat="server"/>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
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
            return approveDoTransaction(data);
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

            if (bpStation === 'B' || bpStation === 'C') {
                    TOPCO.showAllAttachDel(false);
                }
            };

            validateMsg = {
                RONO1Value: '<%= PageLangs.Get("eform166_ReplyOption1","放棄答辯，本申請案結案") %>',
                RONO2Value: '<%= PageLangs.Get("eform166_ReplyOption2","同意答辯") %>',
                RONO3Value: '<%= PageLangs.Get("eform166_ReplyOption3","由事務所提供進一步意見") %>',
                ROtotalcostValue: '<%= PageLangs.Get("eform166_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform166_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform166_Dollar","元") %>',
                ROofficialfeeValue: '<%= PageLangs.Get("eform166_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ROagentfeeValue: '<%= PageLangs.Get("eform166_Agentfee","代理人費用") %>',
                ROofficefeeValue: '<%= PageLangs.Get("eform166_Officefee","事務所費用") %>',
                ROotherfeeValue: '<%= PageLangs.Get("eform166_Otherfee","其他費用") %>',
                ROotherValue: '<%= PageLangs.Get("eform166_Other","其他說明") %>',
                NoSelectValue: '<%= PageLangs.Get("eform166_validate_NoReplyOptionValue","答辯選項未選擇！") %>',
          };
        </script>
    </form>
</body>
</html>
