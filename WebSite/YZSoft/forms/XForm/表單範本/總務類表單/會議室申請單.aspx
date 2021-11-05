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
        <table width="800" align="center" class="ldc-tit" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center">
                        <strong><font size="6">會議室申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" ForeColor="Red" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:MEET_MeetingRoom_M.Date" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">● 申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="102" height="26" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" width="124px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox8" runat="server" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="154">
                        <aspxform:XTextBox id="XTextBox14" runat="server" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●&nbsp;會議資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="94" height="30" class="ldc-label">
                        會議名稱</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox2" runat="server" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.MeetingName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="88" class="ldc-label">
                        會議時間</td>
                    <td width="166" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:MEET_MeetingRoom_M.MeetingTime" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                    </td>
                    <td width="88" class="ldc-label">
                        會議地點</td>
                    <td width="170">
                        <aspxform:XTextBox id="XTextBox10" runat="server" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.MeetingPlace" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        負&nbsp; 責&nbsp; 人</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XTextBox id="XTextBox7" runat="server" width="122px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.Principal" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="DisplayName->BPMTem:MEET_MeetingRoom_M.Principal"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        使用部門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" width="138px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.UseDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" ForeColor="#6BB6AE" BorderColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="OUName->BPMTem:MEET_MeetingRoom_M.UseDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        參與人數</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.People" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="人"></aspxform:XLabel>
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
                        會議室<br />
                        有無損壞</td>
                    <td colspan="5">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:MEET_MeetingRoom_M.Broken" Width="97px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>無</asp:ListItem>
                            <asp:ListItem>有</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox5" runat="server" width="656px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.BrokenItem" CssClass="ldc-input-normal" HiddenExpress='BPMTem:MEET_MeetingRoom_M.Broken != "有"'></aspxform:XTextBox>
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
                        使用部門<br />
                        負責人</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox18" runat="server" width="657px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" XDataBind="BPMTem:MEET_MeetingRoom_M.UsePrincipal" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
