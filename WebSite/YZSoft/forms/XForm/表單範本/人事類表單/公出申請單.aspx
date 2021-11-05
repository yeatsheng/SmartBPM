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
   <link href="~/yzsoft/forms/style/css/ldc.css?v=22113020111131066" rel="stylesheet" />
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
                        <font size="6"><strong>公出申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="103" height="26" class="ldc-label">
                        申請單號</td>
                    <td width="156" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.SN" ForeColor="Red" BorderStyle="None" BorderColor="#DCDCDC" width="100%" BackColor="#E1DCD9">表單會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="103">
                    </td>
                    <td width="156">
                    </td>
                    <td width="103" class="ldc-label">
                        申請日期</td>
                    <td width="156" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.Date" BorderStyle="None" BorderColor="Gainsboro" BackColor="#E1DCD9" BorderWidth="1px" Width="154px" Height="25px" Font-Bold="True"></aspxform:XDateTimePicker>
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
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="102" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.Name" BorderStyle="None" BorderColor="Gainsboro" width="145px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                    </td>
                    <td width="102" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="151">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.Department" BorderStyle="None" BorderColor="Gainsboro" width="144px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                    </td>
                    <td width="107" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="146">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.Job" BorderStyle="None" BorderColor="Gainsboro" width="141px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.Agent" BorderStyle="None" BorderColor="Gainsboro" width="118px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="Solid" BorderColor="#6BB6AE" Width="21px" DataMap="DisplayName->BPMTem:OFF_OfficialOut_M.Agent;LeaderTitle->BPMTem:OFF_OfficialOut_M.AgentJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.AgentDepartment" BorderStyle="None" BorderColor="Gainsboro" width="121px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="Solid" BorderColor="#6BB6AE" Width="21px" DataMap="OUName->BPMTem:OFF_OfficialOut_M.AgentDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.AgentJob" BorderStyle="None" BorderColor="Gainsboro" width="143px" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">● 公出資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        開始時間</td>
                    <td width="256" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.StartDate" BorderColor="#DCDCDC" BorderWidth="1" Width="200px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td width="100" height="30" class="ldc-label">
                        結束時間</td>
                    <td width="253" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.EndDate" BorderColor="#DCDCDC" BorderWidth="1" Width="200px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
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
                    <td width="100" height="30" class="ldc-label">
                        公出事由</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:OFF_OfficialOut_M.OutReason" BorderStyle="None" BorderColor="#DCDCDC" width="100%" BorderWidth="1" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="7">
                        <font size="4">●公出規劃 
                        <hr />
                        <font size="5"></font></font></td>
                </tr>
                <tr>
                    <td width="40" height="19" class="ldc-label-1">
                        序號</td>
                    <td width="2">
                    </td>
                    <td width="144" class="ldc-label-1">
                        日期</td>
                    <td width="2">
                    </td>
                    <td width="195" class="ldc-label-1">
                        拜訪對象</td>
                    <td width="2">
                    </td>
                    <td width="377" align="left" class="ldc-label-1">
                        預定完成任務</td>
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
                </tr>
                <tr>
                    <td height="23">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" BackColor="White" BorderWidth="1" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:OFF_OfficialOut_Plan_D.Date" BorderColor="Gainsboro" BorderWidth="1px" Width="132px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:OFF_OfficialOut_Plan_D.Visit" BorderStyle="None" BorderColor="Gainsboro" width="100%" Max="0" Min="0" BorderWidth="1px" CssClass="ldc-input-normal" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:OFF_OfficialOut_Plan_D.ScheduledTask" BorderStyle="None" BorderColor="#DCDCDC" width="100%" BorderWidth="1" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="18">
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
                    <td height="18" colspan="7">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="OFF_OfficialOut_Plan_D"></aspxform:XAddBlockButton>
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
