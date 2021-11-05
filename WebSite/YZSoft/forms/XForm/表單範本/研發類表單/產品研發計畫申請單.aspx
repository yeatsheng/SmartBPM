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
                        <strong><font size="6">產品研發計畫申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Date"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="5">
                        <font size="4">●申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="51" class="ldc-label">
                        項目編號</td>
                    <td width="200" colspan="3">
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" width="300px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ItemNumber"></aspxform:XTextBox>
                    </td>
                    <td width="250" class="ldc-label">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" Width="182px" Font-Size="Small" RepeatDirection="Horizontal" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.PassOrNot">
                            <asp:ListItem>通過</asp:ListItem>
                            <asp:ListItem>未通過</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="預計研發時間" HiddenExpress='BPMTem:PDP_ProductDevelopmentPlan_M.PassOrNot !="通過"'></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="138px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.PredictDevolopTime" HiddenExpress='BPMTem:PDP_ProductDevelopmentPlan_M.PassOrNot !="通過"'></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        項目名稱</td>
                    <td width="200" align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="300px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ItemName"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td width="200" height="42" class="ldc-label">
                        暫&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 定<br />
                        品名規格</td>
                    <td width="400" colspan="4">
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" width="680px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.TentativeProductSpecifications"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        描&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 述</td>
                    <td width="400" colspan="4">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" width="680px" BorderWidth="1" BorderColor="#DCDCDC" ForeColor="#6BB6AE" CssClass="ldc-input-normal" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Description">包含主要功能、外型及重量</aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●業務效益 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="40" class="ldc-label">
                        目 標 客 戶 群</td>
                    <td width="300" colspan="3">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.TargetCustomers"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        目標客戶群<br />
                        內部分類</td>
                    <td width="300">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.TargetCustomerClassification"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="40" class="ldc-label-l">
                        對客戶的價值</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ValueToCustomers"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        價&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 格</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Price"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="ldc-label">
                        與競爭對<br />
                        手的差異</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox23" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Difference"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        競爭情況</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Competition"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="ldc-label">
                        與整體戰<br />
                        的吻合度</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Fit"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        預計收入</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.EstimatedIncome"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●所需資源 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        預計成本</td>
                    <td width="198" colspan="3">
                        <aspxform:XTextBox id="XTextBox22" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.EstimatedCost"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        人&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 員</td>
                    <td width="282">
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Personnel"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        時&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 間</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Time"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        負&nbsp; 責&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.Principal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●時間表 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="100" height="30" class="ldc-label">
                        產品概念</td>
                    <td width="198" colspan="3">
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ProductConcept"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        產品設計</td>
                    <td width="282">
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ProductDesign"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td colspan="3">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        產品試劑</td>
                    <td align="left" colspan="3">
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ProductReagents"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        產品上市</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox20" runat="server" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" XDataBind="BPMTem:PDP_ProductDevelopmentPlan_M.ProductLaunch"></aspxform:XTextBox>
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
