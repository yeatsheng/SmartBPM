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
          <link href="~/yzsoft/forms/style/css/ldc.css?v=2213431020111131066" rel="stylesheet" />
    <style>
       form {FONT-FAMILY: '微軟正黑體',Arial !important;}
     TEXTAREA {FONT-SIZE:12px;resize:none;}
    .SignTraceDefault{ background-color:white !important; border: 0.5px #aaa solid !important;border-spacing: 0px !important;border-collapse: collapse !important; }
    .SignTraceDefault td{border: 0.25px #aaa solid !important;padding: 5px !important; text-align:center !important; }
    .SignTraceDefault .HeaderRow{background-color:#009393 !important; color: white !important;}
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
                        <font size="6"><strong>用印申請單</strong></font></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="80" class="ldc-label">
                        申請單號</td>
                    <td width="132" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderColor="Gainsboro" BorderWidth="1px" width="145px" BorderStyle="None" Max="0" Min="0" ForeColor="Red" BackColor="#E1DCD9" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="BPMTem:SEAL_SealApplicaction_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="131">
                    </td>
                    <td width="130">
                    </td>
                    <td width="80" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="133" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" BackColor="#E1DCD9" XDataBind="BPMTem:SEAL_SealApplicaction_M.Date" Width="135px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="18" class="ldc-tit" colspan="4">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="96" height="24" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="281">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="96" class="ldc-label">
                        申請部門</td>
                    <td width="288">
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label">
                        文件名稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.FileName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        文件內容</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.FileContent" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td class="ldc-label">
                        印章類型</td>
                    <td class="ldc-input-btn-disabled input" colspan="3">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:SEAL_SealApplicaction_M.SealType" Width="600px" Height="25px" RepeatDirection="Horizontal">
                            <asp:ListItem>公司章</asp:ListItem>
                            <asp:ListItem>負責人章</asp:ListItem>
                            <asp:ListItem>合約專用章</asp:ListItem>
                            <asp:ListItem>騎縫章</asp:ListItem>
                            <asp:ListItem>支票章</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.OtherSeal" CssClass="ldc-input-normal" HiddenExpress="BPMTem:SEAL_SealApplicaction_M.SealType !='其他'"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label">
                        事&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 由</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.Reason" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;註</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" BorderStyle="None" XDataBind="BPMTem:SEAL_SealApplicaction_M.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" height="48" class="ldc-tit">
                        <font size="4">●簽核歷程 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td align="center">
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
