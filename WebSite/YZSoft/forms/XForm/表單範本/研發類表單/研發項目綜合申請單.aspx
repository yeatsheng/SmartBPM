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
                        <font size="6"><strong>研發項目綜合申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="78" height="30" align="center" class="ldc-label">
                        訂購單號</td>
                    <td width="163" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="98">
                    </td>
                    <td width="102" class="ldc-input-date">
                    </td>
                    <td width="99">
                    </td>
                    <td width="78" class="ldc-label">
                        訂購日期</td>
                    <td width="165" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●研發項目資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="40" class="ldc-label">
                        項&nbsp; &nbsp;目&nbsp; 編&nbsp; 號</td>
                    <td width="263">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.ItemNumber" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        開&nbsp; 始 日&nbsp;期</td>
                    <td width="266" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.StartDate" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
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
                    <td height="40" class="ldc-label">
                        項 &nbsp; 目&nbsp; 名&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.ItemName" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        項目負責人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.ItemPrincioal" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="40" class="ldc-label">
                        研發進展情況</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" style="HEIGHT: 26px; WIDTH: 545px" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.Progress" ForeColor="#6BB6AE" RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>按計畫進行</asp:ListItem>
                            <asp:ListItem>超前進度</asp:ListItem>
                            <asp:ListItem>延遲</asp:ListItem>
                            <asp:ListItem>停頓</asp:ListItem>
                            <asp:ListItem>尚未開發</asp:ListItem>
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
                    <td height="69" class="ldc-label">
                        影響進度原因</td>
                    <td colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.Influences" ForeColor="#6BB6AE" Width="156px" Font-Size="Small" Height="220px">
                            <asp:ListItem>計畫性調整</asp:ListItem>
                            <asp:ListItem>設備、材料未到位</asp:ListItem>
                            <asp:ListItem>協作關係影響</asp:ListItem>
                            <asp:ListItem>資金未落實</asp:ListItem>
                            <asp:ListItem>市場需求變化</asp:ListItem>
                            <asp:ListItem>核心技術流失</asp:ListItem>
                            <asp:ListItem>重大不可抗因素</asp:ListItem>
                            <asp:ListItem>其他因素</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.InfluencesReason" BorderStyle="None" width="225px" BorderWidth="1px" BorderColor="GhostWhite" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" HiddenExpress='BPMTem:RAD_ResearchAndDevelopment_M.Influences !="其他因素"'></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●參與研發人員情況 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        人員變動</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.PersonnelChanges" ForeColor="#6BB6AE" Width="96px" RepeatDirection="Horizontal">
                            <asp:ListItem>是</asp:ListItem>
                            <asp:ListItem>否</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="234">
                    </td>
                    <td width="126">
                    </td>
                    <td width="256">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        變動原因</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.ChangeReason" BorderStyle="None" width="564px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" DisableExpress='BPMTem:RAD_ResearchAndDevelopment_M.PersonnelChanges!= "是"'></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●安全性 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="134" height="29" class="ldc-label">
                        是否發生不良事件</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.AdverseEvents" ForeColor="#6BB6AE" Width="96px" RepeatDirection="Horizontal">
                            <asp:ListItem>是</asp:ListItem>
                            <asp:ListItem>否</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="223">
                    </td>
                    <td width="133">
                    </td>
                    <td width="272">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        說&nbsp;&nbsp;&nbsp;&nbsp;明&nbsp; &nbsp;&nbsp;&nbsp;原&nbsp;&nbsp;&nbsp; 因</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.Explain" BorderStyle="None" width="539px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" DisableExpress='BPMTem:RAD_ResearchAndDevelopment_M.AdverseEvents != "是"'></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="5">
                        <font size="4">●計畫執行情況 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label-1">
                        進度</td>
                    <td width="2">
                    </td>
                    <td width="200" class="ldc-label-1">
                        目標</td>
                    <td width="2">
                    </td>
                    <td width="350" class="ldc-label-1">
                        目標的完成情況</td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td width="2">
                    </td>
                    <td width="223">
                    </td>
                    <td width="2">
                    </td>
                    <td width="272">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:RAD_ReserchAndDevelopment_Implementation_D.Schedule" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="2">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:RAD_ReserchAndDevelopment_Implementation_D.Target" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:RAD_ReserchAndDevelopment_Implementation_D.Completion" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="20">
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
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="RAD_ReserchAndDevelopment_Implementation_D"></aspxform:XAddBlockButton>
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
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="3">
                        <font size="4">●效益 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="400" height="26" class="ldc-label-1">
                        直接效益</td>
                    <td width="1">
                    </td>
                    <td width="400" class="ldc-label-1">
                        間接效益</td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:RAD_ReserchAndDevelopment_Benefit_D.DirectBenefit" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:RAD_ReserchAndDevelopment_Benefit_D.IndirectBenefit" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td>
                        <aspxform:XAddBlockButton id="XAddBlockButton2" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="RAD_ReserchAndDevelopment_Benefit_D"></aspxform:XAddBlockButton>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●結論 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td height="25" class="ldc-label" colspan="4">
                        <aspxform:XRadioButtonList id="XRadioButtonList5" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.Result" ForeColor="#6BB6AE" Width="225px" RepeatDirection="Horizontal">
                            <asp:ListItem>同意繼續研發</asp:ListItem>
                            <asp:ListItem>項目終止</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td width="129" height="30">
                    </td>
                    <td width="353">
                    </td>
                    <td width="104" class="ldc-label-r">
                        評估主管簽名</td>
                    <td width="175">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.SupervisorSignature" BorderStyle="None" width="175px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="28">
                    </td>
                    <td>
                    </td>
                    <td height="30" class="ldc-label-r">
                        評估日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:RAD_ResearchAndDevelopment_M.EvaluationDate" BorderStyle="None" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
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
    </form>
</body>
</html>
