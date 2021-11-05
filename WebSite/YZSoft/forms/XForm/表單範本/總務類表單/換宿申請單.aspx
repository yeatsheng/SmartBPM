<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    void XTextBox4_TextChanged(object sender, EventArgs e) {
    
    }
    
    void XTextBox2_TextChanged(object sender, EventArgs e) {
    
    }
    
    void XTextBox6_TextChanged(object sender, EventArgs e) {
    
    }
    
    void XTextBox8_TextChanged(object sender, EventArgs e) {
    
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
                        <strong><font size="6">換宿申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" ForeColor="Red" BackColor="#E1DCD9" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="150px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Date" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="50" class="ldc-tit" colspan="8">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="67" height="30" class="ldc-label">
                        姓名</td>
                    <td width="118">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Name" OnTextChanged="XTextBox4_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="67" class="ldc-label">
                        性別</td>
                    <td width="123">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Gender" Width="125px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>男性</asp:ListItem>
                            <asp:ListItem>女性</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="70" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="118">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;稱</td>
                    <td width="118">
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label">
                        職編</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.StaffRank" OnTextChanged="XTextBox6_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        分機</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Extension" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        手機號碼</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="313px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Cellphone" OnTextChanged="XTextBox8_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="2">
                        <font size="4">● 換宿資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="35" class="ldc-label">
                        遷入宿舍日期</td>
                    <td width="661" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.CheckInDate"></aspxform:XDateTimePicker>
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
                        原 住 宿 地 址</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="655px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.OldAddress" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        原&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 房&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;型</td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.OldDormRoom" Width="435px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>套房</asp:ListItem>
                            <asp:ListItem>單人房</asp:ListItem>
                            <asp:ListItem>兩人房</asp:ListItem>
                            <asp:ListItem>三人房</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="35" class="ldc-label">
                        更換宿舍地址</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="655px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.NewAddress" OnTextChanged="XTextBox2_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="35" class="ldc-label">
                        更 換 後 房 型<br />
                        每 人 租 金 
                    </td>
                    <td align="left">
                        <aspxform:XRadioButtonList id="XRadioButtonList4" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.NewRent" Width="384px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>套房/$3500</asp:ListItem>
                            <asp:ListItem>單人/$2300</asp:ListItem>
                            <asp:ListItem>兩人/$1900</asp:ListItem>
                            <asp:ListItem>三人/$1700</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="35" class="ldc-label">
                        申請換宿理由</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="655px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.ReasonForChange" OnTextChanged="XTextBox2_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="35" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;註</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="655px" XDataBind="BPMTem:COAA_ChangeOfAccommodationApplication_M.Note" OnTextChanged="XTextBox2_TextChanged" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
