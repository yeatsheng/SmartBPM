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
                        <font size="6"><strong>採購驗收申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="47" class="ldc-tit" colspan="6">
                        <font size="4">●驗收人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="30" class="ldc-label">
                        驗&nbsp; 收&nbsp; 人</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.Department" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.Job" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●採購資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        採購單號</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.PurchaseOrderNo" BorderColor="#DCDCDC" BorderWidth="1" width="120px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        採購金額</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.PurchaseAmount" BorderColor="#DCDCDC" BorderWidth="1" width="135px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        廠商名稱</td>
                    <td width="150" class="ldc-input-date-1">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.VendorName" BorderColor="#DCDCDC" BorderWidth="1" width="135px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        聯 絡 人</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.ContactPerson" BorderColor="#DCDCDC" BorderWidth="1" width="120px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        電&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.PhoneNumber" BorderColor="#DCDCDC" BorderWidth="1" width="135px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        傳&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 真</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.FaxNumber" BorderColor="#DCDCDC" BorderWidth="1" width="135px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="4,2">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●驗收資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td height="30">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td width="100" class="ldc-label">
                        驗收日期</td>
                    <td width="140" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_M.AcceptanceDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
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
                    <td width="80" height="25" class="ldc-label-1">
                        產品編號</td>
                    <td width="250" class="ldc-label-1">
                        產品名稱</td>
                    <td width="80" class="ldc-label-1">
                        數量</td>
                    <td width="150" class="ldc-label-1">
                        驗收結果</td>
                    <td width="240" class="ldc-label-1" colspan="2">
                        備註</td>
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
                    <td height="29" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="70px" TextAlign="Center" Height="24px">1</aspxform:XGridLineNo>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_D.ProdoutName" BorderColor="#DCDCDC" BorderWidth="1" width="240px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_D.Quantity" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_D.result" ForeColor="#6BB6AE" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>相符</asp:ListItem>
                            <asp:ListItem>不相符</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td align="center" colspan="2">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:PUR_PurchaseAcceptance_D.Note" BorderColor="#DCDCDC" BorderWidth="1" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PUR_PurchaseAcceptance_D"></aspxform:XAddBlockButton>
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
