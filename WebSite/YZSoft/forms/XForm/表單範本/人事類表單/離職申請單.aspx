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
                <link href="~/yzsoft/forms/style/css/ldc.css?v=221122111131066" rel="stylesheet" />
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
                        <font size="6"><strong>離職申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="164" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" width="157px" ForeColor="Red" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="130" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:RES_Resign_M.Date" Height="25px" Width="144px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●申請人離職資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="116" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="135">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="116" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="135">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="116" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        到職日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:RES_Resign_M.EmploymentDate" Height="25px" Width="110px"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        預計離職日</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:RES_Resign_M.ResignDate" Height="25px" Width="110px"></aspxform:XDateTimePicker>
                    </td>
                    <td align="left" class="ldc-label">
                        離職原因</td>
                    <td class="ldc-input-select">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:RES_Resign_M.Reason" Height="25px" Width="99px" XDataSource>
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>環境(氣氛)不佳</asp:ListItem>
                            <asp:ListItem>志趣不合</asp:ListItem>
                            <asp:ListItem>健康原因</asp:ListItem>
                            <asp:ListItem>結婚、生育</asp:ListItem>
                            <asp:ListItem>出國、服役</asp:ListItem>
                            <asp:ListItem>進修</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.OtherReason" CssClass="ldc-input-normal" HiddenExpress='BPMTem:RES_Resign_M.Reason != "其他"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td colspan="2">
                    </td>
                </tr>
                <tr>
                    <td class="ldc-label" rowspan="3">
                        離&nbsp; 職&nbsp; 後<br />
                        通&nbsp; 訊&nbsp; 處</td>
                    <td height="30" colspan="5">
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" ValueToDisplayText CssClass="ldc-color-blue" text="聯絡電話：" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderColor="Gainsboro" BorderWidth="1px" width="131px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.Phone" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" colspan="5">
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" ValueToDisplayText CssClass="ldc-color-blue" text="通訊地址：" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderColor="Gainsboro" BorderWidth="1px" width="427px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.Address" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="3">
                        <font size="4">●會談紀錄 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="96" height="30" class="ldc-label">
                        部門主管</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="Gainsboro" BorderWidth="1px" width="648px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.SupervisorMeeting" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="500">
                    </td>
                    <td width="161">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        部門經理</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderColor="Gainsboro" BorderWidth="1px" width="648px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder BorderStyle="None" XDataBind="BPMTem:RES_Resign_M.ManagerMeeting" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
