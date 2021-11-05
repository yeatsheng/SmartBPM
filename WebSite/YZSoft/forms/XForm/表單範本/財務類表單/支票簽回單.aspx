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
                    <td width="800" align="center">
                        <strong><font size="6">支票簽回單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" align="center" class="ldc-label">
                        受&nbsp; 款&nbsp; 人</td>
                    <td width="162" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red" XDataBind="BPMTem:CHE_CheckReceiptM.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px" XDataBind="BPMTem:CHE_CheckReceiptM.Date"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●支票資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        付款銀行</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="175px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:CHE_CheckReceiptM.PaymentBank"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        簽&nbsp; 收&nbsp; 人</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:CHE_CheckReceiptM.Signer"></aspxform:XTextBox>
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
                    <td height="38" class="ldc-label">
                        帳&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 號</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="175px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:CHE_CheckReceiptM.Account"></aspxform:XTextBox>
                    </td>
                    <td align="left">
                        <br />
                    </td>
                    <td rowspan="5">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" width="176px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" Height="90px" XDataBind="BPMTem:CHE_CheckReceiptM.SigntureAndStamp"></aspxform:XTextBox>
                        <br />
                        <aspxform:XLabel id="XLabel1" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="※請加蓋簽收人及公司印章" Font-Size="Small"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        支票號碼</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="175px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:CHE_CheckReceiptM.CheckNumber"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        到&nbsp; 期&nbsp; 日</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderStyle="None" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:CHE_CheckReceiptM.ExpiryDate"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
