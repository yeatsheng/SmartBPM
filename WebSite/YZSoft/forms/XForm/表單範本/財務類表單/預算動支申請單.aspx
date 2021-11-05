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
                        <font size="6"><strong>預算動支申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="50" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Name" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Department" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="101" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="143">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Job" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●經費資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="150" height="30" class="ldc-label">
                        經費來源</td>
                    <td width="250">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Source" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="150" class="ldc-label">
                        預&nbsp; 算&nbsp; 數</td>
                    <td width="250">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.BudgetNumber" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        需求日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.NeedDate" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        以支用數</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_M.Spend" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="5">
                        <font size="4">●支出項目 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="25" class="ldc-label-1">
                        預算科目</td>
                    <td width="300" class="ldc-label-1">
                        名稱、規格、用途</td>
                    <td width="100" class="ldc-label-1">
                        數量</td>
                    <td width="150" class="ldc-label-1">
                        單價</td>
                    <td width="150" class="ldc-label-1">
                        總價</td>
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
                    <td height="30" align="center">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_D.Subject" width="90px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_D.Specification" width="280px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_D.Quantity" width="90px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_D.UnitPrice" width="130px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:AFB_ApplicationForBudget_D.Amount" width="130px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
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
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="AFB_ApplicationForBudget_D"></aspxform:XAddBlockButton>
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
