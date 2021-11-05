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
                        <font size="6"><strong>廠商報價單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Date"></aspxform:XDateTimePicker>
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
                    <td width="120" height="28" class="ldc-label">
                        廠商名稱</td>
                    <td width="200">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="180px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.VendorName"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        聯 絡 人</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="120px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.ContactPerson"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        報價有效日</td>
                    <td width="120" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.QuotationEffectiveDate"></aspxform:XDateTimePicker>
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
                        地&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 址</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="180px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Address"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        電&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="120px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.PhoneNumber"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        傳&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;真</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="120px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.FaxNumber"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="47" class="ldc-tit" colspan="9">
                        <font size="4">●產品報價 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="50" height="25" class="ldc-label-1">
                        項次</td>
                    <td width="150" class="ldc-label-1">
                        品名</td>
                    <td width="90" class="ldc-label-1">
                        廠牌</td>
                    <td width="100" class="ldc-label-1">
                        型號</td>
                    <td width="100" class="ldc-label-1">
                        規格</td>
                    <td width="60" class="ldc-label-1">
                        數量</td>
                    <td width="60" class="ldc-label-1">
                        單位</td>
                    <td width="90" class="ldc-label-1">
                        單價</td>
                    <td width="90" class="ldc-label-1">
                        總價</td>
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
                </tr>
                <tr>
                    <td height="30" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="40px" TextAlign="Center" Height="24px">1</aspxform:XGridLineNo>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="135px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.ProductName"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="80px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Vendor"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="90px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Model"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="90px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Specification"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="50px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Quantity"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="50px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Unit"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="80px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.UnitPrice"></aspxform:XTextBox>
                    </td>
                    <td align="center" class="ldc-input-date-1">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="80px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_D.Amount"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="80" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                    </td>
                    <td width="480" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="5">
                    </td>
                    <td width="120" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        合計未稅</td>
                    <td width="120" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="110px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Amount"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="110px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Tax"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="110px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Sum"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●備註 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        保 固 日 期</td>
                    <td width="150" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.WarrantyDate"></aspxform:XDateTimePicker>
                    </td>
                    <td width="120" class="ldc-label">
                        交貨日期</td>
                    <td width="150" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker5" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.DeliveryDate"></aspxform:XDateTimePicker>
                    </td>
                    <td width="120" class="ldc-label">
                        產&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 地</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="130px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Origin"></aspxform:XTextBox>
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
                        型錄或照片</td>
                    <td align="left">
                        <aspxform:XAttachments id="XAttachments1" runat="server" width="100%" FileTypesDescription="Word,Excel,Pdf" FileTypes="*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.CatalogOrPic"></aspxform:XAttachments>
                    </td>
                    <td class="ldc-label">
                        其&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 他</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox23" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="400px" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:MAN_ManufacturerQuotation_M.Other"></aspxform:XTextBox>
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
