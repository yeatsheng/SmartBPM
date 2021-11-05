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
     <link href="~/yzsoft/forms/style/css/ldc.css?v=22103221111131066" rel="stylesheet" />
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
        <table width="1000" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="300" rowspan="3">
                        <table width="300" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                            <tbody>
                                <tr>
                                    <td width="40" align="left" style="BORDER-TOP: #40bba9 1px solid; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: #40bba9 1px solid" rowspan="3">
                                        <font color="#58abab">原發<br />
                                        開票<br />
                                        立單<br />
                                        銷位<br />
                                        貨</font></td>
                                    <td width="80" height="28" align="center" style="BORDER-TOP: #40bba9 1px solid; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <font color="#56abab">名&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</font></td>
                                    <td width="180" style="BORDER-TOP: #40bba9 1px solid; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XTextBox id="XTextBox16" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="169px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Name"></aspxform:XTextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td height="38" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <font color="#52a3a3">營利事業<br />
                                        統一編號</font></td>
                                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XTextBox id="XTextBox17" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="169px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.TaxIDNumber"></aspxform:XTextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td height="38" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <font color="#59acac">營業所在<br />
                                        地&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 址</font></td>
                                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #40bba9 1px solid; BORDER-BOTTOM: #40bba9 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XTextBox id="XTextBox18" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="169px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Address"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                    <td width="250" height="18">
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="50">
                    </td>
                    <td width="200">
                    </td>
                </tr>
                <tr>
                    <td height="38" align="center" class="ldc-tit" colspan="5">
                        <strong><font size="6">營業人銷貨退回進料退出或折讓證明單</font></strong></td>
                </tr>
                <tr>
                    <td height="28" align="center" class="ldc-tit" colspan="5">
                        中華民國 
                        <aspxform:XTextBox id="XTextBox1" runat="server" Font-Size="Large" Height="30px" ForeColor="#DF6033" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="36px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Year"></aspxform:XTextBox>
                        年 
                        <aspxform:XTextBox id="XTextBox2" runat="server" Font-Size="Large" Height="30px" ForeColor="#DF6033" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="30px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Mouth"></aspxform:XTextBox>
                        月 
                        <aspxform:XTextBox id="XTextBox3" runat="server" Font-Size="Large" Height="30px" ForeColor="#DF6033" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="28px" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Date"></aspxform:XTextBox>
                        日</td>
                </tr>
            </tbody>
        </table>
        <table width="1000" align="center" class="ldc-top" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="3,1">
            <tbody>
                <br />
                <tr>
                    <td height="18" align="center" class="ldc-label-1" style="BORDER-TOP: #52a3a3 1px solid; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: #52a3a3 1px solid" colspan="6">
                        開立發票</td>
                    <td class="ldc-label-1" style="BORDER-TOP: #52a3a3 1px solid; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" colspan="5">
                        退貨或折讓內容</td>
                    <td width="189" class="ldc-label-1" style="BORDER-TOP: #52a3a3 1px solid; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        (打V處)</td>
                </tr>
                <tr>
                    <td width="35" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: #52a3a3 1px solid" rowspan="2">
                        <p align="center">
                            <font color="#5eaeae">聯式</font> 
                        </p>
                    </td>
                    <td width="33" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#56abab">年</font> 
                        </p>
                    </td>
                    <td width="33" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">月</font> 
                        </p>
                    </td>
                    <td width="33" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">日</font> 
                        </p>
                    </td>
                    <td width="38" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">字軌</font> 
                        </p>
                    </td>
                    <td width="38" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#53a6a6">號碼</font> 
                        </p>
                    </td>
                    <td width="38" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">品名</font> 
                        </p>
                    </td>
                    <td width="38" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">數量</font> 
                        </p>
                    </td>
                    <td width="38" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        <p align="center">
                            <font color="#52a3a3">單價 </font>
                        </p>
                    </td>
                    <td height="26" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" colspan="2">
                        <font color="#52a3a3">退出或折讓</font></td>
                    <td class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none" rowspan="2">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                </tr>
                <tr>
                    <td width="224" height="22" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        金額(不含稅之進貨額)</td>
                    <td width="224" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        營業稅額</td>
                </tr>
                <tr>
                    <td height="27" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: #52a3a3 1px solid">
                        <aspxform:XTextBox id="XTextBox7" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.InvoiceType"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox22" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.InvoiceYear"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox8" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.InvoiceMonth"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox9" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.InvoiceDate"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox10" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Prefix"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox11" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Number"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox12" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.ProductName"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox14" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Quantity" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox13" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.UnitPrice" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td align="right" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox15" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Amount" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
                    <td align="right" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox21" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Tax" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="BPMTem:CNDN_CreditNoteAndDebitNote_D.Amount*0.05"></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" Font-Size="Small" ForeColor="#6BB6AE" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_D.Note" RepeatDirection="Horizontal" Width="180px">
                            <asp:ListItem>應稅</asp:ListItem>
                            <asp:ListItem>零稅率</asp:ListItem>
                            <asp:ListItem>免稅</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label-2" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: #52a3a3 1px solid" colspan="9">
                        合&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;計</td>
                    <td align="right" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox24" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Sum" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="sum(BPMTem:CNDN_CreditNoteAndDebitNote_D.Amount)"></aspxform:XTextBox>
                    </td>
                    <td align="right" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox19" runat="server" Font-Size="Large" Height="30px" ForeColor="#6BB6AE" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.TaxSum" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="sum(BPMTem:CNDN_CreditNoteAndDebitNote_D.Tax)"></aspxform:XTextBox>
                    </td>
                    <td align="right" style="BORDER-TOP: medium none; BORDER-RIGHT: #52a3a3 1px solid; BORDER-BOTTOM: #52a3a3 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" TableName="CNDN_CreditNoteAndDebitNote_D" DataSource="BPMTem" Text="新增一筆"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="1000" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="18" colspan="5">
                        <font color="#52a3a3">本證明單所列銷貨退回進貨退出或折讓,確屬事實,特此證明</font></td>
                </tr>
                <tr>
                    <td width="188" height="3">
                    </td>
                    <td width="66">
                    </td>
                    <td width="392">
                    </td>
                    <td width="55">
                    </td>
                    <td width="291">
                    </td>
                </tr>
                <tr>
                    <td class="ldc-label-2" rowspan="2">
                        原進貨營業人(或原買受人)</td>
                    <td height="28" class="ldc-label-2">
                        名稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" Height="25px" ForeColor="#6BB6AE" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="380px" BorderWidth="1px" BorderColor="#6BB6AE" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.BuyerName"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label-2" rowspan="2">
                        (蓋章)</td>
                    <td rowspan="2">
                        <font color="#52a3a3">
                        <aspxform:XTextBox id="XTextBox20" runat="server" Height="60px" ForeColor="#6BB6AE" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="203px" BorderWidth="1px" BorderColor="#6BB6AE" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.Signture"></aspxform:XTextBox>
                        </font></td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label-2">
                        <font color="#52a3a3">地址</font></td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" Height="25px" ForeColor="#6BB6AE" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="380px" BorderWidth="1px" BorderColor="#6BB6AE" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.BuyerAddress"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="21">
                        &nbsp;<font color="#52a3a3">營利事業統一編號</font></td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" Height="25px" ForeColor="#6BB6AE" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="380px" BorderWidth="1px" BorderColor="#6BB6AE" XDataBind="BPMTem:CNDN_CreditNoteAndDebitNote_M.BuyerTaxIDNumber"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
