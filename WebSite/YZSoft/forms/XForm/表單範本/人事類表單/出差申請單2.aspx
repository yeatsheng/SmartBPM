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
           <link href="~/yzsoft/forms/style/css/ldc.css?v=221111131066" rel="stylesheet" />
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
   /* .yz-xform-grid-opt-cnt{display:none !important;}*/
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
        <table width="783" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="79" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="157" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="144px" ForeColor="Red" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="101">
                    </td>
                    <td width="101" class="ldc-input-date">
                    </td>
                    <td width="99">
                    </td>
                    <td width="79" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="149" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:TRAA_TravelApplication2_M.Date" Width="150px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                </tr>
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
                    <td width="104" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox12" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox13" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="142">
                        <aspxform:XTextBox id="XTextBox14" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="137px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox15" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="109px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.Agent" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" BorderColor="#6BB6AE" ForeColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="DisplayName->BPMTem:TRAA_TravelApplication2_M.Agent;LeaderTitle->BPMTem:TRAA_TravelApplication2_M.AgentJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="111px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.AgentDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" BorderColor="#6BB6AE" ForeColor="#6BB6AE" BorderStyle="Solid" Width="21px" DataMap="OUName->BPMTem:TRAA_TravelApplication2_M.AgentDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="136px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.AgentJob" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="54" class="ldc-tit" colspan="4">
                        <font size="4"><font color="#df6033">●</font>出差資訊</font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="97" height="30" class="ldc-label">
                        出 差 類 型</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:TRAA_TravelApplication2_M.Type" Width="196px" RepeatDirection="Horizontal">
                            <asp:ListItem>國內</asp:ListItem>
                            <asp:ListItem>國外</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="地址" HiddenExpress='BPMTem:TRAA_TravelApplication2_M.Type !="國內"'></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="480px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.TravelAdd" CssClass="ldc-input-normal" HiddenExpress='BPMTem:TRAA_TravelApplication2_M.Type !="國內"'></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="國家" HiddenExpress='BPMTem:TRAA_TravelApplication2_M.Type !="國外"'></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox6" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="154px" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.TravelCountry" CssClass="ldc-input-normal" HiddenExpress='BPMTem:TRAA_TravelApplication2_M.Type !="國外"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="326">
                    </td>
                    <td width="96">
                    </td>
                    <td width="243">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        出 差 時 間</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:TRAA_TravelApplication2_M.StartDate" Width="219px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        結束時間</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:TRAA_TravelApplication2_M.EndDate" Width="175px" Height="25px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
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
                        出 差 事 由</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.TravelReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="23" class="ldc-label">
                        交 通 工 具</td>
                    <td class="ldc-input-select-1" colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:TRAA_TravelApplication2_M.Transportation" Width="600px" RepeatDirection="Horizontal">
                            <asp:ListItem>火車</asp:ListItem>
                            <asp:ListItem>公民營客運</asp:ListItem>
                            <asp:ListItem>計程車</asp:ListItem>
                            <asp:ListItem>飛機</asp:ListItem>
                            <asp:ListItem>自用車</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.TravelReason" CssClass="ldc-input-normal" HiddenExpress="BPMTem:TRAA_TravelApplication2_M.Transportation !='其他'"></aspxform:XTextBox>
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
                        需協辦事項</td>
                    <td class="ldc-input-select-1" colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList2" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:TRAA_TravelApplication2_M.ToDo" Width="600px" RepeatDirection="Horizontal">
                            <asp:ListItem>護照</asp:ListItem>
                            <asp:ListItem>機票訂購</asp:ListItem>
                            <asp:ListItem>簽證</asp:ListItem>
                            <asp:ListItem>台胞證</asp:ListItem>
                            <asp:ListItem>住宿訂房</asp:ListItem>
                            <asp:ListItem>工作證</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_M.OtherToDo" CssClass="ldc-input-normal" HiddenExpress="BPMTem:TRAA_TravelApplication2_M.ToDo != '其他'"></aspxform:XTextBox>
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
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" style="BORDER-BOTTOM: medium none" colspan="7">
                        <font size="4">●出差規劃 
                        <hr />
                        <font size="5"></font></font></td>
                </tr>
                <tr>
                    <td width="40" height="28" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        序號</td>
                    <td width="2">
                    </td>
                    <td width="149" class="ldc-label-1" style="BORDER-LEFT: medium none">
                        日期</td>
                    <td width="2">
                    </td>
                    <td width="193" class="ldc-label-1">
                        拜訪對象</td>
                    <td width="2">
                    </td>
                    <td width="373" align="left" class="ldc-label-1">
                        預定完成任務</td>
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
                </tr>
                <tr>
                    <td height="24" style="BORDER-TOP: medium none">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BackColor="White" BorderWidth="1" ForeColor="#6BB6AE" BorderStyle="None" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:TRAA_TravelApplication2_Plan_D.Date" Width="134px"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_Plan_D.VisitPeople" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:TRAA_TravelApplication2_Plan_D.Scheduled" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="18" colspan="7">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" TableName="TRAA_TravelApplication2_Plan_D" DataSource="BPMTem" Text="新增一筆"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" height="48" class="ldc-tit">
                        <font size="4">●簽核歷程 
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
