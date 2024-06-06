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
        var formData = GetFormData<Form167Data>();
        var masterTable = "FRM167";
        var d1Table = "FRM167_D1";
        var srv = new FRM167Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform167_FormName", "專利維護用印單");
        lblPrintTypeTitle.InnerText = PageLangs.Get("eform167_TypePrinting", "用印種類");
        lblPrintType.Text = PageLangs.Get("eform167_LoginSeal", "登錄印鑑");
        lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform167_ApplicationNumber", "申請案號");
        lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform167_Applicant", "申請人");
        lblNationNameTitle.InnerText = PageLangs.Get("eform167_Country", "國別");
        lblNameTitle.InnerText = PageLangs.Get("eform167_Patentname", "專利名稱");
        lblInventorTitle.InnerText = PageLangs.Get("eform167_Inventor", "發明人");
        lblOwnerTitle.InnerText = PageLangs.Get("eform167_Owner", "所有權人");
        lblMaintenYearTitle.InnerText = PageLangs.Get("eform167_MaintenYear", "維護年度");
        lblManualNameTitle.InnerText = PageLangs.Get("eform167_Patent_Specification", "專利說明書");
        lblRegisterNoTitle.InnerText = PageLangs.Get("eform167_RegisterNo", "註冊案號");
        lblMemoTitle.InnerText = PageLangs.Get("eform167_Opinion", "意見");
        lblReplyCurrencyTitle.InnerText = PageLangs.Get("eform167_Mainten_Option_Currency", "維護選項幣別");
        lblPT_ReplyTitle.InnerText = PageLangs.Get("eform167_MaintenOptions", "維護選項");
        rdoReplyOption1.Text = PageLangs.Get("eform167_ReplyOption1", "放棄維護");
        rdoReplyOption2.Text = PageLangs.Get("eform167_ReplyOption2", "同意維護");

        lblPT_ApplyEmpName.XDataBind = lblPT_ApplyEmpName.GetBPMBindingString(masterTable);
        lblPT_ApplyCaseNo.XDataBind = lblPT_ApplyCaseNo.GetBPMBindingString(masterTable);
        lblPT_RegisterNo.XDataBind = lblPT_RegisterNo.GetBPMBindingString(masterTable);
        lblPT_ReplyCurrency.XDataBind = lblPT_ReplyCurrency.GetBPMBindingString(masterTable);
        rdoReplyOption1.XDataBind = rdoReplyOption1.GetBPMBindingString(masterTable);
        rdoReplyOption2.XDataBind = rdoReplyOption2.GetBPMBindingString(masterTable);

        hidPT_ReplyOption.XDataBind = hidPT_ReplyOption.GetBPMBindingString(masterTable);
        hidPT_ApplyEmpno.XDataBind = hidPT_ApplyEmpno.GetBPMBindingString(masterTable);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
        hidAttachFRM165CoCode.XDataBind = hidAttachFRM165CoCode.GetBPMBindingString(masterTable);
        uctPT_Memo.XDataBind = uctPT_Memo.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txt2PT_Replytotalcost.XDataBind = txt2PT_Replytotalcost.GetBPMBindingString(d1Table);
        hidPT_Replytotalcost.XDataBind = hidPT_Replytotalcost.GetBPMBindingString(d1Table);

        txt2PT_Replyofficialfee.XDataBind = txt2PT_Replyofficialfee.GetBPMBindingString(d1Table);
        txt2PT_Replyagentfee.XDataBind = txt2PT_Replyagentfee.GetBPMBindingString(d1Table);
        txt2PT_Replyofficefee.XDataBind = txt2PT_Replyofficefee.GetBPMBindingString(d1Table);
        txt2PT_Replyotherfee.XDataBind = txt2PT_Replyotherfee.GetBPMBindingString(d1Table);
        hidPT_Replyofficialfee.XDataBind = hidPT_Replyofficialfee.GetBPMBindingString(d1Table);
        hidPT_Replyagentfee.XDataBind = hidPT_Replyagentfee.GetBPMBindingString(d1Table);
        hidPT_Replyofficefee.XDataBind = hidPT_Replyofficefee.GetBPMBindingString(d1Table);
        hidPT_Replyotherfee.XDataBind = hidPT_Replyotherfee.GetBPMBindingString(d1Table);

        uctPT_Replyother.XDataBind = uctPT_Replyother.GetBPMBindingString(d1Table);
        var CoCode = "";
        var FormInstID = "";
        var IPR_ID = "";
        if (formData != null && formData.FRM167.AttachFRM165CoCode != "")
        {
            CoCode = formData.FRM167.AttachFRM165CoCode;
            hidAttachFRM165CoCode.Text = CoCode;
        }
        if(formData != null && formData.FRM167.AttachFRM165!="")
        {
            FormInstID = formData.FRM167.AttachFRM165;
        }
        if (formData != null && formData.FRM167.IPR_ID != "")
        {
            IPR_ID = formData.FRM167.IPR_ID;
            hidIPR_ID.Text = IPR_ID;
        }
        var DB165 = srv.GetAttach(CoCode, FormInstID);
        if (DB165.Rows.Count > 0)
        {

            lblNationName.Text = DB165.Rows[0]["NationName"].ToString();
            lblName.Text = DB165.Rows[0]["PT_Name"].ToString();
            lblInventor.Text = DB165.Rows[0]["PT_Inventor"].ToString();
            lblOwner.Text = DB165.Rows[0]["PT_Owner"].ToString();
            lblPT_ApplyCaseNo.Text = DB165.Rows[0]["ApplyCaseNo"].ToString();
            lblPT_RegisterNo.Text = DB165.Rows[0]["RegisterNo"].ToString();
            lblMaintenYear.Text = DB165.Rows[0]["PT_MaintainYear"].ToString();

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

        }
        else
        {
            rdoReplyOption1.Enabled = false;
            rdoReplyOption2.Enabled = false;

        }
        hidBpStation.Value = GetBPstation();

        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        hidBpStation.Value = GetBPstation();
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
    <script src="../../scripts/eForm/eform167.js?20240606"></script>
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

                                    <label id="lblPrintTypeTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPrintType" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyCaseNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPT_ApplyCaseNo" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyEmpnoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">                                 
                                      <aspxform:XLabel ID="lblPT_ApplyEmpName" runat="server"></aspxform:XLabel>                                    
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNationNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XLabel ID="lblNationName" runat="server"></aspxform:XLabel>  

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblName" runat="server"></aspxform:XLabel> 
                                   

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblInventorTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblInventor" runat="server"></aspxform:XLabel> 
                                   

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblOwnerTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblOwner" runat="server"></aspxform:XLabel> 

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblMaintenYearTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblMaintenYear" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblManualNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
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
                                    <label id="lblRegisterNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPT_RegisterNo" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                           
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblReplyCurrencyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPT_ReplyCurrency" runat="server"></aspxform:XLabel> 
                                </td>
                            </tr>
                            <!------------明細UI---------------------->
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span id="PT_ROStar"  runat="server" class="font-red">*</span>
                                    <label id="lblPT_ReplyTitle" runat="server" />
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
                                                    <label name="lblPT_ReplyNOTitle"></label>
                                                </td>
                                                <td class="col-6 bg-min-gray text-left align-middle" style="padding: 0px;">
                                                    <table>
                                                        <tbody>
                                                            <tr class="bg-white text-center">


                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplytotalcostTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replytotalcost" name="Replytotalcost" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidPT_Replytotalcost" name="PT_Replytotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplyofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replyofficialfee" name="Replyofficialfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidPT_Replyofficialfee"  name="PT_Replyofficialfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplyagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replyagentfee" name="Replyagentfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hidPT_Replyagentfee" name="PT_Replyagentfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplyofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replyofficefee" name="Replyofficefee" runat="server"  TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_Replyofficefee" name="PT_Replyofficefee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplyotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replyotherfee" name="Replyotherfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_Replyotherfee" name="PT_Replyotherfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplyotherTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                     <uc3:ucHtmlText ID="uctPT_Replyother" runat="server" />   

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
                                                        </span>
                                                      <aspxform:XTextBox ID="hidReplyOption1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                      <aspxform:XTextBox ID="hidReplyOption2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                      <aspxform:XTextBox ID="hidPT_ReplyOption" runat="server" HiddenInput="true" CssClass="d-none" ></aspxform:XTextBox>
                                                 </td>
                                                 
                                             </tr>

                                        </tbody>
                                    </table>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                  
                                    <label id="lblMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <uc3:ucHtmlText ID="uctPT_Memo" runat="server" />      
                                  
                                </td>
                            </tr>
                        </table>


                    </div>
                    <aspxform:XTextBox ID="hidPT_ApplyEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165CoCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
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

            validateMsg = {
                ReplyNO1Value: '<%= PageLangs.Get("eform167_ReplyOption1","放棄維護") %>',
                ReplyNO2Value: '<%= PageLangs.Get("eform167_ReplyOption2","同意維護") %>',

                ReplytotalcostValue: '<%= PageLangs.Get("eform167_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform167_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform167_Dollar","元") %>',
                ReplyofficialfeeValue: '<%= PageLangs.Get("eform167_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ReplyagentfeeValue: '<%= PageLangs.Get("eform167_Agentfee","代理人費用") %>',
                ReplyofficefeeValue: '<%= PageLangs.Get("eform167_Officefee","事務所費用") %>',
                ReplyotherfeeValue: '<%= PageLangs.Get("eform167_Otherfee","其他費用") %>',
                ReplyotherValue: '<%= PageLangs.Get("eform167_Other","其他說明") %>',
                NoSelectValue: '<%= PageLangs.Get("eform167_validate_NoReplyOptionValue","維護選項未選擇！") %>',
          };
        </script>
    </form>
</body>
</html>
