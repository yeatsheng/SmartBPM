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
              <link href="~/yzsoft/forms/style/css/ldc.css?v=221120111131066" rel="stylesheet" />
    <style>
       form {FONT-FAMILY: '微軟正黑體',Arial !important;}
     TEXTAREA {FONT-SIZE:12px;resize:none;}
    .SignTraceDefault{ background-color:white !important; border: 0.5px #aaa solid !important;border-spacing: 0px !important;border-collapse: collapse !important; }
    .SignTraceDefault td{border: 0.25px #aaa solid !important;padding: 5px !important; text-align:center !important; }
    .SignTraceDefault .HeaderRow{background-color:#009393 !important; color: white !important;}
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
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <strong><font size="6">請假單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="24" class="ldc-label">
                        申請單號</td>
                    <td width="80" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" ForeColor="Red" width="157px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="80" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Date" Width="130px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="18" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="127" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="125">
                        <aspxform:XTextBox id="XTextBox2" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="128" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="125">
                        <aspxform:XTextBox id="XTextBox4" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="127" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="126">
                        <aspxform:XTextBox id="XTextBox6" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        代&nbsp; 理&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="96px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Agent" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="DisplayName->BPMTem:LEAV_Leave_M.Agent;LeaderTitle->BPMTem:LEAV_Leave_M.AgentJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="99px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.AgentDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="OUName->BPMTem:LEAV_Leave_M.AgentDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.AgentJob" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●請假資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="94" height="30" class="ldc-label">
                        請假時間</td>
                    <td width="371" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:LEAV_Leave_M.StartDate" Width="180px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="至"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:LEAV_Leave_M.EndDate" Width="180px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td width="100" class="ldc-label">
                        請假時數</td>
                    <td width="156" align="left">
                        <aspxform:XTextBox id="XTextBox10" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="80px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.TotalHours" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="小時"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        請假類型</td>
                    <td class="ldc-input-select" colspan="3">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:LEAV_Leave_M.Type" Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>特休</asp:ListItem>
                            <asp:ListItem>補休</asp:ListItem>
                            <asp:ListItem>公假</asp:ListItem>
                            <asp:ListItem>事假</asp:ListItem>
                            <asp:ListItem>病假</asp:ListItem>
                            <asp:ListItem>生理假</asp:ListItem>
                            <asp:ListItem>喪假</asp:ListItem>
                            <asp:ListItem>婚假</asp:ListItem>
                            <asp:ListItem>陪產假</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XTextBox id="XTextBox9" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="113px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.OtherType" CssClass="ldc-input-normal" HiddenExpress='BPMTem:LEAV_Leave_M.Type != "其他"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox8" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:LEAV_Leave_M.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
