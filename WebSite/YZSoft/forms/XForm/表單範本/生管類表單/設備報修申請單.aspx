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
    <link href="~/yzsoft/forms/style/css/ldc.css?v=221000322111131066" rel="stylesheet" />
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
                    <td width="800" align="center">
                        <font size="6"><strong>設備報修申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:DER_DeviceRepair_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" class="ldc-label">
                        報修日期</td>
                    <td width="135" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" XDataBind="BPMTem:DER_DeviceRepair_M.Date" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="7">
                        <font size="4">●報修資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        設備名稱</td>
                    <td width="200" colspan="2">
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="190px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DeviceName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        型&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 號</td>
                    <td width="110">
                        <aspxform:XTextBox id="XTextBox6" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Model" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        設備編號</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox1" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DeviceSN" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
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
                        報修人員</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox19" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="190px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Reporter" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        報修部門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox18" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.ReporterDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        報修時間</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:DER_DeviceRepair_M.ReporterDate" Width="120px" Height="25px"></aspxform:XDateTimePicker>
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
                    <td height="30" class="ldc-label">
                        故障原因</td>
                    <td colspan="6">
                        <aspxform:XTextBox id="XTextBox13" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="660px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.MalfunctionReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label">
                        管理人員<br />
                        檢測狀況</td>
                    <td colspan="6">
                        <aspxform:XTextBox id="XTextBox22" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="660px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Detect" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●修理資訊 </font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        故 障 等 級</td>
                    <td width="180">
                        <aspxform:XTextBox id="XTextBox3" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.MalfunctionLevel" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        起修時間</td>
                    <td width="130" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:DER_DeviceRepair_M.RepairStartDate" Width="120px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                    <td width="120" class="ldc-label">
                        完工時間</td>
                    <td width="130" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:DER_DeviceRepair_M.EndDate" Width="120px" Height="25px"></aspxform:XDateTimePicker>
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
                        設備管理員</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DeviceAdministrator" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        審批意見</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="370px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DevAdmApprove" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        部 門 經 理</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Manager" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        審批意見</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="370px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.ManaApprove" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        修 理 情 況</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox4" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="670px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.RepairSituation" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,4">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" style="BORDER-BOTTOM: white 1px solid" colspan="5">
                        <font size="4">●修理項目 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="75" height="23" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid">
                        更換項目</td>
                    <td class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none" colspan="2">
                        名稱規格</td>
                    <td width="76" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        數量</td>
                    <td width="146" class="ldc-label-1" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: medium none">
                        金額</td>
                </tr>
                <tr>
                    <td height="2" style="BORDER-TOP: medium none">
                    </td>
                    <td width="241" style="BORDER-TOP: medium none">
                    </td>
                    <td width="219" style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                </tr>
                <tr>
                    <td height="26" align="center">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" ForeColor="#6BB6AE" BorderWidth="1" BorderStyle="None" BackColor="White" Width="90%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="459px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_Repair_D.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="70px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_Repair_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_Repair_D.Amount" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                    </td>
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
                </tr>
                <tr>
                    <td height="28" class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100%" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_Repair_D.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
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
                </tr>
                <tr>
                    <td height="18" colspan="5">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="DER_DeviceRepair_Repair_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="3" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" colspan="5">
                    </td>
                </tr>
                <tr>
                    <td width="120" height="30" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="450" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" colspan="2">
                    </td>
                    <td width="80" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        小計</td>
                    <td width="150" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="140px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Total" CssClass="ldc-input-normal" TextAlign="Right" Express="sum(BPMTem:DER_DeviceRepair_Repair_D.Amount)"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="8">
                        <font size="4">●完成確認 </font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="180" height="30" class="ldc-label" colspan="3">
                        設備管理員結論</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox21" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="560px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DevAdmConclusion" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td width="100" height="3" colspan="2">
                    </td>
                    <td width="80">
                    </td>
                    <td width="125">
                    </td>
                    <td width="125">
                    </td>
                    <td width="120">
                    </td>
                    <td width="125">
                    </td>
                    <td width="125">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label" colspan="3">
                        設備管理員確認</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox25" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="195px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.DevAdmConfirm" CssClass="ldc-input-normal" Height="70px"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        報修人員確認</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox24" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="195px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.ReporterConfirm" CssClass="ldc-input-normal" Height="70px"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3" colspan="2">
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
                    <td width="89" height="30" class="ldc-label">
                        備註</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox20" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="640px" BorderStyle="None" XDataBind="BPMTem:DER_DeviceRepair_M.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
    </form>
</body>
</html>
