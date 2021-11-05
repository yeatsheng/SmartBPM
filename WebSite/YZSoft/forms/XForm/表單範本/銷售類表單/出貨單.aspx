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
                        <font size="6"><strong>出貨單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" align="center" class="ldc-label">
                        出貨單號</td>
                    <td width="162" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:PAC_Package_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" class="ldc-label">
                        出貨日期</td>
                    <td width="135" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:PAC_Package_M.Date" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="47" class="ldc-tit" colspan="8">
                        <font size="4">●客戶資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        訂單編號</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.OrderSN" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        訂單日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.OrderDate"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td width="110" height="30" class="ldc-label">
                        客戶名稱</td>
                    <td width="150" colspan="3">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.CustomerName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        統一編號</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="120px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.UniformNum" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        幣&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;別</td>
                    <td width="180">
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="170px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.Currency" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        聯&nbsp; 絡&nbsp; 人</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.Customer" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        電 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="120px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.Phone" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        E-mail</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="170px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.EMail" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        送貨地址</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="680px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.DeliveryAdress" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="13">
                        <font size="4">●產品資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="38" height="23" class="ldc-label-1">
                        項次</td>
                    <td width="2">
                    </td>
                    <td width="98" class="ldc-label-1">
                        產品編號</td>
                    <td width="2">
                    </td>
                    <td width="201" class="ldc-label-1">
                        產品名稱</td>
                    <td width="2">
                    </td>
                    <td width="155" class="ldc-label-1">
                        規格</td>
                    <td width="2">
                    </td>
                    <td width="68" class="ldc-label-1">
                        單位</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        數量</td>
                    <td width="2">
                    </td>
                    <td width="107" class="ldc-label-1">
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
                    <td height="28" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="40px" Height="24px" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="90px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.ProductSN" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="190px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.ProductName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.Specification" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.Unit" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="80px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_Product_D.Amount" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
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
                    <td height="18" colspan="13">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PAC_Package_Product_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="80" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td width="450" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="430px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.Memo" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                    </td>
                    <td width="100" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        合計未稅</td>
                    <td width="170" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="130px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.TotalUntax" CssClass="ldc-input-normal" TextAlign="Right" Express="sum(BPMTem:PAC_Package_Product_D.Amount)"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        稅&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 額</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="130px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.Tax" CssClass="ldc-input-normal" TextAlign="Right" Express="BPMTem:PAC_Package_M.TotalUntax*0.05"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        總&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 計</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="130px" BorderStyle="None" XDataBind="BPMTem:PAC_Package_M.TotalTax" CssClass="ldc-input-normal" TextAlign="Right" Express="BPMTem:PAC_Package_M.TotalUntax + BPMTem:PAC_Package_M.Tax"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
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
