<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    void XTextBox2_TextChanged(object sender, EventArgs e) {
    
    }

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
                        <strong><font size="6">車輛請修申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:CAR_CarFix_M.SN" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="150px" ForeColor="Red" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BackColor="#E1DCD9" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="18" class="ldc-tit" colspan="6">
                        <font size="4">● 申請資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="118" height="30" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="138">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Name" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="140">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Department" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="131px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="110" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="142">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Job" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="137px" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        車&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 號</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:CAR_CarFix_M.CarNumber" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="130px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        廠&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 牌</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Brand" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="132px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        型&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 號</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:CAR_CarFix_M.Model" BorderStyle="None" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="137px" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="9">
                        <font size="4">●&nbsp;預估維修內容 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="46" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        預估維修項目</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        預估損壞原因</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        預估費用</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        備註</td>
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
                </tr>
                <tr>
                    <td height="24">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderStyle="None" BorderWidth="1" ForeColor="#6BB6AE" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:CAR_CarFix_Predict_D.FixItem" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:CAR_CarFix_Predict_D.BrokeReason" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:CAR_CarFix_Predict_D.Expense" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:CAR_CarFix_Predict_D.Note" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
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
                </tr>
                <tr>
                    <td height="18" colspan="9">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="CAR_CarFix_Predict_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="9">
                        <font size="4">●&nbsp;實際維修內容 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="46" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        維修項目</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        損壞原因</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        維修費用</td>
                    <td width="2">
                    </td>
                    <td width="176" class="ldc-label-1">
                        備註</td>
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
                </tr>
                <tr>
                    <td height="24">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" BorderStyle="None" BorderWidth="1" ForeColor="#6BB6AE" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:CAR_CarFix_Real_D.FixItem" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal" OnTextChanged="XTextBox2_TextChanged"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:CAR_CarFix_Real_D.BrokeReason" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:CAR_CarFix_Real_D.Expense" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal" TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:CAR_CarFix_Real_D.Note" BorderStyle="None" BorderColor="#DCDCDC" BorderWidth="1" width="100%" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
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
                </tr>
                <tr>
                    <td height="18" colspan="9">
                        <aspxform:XAddBlockButton id="XAddBlockButton2" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="CAR_CarFix_Real_D"></aspxform:XAddBlockButton>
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
