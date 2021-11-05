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
       <link href="~/yzsoft/forms/style/css/ldc.css?v=22102230111131066" rel="stylesheet" />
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
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <font size="6"><strong>出差申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.SN" BackColor="#E1DCD9" ForeColor="Red" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Date" BackColor="#E1DCD9" BorderWidth="1px" BorderColor="Gainsboro" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="18" class="ldc-tit" colspan="6">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="118" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="138">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Name" width="131px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Department" width="131px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="142">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Job" width="137px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Agent" width="104px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="DisplayName->BPMTem:TRAA_TravelApplication1_M.Agent;LeaderTitle->BPMTem:TRAA_TravelApplication1_M.AgentJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.AgentDepartment" width="106px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="OUName->BPMTem:TRAA_TravelApplication1_M.AgentDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.AgentJob" width="137px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="21" class="ldc-tit" colspan="4">
                        <font size="4">● 出差資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="118" height="30" class="ldc-label">
                        開始時間</td>
                    <td width="262" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.StartDate" BorderWidth="1px" BorderColor="Gainsboro" Width="212px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td width="118" class="ldc-label">
                        結束時間</td>
                    <td width="265" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.EndDate" BorderWidth="1px" BorderColor="Gainsboro" Width="231px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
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
                    <td height="30" class="ldc-label">
                        出差地點</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.TravelAdd" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        出差事由</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.TravelReason" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label">
                        拜訪對象</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.VisitPeople" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        交通工具</td>
                    <td class="ldc-input-select">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.Transportation">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>火車</asp:ListItem>
                            <asp:ListItem>公民營客運</asp:ListItem>
                            <asp:ListItem>計程車</asp:ListItem>
                            <asp:ListItem>飛機</asp:ListItem>
                            <asp:ListItem>自用車</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:TRAA_TravelApplication1_M.OtherTransportation" width="148px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal" HiddenExpress='BPMTem:TRAA_TravelApplication1_M.Transportation !="其他"'></aspxform:XTextBox>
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
