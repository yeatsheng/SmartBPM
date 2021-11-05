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
                        <strong><font size="6">工商憑證印鑑使用申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" BackColor="#E1DCD9" ForeColor="Red" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Date" Width="160px"></aspxform:XDateTimePicker>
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
                        <aspxform:XTextBox id="XTextBox5" runat="server" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox2" runat="server" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="5">
                        <font size="4">●使用資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        使用方式</td>
                    <td width="170">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.UseWay" Width="137px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>用印</asp:ListItem>
                            <asp:ListItem>借出</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="107" class="ldc-label">
                        預計歸回日期</td>
                    <td width="257" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.ExpectedReturnDate"></aspxform:XDateTimePicker>
                    </td>
                    <td width="147" class="ldc-input-date-1">
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="4">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        用&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 途</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox3" runat="server" width="660px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Reason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="4">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        適用類型</td>
                    <td colspan="4">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.AppropriateTypes" Width="301px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>行政專用章</asp:ListItem>
                            <asp:ListItem>公司登記章</asp:ListItem>
                            <asp:ListItem>銀行印鑑章</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="4">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        印章類型</td>
                    <td colspan="4">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.TypeOfSeal" Width="453px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>大章</asp:ListItem>
                            <asp:ListItem>小章</asp:ListItem>
                            <asp:ListItem>工商憑證</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox7" runat="server" width="172px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Type" CssClass="ldc-input-normal" HiddenExpress='BPMTem:BCS_BusinessCertificateSeal_M.TypeOfSeal != "其他"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="4">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox4" runat="server" width="660px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:BCS_BusinessCertificateSeal_M.Note" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
