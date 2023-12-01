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
        var masterTable = "FRM078";
        var cocode = LoginUser.CoCode;

        uceFormHeader.FormName = PageLangs.Get("eform078_FormName" + cocode, PageLangs.Get("eform078_FormName", "返國述職報告書"));
        lblReportDateTitle.Text = PageLangs.Get("eform078_Period", "期間");
        lblReportScriptTitle1.Text = PageLangs.Get("eform078_Content_description1", "內容說明");
        lblReportScriptTitle2.Text = PageLangs.Get("eform078_Content_description2", "及建議事項");
        lblTo.InnerText = PageLangs.Get("eform078_To", "至");
        lblDeferNote1.InnerText = PageLangs.Get("eform078_DeferNote1", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform078_DeferNote2", "1.返國述職者需於回國後一週內提出此報告書。");
        lblDeferNote3.InnerText = PageLangs.Get("eform078_DeferNote3", "2.返國述職期間仍須依規定按時填寫日報或週報。");

        dtpSreportDate.XDataBind = dtpSreportDate.GetBPMBindingString(masterTable);
        dtpEreportDate.XDataBind = dtpEreportDate.GetBPMBindingString(masterTable);
        txtReportScript.XDataBind = txtReportScript.GetBPMBindingString(masterTable);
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
    <script src="../../scripts/eForm/eform078.js?20231201"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                     <div class="mt-4">
                          <table class="table table-bordered ">
                                 <tr class="bg-white text-center">
                                     <td class="table-secondary TBborder text-center align-middle col-2">
                                         <span class="font-red">*</span>
                                         <aspxform:XLabel ID="lblReportDateTitle" runat="server"></aspxform:XLabel>
                                     </td>
                                     <td class="col-10 TBborder text-left">
                                                                                                            
                                    <aspxform:XDateTimePicker ID="dtpSreportDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                    <label  ID="lblTo" runat="server"/>
                                    <aspxform:XDateTimePicker ID="dtpEreportDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                          
                                </td>

                                 </tr>
                               <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                     <aspxform:XLabel ID="lblReportScriptTitle1" runat="server"></aspxform:XLabel><br />
                                     <aspxform:XLabel ID="lblReportScriptTitle2" runat="server"></aspxform:XLabel>
                                </td>
                                  <td class="col-10 TBborder text-left">
                                   <aspxform:XTextBox ID="txtReportScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                               </td>
                            </tr>

                           </table>

                         </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div>
                            <h2 class="SubTitle" id="lblDeferNote1" runat="server" />
                            <p class="ListText font-red" id="lblDeferNote2" runat="server" />
                            <p class="ListText font-red" id="lblDeferNote3" runat="server" />
                        </div>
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
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            var now = new Date();

            var Today = formatInputDate(now);
            if ($("#dtpSreportDate input").val() == "") {
                $("#dtpSreportDate input").val(Today);
            }     
            if ($("#dtpEreportDate input").val() == "") {
                $("#dtpEreportDate input").val(Today);
            }  
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoDateValue: '<%= PageLangs.Get("eform078_validate_NoDateValue","期間為必填！") %>',
                NoReportScriptValue: '<%= PageLangs.Get("eform078_validate_NoReportScriptValue","內容說明及建議事項為必填！") %>',
                SreportDatelateValue: '<%= PageLangs.Get("eform078_validate_SreportDatelateValue","返國述職啟程日期不可晚於返國述職回程日期!") %>',

            };

        </script>
    </form>
</body>
</html>
