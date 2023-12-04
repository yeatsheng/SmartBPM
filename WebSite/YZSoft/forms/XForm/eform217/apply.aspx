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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM217";
        var srv = new FRM217Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_217", "訪客登記表");
        Title = formName;
        uceFormHeader.FormName = formName;

        var formData = GetFormData<Form217Data>();
        dtpScheduledDate.XDataBind = dtpScheduledDate.GetBPMBindingString(masterTable);
        txtScheduledTime.XDataBind = txtScheduledTime.GetBPMBindingString(masterTable);
        txtVisitorCompany.XDataBind = txtVisitorCompany.GetBPMBindingString(masterTable);
        txtVisitorName.XDataBind = txtVisitorName.GetBPMBindingString(masterTable);
        
        dtpArrivalDate.XDataBind = dtpArrivalDate.GetBPMBindingString(masterTable);
        txtArrivalTime.XDataBind = txtArrivalTime.GetBPMBindingString(masterTable);
        dtpLeaveDate.XDataBind = dtpLeaveDate.GetBPMBindingString(masterTable);
        txtLeaveTime.XDataBind = txtLeaveTime.GetBPMBindingString(masterTable);
        txtVisitorCount.XDataBind = txtVisitorCount.GetBPMBindingString(masterTable);
        txtVisitorID.XDataBind = txtVisitorID.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
        atcInterviewee.XDataBindText = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeName");
        atcInterviewee.XDataBindValue = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeID");
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });




        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM217Service srv)
    {
        atcInterviewee.DataSource = srv.GetInterviewee();
        atcInterviewee.DataBind();

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_217", "訪客登記表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform217.js?202312040001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    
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
                            <aspxform:XDateTimePicker ID="dtpScheduledDate" BorderWidth=1 BorderColor=#DCDCDC runat=server ></aspxform:XDateTimePicker>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_ArrivalTime1", "預定到訪時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtScheduledTime" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>(HH:MM)
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_VisitorCompany", "訪客公司名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitorCompany" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm217_VisitorName", "訪客姓名")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitorName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_VisitorCount", "訪客人數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitorCount" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm217_Interviewee", "受訪者資料")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcInterviewee" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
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
                            <aspxform:XDateTimePicker ID="dtpArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XDateTimePicker>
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
                            <%=PageLangs.Get("EForm217_remark", "備註說明")%>
                        </div>
                    <div class="row TBborder">
                       <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>


                        </div>

                    <div class="mt-4">
                        <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                         <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>                    
                        <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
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
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            TOPCO.lockRejectForm();//退件後會將所有欄位(BPM控件)設定為唯讀

        });
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform217_titleFolioText", "訪客登記表")%>',
            
        };
        //必填欄位
        validateMsg = {

            txtVisitorNameValue: '<%= PageLangs.Get("eform217_VisitorNameValue","訪客姓名必填") %>',
                atcIntervieweeIDValue: '<%= PageLangs.Get("eform217_IntervieweeIDValue","受訪者必填") %>',
                dtpArrivalTimeValue: '<%= PageLangs.Get("eform217_ArrivalTimeValue","到訪時間必填") %>',
                dtpLeaveTimeValue: '<%= PageLangs.Get("eform217_LeaveTimeValue","離開時間必填") %>',
            txtVisitorIDValue: '<%= PageLangs.Get("eform217_VisitorIDValueValue","來賓證號必填") %>',
            };

    </script>

</body>
</html>