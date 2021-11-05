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
                        <strong><font size="6">物品出廠申請單</font></strong></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_M.SN" width="150px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" BackColor="#E1DCD9" ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="300">
                    </td>
                    <td width="80" class="ldc-label">
                        申請日期</td>
                    <td width="148" class="ldc-input" colspan="3">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Width="160px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="102" height="26" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_M.Name" width="124px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_M.Department" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="99" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td width="154">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_M.Job" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="11">
                        <font size="4">●&nbsp;物品資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="51" height="28" class="ldc-label-1">
                        序號</td>
                    <td width="1">
                    </td>
                    <td width="173" class="ldc-label-1">
                        物品名稱</td>
                    <td width="1">
                    </td>
                    <td width="301" class="ldc-label-1">
                        規格</td>
                    <td width="2">
                    </td>
                    <td width="48" class="ldc-label-1">
                        單位</td>
                    <td width="2">
                    </td>
                    <td width="47" class="ldc-label-1">
                        數量</td>
                    <td width="2">
                    </td>
                    <td width="130" class="ldc-label-1">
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
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" BorderStyle="None" BackColor="White" ForeColor="#6BB6AE" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                    </td>
                    <td class="ldc-input-date-1">
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_Detial_D.Name" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_Detial_D.Specification" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_Detial_D.unit" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_Detial_D.Quantity" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        </div>
                    </td>
                    <td>
                    </td>
                    <td>
                        <div align="center">
                            <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:ITEM_ItemLeaveFactory_Detial_D.Note" width="100%" BorderWidth="1" BorderColor="#DCDCDC" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" TableName="ITEM_ItemLeaveFactory_Detial_D" DataSource="BPMTem" Text="新增一筆"></aspxform:XAddBlockButton>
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
