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
            <link href="~/yzsoft/forms/style/css/ldc.css?v=22112232111131066" rel="stylesheet" />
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
                        <strong><font size="6">人事進用單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.SN" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" ForeColor="Red" width="157px" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Width="144px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="28" align="left" class="ldc-tit" colspan="8">
                        <font color="#df6033"><font size="4">●&nbsp;申請資訊</font> </font></td>
                </tr>
                <tr>
                    <td height="16" colspan="8">
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="90" height="30" class="ldc-label">
                        姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 名</td>
                    <td width="91">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Name" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress="1" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="90" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="112">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Department" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress="1" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="60" class="ldc-label">
                        職稱</td>
                    <td width="108" class="ldc-input-select">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Job" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress="1" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="73" class="ldc-label">
                        到職日</td>
                    <td width="147" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.WorkDay" BorderWidth="1px" BorderColor="Gainsboro" Width="80px"></aspxform:XDateTimePicker>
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
                    <td width="70" height="34" align="center" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 缺</td>
                    <td class="ldc-input-select-1" style="BORDER-LEFT: medium none">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.JobOpening" BorderStyle="None" Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>遞補職缺</asp:ListItem>
                            <asp:ListItem>新增職缺</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                    <td class="ldc-label">
                        工作內容</td>
                    <td align="left" colspan="5">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.WorkContent" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td class="ldc-label" rowspan="3">
                        薪&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 資</td>
                    <td height="26" colspan="7">
                        <aspxform:XLabel id="XLabel2" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="月支酬金" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Salary" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="109px" BorderWidth="1px" BorderColor="Gainsboro" Height="25px" DisableExpress='Global.StepName !="人事部主管"' CssClass="ldc-input-normal" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel4" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="薪點，折合酬金數額" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Salary2" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="109px" BorderWidth="1px" BorderColor="Gainsboro" Height="25px" DisableExpress='Global.StepName !="人事部主管"' CssClass="ldc-input-normal" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel5" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="元" Font-Size="Small"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="2" colspan="7">
                    </td>
                </tr>
                <tr>
                    <td height="18" colspan="7">
                        <aspxform:XLabel id="XLabel6" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="特殊加給" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.SpecialBenefit" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="109px" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress='Global.StepName !="人事部主管"' CssClass="ldc-input-normal" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="元、職務加給" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.DutyPay" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="109px" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress='Global.StepName !="人事部主管"' CssClass="ldc-input-normal" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="元，合計" Font-Size="Small"></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:PES_PersonnelEntrySheet_M.Total" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="109px" BorderWidth="1px" BorderColor="Gainsboro" DisableExpress="1" CssClass="ldc-input-normal" Format="type:currency;pfx:$;.0" TextAlign="Right" Express="BPMTem:PES_PersonnelEntrySheet_M.Salary+BPMTem:PES_PersonnelEntrySheet_M.Salary2+BPMTem:PES_PersonnelEntrySheet_M.SpecialBenefit+BPMTem:PES_PersonnelEntrySheet_M.DutyPay"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel7" runat="server" ValueToDisplayText ForeColor="#6BB6AE" text="元" Font-Size="Small"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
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
