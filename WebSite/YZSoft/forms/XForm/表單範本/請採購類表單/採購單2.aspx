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
                        <font size="6"><strong>採購單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" align="center" class="ldc-label">
                        採購單號</td>
                    <td width="162" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red" XDataBind="BPMTem:PUR_PurchaseOrder2_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" class="ldc-label">
                        採購日期</td>
                    <td width="135" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:PUR_PurchaseOrder2_M.Date" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●廠商資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        廠商名稱</td>
                    <td width="680" colspan="5">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" width="660px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:PUR_PurchaseOrder2_M.VendorName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="140">
                    </td>
                    <td width="120">
                    </td>
                    <td width="150">
                    </td>
                    <td width="120">
                    </td>
                    <td width="150">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        聯 絡 人</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.ContactPerson" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        電&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderStyle="None" width="135px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.PhoneNumber" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        傳&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 真</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" width="135px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.FaxNumber" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,4">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="8">
                        <font size="4">●採購產品 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="80" height="30" class="ldc-label-1">
                        產品編號</td>
                    <td width="480" class="ldc-label-1">
                        品名</td>
                    <td width="1">
                    </td>
                    <td width="80" class="ldc-label-1">
                        數量</td>
                    <td width="2">
                    </td>
                    <td width="80" class="ldc-label-1">
                        單價</td>
                    <td width="2">
                    </td>
                    <td width="80" class="ldc-label-1">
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
                </tr>
                <tr>
                    <td height="30" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" BackColor="White" BorderStyle="None" BorderWidth="1px" ForeColor="#6BB6AE" Width="80px" TextAlign="Center" Height="24px">1</aspxform:XGridLineNo>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_D.ItemName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_D.UnitPrice" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_D.Amount" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_D.Note" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="PUR_PurchaseOrder2_D"></aspxform:XAddBlockButton>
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
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="100" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                        說&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 明</td>
                    <td width="460" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderStyle="None" width="450px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:PUR_PurchaseOrder2_M.Description" CssClass="ldc-input-normal" Height="125px"></aspxform:XTextBox>
                    </td>
                    <td width="120" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        合&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 計</td>
                    <td width="120" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox20" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.Amount" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="sum(BPMTem:PUR_PurchaseOrder2_D.Amount)"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.Tax" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:PUR_PurchaseOrder2_M.Amount*0.05"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.Sum" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:PUR_PurchaseOrder2_M.Amount+BPMTem:PUR_PurchaseOrder2_M.Tax"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●交貨資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        交貨日期</td>
                    <td width="300" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.DeliveryDates"></aspxform:XDateTimePicker>
                    </td>
                    <td width="120" class="ldc-label">
                        交貨方式</td>
                    <td width="260" colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="260px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:PUR_PurchaseOrder2_M.DeliveryMethod" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="140">
                    </td>
                    <td width="120">
                    </td>
                    <td width="150" colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        交貨地點</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" width="270px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:PUR_PurchaseOrder2_M.DeliveryPlace" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        付款方式</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderStyle="None" width="261px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:PUR_PurchaseOrder2_M.Payment" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
    </form>
</body>
</html>
