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
    <link href="~/yzsoft/forms/style/css/ldc.css?v=221002032211131066" rel="stylesheet" />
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
                        <strong><font size="6">印刷品印製申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:PRI_PrintedMatter_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:PRI_PrintedMatter_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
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
                    <td width="104" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:PRI_PrintedMatter_M.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:PRI_PrintedMatter_M.Department" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:PRI_PrintedMatter_M.Job" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" style="BORDER-BOTTOM: medium none" colspan="8">
                        <font size="4">●印製項目內容 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="33" height="28" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid">
                        序號</td>
                    <td width="105" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: medium none">
                        品名</td>
                    <td width="101" class="ldc-label-1" style="BORDER-RIGHT: 1px solid; BORDER-LEFT: medium none">
                        規格</td>
                    <td width="101" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: medium none">
                        數量</td>
                    <td width="101" class="ldc-label-1" style="BORDER-RIGHT: 1px solid; BORDER-LEFT: medium none">
                        裝訂方式</td>
                    <td width="101" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: medium none">
                        紙張種類</td>
                    <td width="101" class="ldc-label-1" style="BORDER-RIGHT: 1px solid; BORDER-LEFT: medium none">
                        紙張磅數</td>
                    <td width="101" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: medium none">
                        備註</td>
                </tr>
                <tr>
                    <td height="3" style="BORDER-TOP: medium none">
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
                    <td align="center" style="BORDER-TOP: medium none">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Specification" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Quantity" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Binding" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Paper" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Pound" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Description_D.Note" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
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
                    <td height="18" colspan="8">
                        <aspxform:XAddBlockButton id="XAddBlockButton3" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PRI_PrintMatter_Description_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="19">
                        <font size="4">●費用預估明細表 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="34" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="2">
                    </td>
                    <td width="76" class="ldc-label-1">
                        設計費</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        完稿費</td>
                    <td width="2">
                    </td>
                    <td width="86" class="ldc-label-1">
                        分色製版費</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        晒版費</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        印工</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        紙張費</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        裝訂費</td>
                    <td width="2">
                    </td>
                    <td width="77" class="ldc-label-1">
                        加工費</td>
                    <td width="2">
                    </td>
                    <td width="76" class="ldc-label-1">
                        小計</td>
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
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1" BorderStyle="None" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.DesignFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox21" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.CompletionFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.PlateMakingFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.PrintingFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.PrinterFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.PaperFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.BindingFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.ProcessingFee" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:PRI_PrintMatter_Expdnse_D.Sum" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="75px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:PRI_PrintMatter_Expdnse_D.DesignFee+BPMTem:PRI_PrintMatter_Expdnse_D.CompletionFee+BPMTem:PRI_PrintMatter_Expdnse_D.PlateMakingFee+BPMTem:PRI_PrintMatter_Expdnse_D.PrintingFee+BPMTem:PRI_PrintMatter_Expdnse_D.PrinterFee+BPMTem:PRI_PrintMatter_Expdnse_D.PaperFee+BPMTem:PRI_PrintMatter_Expdnse_D.ProcessingFee+BPMTem:PRI_PrintMatter_Expdnse_D.BindingFee+"></aspxform:XTextBox>
                        </div>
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
                    <td height="18" colspan="19">
                        <aspxform:XAddBlockButton id="XAddBlockButton2" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="PRI_PrintMatter_Expdnse_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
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
    </form>
</body>
</html>