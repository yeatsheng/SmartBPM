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
    <link href="~/yzsoft/forms/style/css/ldc.css?v=221002023111131066" rel="stylesheet" />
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
                    <td width="800" align="center" class="ldc-tit">
                        <strong><font size="6">人力需求申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Date" BackColor="#E1DCD9" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="25" align="left" class="ldc-tit" colspan="8">
                        <font color="#df6033"><font size="4">●&nbsp;申請資訊</font> </font></td>
                </tr>
                <tr>
                    <td height="16" colspan="8">
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        申&nbsp; 請 人</td>
                    <td width="94">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Name" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal input"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        需求部門</td>
                    <td width="99" class="ldc-input-select">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Department" Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>產品部</asp:ListItem>
                            <asp:ListItem>資訊部</asp:ListItem>
                            <asp:ListItem>客服部</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                    <td width="100" class="ldc-label">
                        職缺類別</td>
                    <td width="99" class="ldc-input-select">
                        <aspxform:XDropDownList id="XDropDownList3" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Job" Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>兼職人員</asp:ListItem>
                            <asp:ListItem>全職人員</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                    <td width="100" class="ldc-label">
                        申請原因</td>
                    <td width="151" class="ldc-input-select-1">
                        <aspxform:XDropDownList id="XDropDownList2" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Reason" Width="80px" Height="25px" XDataSource>
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>離職補缺</asp:ListItem>
                            <asp:ListItem>儲備人力</asp:ListItem>
                            <asp:ListItem>業務擴充</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.OtherReason" BorderStyle="None" width="124px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal input" HiddenExpress='BPMTem:PER_PersonNeed_M.Reason !="其他"'></aspxform:XTextBox>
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
                    <td height="30" align="center" class="ldc-label">
                        定編人數</td>
                    <td style="BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.FixedNum" BorderStyle="None" width="70px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" CssClass="ldc-color-white" text="人"></aspxform:XLabel>
                    </td>
                    <td class="ldc-label">
                        實際人數</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.ActualNum" BorderStyle="None" width="70px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" CssClass="ldc-color-white" text="人"></aspxform:XLabel>
                    </td>
                    <td align="left" class="ldc-label">
                        補增人數</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.AddNum" BorderStyle="None" width="70px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="人"></aspxform:XLabel>
                    </td>
                    <td class="ldc-label">
                        報到日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.CheckInDate" BorderWidth="1px" BorderColor="Gainsboro" Width="80px"></aspxform:XDateTimePicker>
                    </td>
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
                    <td height="28" align="center" class="ldc-label">
                        資格條件</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Qualification" BorderStyle="None" width="268px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        技&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 能</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Skill" BorderStyle="None" width="255px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                    <td colspan="4">
                    </td>
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        經&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 驗</td>
                    <td width="300" colspan="3">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.Experience" BorderStyle="None" width="267px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        工作說明</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:PER_PersonNeed_M.JobDescription" BorderStyle="None" width="252px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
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