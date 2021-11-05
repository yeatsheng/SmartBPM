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
    <link href="~/yzsoft/forms/style/css/ldc.css?v=221000322111131066" rel="stylesheet" />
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
                        <strong><font size="6">員工旅遊補助申請單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" align="center" class="ldc-label">
                        申請單號</td>
                    <td width="162" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="135" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="73" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.Name" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.Department" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.Job" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="47" class="ldc-tit" colspan="6">
                        <font size="4">●旅遊資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="99" height="30" class="ldc-label">
                        旅遊類型</td>
                    <td width="152">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.TravelType" ForeColor="#6BB6AE" Width="124px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>國內</asp:ListItem>
                            <asp:ListItem>國外</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="104" class="ldc-label">
                        參加人數</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.JoiningPeople" BorderStyle="None" width="144px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        報名截止</td>
                    <td width="147" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.Deadline" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="100px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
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
                        旅遊日期</td>
                    <td class="ldc-input-date" colspan="5">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.StartDate" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="100px"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="至"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.EndDate" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="100px"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="，共"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.TotalDays" BorderStyle="None" width="50px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="11">
                        <font size="4">●申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="42" height="24" class="ldc-label-1">
                        序號</td>
                    <td width="1">
                    </td>
                    <td width="176" class="ldc-label-1">
                        行程</td>
                    <td width="1">
                    </td>
                    <td width="216" class="ldc-label-1">
                        關係</td>
                    <td width="1">
                    </td>
                    <td width="97" class="ldc-label-1">
                        職業</td>
                    <td width="1">
                    </td>
                    <td width="119" class="ldc-label-1">
                        補助金額</td>
                    <td width="1">
                    </td>
                    <td width="100" class="ldc-label-1">
                        備註(理由)</td>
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
                    <td height="28">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BackColor="White" BorderStyle="None" BorderWidth="1" ForeColor="#6BB6AE" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_Appl_D.Travel" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_Appl_D.Relationship" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_Appl_D.Occupation" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_Appl_D.SubsidyAmount" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_Appl_D.Reason" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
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
                    <td height="18" colspan="11">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="EMP_EmployeeTravSubsidy_Appl_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="56" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="352" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="80" class="ldc-label">
                        小&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 計</td>
                    <td width="158">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:EMP_EmployeeTravSubsidy_M.TotalAmount" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" Express="sum(BPMTem:EMP_EmployeeTravSubsidy_Appl_D.SubsidyAmount)"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" height="50" align="left" class="ldc-tit">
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
