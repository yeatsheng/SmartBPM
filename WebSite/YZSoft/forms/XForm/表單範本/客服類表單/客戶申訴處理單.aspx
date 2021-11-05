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
                        <font size="6"><strong>客戶申訴處理單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red" XDataBind="BPMTem:CUS_CustomerComplaint_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="BPMTem:CUS_CustomerComplaint_M.Date" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●客戶資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="127" height="30" class="ldc-label">
                        公司名稱</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" width="220px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.CustomerName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="124" class="ldc-label">
                        聯 絡 人</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="220px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Customer" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="134">
                    </td>
                    <td width="115">
                    </td>
                    <td>
                    </td>
                    <td width="114">
                    </td>
                    <td width="143">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        聯絡電話</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="220px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Phone" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        行動電話</td>
                    <td align="left" colspan="2">
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderStyle="None" width="220px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.CellPhone" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        E-Mail</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" width="600px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.EMail" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●申訴產品 
                        <hr color="tan" />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        產品名稱</td>
                    <td width="460" colspan="3">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="430px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.ProductName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        數&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 量</td>
                    <td width="100">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" width="80px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="170">
                    </td>
                    <td width="71">
                    </td>
                    <td width="170">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        申訴內容</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" width="650px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.ComplaintContent" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        客戶要求</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="650px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.CustomerClaim" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        處理方式</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="650px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Solution" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="50" class="ldc-tit" colspan="8">
                        <font size="4">●改善處理 </font> 
                        <hr color="tan" />
                    </td>
                </tr>
                <tr>
                    <td width="92" height="30" class="ldc-label">
                        受理單位</td>
                    <td width="107">
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderStyle="None" width="100px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.SolutionAgency" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="91" class="ldc-label">
                        受&nbsp; 理&nbsp; 人</td>
                    <td width="79">
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderStyle="None" width="70px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Assignee" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="90" class="ldc-label">
                        部門主管</td>
                    <td width="79">
                        <aspxform:XTextBox id="XTextBox21" runat="server" BorderStyle="None" width="70px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.Supervisor" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="90" class="ldc-label">
                        受理日期</td>
                    <td width="127" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:CUS_CustomerComplaint_M.SolutionDate"></aspxform:XDateTimePicker>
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
                        理賠原因</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" width="440px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.LoseMoneyReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        理賠金額</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox22" runat="server" BorderStyle="None" width="100px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.LoseMoney" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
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
                        問題分析</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="665px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.ProblemAnalysis" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        改善對策</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderStyle="None" width="665px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:CUS_CustomerComplaint_M.ImproveStrategy" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
