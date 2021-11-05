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
   <link href="~/yzsoft/forms/style/css/ldc.css?v=221120111131066" rel="stylesheet" />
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
                        <font size="6"><strong>差旅費報支單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="150" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" ForeColor="Red" width="200px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="50">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="150" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:TRA_TravelReport_M.Date" Width="177px"></aspxform:XDateTimePicker>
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
                        <font size="4">●申請人資訊</font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="110" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="126">
                        <aspxform:XTextBox id="XTextBox2" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="126">
                        <aspxform:XTextBox id="XTextBox3" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="127">
                        <aspxform:XTextBox id="XTextBox13" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td width="115" height="27" class="ldc-label">
                        出差時間</td>
                    <td width="268" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:TRA_TravelReport_M.TravelStartTime" Width="200px" Type="TimeMinutes30" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                    <td width="121" class="ldc-label">
                        結束時間</td>
                    <td width="250" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:TRA_TravelReport_M.TravelEndTime" Width="200px" Type="TimeMinutes30" Height="25px"></aspxform:XDateTimePicker>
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
                        出差事由</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="569px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.TravelReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        出差地點</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="570px" BorderWidth="1px" BorderColor="Gainsboro" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_M.TravelPlace" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="54" class="ldc-tit" colspan="17">
                        <font size="4">●出差費用支出核銷明細</font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="37" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="1">
                    </td>
                    <td width="115" class="ldc-label-1">
                        日期</td>
                    <td width="2">
                    </td>
                    <td width="82" class="ldc-label-1">
                        交通費</td>
                    <td width="2">
                    </td>
                    <td width="82" class="ldc-label-1">
                        住宿費</td>
                    <td width="2">
                    </td>
                    <td width="82" class="ldc-label-1">
                        雜膳費</td>
                    <td width="2">
                    </td>
                    <td width="89" class="ldc-label-1">
                        交際費</td>
                    <td width="2">
                    </td>
                    <td width="85" class="ldc-label-1">
                        郵電</td>
                    <td width="2">
                    </td>
                    <td width="82" class="ldc-label-1">
                        其他</td>
                    <td width="2">
                    </td>
                    <td width="82" class="ldc-label-1">
                        金額總計</td>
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
                    <td height="24">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BackColor="White" ForeColor="#6BB6AE" BorderWidth="1" BorderStyle="None" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td align="center" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:TRA_TravelReport_Expense_D.Date" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.TransportFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.AccommodationFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.MealFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.CommunicationFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.PostFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.OtherFee" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" XDataBind="BPMTem:TRA_TravelReport_Expense_D.TotalFee" CssClass="ldc-input-normal" TextAlign="Right" Express="BPMTem:TRA_TravelReport_Expense_D.TransportFee + BPMTem:TRA_TravelReport_Expense_D.AccommodationFee + BPMTem:TRA_TravelReport_Expense_D.MealFee + BPMTem:TRA_TravelReport_Expense_D.CommunicationFee + BPMTem:TRA_TravelReport_Expense_D.PostFee + BPMTem:TRA_TravelReport_Expense_D.OtherFee"></aspxform:XTextBox>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="18" colspan="17">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" ForeColor="#6BB6AE" BorderStyle="None" Text="新增一筆" DataSource="BPMTem" TableName="TRA_TravelReport_Expense_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" height="16" class="ldc-tit">
                        <font size="4">●簽核歷程 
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
