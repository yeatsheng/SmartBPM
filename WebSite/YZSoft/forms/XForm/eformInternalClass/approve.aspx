<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRMInternalClass";
        var srv = new FRMInternalClassService(_dbSrv);
        var formName = PageLangs.Get("EFormName_217", "訪客登記表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hfBpStation.Value = bpStation;

        if (GetBPstation().Equals("D"))
        {
            dtpArrivalDate.Enabled = true;
            txtArrivalTime.Enabled = true;
            dtpLeaveDate.Enabled = true;
            txtLeaveTime.Enabled = true;
            txtVisitorID.Enabled = true;
            txtRemark.Enabled = true;
        }

        var formData = GetFormData<FormInternalClassData>();
        dtpScheduledDate.XDataBind = dtpScheduledDate.GetBPMBindingString(masterTable);
        lblScheduledTime.XDataBind = lblScheduledTime.GetBPMBindingString(masterTable);
        lblVisitorCompany.XDataBind = lblVisitorCompany.GetBPMBindingString(masterTable);
        lblVisitorName.XDataBind = lblVisitorName.GetBPMBindingString(masterTable);

        dtpArrivalDate.XDataBind = dtpArrivalDate.GetBPMBindingString(masterTable);
        txtArrivalTime.XDataBind = txtArrivalTime.GetBPMBindingString(masterTable);
        dtpLeaveDate.XDataBind = dtpLeaveDate.GetBPMBindingString(masterTable);
        txtLeaveTime.XDataBind = txtLeaveTime.GetBPMBindingString(masterTable);
        lblVisitorCount.XDataBind = lblVisitorCount.GetBPMBindingString(masterTable);
        txtVisitorID.XDataBind = txtVisitorID.GetBPMBindingString(masterTable);
        lblIntervieweeName.XDataBind = lblIntervieweeName.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_InternalClass", "內部課程報名表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/InternalClass.js?202509160001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    
                    </br>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EForm217_applicant", "申請人填寫")%>
                        </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_ScheduledDate", "預定到訪日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpScheduledDate" BorderWidth=1 BorderColor=#DCDCDC runat=server Enabled="false"></aspxform:XDateTimePicker>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_ArrivalTime1", "預定到訪時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblScheduledTime" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_VisitorCompany", "訪客公司名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitorCompany" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm217_VisitorName", "訪客姓名")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitorName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_VisitorCount", "訪客人數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitorCount" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_Interviewee", "受訪者資料")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblIntervieweeName" runat="server" Text=""></aspxform:XLabel>
                        </div>
                        
                    </div>
                    
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EForm217_Administration", "行政部門填寫")%>
                        </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_ArrivalTime2", "到訪日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpArrivalDate" BorderWidth=1 BorderColor=#DCDCDC runat="server" Enabled="false"></aspxform:XDateTimePicker>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_LeaveTime2", "到訪時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtArrivalTime" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>(HH:MM)
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_ArrivalTime3", "離開日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpLeaveDate" BorderWidth=1 BorderColor=#DCDCDC runat=server Enabled="false"></aspxform:XDateTimePicker>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_LeaveTime3", "離開時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtLeaveTime" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>(HH:MM)
                        </div>
                    </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_VisitorID", "來賓證號")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitorID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                        </div>
                    </div>
                    <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EForm217_remark", "申請人填寫")%>
                        </div>
                    <div class="row TBborder">
                        <%--<uc3:ucHtmlText ID="uctRemark" runat="server" />--%>
                    <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>

                        </div>

                    

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="true"/>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
                <input type="hidden" id="hfBpStation" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>       
    </form>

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
        });
        TOPCO.FnAfterPost = function (data) {
            //送件提交後事件              
        };
        TOPCO.FnAfterRecedeApply = function (data) {
            //退件給申請人事件  
        };
        TOPCO.FnAfterRecedeOther = function (data) {
            //退件給非申請人事件
        };

        //必填欄位
        validateMsg = {

            txtVisitorNameValue: '<%= PageLangs.Get("eform217_VisitorNameValue","訪客姓名必填") %>',
            atcIntervieweeIDValue: '<%= PageLangs.Get("eform217_IntervieweeIDValue","受訪者必填") %>',

            dtpArrivalDateValue: '<%= PageLangs.Get("eform217_ArrivalDateValue","到訪日期必填") %>',
            txtArrivalTimeValue: '<%= PageLangs.Get("eform217_ArrivalTimeValue1","到訪時間必填") %>',
            dtpLeaveDateValue: '<%= PageLangs.Get("eform217_LeaveDateValue1","離開日期必填") %>',
            txtLeaveTimeValue: '<%= PageLangs.Get("eform217_LeaveTimeValue","離開時間必填") %>',
            errorArrivalTimeValue: '<%= PageLangs.Get("eform217_errorArrivalTimeValue","請填寫正確到訪時間格式(HH:MM)") %>',
            errorLeaveTimeValue: '<%= PageLangs.Get("eform217_errorLeaveTimeValue","請填寫正確離開時間格式(HH:MM)") %>',
        };

    </script>

</body>
</html>