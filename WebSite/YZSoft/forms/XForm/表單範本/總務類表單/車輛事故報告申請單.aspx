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
       <link href="~/yzsoft/forms/style/css/ldc.css?v=221102230111131066" rel="stylesheet" />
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
    .yz-xform-grid-opt-cnt{display:none !important;}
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
                        <strong><font size="6">車輛事故報告申請單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="150" class="ldc-input" colspan="2">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="150px" ForeColor="Red" BackColor="#E1DCD9" XDataBind="BPMTem:CAR_CarAccident_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BackColor="#E1DCD9" XDataBind="BPMTem:CAR_CarAccident_M.Date" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">● 申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="102" height="26" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="124px" XDataBind="BPMTem:CAR_CarAccident_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="154">
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●&nbsp;事故資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        車&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 號</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.CarNumber" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        出車事由</td>
                    <td width="150">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.OutReason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        責任歸屬</td>
                    <td width="150">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" BorderStyle="None" ForeColor="#6BB6AE" XDataBind="BPMTem:CAR_CarAccident_M.Responsibility" Width="125px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>我方</asp:ListItem>
                            <asp:ListItem>他方</asp:ListItem>
                        </aspxform:XRadioButtonList>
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
                    <td height="28" class="ldc-label">
                        發生日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMTem:CAR_CarAccident_M.HappenDate"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        發生地點</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.HappenPlace" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        確認單位</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" XDataBind="BPMTem:CAR_CarAccident_M.UnitName" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="26" class="ldc-label">
                        事故原因</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="635px" XDataBind="BPMTem:CAR_CarAccident_M.Reason" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="635px" XDataBind="BPMTem:CAR_CarAccident_M.Approach" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●&nbsp;對方資料 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="102" height="30" class="ldc-label">
                        姓&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;名</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" XDataBind="BPMTem:CAR_CarAccident_M.OtherName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="104" class="ldc-label">
                        電 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 話</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="100px" XDataBind="BPMTem:CAR_CarAccident_M.OtherPhoneNumber" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="154">
                    </td>
                    <td width="99">
                    </td>
                    <td>
                    </td>
                    <td width="142">
                    </td>
                    <td width="158">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        性&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; 別</td>
                    <td colspan="2">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" XDataBind="BPMTem:CAR_CarAccident_M.Gender" Width="125px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>男性</asp:ListItem>
                            <asp:ListItem>女性</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        年&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 齡</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="83px" XDataBind="BPMTem:CAR_CarAccident_M.Old" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="歲"></aspxform:XLabel>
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
                        地&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; 址</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="200px" XDataBind="BPMTem:CAR_CarAccident_M.Address" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;註</td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="200px" XDataBind="BPMTem:CAR_CarAccident_M.Note" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="47" class="ldc-tit">
                        <font size="4">● 簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="800" align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
