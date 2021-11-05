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
                        <strong><font size="6">支出證明單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:POE_ProofOfExpenditure_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Date" Width="166px"></aspxform:XDateTimePicker>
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
                    <td width="73" height="22" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="108">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="9">
                        <font size="4">●支出資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="43" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="1">
                    </td>
                    <td width="452" class="ldc-label-1">
                        支出項目</td>
                    <td width="1">
                    </td>
                    <td width="55" class="ldc-label-1">
                        數量</td>
                    <td width="1">
                    </td>
                    <td width="77" class="ldc-label-1">
                        單價</td>
                    <td width="1">
                    </td>
                    <td width="128" class="ldc-label-1">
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
                    <td height="24">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" ForeColor="#6BB6AE" BorderWidth="1" BorderStyle="None" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_D.Project" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_D.UnitPrice" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_D.Amount" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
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
                    <td height="18" colspan="9">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="POE_ProofOfExpenditure_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="148" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        無法取得單據的原因</td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.NoDocumentReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="344">
                    </td>
                    <td width="83">
                    </td>
                    <td width="188">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        總&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;計</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="43px" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Million" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="萬"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox11" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="43px" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Thousand" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="仟"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox12" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="43px" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Hundred" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="佰"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox13" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="43px" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Ten" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="拾"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox14" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="43px" BorderStyle="None" XDataBind="BPMTem:POE_ProofOfExpenditure_M.Dollar" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel5" runat="server" ForeColor="#6BB6AE" text="元整"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
