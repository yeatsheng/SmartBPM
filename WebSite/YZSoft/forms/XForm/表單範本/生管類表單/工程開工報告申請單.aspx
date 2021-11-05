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
                        <font size="6"><strong>工程開工報告申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:STA_StartWork_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:STA_StartWork_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="5">
                        <font size="4">●工程資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        工程名稱</td>
                    <td width="280" colspan="2">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:STA_StartWork_M.Name" BorderStyle="None" width="250px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        契約標號</td>
                    <td width="280">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:STA_StartWork_M.ContractSN" BorderStyle="None" width="180px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="59">
                    </td>
                    <td width="226">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        工程地點</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:STA_StartWork_M.Address" BorderStyle="None" width="575px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="54" class="ldc-tit" colspan="6">
                        <font size="4">●開工資訊 </font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td height="30" align="center" class="ldc-label-1" colspan="6">
                        本工程已於中華民國 
                        <aspxform:XTextBox id="XTextBox22" runat="server" XDataBind="BPMTem:STA_StartWork_M.StartYear" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" Height="25px"></aspxform:XTextBox>
                        &nbsp;年 
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:STA_StartWork_M.StartMonth" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" Height="25px"></aspxform:XTextBox>
                        &nbsp;月 
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:STA_StartWork_M.StartDay" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" Height="25px"></aspxform:XTextBox>
                        &nbsp;日正式開工</td>
                </tr>
                <tr>
                    <td width="170" height="3">
                    </td>
                    <td width="247">
                    </td>
                    <td width="80">
                    </td>
                    <td width="98">
                    </td>
                    <td width="104">
                    </td>
                    <td width="114">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        承&nbsp;包&nbsp;商</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:STA_StartWork_M.Contractor" BorderStyle="None" width="170px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label" colspan="2">
                        契約<br />
                        規定工期</td>
                    <td align="left" colspan="2">
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="日曆天"></aspxform:XLabel>
                        &nbsp;<aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:STA_StartWork_M.DurationCalendar" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                        &nbsp;&nbsp;<aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
                        <br />
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="工作天"></aspxform:XLabel>
                        &nbsp;<aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:STA_StartWork_M.DurationWork" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel4" runat="server" ForeColor="#6BB6AE" text="天"></aspxform:XLabel>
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
                        契約規定<br />
                        開工日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:STA_StartWork_M.StartDate" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label" colspan="2">
                        契約規定<br />
                        竣工日期</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:STA_StartWork_M.CompletedDate" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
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
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:STA_StartWork_M.Memo" BorderStyle="None" width="600px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="3">
                        <font size="4">●確認簽章 </font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="254" height="25" class="ldc-label-1">
                        提報單位<br />
                        (承包商全名)</td>
                    <td width="255" class="ldc-label-1">
                        監照單位<br />
                        (監照單位全名)</td>
                    <td width="255" class="ldc-label-1">
                        主辦單位<br />
                        (工程主辦機關全名)</td>
                </tr>
                <tr>
                    <td height="10">
                    </td>
                    <td>
                        <font color="silver"></font></td>
                    <td>
                        <font color="silver"></font></td>
                </tr>
                <tr>
                    <td height="90" align="center">
                        <p align="center">
                            <font color="silver">(公司及負責人印章)<aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td align="center">
                        <p align="center">
                            <font color="silver">(監照單位印章)<aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td align="center">
                        <p align="center">
                            <font color="silver">(主辦機關印章)<aspxform:XTextBox id="XTextBox16" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                        <p align="center">
                            <font color="silver"></font>
                        </p>
                    </td>
                    <td>
                        <p align="center">
                            <font color="silver"></font>
                        </p>
                    </td>
                    <td>
                        <p align="center">
                            <font color="silver"></font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="90" align="center">
                        <p align="center">
                            <font color="silver">(技師及工地負責人簽章)<aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td align="center">
                        <p align="center">
                            <font color="silver">(承辦人員簽章)<aspxform:XTextBox id="XTextBox20" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td align="center">
                        <p align="center">
                            <font color="silver">(主辦者簽章)<aspxform:XTextBox id="XTextBox21" runat="server" BorderStyle="None" width="230px" BorderWidth="1px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Gainsboro" CssClass="ldc-input-normal" Height="80px"></aspxform:XTextBox>
                            </font>
                        </p>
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
        <br />
    </form>
</body>
</html>
