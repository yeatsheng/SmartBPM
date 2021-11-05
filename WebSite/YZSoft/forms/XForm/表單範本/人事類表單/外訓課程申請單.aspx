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
           <link href="~/yzsoft/forms/style/css/ldc.css?v=22110111131066" rel="stylesheet" />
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
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" align="center" class="ldc-tit">
                        <font size="6"><strong>外訓課程申請單</strong></font></td>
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
                        <aspxform:XTextBox id="XTextBox1" runat="server" BackColor="#E1DCD9" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="144px" ForeColor="Red" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.SN">系統會自動帶入</aspxform:XTextBox>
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
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BackColor="#E1DCD9" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COU_ExCourse_M.Date" Width="150px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="5">
                        <font size="4">● 申請人資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="101" height="24" class="ldc-label">
                        申&nbsp; 請&nbsp; 人</td>
                    <td width="215">
                        <aspxform:XTextBox id="XTextBox12" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.Name" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="83" class="ldc-label">
                    </td>
                    <td width="117" class="ldc-label">
                        部&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; 門</td>
                    <td width="244">
                        <aspxform:XTextBox id="XTextBox14" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.Department" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                </tr>
                <tr>
                    <td height="24" class="ldc-label">
                        到職日期</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COU_ExCourse_M.EmploymentDate" Width="121px"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                    </td>
                    <td class="ldc-label">
                        職&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; 稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox17" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="120px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.Job" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <br />
            <tbody>
                <tr>
                    <td height="54" class="ldc-tit" colspan="4">
                        <font size="4"><font color="#df6033">●課程</font>資訊</font> 
                        <hr />
                    </td>
                </tr>
                <tr>
                    <td width="92" height="30" class="ldc-label">
                        課程名稱</td>
                    <td width="329">
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.CourseName" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="93" class="ldc-label">
                        報名截止日</td>
                    <td width="248" class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COU_ExCourse_M.Deadline" Width="175px" Height="25px"></aspxform:XDateTimePicker>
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
                        課程費用</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox2" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.CourseCost" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="元"></aspxform:XLabel>
                    </td>
                    <td class="ldc-label">
                        課 程 時 數</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="175px" XDataBind="BPMTem:COU_ExCourse_M.CourseHours" CssClass="ldc-input-normal" TextAlign="Right"></aspxform:XTextBox>
                        &nbsp;<aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="小時"></aspxform:XLabel>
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
                        上課日期</td>
                    <td class="ldc-input-date">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderColor="Gainsboro" BorderWidth="1px" XDataBind="BPMTem:COU_ExCourse_M.CourseDate" Width="219px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                    <td class="ldc-label">
                        上 課 時 間</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox13" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" XDataBind="BPMTem:COU_ExCourse_M.CourseTime" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        上課地址</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox8" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.CourseAdd" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        報 名 方 式</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.SignUpWay" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        訓練單位</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.TrainingDepartment" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        單 位 電 話</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="250px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.DepartmentPhone" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        訓練目的</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox7" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="669px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.TrainingPurpose" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                        考核方式</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" ForeColor="#6BB6AE" XDataBind="BPMTem:COU_ExCourse_M.TestWay" Width="487px" RepeatDirection="Horizontal" Font-Size="Medium">
                            <asp:ListItem>心得報告</asp:ListItem>
                            <asp:ListItem>心得分享</asp:ListItem>
                            <asp:ListItem>工作改善計畫</asp:ListItem>
                            <asp:ListItem>證書</asp:ListItem>
                            <asp:ListItem>成績單</asp:ListItem>
                            <asp:ListItem>其他</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XTextBox id="XTextBox10" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="665px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.OtherTestWay" CssClass="ldc-input-normal" HiddenExpress='BPMTem:COU_ExCourse_M.TestWay !="其他"'></aspxform:XTextBox>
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
                        備&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 註</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox15" runat="server" ValueToDisplayText HiddenInput="False" PlaceHolder Min="0" Max="0" BorderColor="Gainsboro" BorderWidth="1px" width="665px" BorderStyle="None" XDataBind="BPMTem:COU_ExCourse_M.Memo" CssClass="ldc-input-normal"></aspxform:XTextBox>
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
