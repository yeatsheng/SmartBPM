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
                        <font size="6"><strong>客戶教育訓練申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.SN" BackColor="#E1DCD9" BorderStyle="None" width="164px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText ForeColor="Red">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Date" BackColor="#E1DCD9" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="166px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="6">
                        <font size="4">●客戶資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="120" height="30" class="ldc-label">
                        客戶名稱</td>
                    <td width="200">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.CustomerName" BorderStyle="None" width="180px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        連絡電話</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Phone" BorderStyle="None" width="110px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="120" class="ldc-label">
                        行動電話</td>
                    <td width="120">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.CellPhone" BorderStyle="None" width="110px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td>
                    </td>
                    <td width="120">
                    </td>
                    <td>
                    </td>
                    <td width="120">
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        聯 絡 人</td>
                    <td align="left">
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Customer" BorderStyle="None" width="180px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Department" BorderStyle="None" width="110px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Job" BorderStyle="None" width="110px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        E - Mail</td>
                    <td colspan="5">
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.Email" BorderStyle="None" width="660px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0" dynamicarea="4,2">
            <tbody>
                <tr>
                    <td height="48" class="ldc-tit" colspan="7">
                        <font size="4">●課程資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="95" height="52" class="ldc-label" colspan="1">
                        上課地址</td>
                    <td colspan="4">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.ClassAddress" BorderStyle="None" width="410px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="90" class="ldc-label">
                        課程費用</td>
                    <td width="150">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.ClassFeeType" ForeColor="#6BB6AE" RepeatDirection="Horizontal">
                            <asp:ListItem>免費</asp:ListItem>
                            <asp:ListItem>應收金額</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.ClassFee" BorderStyle="None" width="130px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" HiddenExpress="BPMTem:CUS_CustomerTraining_M.ClassFeeType !='應收金額'" TextAlign="Right"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" HiddenExpress="BPMTem:CUS_CustomerTraining_M.ClassFeeType !='應收金額'" text="元"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="18">
                    </td>
                    <td width="87">
                    </td>
                    <td width="93">
                    </td>
                    <td width="145">
                    </td>
                    <td width="96">
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="23" class="ldc-label-1" colspan="2">
                        日期-時間</td>
                    <td class="ldc-label-1">
                        時數</td>
                    <td class="ldc-label-1" colspan="2">
                        課程內容</td>
                    <td class="ldc-label-1">
                        講師</td>
                    <td class="ldc-label-1">
                        備註</td>
                </tr>
                <tr>
                    <td height="2" colspan="2">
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
                    <td height="30" align="center" class="ldc-input-date" colspan="2">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_Class_D.ClassDate" BorderWidth="1" BorderColor="#DCDCDC" Width="170px" Type="TimeMinutes15"></aspxform:XDateTimePicker>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_Class_D.Hours" BorderStyle="None" width="50px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="小時"></aspxform:XLabel>
                    </td>
                    <td align="center" colspan="2">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_Class_D.ClassContent" BorderStyle="None" width="200px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_Class_D.Teacher" BorderStyle="None" width="80px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td align="center">
                        <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_Class_D.Memo" BorderStyle="None" width="140px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" BorderStyle="None" BorderColor="#6BB6AE" ForeColor="#6BB6AE" Text="新增一筆" DataSource="BPMTem" TableName="CUS_CustomerTraining_Class_D"></aspxform:XAddBlockButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="190" height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        時數小計</td>
                    <td width="100" align="left" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" colspan="2">
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:CUS_CustomerTraining_M.TotalHours" BorderStyle="None" width="80px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal" TextAlign="Right" Express="sum(BPMTem:CUS_CustomerTraining_Class_D.Hours)"></aspxform:XTextBox>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="#6BB6AE" text="小時"></aspxform:XLabel>
                    </td>
                    <td width="260" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" colspan="2">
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
                        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
    </form>
</body>
</html>
