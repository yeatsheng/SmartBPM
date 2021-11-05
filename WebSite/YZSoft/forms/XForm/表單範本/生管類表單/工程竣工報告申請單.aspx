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
                        <font size="6"><strong>工程竣工報告申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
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
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        契約標號</td>
                    <td width="280">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ContractSN" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="180px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.Address" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="575px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="54" class="ldc-tit" colspan="6">
                        <font size="4">●竣工資訊 </font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td height="30" align="center" class="ldc-label-1" colspan="6">
                        本工程已於中華民國 
                        <aspxform:XTextBox id="XTextBox22" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.StartYear" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="80px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Height="25px"></aspxform:XTextBox>
                        &nbsp;年 
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.StartMonth" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="80px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Height="25px"></aspxform:XTextBox>
                        &nbsp;月 
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.StartDay" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="80px" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right" Height="25px"></aspxform:XTextBox>
                        &nbsp;日全部竣工</td>
                </tr>
                <tr>
                    <td width="155" height="3">
                    </td>
                    <td width="239">
                    </td>
                    <td width="72">
                    </td>
                    <td width="88">
                    </td>
                    <td width="97">
                    </td>
                    <td width="107">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        承辦機關</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ContractAgency" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label" colspan="2">
                        契約規定工期</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.Duration" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        承 包 商</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.Contractor" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label" colspan="2">
                        核定延長工期</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ExtendDuration" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="170px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.StartDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label" colspan="2">
                        契約規定<br />
                        竣工日期</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker5" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.CompletedDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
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
                        核定開工日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker7" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ApprovedStartDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label" colspan="2">
                        核定竣工日期</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ApprovedCompletedDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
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
                        實際開工日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker6" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ActualStartDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label" colspan="2">
                        實際竣工日期</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:COM_CompletedWork_M.ActualCompletedDate" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" height="50" align="left" class="ldc-tit">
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
