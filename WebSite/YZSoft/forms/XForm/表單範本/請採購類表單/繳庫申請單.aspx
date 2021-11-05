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
                        <font size="6"><strong>繳庫申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.Date"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="46" class="ldc-tit" colspan="6">
                        <font size="4">●人員資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="30" class="ldc-label">
                        收&nbsp;&nbsp;貨&nbsp; 人</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.Receiver"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox12" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.ReceiverDepartment"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox14" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.ReceiverJob"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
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
                    <td class="ldc-label">
                        繳&nbsp;&nbsp;庫&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.Payer"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.PayerDepartment"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.PayerJob"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="4,2">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="20">
                        <font size="4">●產品資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="48" height="30" class="ldc-label">
                        級別</td>
                    <td width="2">
                    </td>
                    <td colspan="18">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" Width="250px" RepeatDirection="Horizontal" Font-Size="Small" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_M.Rank">
                            <asp:ListItem>材料</asp:ListItem>
                            <asp:ListItem>半成品</asp:ListItem>
                            <asp:ListItem>成品</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td width="89">
                    </td>
                    <td width="2">
                    </td>
                    <td width="69">
                    </td>
                    <td width="2">
                    </td>
                    <td width="82">
                    </td>
                    <td width="45">
                    </td>
                    <td width="1">
                    </td>
                    <td width="89">
                    </td>
                    <td width="2">
                    </td>
                    <td width="50">
                    </td>
                    <td width="2">
                    </td>
                    <td width="51">
                    </td>
                    <td width="2">
                    </td>
                    <td width="89">
                    </td>
                    <td width="2">
                    </td>
                    <td width="59">
                    </td>
                    <td width="2">
                    </td>
                    <td width="59">
                    </td>
                </tr>
                <tr>
                    <td height="25" class="ldc-label-1">
                        項次</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        訂單編號</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        品號</td>
                    <td>
                    </td>
                    <td class="ldc-label-1" colspan="2">
                        品名</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        規格</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        單位</td>
                    <td>
                    </td>
                    <td class="ldc-label-1" colspan="1">
                        數量</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        交回件數</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        單價</td>
                    <td>
                    </td>
                    <td class="ldc-label-1">
                        金額</td>
                </tr>
                <tr>
                    <td height="17">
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
                    <td height="30" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="50px" Height="24px" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.OrderNumber"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center" colspan="1">
                        <aspxform:XTextBox id="XTextBox3" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.PartNo"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center" colspan="2">
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.ProductName"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox8" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.Specification"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.Unit"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center" colspan="1">
                        <aspxform:XTextBox id="XTextBox13" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.Quantity"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox15" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.ReturnPiece"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox16" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.UnirPrice"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox17" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" CssClass="ldc-input-normal" XDataBind="BPMTem:AFFP_ApplicationFormForPayment_D.Amount"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" height="50" align="left" class="ldc-tit">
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
        <br />
    </form>
</body>
</html>
