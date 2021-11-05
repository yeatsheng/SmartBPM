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
                        <strong><font size="6">開立發票申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●發票資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        買&nbsp;&nbsp;&nbsp;&nbsp; 受 &nbsp; &nbsp;&nbsp;人</td>
                    <td width="265" colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Buyer" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        發票聯式</td>
                    <td width="273" class="ldc-input-select-1">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.InvoiceType" BorderStyle="None" Width="109px" XDataSource Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>二聯式</asp:ListItem>
                            <asp:ListItem>三聯式</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        統&nbsp; 一&nbsp; 編&nbsp; 號</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.TaxIDNumber" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        電 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.PhoneNumber" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        聯&nbsp;&nbsp;&nbsp;&nbsp; 絡 &nbsp;&nbsp;&nbsp; 人</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.ContactPerson" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        手&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 機</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Cellphone" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        發票寄送地址</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.ShippingAddress" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="9">
                        <font size="4">●產品資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="58" height="28" class="ldc-label-1">
                        項次</td>
                    <td width="1">
                    </td>
                    <td width="149" class="ldc-label-1">
                        產品編號</td>
                    <td width="1">
                    </td>
                    <td width="268" class="ldc-label-1">
                        產品名稱</td>
                    <td width="2">
                    </td>
                    <td width="114" class="ldc-label-1">
                        數量</td>
                    <td width="1">
                    </td>
                    <td width="167" class="ldc-label-1">
                        金額</td>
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
                </tr>
                <tr>
                    <td height="24" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="40px" TextAlign="Center" Height="24px">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_D.ProuctNO" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_D.ProductName" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_D.Quantity" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_D.Amount" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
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
                    <td height="18" colspan="3">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="IRF_InvoiceRequestForm_D"></aspxform:XAddBlockButton>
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
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="80" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                    </td>
                    <td width="450" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                    </td>
                    <td width="100" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        合計未稅</td>
                    <td width="170" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Amount" BorderColor="#DCDCDC" BorderWidth="1" width="150px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="sum(BPMTem:IRF_InvoiceRequestForm_D.Amount)"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        稅&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 額</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Tax" BorderColor="#DCDCDC" BorderWidth="1" width="150px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:IRF_InvoiceRequestForm_M.Amount*0.05"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        總&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 計</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:IRF_InvoiceRequestForm_M.Sum" BorderColor="#DCDCDC" BorderWidth="1" width="150px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:IRF_InvoiceRequestForm_M.Amount+BPMTem:IRF_InvoiceRequestForm_M.Tax"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
