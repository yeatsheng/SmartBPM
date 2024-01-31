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
        var masterTable = "FRM079";

        var cocode = LoginUser.CoCode;
        uceFormHeader.FormName = PageLangs.Get("eform079_FormName" + cocode, PageLangs.Get("eform079_FormName", "返國探親申請表"));
        lblDateTitle.Text= PageLangs.Get("eform079_ScheduledDate", "預定日期")+ "<br />" + PageLangs.Get("eform079_SatSunDate", "(含六日)");
        lblTimeTitle.InnerText= PageLangs.Get("eform079_ScheduledTime", "預定時間");
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform079_To", "至");      
        lblHolidayTitle.InnerText= PageLangs.Get("eform079_Holiday", "國定假日天數");
        lblLeaveDayTitle.InnerText= PageLangs.Get("eform079_LeaveDay", "請假天數");
        lblReasonTitle.InnerText= PageLangs.Get("eform079_Reason", "事由");
        lblLeaveDayNote.InnerText= PageLangs.Get("eform079_DeferNote1", "注意：請另行發起請假卡。");

        dtpSexpectDate.XDataBind = dtpSexpectDate.GetBPMBindingString(masterTable);
        dtpEexpectDate.XDataBind = dtpEexpectDate.GetBPMBindingString(masterTable);
        hidSexpectTime.XDataBind = hidSexpectTime.GetBPMBindingString(masterTable);
        hidEexpectTime.XDataBind = hidEexpectTime.GetBPMBindingString(masterTable);
        txtHoliday.XDataBind = txtHoliday.GetBPMBindingString(masterTable);
        txtLeaveDay.XDataBind = txtLeaveDay.GetBPMBindingString(masterTable);
        txtReason.XDataBind = txtReason.GetBPMBindingString(masterTable);
        txtHoliday.HiddenExpress = string.Format("javascript('txtHolidayIsNaN',{0})", txtHoliday.XDataBind);
        txtLeaveDay.HiddenExpress = string.Format("javascript('txtLeaveDayIsNaN',{0})", txtLeaveDay.XDataBind);
        txt2SexpectTimeH.Items.Add(new ListItem("",""));
        txt2EexpectTimeH.Items.Add(new ListItem("",""));
        txt2SexpectTimeM.Items.Add(new ListItem("",""));
        txt2EexpectTimeM.Items.Add(new ListItem("",""));
        for(int i = 0; i < 24; i++)
        {
            txt2SexpectTimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
            txt2EexpectTimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        }
        for(int i = 0; i < 12; i++)
        {
            txt2SexpectTimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
            txt2EexpectTimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
        }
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
    <script src="../../scripts/eForm/eform079.js?20240131"></script>
     <style>
     .w-10 {
             width: 11.6% !important;
           }
 </style>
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
                    <div class="row TBborder mt-4">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                              <aspxform:XLabel ID="lblDateTitle" runat="server"></aspxform:XLabel>    
                         </div>
                         <div class="col-10 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpSexpectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                             <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpEexpectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                         </div>
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label  ID="lblTimeTitle" runat="server"/>
                            
                         </div>
                         <div class="col-10 ContentB align-middle">

                              <aspxform:XDropDownList ID="txt2SexpectTimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel1" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2SexpectTimeM" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2EexpectTimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel2" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2EexpectTimeM" runat="server" CssClass="w-10"/>

                             <aspxform:XTextBox ID="hidSexpectTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidEexpectTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                         </div>
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label  ID="lblHolidayTitle" runat="server"/>
       
                         </div>
                         <div class="col-10 ContentB">
                             
                          <aspxform:XTextBox ID="txtHoliday" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-15"></aspxform:XTextBox>
                                
                         </div>
                     </div>
                      <div class="row TBborder">
                          <div class="col-2 Title bg-gray">
                              <span class="font-red">*</span>
                              <label  ID="lblLeaveDayTitle" runat="server"/>
       
                          </div>
                          <div class="col-10 ContentB text-left">
                              <div class="w-100">
                                  <aspxform:XTextBox ID="txtLeaveDay" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-15"></aspxform:XTextBox>
                                  <div class="w-100">
                                      <label id="lblLeaveDayNote" class="TableText font-red" runat="server" />

                                  </div>
                              </div>
                          </div>
                      </div>
                        <div class="row TBborder">
                             <div class="col-2 Title bg-gray">
                                 <span class="font-red">*</span>
                                 <label  ID="lblReasonTitle" runat="server"/>
       
                             </div>
                             <div class="col-10 ContentB">
                              <aspxform:XTextBox ID="txtReason" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6" ></aspxform:XTextBox>
                             </div>
                         </div>
                   

                    <div class="mt-4">
                        <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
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
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoDateValue: '<%= PageLangs.Get("eform079_Validate_Date","預定日期為必填！") %>',
                NoTimeValue: '<%= PageLangs.Get("eform079_Validate_Time","預定時間為必填！") %>',
                NoHolidayValue: '<%= PageLangs.Get("eform079_Validate_Holiday","國定假日天數為必填！") %>',
                NoLeaveDayValue: '<%= PageLangs.Get("eform079_Validate_LeaveDay","請假天數為必填！") %>',
                NoReasonValue: '<%= PageLangs.Get("eform079_Validate_Reason","事由為必填！") %>',
                DateLateValue: '<%= PageLangs.Get("eform079_validate_DateLateValue","預定啟程日期不可晚於預定回程日期！") %>',
                TimeLateValue: '<%= PageLangs.Get("eform079_validate_TimeLateValue","預定日期為同一日時，啟程時間不可大於等於回程時間！") %>',
                NanHolidayValue: '<%= PageLangs.Get("eform079_validate_NanHolidayValue","國定假日天數需為數字！") %>',
                NanLeaveDayValue: '<%= PageLangs.Get("eform079_validate_NanLeaveDayValue","請假天數需為數字！") %>',

           };
        </script>
    </form>
</body>
</html>
