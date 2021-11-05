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
           <link href="~/yzsoft/forms/style/css/ldc.css?v=21431011111066" rel="stylesheet" />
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
    <form runat="server">
        <!-- Insert content here -->
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <strong><font size="6">職務交接明細清單</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="783" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="79" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="157" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderStyle="None" ForeColor="Red" width="144px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText BackColor="#E1DCD9" XDataBind="BPMTem:JOB_JobHandover_M.SN">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="101">
                    </td>
                    <td width="101" class="ldc-input-date">
                    </td>
                    <td width="99">
                    </td>
                    <td width="79" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="149" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" XDataBind="BPMTem:JOB_JobHandover_M.Date" Height="25px" Width="150px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="18" class="ldc-tit" colspan="6">
                        <font size="4">●移交人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="127" height="30" class="ldc-label">
                        移 &nbsp;&nbsp;&nbsp; 交&nbsp;&nbsp;&nbsp; 人</td>
                    <td width="125">
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="128" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td width="123">
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="129" class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td width="126">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        接&nbsp;&nbsp; &nbsp;&nbsp;交&nbsp; &nbsp;&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderStyle="None" width="91px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_M.Handover" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" BorderStyle="Solid" ForeColor="#6BB6AE" BorderColor="#6BB6AE" Width="21px" DataMap="DisplayName->BPMTem:JOB_JobHandover_M.Handover;LeaderTitle->BPMTem:JOB_JobHandover_M.HandoverJob"></aspxform:XSelectUserButton>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderStyle="None" width="95px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_M.HandoverDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" BorderStyle="Solid" ForeColor="#6BB6AE" BorderColor="#6BB6AE" Width="21px" DataMap="OUName->BPMTem:JOB_JobHandover_M.HandoverDepartment"></aspxform:XSelectOUButton>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 務</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.HandoverJob" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        預計交接日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.HandoverDate"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        交接原因</td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:JOB_JobHandover_M.HandoverReason" Height="25px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>離職</asp:ListItem>
                            <asp:ListItem>調動</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        監&nbsp; 交&nbsp; 人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_M.Supervisor" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="4">
                        <font size="4">●未完成事項交接 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="50" height="30" class="ldc-label-1">
                        序號</td>
                    <td width="239" class="ldc-label-1">
                        交接事項</td>
                    <td width="256" class="ldc-label-1">
                        交接情況</td>
                    <td width="220" class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="28">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" BorderWidth="1" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" BorderStyle="None" width="216px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_UnfinishJob_D.HandoverJob" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" BorderStyle="None" width="226px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_UnfinishJob_D.HandoverSituation" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" BorderStyle="None" width="220px" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="BPMTem:JOB_JobHandover_UnfinishJob_D.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="18" colspan="4">
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="JOB_JobHandover_UnfinishJob_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●文件資料交接 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="50" height="30" class="ldc-label-1">
                        序號</td>
                    <td width="200" class="ldc-label-1">
                        文件名稱</td>
                    <td width="150" class="ldc-label-1">
                        數量</td>
                    <td width="137" class="ldc-label-1">
                        存放位置</td>
                    <td width="222" class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td width="10">
                    </td>
                </tr>
                <tr>
                    <td height="28">
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" BorderStyle="None" ForeColor="#6BB6AE" BorderWidth="1" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" BorderStyle="None" width="202px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Document_D.DocumentName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" BorderStyle="None" width="151px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Document_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" BorderStyle="None" width="139px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Document_D.StorageLocal" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox14" runat="server" BorderStyle="None" width="224px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Document_D.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="18" colspan="5">
                        <aspxform:XAddBlockButton id="XAddBlockButton2" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="JOB_JobHandover_Document_D"></aspxform:XAddBlockButton>
                    </td>
                    <td>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●物品交接 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="50" height="30" class="ldc-label-1">
                        序號</td>
                    <td width="205" class="ldc-label-1">
                        物品名稱</td>
                    <td width="156" class="ldc-label-1">
                        數量</td>
                    <td width="138" class="ldc-label-1">
                        存放位置</td>
                    <td width="218" class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td width="6">
                    </td>
                </tr>
                <tr>
                    <td height="28">
                        <aspxform:XGridLineNo id="XGridLineNo3" runat="server" BorderStyle="None" ForeColor="#6BB6AE" BorderWidth="1" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox16" runat="server" BorderStyle="None" width="205px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Item_D.ItemName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" BorderStyle="None" width="156px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Item_D.Quantity" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox18" runat="server" BorderStyle="None" width="140px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Item_D.StorageLocal" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox19" runat="server" BorderStyle="None" width="219px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_Item_D.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="18" colspan="6">
                        <aspxform:XAddBlockButton id="XAddBlockButton3" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="JOB_JobHandover_Item_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <br />
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="7">
                        <font size="4">●系統帳號交接 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="50" height="30" class="ldc-label-1">
                        序號</td>
                    <td width="120" class="ldc-label-1">
                        系統名稱</td>
                    <td width="122" class="ldc-label-1">
                        網址</td>
                    <td width="121" class="ldc-label-1">
                        帳號</td>
                    <td width="134" class="ldc-label-1">
                        密碼</td>
                    <td width="215" class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="2">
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
                    <td height="28">
                        <aspxform:XGridLineNo id="XGridLineNo4" runat="server" BorderStyle="None" ForeColor="#6BB6AE" BorderWidth="1" BackColor="White" Width="100%" TextAlign="Center">1</aspxform:XGridLineNo>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox20" runat="server" BorderStyle="None" width="119px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_SystemAccount_D.SystemName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox24" runat="server" BorderStyle="None" width="120px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_SystemAccount_D.URL" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox21" runat="server" BorderStyle="None" width="118px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_SystemAccount_D.Account" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox22" runat="server" BorderStyle="None" width="133px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_SystemAccount_D.Password" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox23" runat="server" BorderStyle="None" width="213px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText XDataBind="BPMTem:JOB_JobHandover_SystemAccount_D.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="18" colspan="7">
                        <aspxform:XAddBlockButton id="XAddBlockButton4" runat="server" BorderStyle="None" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="JOB_JobHandover_SystemAccount_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="800" align="left" class="ldc-tit">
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
