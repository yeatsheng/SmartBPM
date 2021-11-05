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
                        <font size="6"><strong>交期變更聯絡單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:DEL_DeliveryChange_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:DEL_DeliveryChange_M.Date" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox6" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox1" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●答覆人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="30" class="ldc-label">
                        答&nbsp;&nbsp;覆&nbsp; 人</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox8" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.Respondent" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox9" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.RespondentDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox12" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.RespondentJob" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="6,4">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="10">
                        <font size="4">●產品資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label" colspan="2">
                        訂單編號</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="240px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.ProductSN" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="107" class="ldc-label">
                        客戶名稱</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="300px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_M.CustomerName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td width="29" height="18" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="38" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="143" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="69" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="44" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="116" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="116" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="44" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                    <td width="44" style="BORDER-BOTTOM: white 1px solid">
                    </td>
                </tr>
                <tr>
                    <td width="60" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid" rowspan="2">
                        項次</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        品號</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        品名</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        規格</td>
                    <td width="60" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        訂單量</td>
                    <td width="160" height="20" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" colspan="2">
                        交期</td>
                    <td width="160" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" colspan="3">
                        答覆部門</td>
                </tr>
                <tr>
                    <td width="80" height="20" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        原訂</td>
                    <td width="80" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        擬變更</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        修訂日期</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" colspan="2">
                        說明</td>
                </tr>
                <tr>
                    <td height="3" style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                </tr>
                <tr>
                    <td height="24" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" ForeColor="#6BB6AE" BorderWidth="1px" BorderStyle="None" BackColor="White" Width="30px" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="40px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.ProductNum" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="123px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.ProductName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="60px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.Specification" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="40px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.OriDate"></aspxform:XDateTimePicker>
                    </td>
                    <td align="center" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.ChaDate"></aspxform:XDateTimePicker>
                    </td>
                    <td align="center" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.RespondentDate"></aspxform:XDateTimePicker>
                    </td>
                    <td align="center" colspan="2">
                        <aspxform:XTextBox id="XTextBox14" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="80px" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.Description" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label-1" colspan="2">
                        變更原因</td>
                    <td colspan="8">
                        <aspxform:XTextBox id="XTextBox23" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" XDataBind="BPMTem:DEL_DeliveryChange_Product_D.Reason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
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
                    <td height="23" colspan="10">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="DEL_DeliveryChange_Product_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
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
        <br />
    </form>
</body>
</html>
