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
    <link href="~/yzsoft/forms/style/css/ldc.css?v=22100203232211113231066" rel="stylesheet" />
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
                        <strong><font size="6">文具用品領用申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:STA_Stationery_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:STA_Stationery_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" style="BORDER-BOTTOM: medium none" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="75" height="30" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="167">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:STA_Stationery_M.Name" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="100" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="164">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:STA_Stationery_M.Department" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label" style="BORDER-RIGHT: medium none">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="154" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:STA_Stationery_M.Job" BorderStyle="None" width="129px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" style="BORDER-BOTTOM: white 1px solid" colspan="11">
                        <font size="4">● 領用內容 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="48" height="20" class="ldc-label-1">
                        序號</td>
                    <td width="1">
                    </td>
                    <td width="123" class="ldc-label-1">
                        物品名稱</td>
                    <td width="1">
                    </td>
                    <td width="186" class="ldc-label-1">
                        規格</td>
                    <td width="1">
                    </td>
                    <td width="61" class="ldc-label-1">
                        數量</td>
                    <td width="1">
                    </td>
                    <td width="186" class="ldc-label-1">
                        用途</td>
                    <td width="1">
                    </td>
                    <td width="148" class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="3" style="BORDER-TOP: medium none">
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                    </td>
                </tr>
                <tr>
                    <td height="24" style="BORDER-TOP: medium none">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BackColor="White" BorderStyle="None" BorderWidth="1" ForeColor="#6BB6AE" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:STA_Stationery_Description_D.Name" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" Height="26px"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:STA_Stationery_Description_D.Specification" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:STA_Stationery_Description_D.Quantity" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:STA_Stationery_Description_D.Application" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-TOP: medium none">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:STA_Stationery_Description_D.Note" BorderStyle="None" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="18" colspan="11">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="STA_Stationery_Description_D"></aspxform:XAddBlockButton>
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
