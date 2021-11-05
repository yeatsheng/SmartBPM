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
    .yz-xform-grid-opt-cnt{display:none !important;}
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
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <font size="6"><strong>退宿申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="150" class="ldc-input" colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" ForeColor="Red" BackColor="#E1DCD9" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="150px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Date" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        姓名</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="80" class="ldc-label">
                        性別</td>
                    <td width="123">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Gender" Width="125px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>男性</asp:ListItem>
                            <asp:ListItem>女性</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="80" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="80" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;稱</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        職編</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.StaffRank" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        分機</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Extension" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        手機號碼</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Cellphone" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        到職日</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.OnTheJobDay"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">● 退宿資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="29" class="ldc-label">
                        原入宿日期</td>
                    <td width="100" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.CheckInDate"></aspxform:XDateTimePicker>
                    </td>
                    <td width="100" class="ldc-label">
                        實際退宿日期</td>
                    <td width="100" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.CheckOutDate"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        住&nbsp; 宿 地 址</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="655px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Address" CssClass="ldc-input-normal" OnTextChanged="XTextBox2_TextChanged"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        宿&nbsp; 舍 房 型</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.DormRoom" Width="435px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>套房</asp:ListItem>
                            <asp:ListItem>單人房</asp:ListItem>
                            <asp:ListItem>兩人房</asp:ListItem>
                            <asp:ListItem>三人房</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        繳 &nbsp;回 物 件</td>
                    <td colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.ReturnItem" Width="213px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>刷卡</asp:ListItem>
                            <asp:ListItem>鑰匙</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="121px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Item" CssClass="ldc-input-normal" HiddenExpress='BPMTem:COAF_CheckOutApplicationForm_M.ReturnItem != "其他"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        退&nbsp;&nbsp;宿 原 因</td>
                    <td align="left" colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.ReasonForLeaving" Width="211px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>結婚</asp:ListItem>
                            <asp:ListItem>離職</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="121px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Reason" CssClass="ldc-input-normal" HiddenExpress='BPMTem:COAF_CheckOutApplicationForm_M.ReasonForLeaving !="其他"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td colspan="3">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="655px" XDataBind="BPMTem:COAF_CheckOutApplicationForm_M.Note" CssClass="ldc-input-normal" OnTextChanged="XTextBox2_TextChanged"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
