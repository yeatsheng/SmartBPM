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
              <link href="~/yzsoft/forms/style/css/ldc.css?v=221120111131066" rel="stylesheet" />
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
    .yz-xform-grid-opt-cnt{display:none !important;}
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
    <form runat="server" autocomplete="off" >
        <!-- Insert content here -->
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <strong><font size="6">未打卡申請單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="81" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="158" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:NOC_NoClock_M.SN" BorderColor="Gainsboro" BorderWidth="1px" width="158px" ForeColor="Red" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="104" class="ldc-input-date">
                    </td>
                    <td width="102">
                    </td>
                    <td width="81" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="156" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BackColor="#E1DCD9" Height="25px" Width="152px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="18" class="ldc-tit" colspan="6">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="97" height="30" class="ldc-label">
                        申 &nbsp; 請&nbsp;&nbsp; 人</td>
                    <td width="159">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Name" BorderColor="Gainsboro" BorderWidth="1px" width="131px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        部 &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; 門</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Department" BorderColor="Gainsboro" BorderWidth="1px" width="131px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        職&nbsp;&nbsp; &nbsp; &nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="142">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Job" BorderColor="Gainsboro" BorderWidth="1px" width="137px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        代&nbsp;&nbsp; 理 &nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Agent" BorderColor="Gainsboro" BorderWidth="1px" width="106px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" BorderColor="#6BB6AE" ForeColor="#6BB6AE" BorderStyle="Double" Width="21px" DataMap="DisplayName->BPMTem:NOC_NoClock_M.Agent;LeaderTitle->BPMTem:NOC_NoClock_M.AgentJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:NOC_NoClock_M.AgentDepartment" BorderColor="Gainsboro" BorderWidth="1px" width="106px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" BorderColor="#6BB6AE" ForeColor="#6BB6AE" BorderStyle="Double" Width="21px" DataMap="OUName->BPMTem:NOC_NoClock_M.AgentDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:NOC_NoClock_M.AgentJob" BorderColor="Gainsboro" BorderWidth="1px" width="137px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●未打卡資訊 
                        <hr />
                        <font size="5"></font></font></td>
                </tr>
                <tr>
                    <td width="93" height="30" class="ldc-label">
                        未打卡日期</td>
                    <td class="ldc-input-date" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:NOC_NoClock_M.NoClockDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="256">
                    </td>
                    <td width="257">
                    </td>
                    <td width="155">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        申 請 事 由</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Reason" BorderColor="Gainsboro" BorderWidth="1px" width="520px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:NOC_NoClock_M.Memo" BorderColor="Gainsboro" BorderWidth="1px" width="518px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="47" class="ldc-tit">
                        <font size="4">● 簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="800" align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
