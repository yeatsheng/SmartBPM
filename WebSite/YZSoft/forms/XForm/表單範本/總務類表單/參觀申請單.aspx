<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    void XTextBox2_TextChanged(object sender, EventArgs e) {
    }

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
       <link href="~/yzsoft/forms/style/css/ldc.css?v=221102230111131066" rel="stylesheet" />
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
    <form runat="server">
        <!-- Insert content here -->
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-tit" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center">
                        <strong><font size="6">參觀申請單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="150" class="ldc-input" colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:VIS_Visit_M.SN" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" BackColor="#E1DCD9" ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:VIS_Visit_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" align="left" class="ldc-tit" colspan="4">
                        <font size="4">● 申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="110" height="30" class="ldc-label">
                        接&nbsp; 待&nbsp; 人</td>
                    <td width="305">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:VIS_Visit_M.Receptionist" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" BorderColor="#6BB6AE" BorderStyle="Solid" ForeColor="#6BB6AE" Width="21px" DataMap="DisplayName->BPMTem:VIS_Visit_M.Receptionist"></aspxform:XSelectUserButton>
                    </td>
                    <td width="78" height="30" class="ldc-label">
                        接待部門</td>
                    <td width="269">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:VIS_Visit_M.ReceptionDepartment" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="26" class="ldc-label">
                        參觀時間</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1px" BorderColor="Gainsboro" Width="172px" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                    </td>
                    <td width="100" class="ldc-label">
                        引&nbsp; 導&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:VIS_Visit_M.Guide" width="149px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton2" runat="server" BorderColor="#6BB6AE" BorderStyle="Solid" ForeColor="#6BB6AE" Width="21px" DataMap="DisplayName->BPMTem:VIS_Visit_M.Guide"></aspxform:XSelectUserButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="4,3">
            <tbody>
                <br />
                <tr>
                    <td height="48" align="left" class="ldc-tit" colspan="4">
                        <font size="4">●&nbsp;主要參觀人 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="96" height="30" class="ldc-label">
                        公司名稱</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:VIS_Visit_M.Company" width="676px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3" style="BORDER-BOTTOM: medium none">
                    </td>
                    <td width="97" style="BORDER-BOTTOM: medium none">
                    </td>
                    <td width="267" style="BORDER-BOTTOM: medium none">
                    </td>
                    <td width="302" style="BORDER-BOTTOM: medium none">
                    </td>
                </tr>
                <tr>
                    <td width="100" height="29" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid">
                        姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 名</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        性&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 別</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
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
                </tr>
                <tr>
                    <td height="23" align="center" style="BORDER-TOP: medium none">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:VIS_Visit_D.Name" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal" Height="25px"></aspxform:XTextBox>
                    </td>
                    <td align="center" style="BORDER-TOP: medium none">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:VIS_Visit_D.Gender" ForeColor="#6BB6AE" Width="106px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>男</asp:ListItem>
                            <asp:ListItem>女</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td align="center" style="BORDER-TOP: medium none">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:VIS_Visit_D.Department" width="267px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center" style="BORDER-TOP: medium none">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:VIS_Visit_D.Job" width="301px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" TableName="VIS_Visit_D" DataSource="BPMTem" Text="新增一筆"></aspxform:XAddBlockButton>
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
                    </td>
                    <td>
                    </td>
                    <td class="ldc-label-r">
                    </td>
                    <td align="right" class="ldc-label-r">
                        合計人數<aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:VIS_Visit_M.Sum" width="85px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal" Height="25px" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="47" class="ldc-tit">
                        <font size="4">● 簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="800" align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
