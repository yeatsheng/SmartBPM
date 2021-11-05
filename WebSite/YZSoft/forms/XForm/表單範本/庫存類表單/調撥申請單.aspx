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
                        <font size="6"><strong>調撥申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" align="center" class="ldc-label">
                        調撥單號</td>
                    <td width="162" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">●申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.Name" BorderStyle="None" width="170px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.Department" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="53" colspan="3">
                    </td>
                    <td width="110">
                    </td>
                    <td>
                    </td>
                    <td width="126">
                    </td>
                    <td width="164">
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        調撥原因</td>
                    <td align="left" colspan="4">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.TransferReason" BorderStyle="None" width="170px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        預計調撥日期</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.PredictTransferDate" BorderStyle="None" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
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
                        轉出倉庫</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.TransferOut" BorderStyle="None" width="170px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        轉&nbsp;&nbsp;入&nbsp;&nbsp; 倉&nbsp; 庫</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.TransferIn" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td width="39" height="28" class="ldc-label-1">
                        項次</td>
                    <td width="2">
                    </td>
                    <td width="101" class="ldc-label-1">
                        產品編號</td>
                    <td width="2">
                    </td>
                    <td width="208" class="ldc-label-1">
                        產品名稱</td>
                    <td width="2">
                    </td>
                    <td width="160" class="ldc-label-1">
                        規格</td>
                    <td width="2">
                    </td>
                    <td width="48" class="ldc-label-1">
                        單位</td>
                    <td width="2">
                    </td>
                    <td width="78" class="ldc-label-1">
                        數量</td>
                    <td width="2">
                    </td>
                    <td width="111" class="ldc-label-1">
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
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" BackColor="White" BorderStyle="None" BorderWidth="1px" ForeColor="#6BB6AE" Width="40px" TextAlign="Center" Height="24px">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.ProductNumber" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.ProductName" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.Specification" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.Unit" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.Quantity" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_D.Amount" BorderStyle="None" width="80px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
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
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="18" colspan="13">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" BorderColor="#6BB6AE" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="TAF_TransferApplicationForm_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="56" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="352" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="80" class="ldc-label">
                        小&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 計</td>
                    <td width="158">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:TAF_TransferApplicationForm_M.Sum" BorderStyle="None" width="155px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" Express="sum(BPMTem:TAF_TransferApplicationForm_D.Amount)"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
