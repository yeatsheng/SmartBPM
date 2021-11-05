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
                        <font size="6"><strong>到府維修申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●客戶資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="127" height="30" class="ldc-label">
                        客戶名稱</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.CustomerName" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="124" class="ldc-label">
                        聯 絡 人</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.Customer" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="134">
                    </td>
                    <td width="115">
                    </td>
                    <td>
                    </td>
                    <td width="114">
                    </td>
                    <td width="143">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        聯絡電話</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.Phone" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        行動電話</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.CellPhone" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        E - Mail</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.EMail" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        地&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 址</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.Adress" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="220px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●維修資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="180" height="30" class="ldc-label">
                        產&nbsp; 品&nbsp; 名&nbsp; 稱</td>
                    <td width="130" class="ldc-input-date">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.ProductName" BorderColor="#DCDCDC" BorderWidth="1" width="120px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="80" class="ldc-label">
                        型&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; 號</td>
                    <td width="110">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.Model" BorderColor="#DCDCDC" BorderWidth="1" width="100px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        故障內容描述</td>
                    <td width="180">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.FaultContent" BorderColor="#DCDCDC" BorderWidth="1" width="175px" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        希望維修日期-時間</td>
                    <td class="ldc-input-date" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.RepairDate" BorderColor="#DCDCDC" BorderWidth="1" Width="170px" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        購&nbsp; 買&nbsp; 日&nbsp; 期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.BuyDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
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
                        聯&nbsp; 絡&nbsp; 方&nbsp; 式</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceAppl_M.ContectMethod" BorderColor="#DCDCDC" BorderWidth="1" width="620px" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
