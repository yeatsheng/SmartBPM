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
                        <font size="6"><strong>到府維修處理單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">●客戶資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        維修單號</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.MaintenanceSN" BorderStyle="None" width="130px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        客戶名稱</td>
                    <td width="150" colspan="2">
                        <aspxform:XTextBox id="XTextBox20" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.CustomerName" BorderStyle="None" width="130px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        聯 絡 人</td>
                    <td width="200" colspan="2">
                        <aspxform:XTextBox id="XTextBox21" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Customer" BorderStyle="None" width="190px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td width="72">
                    </td>
                    <td width="72">
                    </td>
                    <td>
                    </td>
                    <td width="97">
                    </td>
                    <td width="97">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        連絡電話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox22" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Phone" BorderStyle="None" width="130px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        行動電話</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox23" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.CellPhone" BorderStyle="None" width="130px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        E-Mail</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox24" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.EMail" BorderStyle="None" width="190px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label">
                        地&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 址</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Adress" BorderStyle="None" width="680px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●處理情形 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="190" height="30" class="ldc-label">
                        追&nbsp;&nbsp;&nbsp;&nbsp; 蹤&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;人&nbsp;&nbsp;&nbsp;&nbsp;
                        員</td>
                    <td width="320" class="ldc-input-date" colspan="2">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Tracker" width="180px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="140" class="ldc-label">
                        維修人員</td>
                    <td width="160" class="ldc-input-date" colspan="2">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Maintenancer" width="120px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="220">
                    </td>
                    <td width="90">
                    </td>
                    <td>
                    </td>
                    <td width="75">
                    </td>
                    <td width="85">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        約定維修日期-時間</td>
                    <td class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.MaintenanceDate" BorderWidth="1" BorderColor="#DCDCDC" Width="170px" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        完修日期</td>
                    <td class="ldc-input-date-1" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker5" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.CompleteDate" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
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
                        檢&nbsp;&nbsp;&nbsp;&nbsp; 測&nbsp;&nbsp;&nbsp;&nbsp; 結&nbsp;&nbsp;&nbsp;&nbsp; 果</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Result" width="605px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        維&nbsp;修&nbsp;處&nbsp;理&nbsp;項 目</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.MaintenanceItem" width="605px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        費&nbsp;&nbsp;&nbsp;&nbsp; 用&nbsp;&nbsp;&nbsp;&nbsp; 項&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;目</td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.ExpenseItem" ForeColor="#6BB6AE" Width="220px">
                            <asp:ListItem>保固期間內，免費維修</asp:ListItem>
                            <asp:ListItem>逾保固期，須收取維修費用</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label" colspan="4">
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" hiddenexpress="BPMTem:HOME_HomeMaintanenceProc_M.ExpenseItem!='逾保固期，須收取維修費用'">
                            <tbody>
                                <tr>
                                    <td width="230" class="ldc-label">
                                        費&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 用</td>
                                    <td width="160" align="left">
                                        <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.Amount" width="130px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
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
                        收&nbsp;&nbsp;&nbsp;&nbsp; 款&nbsp;&nbsp;&nbsp;&nbsp; 明&nbsp;&nbsp;&nbsp;&nbsp; 細</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XCheckBox id="XCheckBox1" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.ReceivePayment" ForeColor="#6BB6AE" Width="80px" Text="已收款"></aspxform:XCheckBox>
                        <aspxform:XDateTimePicker id="XDateTimePicker6" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.ReceivePaymentDate" BorderWidth="1" BorderColor="#DCDCDC" HiddenExpress="BPMTem:HOME_HomeMaintanenceProc_M.ReceivePayment !=1"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        發票號碼</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.InvoiceNum" width="130px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" DisableExpress="BPMTem:HOME_HomeMaintanenceProc_M.ReceivePayment !=1"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        抬&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 頭</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:HOME_HomeMaintanenceProc_M.InvoiceTitle" width="80px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" DisableExpress="BPMTem:HOME_HomeMaintanenceProc_M.ReceivePayment !=1"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
    </form>
</body>
</html>
