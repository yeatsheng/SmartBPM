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
        <table width="800" align="center" class="ldc-tit" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center">
                        <strong><font size="6">住宿申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.SN" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" BackColor="#E1DCD9" ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="84" height="35" class="ldc-label">
                        姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; 名</td>
                    <td width="127">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Name" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="66" class="ldc-label">
                        性&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; 別</td>
                    <td width="120">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Gender" ForeColor="#6BB6AE" Width="112px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>男性</asp:ListItem>
                            <asp:ListItem>女性</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="80" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;門</td>
                    <td width="122">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Department" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="36" class="ldc-label">
                        分機</td>
                    <td width="121">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Extension" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="35" class="ldc-label">
                        出 生 日 期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Birthday" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        到&nbsp; 職&nbsp; 日</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.OnTheJobDay" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        身&nbsp; 分&nbsp; 證<br />
                        字&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;號</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.IdNumber" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        職稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Job" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="32" class="ldc-label">
                        戶 籍 地 址</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Address" width="515px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal" Height="26px"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        職編</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.StaffRank" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="35" class="ldc-label">
                        聯&nbsp;絡 電 話<br />
                        (住處)</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Tellphone" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        聯絡電話(手機)</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Cellphone" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        婚姻狀況</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Marriage" ForeColor="#6BB6AE" Width="276px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>未婚</asp:ListItem>
                            <asp:ListItem>已婚</asp:ListItem>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="35" class="ldc-label">
                        緊急聯絡人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.EmergencContact" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        關&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 係</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Relationship" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        聯絡電話</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox15" style="HEIGHT: 26px; WIDTH: 279px" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.ContactPhone" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="35" class="ldc-label">
                        聯絡人地址</td>
                    <td colspan="7">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.ContactAddress" width="684px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">● 申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="105" height="30" class="ldc-label">
                        申 &nbsp; 請&nbsp; 理&nbsp;&nbsp;由</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.ReasonForApplication" width="655px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="120">
                    </td>
                    <td width="124">
                    </td>
                    <td width="412">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        申請宿舍房型</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.DormRoom" ForeColor="#6BB6AE" Width="435px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>套房</asp:ListItem>
                            <asp:ListItem>單人房</asp:ListItem>
                            <asp:ListItem>兩人房</asp:ListItem>
                            <asp:ListItem>三人房</asp:ListItem>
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
                </tr>
                <tr>
                    <td height="38" class="ldc-label">
                        實際入宿日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker5" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.CheckInDate" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        入&nbsp; &nbsp;宿&nbsp; 房 &nbsp;型<br />
                        每&nbsp; &nbsp;人&nbsp; 租 &nbsp;金</td>
                    <td align="center">
                        <aspxform:XRadioButtonList id="XRadioButtonList4" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.Rent" ForeColor="#6BB6AE" Width="384px" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>套房/$3500</asp:ListItem>
                            <asp:ListItem>單人/$2300</asp:ListItem>
                            <asp:ListItem>兩人/$1900</asp:ListItem>
                            <asp:ListItem>三人/$1700</asp:ListItem>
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
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        入&nbsp; &nbsp;宿&nbsp; 地&nbsp; 址</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:STAY_StayRequisition_M.CheckInAddress" width="655px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
