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
                        <font size="6"><strong>零用金補撥申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="4,2">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="11">
                        <font size="4">●補撥資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td height="26" class="ldc-label || ldc-input-date-1" colspan="11">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_M.Year" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;年 
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_M.Month" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;月 零用金明細帳</td>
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
                </tr>
                <tr>
                    <td width="114" height="30" class="ldc-label-1">
                        日期</td>
                    <td width="2">
                    </td>
                    <td width="143" class="ldc-label-1">
                        單據編號</td>
                    <td width="2">
                    </td>
                    <td width="165" class="ldc-label-1">
                        科目</td>
                    <td width="2">
                    </td>
                    <td width="108" class="ldc-label-1">
                        收入</td>
                    <td width="2">
                    </td>
                    <td width="108" class="ldc-label-1">
                        支出</td>
                    <td width="2">
                    </td>
                    <td width="108" class="ldc-label-1">
                        餘額</td>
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
                </tr>
                <tr>
                    <td height="26" align="center" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.Date" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.DocumentNumber" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.Subject" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.Income" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.Expense" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_Supplement_D.Overage" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="18" colspan="11">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PCS_PettyCashSupplement_Supplement_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="7">
                        <font size="4">●零用金使用 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="200" height="30" class="ldc-label-1">
                        上期餘額</td>
                    <td width="2">
                    </td>
                    <td width="200" class="ldc-label-1">
                        收入</td>
                    <td width="2">
                    </td>
                    <td width="200" class="ldc-label-1">
                        支出</td>
                    <td width="2">
                    </td>
                    <td width="200" class="ldc-label-1">
                        餘額</td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                    <td width="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" align="center">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_PettyCash_D.LastOverage" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td width="2">
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_PettyCash_D.Income" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td width="2">
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_PettyCash_D.Expense" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td width="2">
                    </td>
                    <td align="center" class="ldc-input-date-1">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_PettyCash_D.Overage" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton2" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PCS_PettyCashSupplement_PettyCash_D"></aspxform:XAddBlockButton>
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
                    <td width="160" height="30" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="160" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="160" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="160" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        合計支出金額</td>
                    <td width="160" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:PCS_PettyCashSupplement_M.Sum" BorderColor="#DCDCDC" BorderWidth="1" width="150px" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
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
