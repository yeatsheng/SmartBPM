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
                var formData = GetFormData<Form167Data>();
                var masterTable = "FRM167";
                var d1Table = "FRM167_D1";
                var srv = new FRM167Service(_dbSrv);
                uceFormHeader.FormName = PageLangs.Get("eform167_FormName", "專利維護用印單");
                lblPrintTypeTitle.InnerText = PageLangs.Get("eform167_11111111111111111111111111111111111111111111m", "用印種類");
                lblPrintType.Text = PageLangs.Get("eform167_11111111111111111111111111111111111111111111m", "登錄印鑑");
                lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform167_ApplicationNumber", "申請案號");
                lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform167_Applicant", "申請人");
                lblNationNameTitle.InnerText = PageLangs.Get("eform167_Country", "國別");
                lblNameTitle.InnerText = PageLangs.Get("eform167_Patentname", "專利名稱");
                lblInventorTitle.InnerText = PageLangs.Get("eform167_Inventor", "發明人");
                lblOwnerTitle.InnerText = PageLangs.Get("eform167_Owner", "所有權人");
                lblMaintenYearTitle.InnerText = PageLangs.Get("eform167_Own11111111111111111111111111111111111111111111er", "維護年度");
                lblManualNameTitle.InnerText = PageLangs.Get("eform167_Patent_Specification", "專利說明書");
                lblRegisterNoTitle.InnerText = PageLangs.Get("eform167_Pa222222222222222222222222222222222222222222ion", "註冊案號");
               
                
                lblMemoTitle.InnerText = PageLangs.Get("eform167_Opinion", "意見");
                lblROCurrencyTitle.InnerText = PageLangs.Get("eform167_Defense_Option_Currency", "維護選項幣別");
                lblPT_ROTitle.InnerText = PageLangs.Get("eform167_DefenseOptions", "維護選項");
                rdoReplyOption1.Text = PageLangs.Get("eform167_ReplyOption1", "放棄維護");
                rdoReplyOption2.Text = PageLangs.Get("eform167_ReplyOption2", "同意維護");

                lblPT_ApplyEmpName.XDataBind = lblPT_ApplyEmpName.GetBPMBindingString(masterTable);
                lblPT_ApplyCaseNo.XDataBind = lblPT_ApplyCaseNo.GetBPMBindingString(masterTable);

             //  lblMaintenYear.XDataBind = lblMaintenYear.GetBPMBindingString(masterTable);

                lblPT_ROCurrency.XDataBind = lblPT_ROCurrency.GetBPMBindingString(masterTable);
                rdoReplyOption1.XDataBind = rdoReplyOption1.GetBPMBindingString(masterTable);
                rdoReplyOption2.XDataBind = rdoReplyOption2.GetBPMBindingString(masterTable);
  //              rdoReplyOption3.XDataBind = rdoReplyOption3.GetBPMBindingString(masterTable);
                hidPT_ReplyOption.XDataBind = hidPT_ReplyOption.GetBPMBindingString(masterTable);
                hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
                hidAttachFRM165CoCode.XDataBind = hidAttachFRM165CoCode.GetBPMBindingString(masterTable);
                uctPT_Memo.XDataBind = uctPT_Memo.GetBPMBindingString(masterTable);

                tableD1.SetGridAttr(d1Table);
                txtPT_ROtotalcost.XDataBind = txtPT_ROtotalcost.GetBPMBindingString(d1Table);
                txtPT_ROofficialfee.XDataBind = txtPT_ROofficialfee.GetBPMBindingString(d1Table);
                txtPT_ROagentfee.XDataBind = txtPT_ROagentfee.GetBPMBindingString(d1Table);
                txtPT_ROofficefee.XDataBind = txtPT_ROofficefee.GetBPMBindingString(d1Table);
                txtPT_ROotherfee.XDataBind = txtPT_ROotherfee.GetBPMBindingString(d1Table);
                uctPT_ROother.XDataBind = uctPT_ROother.GetBPMBindingString(d1Table);
                var CoCode = "";
                var IPR_ID = "";
                if (formData != null && formData.FRM167.AttachFRM165CoCode != "")
                {
                    CoCode = formData.FRM167.AttachFRM165CoCode;
                    hidAttachFRM165CoCode.Text = CoCode;
                }
                if (formData != null && formData.FRM167.IPR_ID != "")
                {
                    IPR_ID = formData.FRM167.IPR_ID;
                    hidIPR_ID.Text = IPR_ID;
                }
                var DBMain = srv.GetMainFile(CoCode, IPR_ID);
                if (DBMain.Rows.Count > 0)
                {

                    lblNationName.Text = DBMain.Rows[0]["NationName"].ToString();
                    lblName.Text = DBMain.Rows[0]["PT_Name"].ToString();
                    lblInventor.Text = DBMain.Rows[0]["PT_Inventor"].ToString();
                    lblOwner.Text = DBMain.Rows[0]["PT_Owner"].ToString();
                    lblPT_ApplyCaseNo.Text = DBMain.Rows[0]["ApplyCaseNo"].ToString();
                    lblRegisterNo.Text = DBMain.Rows[0]["RegisterNo"].ToString();
                    lblMaintenYear.Text = DBMain.Rows[0]["PT_MaintainYear"].ToString();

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
    <script src="../../scripts/eForm/eform167.js?20231110"></script>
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
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblPT_ApplyCaseNo" runat="server"></aspxform:XLabel>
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
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblManualName" runat="server"></aspxform:XLabel> 

                                </td>
                            </tr>

                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblRegisterNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblRegisterNo" runat="server"></aspxform:XLabel>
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
                                    <span class="font-red">*</span>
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
                                                                    <aspxform:XTextBox ID="hidPT_Replytotalcost" name="PT_ROtotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROofficialfee" name="PT_ROofficialfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                   
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROagentfee" name="PT_ROagentfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROofficefee" name="PT_ROofficefee" runat="server"  TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>

                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROotherfee" name="PT_ROotherfee" runat="server" TextAlign="Center" ReadOnly="true"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>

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
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <uc3:ucHtmlText ID="uctPT_Memo" runat="server" />      
                                  
                                </td>
                            </tr>
                        </table>


                    </div>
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
        TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();

            if (bpStation === 'B' || bpStation === 'C') {
                    TOPCO.showAllAttachDel(false);
                }
            };

            validateMsg = {
                RONO1Value: '<%= PageLangs.Get("eform167_ReplyOption1","放棄答辯，本申請案結案") %>',
                RONO2Value: '<%= PageLangs.Get("eform167_ReplyOption2","同意答辯") %>',
                RONO3Value: '<%= PageLangs.Get("eform167_ReplyOption3","由事務所提供進一步意見") %>',
                ROtotalcostValue: '<%= PageLangs.Get("eform167_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform167_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform167_Dollar","元") %>',
                ROofficialfeeValue: '<%= PageLangs.Get("eform167_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ROagentfeeValue: '<%= PageLangs.Get("eform167_Agentfee","代理人費用") %>',
                ROofficefeeValue: '<%= PageLangs.Get("eform167_Officefee","事務所費用") %>',
                ROotherfeeValue: '<%= PageLangs.Get("eform167_Otherfee","其他費用") %>',
                ROotherValue: '<%= PageLangs.Get("eform167_Other","其他說明") %>',
                NoSelectValue: '<%= PageLangs.Get("eform167_validate_NoReplyOptionValue","答辯選項未選擇！") %>',
          };
        </script>
    </form>
</body>
</html>
