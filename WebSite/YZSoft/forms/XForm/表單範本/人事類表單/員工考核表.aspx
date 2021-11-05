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
        <link href="~/yzsoft/forms/style/css/ldc.css?v=221121124132131066" rel="stylesheet" />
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
        <table width="800" align="center" class="ldc-tit" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center">
                        <font size="6"><strong>員工考核表</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="164" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" ForeColor="Red" width="157px" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" XDataBind="BPMTem:EMPT_EmployeeTest_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="130" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" XDataBind="BPMTem:EMPT_EmployeeTest_M.Date" Width="144px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●員工資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="85" height="30" class="ldc-label">
                        姓&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;名</td>
                    <td width="171">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="80" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="171">
                        <aspxform:XTextBox id="XTextBox22" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="80" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="171">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label">
                        考核時間</td>
                    <td class="ldc-input-date-1" colspan="5">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:EMPT_EmployeeTest_M.StartDate" Width="110px" Height="25px"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="至"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:EMPT_EmployeeTest_M.EndDate" Width="110px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="11">
                        <font size="4">●職業素養(55) 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="300" height="25" class="ldc-label-1">
                        考核項目</td>
                    <td width="2">
                    </td>
                    <td width="50" class="ldc-label-1">
                        標準分</td>
                    <td width="2">
                    </td>
                    <td width="50" class="ldc-label-1">
                        自評</td>
                    <td width="2">
                    </td>
                    <td width="50" class="ldc-label-1">
                        初核</td>
                    <td width="2">
                    </td>
                    <td width="50" class="ldc-label-1">
                        複核</td>
                    <td width="2">
                    </td>
                    <td width="300" class="ldc-label-1">
                        備註</td>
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
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label-l">
                        品德修養、禮貌禮儀、個人儀容儀表</td>
                    <td>
                    </td>
                    <td align="right">
                        <div align="center">
                            <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.GroomingSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.GroomingFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <font color="#6bb6ae">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.GroomingSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </font></td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox38" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.GroomingMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        有團隊合作意識,能以集體利益為重</td>
                    <td>
                    </td>
                    <td class="ldc-input-date-1">
                        <div align="center">
                            <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.TeamSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.TeamFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.TeamSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox39" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.TeamMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        溝通能力及親和力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CommunicationSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CommunicationFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CommunicationSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox40" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CommunicationMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        學習、團結能力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel5" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.LearnSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.LearnFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.LearnSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox41" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.LearnMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        主動發現問題、解決問題的態度及能力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel6" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SolveProblemSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SolveProblemFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SolveProblemSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox42" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SolveProblemMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3" class="ldc-label">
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
                    <td height="30" class="ldc-label-l">
                        責任心、執行力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel7" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ResponsibilitySelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox20" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ResponsibilityFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox21" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ResponsibilitySecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox43" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ResponsibilityMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        靈活性</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel8" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox23" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FlexibilitySelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox24" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FlexibilityFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox25" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FlexibilitySecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox44" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FlexibilityMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        創造性及潛力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel9" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox26" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CreatSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox27" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CreatFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox28" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CreatSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox45" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CreatMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        良好組織能力和協調管理能力</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel10" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox29" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ManageSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox30" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ManageFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox31" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ManageSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox46" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ManageMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        遵守法律規範以及公司規章制度</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel11" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox32" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ComplySelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox33" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ComplyFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox34" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ComplySecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox47" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ComplyMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        職業操守</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel12" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox35" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EthicsSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox36" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EthicsFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox37" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EthicsSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox48" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EthicsMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="50" class="ldc-tit" colspan="11">
                        <font size="4">●工作態度(45) 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="300" height="19" class="ldc-label-1">
                        考核項目</td>
                    <td width="1">
                    </td>
                    <td width="50" class="ldc-label-1">
                        標準分</td>
                    <td width="1">
                    </td>
                    <td width="50" class="ldc-label-1">
                        自評</td>
                    <td width="1">
                    </td>
                    <td width="50" class="ldc-label-1">
                        初核</td>
                    <td width="1">
                    </td>
                    <td width="50" class="ldc-label-1">
                        複核</td>
                    <td width="1">
                    </td>
                    <td width="300" class="ldc-label-1">
                        備註</td>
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
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label-l">
                        出勤狀況</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel13" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox49" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.AttendanceSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox50" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.AttendanceFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <font color="#6bb6ae">
                        <aspxform:XTextBox id="XTextBox51" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.AttendanceSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </font></td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox76" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.AttendanceMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        完成工作的持續性與責任性</td>
                    <td>
                    </td>
                    <td class="ldc-input-date-1">
                        <div align="center">
                            <aspxform:XLabel id="XLabel14" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox52" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FinishedJobSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox53" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FinishedJobFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox54" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FinishedJobSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox77" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FinishedJobMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        對待工作熱程度</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel15" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox55" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EnthusiasmSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox56" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EnthusiasmFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox57" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EnthusiasmSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox78" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.EnthusiasmMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        能主動完成工作任務</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel16" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox58" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.InitiativeSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox59" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.InitiativeFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox60" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.InitiativeSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox79" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.InitiativeMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        尋求更好的方法來完成工作</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel17" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox61" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.BetterWaySelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox62" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.BetterWayFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox63" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.BetterWaySecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox80" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.BetterWayMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3" class="ldc-label">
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
                    <td height="30" class="ldc-label-l">
                        與同事、主管的合作狀況</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel18" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox64" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CooperationSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox65" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CooperationFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox66" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CooperationSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox81" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.CooperationMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        努力減少時間、物質上的損失</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel19" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox67" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ReduceTimeSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox68" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ReduceTimeFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox69" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ReduceTimeSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox82" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ReduceTimeMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        提出改進工作的建議情況</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel20" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox70" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ImproveSelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox71" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ImproveFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox72" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ImproveSecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox83" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.ImproveMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label-l">
                        遵守工作規範,安全作業</td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XLabel id="XLabel21" runat="server" ForeColor="#6BB6AE" text="5"></aspxform:XLabel>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox73" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SafetySelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox74" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SafetyFirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox75" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SafetySecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox84" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SafetyMemo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="5">
                        <font size="4">●評核總計 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="118" height="26" class="ldc-label">
                        自評</td>
                    <td width="120">
                    </td>
                    <td width="118" class="ldc-label">
                        初核</td>
                    <td width="120">
                    </td>
                    <td width="118" class="ldc-label">
                        複核</td>
                </tr>
                <tr>
                    <td height="24">
                        <aspxform:XTextBox id="XTextBox88" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SelfScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox85" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.FirstScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox86" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:EMPT_EmployeeTest_M.SecondScore" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" align="left" class="ldc-tit">
                        <font size="4">● 簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
