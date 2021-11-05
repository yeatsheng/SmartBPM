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
           <link href="~/yzsoft/forms/style/css/ldc.css?v=21431011111066" rel="stylesheet" />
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
                        <strong><font size="6">公傷假報告書</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.SN" BorderStyle="None" ForeColor="Red" width="144px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Height="25px" Width="150px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="21" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="101" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.Name" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="107" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="133">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.Department" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="104" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="164">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.Job" BorderStyle="None" width="128px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●詳細資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="88" height="26" class="ldc-label">
                        發生時間</td>
                    <td class="ldc-input-date" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.HappenDate" BorderWidth="1" BorderColor="#DCDCDC" Height="25px" Width="180px" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td width="261">
                    </td>
                </tr>
                <tr>
                    <td height="26" class="ldc-label">
                        發生地點</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.HappenAdd" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="26" class="ldc-label">
                        發生原因</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.HappenReason" BorderStyle="None" width="100%" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="67" class="ldc-label">
                        證明文件</td>
                    <td colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.Certified" ForeColor="#6BB6AE">
                            <asp:ListItem>本報告書</asp:ListItem>
                            <asp:ListItem>診斷證明書－應檢附公立醫院或公保特約醫院出具之診斷書。</asp:ListItem>
                            <asp:ListItem>其他－於執勤或上下班途中意外受傷者，應檢附執勤或上下班位置關係圖。</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XAttachments id="XAttachments1" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.CertifiedDocument" width="100%" FileTypes="*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif" FileTypesDescription="Word,Excel,Pdf"></aspxform:XAttachments>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="26" class="ldc-label">
                        傷病名稱</td>
                    <td width="281">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.InjuredName" BorderStyle="None" width="285px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="132" class="ldc-label">
                        初次申請時間</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.FirstApplicationTime" BorderStyle="None" width="262px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="2">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="ldc-label">
                        擬申請公傷<br />
                        假起訖時間</td>
                    <td class="ldc-input-date" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.StartDate" BorderWidth="1" BorderColor="#DCDCDC" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="至"></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:INJ_JobInjuredLeave_M.EndDate" BorderWidth="1" BorderColor="#DCDCDC" Type="TimeMinutes15"></aspxform:XDateTimePicker>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
