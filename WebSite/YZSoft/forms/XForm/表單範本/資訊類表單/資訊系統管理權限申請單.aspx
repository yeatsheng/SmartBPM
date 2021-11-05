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
                        <font size="6"><strong>資訊系統管理權限申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.SN" ForeColor="Red" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="164px" BorderStyle="None" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Date" BorderColor="Gainsboro" BorderWidth="1px" BorderStyle="None" BackColor="#E1DCD9" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="88" height="28" class="ldc-label">
                        申&nbsp;&nbsp;請&nbsp; 人</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Name" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="107" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Department" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="107" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="152">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Job" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        分&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 機</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.ExtPhone" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="129px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        E - Mail</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.EMail" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="393px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●權限資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="150" height="30" class="ldc-label">
                        申請權限</td>
                    <td width="300" colspan="2">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Authority" ForeColor="#6BB6AE" Width="250px" RepeatDirection="Horizontal">
                            <asp:ListItem>申請權限</asp:ListItem>
                            <asp:ListItem>註銷權限</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="150" class="ldc-label">
                        申請帳號</td>
                    <td width="200" colspan="2">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Account" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="175px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="191">
                    </td>
                    <td width="122">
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
                        系統名稱</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.SystemName" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="630px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        申請原因</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.Reason" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="630px" BorderStyle="None" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        操作方式</td>
                    <td colspan="5">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.OperationMethod" ForeColor="#6BB6AE" Width="630px" RepeatDirection="Horizontal">
                            <asp:ListItem>實機操作</asp:ListItem>
                            <asp:ListItem>遠端桌面</asp:ListItem>
                            <asp:ListItem>FTP</asp:ListItem>
                            <asp:ListItem>VPN</asp:ListItem>
                            <asp:ListItem>VNC</asp:ListItem>
                            <asp:ListItem>SSH</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.OtherOperation" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="630px" BorderStyle="None" CssClass="ldc-input-normal" HiddenExpress="BPMTem:INF_InformationAuthority_M.OperationMethod!='其他'"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●權限類別 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="110" height="30" class="ldc-label">
                        應用系統(AP)</td>
                    <td colspan="5">
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.AP" ForeColor="#6BB6AE" Width="690px" RepeatDirection="Horizontal">
                            <asp:ListItem>新增程式</asp:ListItem>
                            <asp:ListItem>修改程式</asp:ListItem>
                            <asp:ListItem>刪除程式</asp:ListItem>
                            <asp:ListItem>檔案備份</asp:ListItem>
                            <asp:ListItem>監控管理</asp:ListItem>
                            <asp:ListItem>上傳檔案(限特定資料夾)</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="100">
                    </td>
                    <td width="200">
                    </td>
                    <td width="190">
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        作業系統(OS)</td>
                    <td colspan="5">
                        <aspxform:XCheckBoxList id="XCheckBoxList2" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.OS" ForeColor="#6BB6AE" Width="300px" RepeatDirection="Horizontal">
                            <asp:ListItem>系統設定變更</asp:ListItem>
                            <asp:ListItem>系統更新</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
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
                        資 料 庫(DB)</td>
                    <td colspan="5">
                        <aspxform:XCheckBoxList id="XCheckBoxList3" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.DB" ForeColor="#6BB6AE" Width="600px" RepeatDirection="Horizontal">
                            <asp:ListItem>新增資料</asp:ListItem>
                            <asp:ListItem>修改資料</asp:ListItem>
                            <asp:ListItem>刪除資料</asp:ListItem>
                            <asp:ListItem>檔案備份</asp:ListItem>
                            <asp:ListItem>監控管理</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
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
                        網路/資<br />
                        安 設 備</td>
                    <td colspan="5">
                        <aspxform:XCheckBoxList id="XCheckBoxList4" runat="server" XDataBind="BPMTem:INF_InformationAuthority_M.SecurityEquipment" ForeColor="#6BB6AE" Width="300px" RepeatDirection="Horizontal">
                            <asp:ListItem>系統安裝</asp:ListItem>
                            <asp:ListItem>系統更新</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XCheckBoxList>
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
    </form>
</body>
</html>
