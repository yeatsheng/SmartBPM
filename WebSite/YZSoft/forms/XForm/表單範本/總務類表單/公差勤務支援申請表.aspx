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
       <link href="~/yzsoft/forms/style/css/ldc.css?v=221102230111131066" rel="stylesheet" />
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
    <form runat="server" autocomplete="off">
        <!-- Insert content here -->
        <table width="800" align="center" class="ldc-tit" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="794" height="14" align="center">
                        <strong><font size="6">公差勤務支援申請表</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="150" class="ldc-input" colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.SN" ForeColor="Red" BackColor="#E1DCD9" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="150px">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Date" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" Width="160px"></aspxform:XDateTimePicker>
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
                    <td width="104" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Name" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Department" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Job" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●支援資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="28" class="ldc-label">
                        支援事項</td>
                    <td width="426">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.SupportEvent" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="408px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="106" class="ldc-label">
                        支援人數</td>
                    <td width="147">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.People" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="52px" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="人"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="25" class="ldc-label">
                        用&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 途</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Reason" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="660px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label">
                        所需時間</td>
                    <td class="ldc-input-date" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.StartTime" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="至"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.EndTime" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="，共"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.TotalTime" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="34px" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="小時"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        工作地點</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Place" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="660px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:TSS_ToleranceServiceSupport_M.Note" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="660px" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
