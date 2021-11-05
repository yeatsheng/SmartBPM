<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
           <link href="~/yzsoft/forms/style/css/ldc.css?v=21431011111066" rel="stylesheet" />
    <style>
       form {FONT-FAMILY: '微軟正黑體',Arial !important;}
     TEXTAREA {FONT-SIZE:12px;resize:none;}
    .SignTraceDefault{ background-color:white !important; border: 0.5px #aaa solid !important;border-spacing: 0px !important;border-collapse: collapse !important; }
    .SignTraceDefault td{border: 0.25px #aaa solid !important;padding: 5px !important; text-align:center !important; }
    .SignTraceDefault .HeaderRow{background-color:#6BB6AE !important; color: white !important;}
    .SignTraceDefault .DataRow{background-color:white !important;}
    .SignTraceDefault .DataRow Running{background-color:white !important;}
    .disableCls{background-color:#f0f0f0 !important}
    .DisableCss{background-color:rgba(240, 240, 240, 1) !important; border-radius:5px;color:black}
    .DisableCss input[type="text"]{background-color:rgba(240, 240, 240, 1);color:black}
    .DisableCss textarea{background-color:rgba(240, 240, 240, 1);color:black}
    .DisableCss select{background-color:rgba(240, 240, 240, 1);color:black}
    .DisableRadioCss{color:black}
    .timerCss input[type="text"]{background-color:white !important;color:black;opacity:1}
    
    .Button{text-indent: 0px;text-shadow: none;FONT-FAMILY: '微軟正黑體',Arial !important;font-weight: 400;font-size: 14px;border-radius:5px;padding:0px 7px;cursor:pointer;}
    .formLink {color: White;background-color: #007bff;border-width: 0px;height: 30px;width: 100px;}
    .formLink .yz-xform-field-wrap {background-color:#007bff}
    .formLink a {color:White;text-align:center;}
    .modified input[type="text"]{color:red}
    .modified textarea{color:red}
    .modified select{color:red}
    .modified {color:red}
    </style>
</head>
<body>
    <form runat="server" autocomplete="off">
        <!-- Insert content here -->
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <strong><font size="6">新進人員試用期滿考核表</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="783" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="79" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="157" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SN" BackColor="#E1DCD9" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="144px" ForeColor="Red" BorderStyle="None">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="101">
                    </td>
                    <td width="101" class="ldc-input-date">
                    </td>
                    <td width="99">
                    </td>
                    <td width="79" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="149" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Date" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" Width="150px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">● 新進人員資料 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="91" height="28" class="ldc-label">
                        姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 名</td>
                    <td width="131">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="131" class="ldc-label">
                        應徵部門</td>
                    <td width="132">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Department" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="134" class="ldc-label">
                        應徵職稱</td>
                    <td width="138">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Job" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="137px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        出&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 日</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker5" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Birth" BorderColor="#DCDCDC" BorderWidth="1" BorderStyle="None"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        婚&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 姻</td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Marriage" ForeColor="#6BB6AE" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>已婚</asp:ListItem>
                            <asp:ListItem>未婚</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        薪&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 資</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Salary" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="110px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel24" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        學&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 校</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.School" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="253px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        科&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 系</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SchoolDepartment" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="265px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        到職日期</td>
                    <td class="ldc-input-date-1" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.EmploymentDate" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" Width="162px"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td class="ldc-input-date" colspan="2">
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        試用期間</td>
                    <td class="ldc-input-date-1" colspan="5">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.TryStartDate" BorderColor="#DCDCDC" BorderWidth="1" BorderStyle="None"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="~"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.TryEndDate" BorderColor="#DCDCDC" BorderWidth="1" BorderStyle="None"></aspxform:XDateTimePicker>
                        &nbsp;&nbsp;&nbsp; 
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="共"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SumMonth" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="83px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="個月"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="42" class="ldc-label" rowspan="4">
                        出勤狀況</td>
                    <td height="18">
                        <aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="遲到"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.LateDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel14" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel17" runat="server" ForeColor="#6BB6AE" text="早退"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.LeaveEarlyDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel13" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel18" runat="server" ForeColor="#6BB6AE" text="事假"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.PersonalLeaveDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel12" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel20" runat="server" ForeColor="#6BB6AE" text="病假"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox21" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SickLeaveDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel11" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel22" runat="server" ForeColor="#6BB6AE" text="曠職"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox23" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.AbsenteeismDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel10" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="24">
                        <aspxform:XLabel id="XLabel15" runat="server" ForeColor="#6BB6AE" text="大功"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.BigCreditTimes" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel5" runat="server" ForeColor="#6BB6AE" text="次"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel16" runat="server" ForeColor="#6BB6AE" text="小功"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SmallCreditTimes" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel6" runat="server" ForeColor="#6BB6AE" text="次"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel19" runat="server" ForeColor="#6BB6AE" text="嘉獎"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox20" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.AwardsTimes" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel7" runat="server" ForeColor="#6BB6AE" text="次"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel21" runat="server" ForeColor="#6BB6AE" text="小過"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox22" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.SmallFaultTimes" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel8" runat="server" ForeColor="#6BB6AE" text="次"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel23" runat="server" ForeColor="#6BB6AE" text="申誡"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox24" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.AdmonishTimes" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="50px" BorderStyle="None" CssClass="ldc-input-normal input-1" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel9" runat="server" ForeColor="#6BB6AE" text="次"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="3">
                        <font size="4">●考核資訊 
                        <hr />
                        <font size="5"></font></font></td>
                </tr>
                <tr>
                    <td width="94" height="30" class="ldc-label-1">
                        項目</td>
                    <td width="2">
                    </td>
                    <td width="671" align="left" class="ldc-label-1">
                        項目說明</td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        專業知識</td>
                    <td width="2">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.KnowledgeScore" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal input-1"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        績效表現</td>
                    <td width="2">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.PerformanceScore" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal input-1"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        敬業精神</td>
                    <td width="2">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.ProfessionalismScore" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal input-1"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        個性操守</td>
                    <td width="2">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.PersonalityScore" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal input-1"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●考核結果 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="96" height="30" class="ldc-label">
                        結論</td>
                    <td align="left" colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.ConclusionScore" ForeColor="#6BB6AE" Width="442px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>可正式任用</asp:ListItem>
                            <asp:ListItem>延長試用</asp:ListItem>
                            <asp:ListItem>不適用，不予任用</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="138" class="ldc-input-date">
                    </td>
                    <td width="180">
                    </td>
                    <td width="348">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        評語</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:EMP_NewEmployee_M.Comments" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" height="48" class="ldc-tit">
                        <font size="4">●簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
