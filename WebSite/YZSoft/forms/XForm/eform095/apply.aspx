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
     var masterTable = "FRM095";
       

        uceFormHeader.FormName = PageLangs.Get("eform095_FormName", "日報及週報提前撰寫/日報遞延申請表");
        lblApplyTypeTitle.Text = PageLangs.Get("eform095_ApplyType", "申請類型");
        rdoApplyType1.Text = PageLangs.Get("eform095_ApplyType1", "提前");
        rdoApplyType2.Text = PageLangs.Get("eform095_ApplyType2", "遞延");
        lblReportClassTitle.Text = PageLangs.Get("eform095_ReportClass", "申請種類");
        rdoReportClass2.Text = PageLangs.Get("eform095_ReportClass2", "日報");
        rdoReportClass1.Text = PageLangs.Get("eform095_ReportClass1", "週報");

        lblWriteDateTitle.Text = PageLangs.Get("eform095_WriteDate", "提前填寫日期");
        lblWriteDateNote.Text=PageLangs.Get("eform095_WriteDateNote", "注意：日週報於『提前填寫日期』當天凌晨開放填寫。");
        lblWriteDateWeekTitle.Text = PageLangs.Get("eform095_WriteDateWeek", "當週週數");
        lblWriteDateIntervalTitle.Text = PageLangs.Get("eform095_WriteDateInterval", "日期區間");
        lblDeferDateTitle.Text = PageLangs.Get("eform095_DeferDate", "遞延日期");
        lblApplyScriptTitle.Text = PageLangs.Get("eform095_ApplyScrip", "申請事由");

        lblDeferNote1.InnerText = PageLangs.Get("eform005_Desc", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform095_DeferNote2", "1.日報遞延於歸檔後生效。");
        lblDeferNote3.InnerText = PageLangs.Get("eform095_DeferNote3", "2.日報如因與外賓(客戶)應酬無法準時繳交，應事先向權責主管申請遞延繳交，經權責主管核准後，於事件結束後之次一日繳交。");
        
        txtApplyType.XDataBind = txtApplyType.GetBPMBindingString(masterTable);
        txtApplyTypeName.XDataBind = txtApplyTypeName.GetBPMBindingString(masterTable);
        rdoApplyType1.XDataBind = rdoApplyType1.GetBPMBindingString(masterTable);
        rdoApplyType2.XDataBind = rdoApplyType2.GetBPMBindingString(masterTable);
        txtReportClass.XDataBind = txtReportClass.GetBPMBindingString(masterTable);
        txtReportClassName.XDataBind = txtReportClassName.GetBPMBindingString(masterTable);
        rdoReportClass1.XDataBind = rdoReportClass1.GetBPMBindingString(masterTable);
        rdoReportClass2.XDataBind = rdoReportClass2.GetBPMBindingString(masterTable);

        dtpWriteDate.XDataBind = dtpWriteDate.GetBPMBindingString(masterTable);
        txtWriteDateWeek.XDataBind = txtWriteDateWeek.GetBPMBindingString(masterTable);
        txtWriteDateInterval.XDataBind = txtWriteDateInterval.GetBPMBindingString(masterTable);
        dtpDeferDateS.XDataBind = dtpDeferDateS.GetBPMBindingString(masterTable);
        dtpDeferDateE.XDataBind = dtpDeferDateE.GetBPMBindingString(masterTable);
        txtApplyScript.XDataBind = txtApplyScript.GetBPMBindingString(masterTable);

        txtApplyType1.Express = string.Format("javascript('ApplyTypeChange',{0})", rdoApplyType1.XDataBind);
        txtApplyType2.Express = string.Format("javascript('ApplyTypeChange',{0})", rdoApplyType2.XDataBind);
        txtReportClass1.Express = string.Format("javascript('ReportClassChange',{0})", rdoReportClass1.XDataBind);
        txtReportClass2.Express = string.Format("javascript('ReportClassChange',{0})", rdoReportClass2.XDataBind);

        dtpWriteDate.HiddenExpress = string.Format("javascript('WriteDateChange',{0})", dtpWriteDate.XDataBind);
         hidBpStation.Value = GetBPstation();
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
    <script src="../../scripts/eForm/eform095.js?22122321221102"></script>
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
                     <br />
                 
                    <div class="mt=4">
                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                   <span class="datepicker-toggle">
                                    <aspxform:XRadioButton ID="rdoApplyType1" runat="server" />
                                       </span>&nbsp;
                                    <span class="datepicker-toggle">
                                    <aspxform:XRadioButton ID="rdoApplyType2" runat="server" />
                                       </span>
                                     <aspxform:XTextBox ID="txtApplyType1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="txtApplyType2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    
                                    <aspxform:XTextBox ID="txtApplyTypeName" runat="server" HiddenInput="true" CssClass="d-none" ></aspxform:XTextBox>
                                       
                                    <aspxform:XTextBox ID="txtApplyType" runat="server" HiddenInput="true" CssClass="d-none" ></aspxform:XTextBox>
        
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblReportClassTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                   <span class="datepicker-toggle">
                                    <aspxform:XRadioButton ID="rdoReportClass2" runat="server" />
                                       </span>&nbsp;
                                    <span class="datepicker-toggle" id="ReportClass2">
                                    <aspxform:XRadioButton ID="rdoReportClass1" runat="server" />
                                       </span>
                                     <aspxform:XTextBox ID="txtReportClass1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="txtReportClass2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    
                                    <aspxform:XTextBox ID="txtReportClass" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                       
                                    <aspxform:XTextBox ID="txtReportClassName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
        
                                </td>
                            </tr>
                             <tr class="bg-white text-center" id="WriteDate">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblWriteDateTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                                                                                            
                                    <aspxform:XDateTimePicker ID="dtpWriteDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  /><br />
                                                                            
                                  <aspxform:XLabel ID="lblWriteDateNote" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                          
                                </td>
                            </tr>
                             <tr class="bg-white text-center" id="WriteDateWeek">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <aspxform:XLabel ID="lblWriteDateWeekTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblWriteDateWeek" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtWriteDateWeek" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </td>
                            </tr>
                             <tr class="bg-white text-center" id="WriteDateInterval">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    
                                    <aspxform:XLabel ID="lblWriteDateIntervalTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblWriteDateInterval" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtWriteDateInterval" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                </td>
                            </tr>
                             <tr class="bg-white text-center" id="DeferDate">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblDeferDateTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                                                                                            
                                    <aspxform:XDateTimePicker ID="dtpDeferDateS" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                    <aspxform:XLabel ID="lblDeferDateNote" runat="server">~</aspxform:XLabel>
                                    <aspxform:XDateTimePicker ID="dtpDeferDateE" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />                                  
                                    <aspxform:XLabel ID="lblDeferDate" runat="server"></aspxform:XLabel>
                                          
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblApplyScriptTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XTextBox ID="txtApplyScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                </td>
                            </tr>
                         </table>
                    </div>
                     <input type="hidden" id="hidBpStation" runat="server">
                     <br />
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <div id="Note" style="display:none">
                     <h2 class="SubTitle" id="lblDeferNote1" runat="server"/>
                    <p class="ListText font-red" id="lblDeferNote2" runat="server"/>
                    <p class="ListText font-red" id="lblDeferNote3" runat="server"/>
                    </div>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>

                   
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

            if ($("#dtpDeferDateS input").val() == "" || $("#dtpDeferDateE input").val()=="") {
                var now = new Date();
                var Today = formatInputDate(now);
                $("#dtpDeferDateS input").val(Today);
                $("#dtpDeferDateE input").val(Today);
            }
           
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoApplyTypeValue: '<%= PageLangs.Get("eform095_validate_NoApplyTypeValue","申請類型為必填！") %>',
                NoReportClassValue: '<%= PageLangs.Get("eform021_validate_ddlDocNo","申請種類為必填！") %>',
                NoWriteDateValue: '<%= PageLangs.Get("eform095_validate_NoWriteDateValue","提前填寫日期為必填！") %>',
                NoDeferDateValue: '<%= PageLangs.Get("eform095_validate_NoDeferDateValue","遞延日期為必填！") %>',
                NoApplyScriptValue: '<%= PageLangs.Get("eform095_validate_NoApplyScriptValue","申請事由為必填！") %>',
                EarlyWriteDateValue: '<%= PageLangs.Get("eform095_validate_EarlyWriteDateValue","提前撰寫日期不可小於今天，請重新選擇！") %>',
                EarlyDeferDateValue: '<%= PageLangs.Get("eform095_validate_EarlyDeferDateValue","日報遞延需事先申請！") %>',
                GreaterDeferESDateValue: '<%= PageLangs.Get("eform095_validate_GreaterDeferESDateValue","截止日要大於起始日！") %>',
            };
        </script>
    </form>
</body>
</html>
