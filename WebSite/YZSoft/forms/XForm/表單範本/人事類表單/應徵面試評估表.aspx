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
                <link href="~/yzsoft/forms/style/css/ldc.css?v=22112232111131066" rel="stylesheet" />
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
                        <strong><font size="6">應徵面試評估表</font></strong></td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-top" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td width="80" height="30" class="ldc-label">
                        申請單號</td>
                    <td width="164" class="ldc-input">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="BPMTem:INT_Interview_M.SN" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" ForeColor="Red" width="157px" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9">系統會自動帶入</aspxform:XTextBox>
                    </td>
                    <td width="100">
                    </td>
                    <td width="100" class="ldc-input-date">
                    </td>
                    <td width="100">
                    </td>
                    <td width="80" height="30" class="ldc-label">
                        申請日期</td>
                    <td width="130" class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMTem:INT_Interview_M.Date" BorderWidth="1px" BorderColor="Gainsboro" BackColor="#E1DCD9" Width="144px" Height="25px"></aspxform:XDateTimePicker>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">●應徵資訊 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="66" height="30" class="ldc-label">
                        面試者</td>
                    <td width="127">
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMTem:INT_Interview_M.HR" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="63" class="ldc-label">
                        面試地點</td>
                    <td width="127">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMTem:INT_Interview_M.Place" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td width="63" class="ldc-label">
                        面試日期</td>
                    <td width="127" class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMTem:INT_Interview_M.InterviewDate" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="110px" Height="25px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"'></aspxform:XDateTimePicker>
                    </td>
                    <td width="63">
                    </td>
                    <td width="119">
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
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        應徵者</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMTem:INT_Interview_M.Name" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        應徵部門</td>
                    <td class="ldc-input-select">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMTem:INT_Interview_M.Department" Height="25px">
                            <asp:ListItem Selected="True"></asp:ListItem>
                            <asp:ListItem>產品部</asp:ListItem>
                            <asp:ListItem>資訊部</asp:ListItem>
                            <asp:ListItem>客服部</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                    <td class="ldc-label">
                        應徵職稱</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="BPMTem:INT_Interview_M.Job" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                    <td class="ldc-label">
                        出生日</td>
                    <td class="ldc-input-date-1">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMTem:INT_Interview_M.Birth" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="110px" Height="25px"></aspxform:XDateTimePicker>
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
                </tr>
                <tr>
                    <td height="30" class="ldc-label">
                        履&nbsp;&nbsp;&nbsp; 歷</td>
                    <td colspan="7">
                        <aspxform:XAttachments id="XAttachments1" runat="server" XDataBind="BPMTem:INT_Interview_M.Resume" width="319px" FileTypesDescription="Word,Excel,Pdf" FileTypes="*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif" MaximumFileSize></aspxform:XAttachments>
                        <aspxform:XLabel id="XLabel3" runat="server" ForeColor="Red" text="※必填"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="46" class="ldc-tit" colspan="4">
                        <font size="4">●面試紀錄 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="161" height="30" class="ldc-label-1">
                        詢問事項</td>
                    <td width="3">
                    </td>
                    <td class="ldc-label-1" colspan="2">
                        回答問題</td>
                </tr>
                <tr>
                    <td height="2">
                    </td>
                    <td>
                    </td>
                    <td width="487">
                    </td>
                    <td width="111">
                    </td>
                </tr>
                <tr>
                    <td height="58" class="ldc-label-l">
                        自我介紹</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMTem:INT_Interview_M.Introduce" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="58" class="ldc-label-l">
                        興趣嗜好及休閒活動</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMTem:INT_Interview_M.HabitAndActive" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="58" class="ldc-label-l">
                        長(短)處、內(外)向</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="BPMTem:INT_Interview_M.Personality" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="19" class="ldc-label-l">
                        健康情形</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox21" runat="server" XDataBind="BPMTem:INT_Interview_M.Helthy" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="58" class="ldc-label-l">
                        如何克服情緒低潮</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="BPMTem:INT_Interview_M.Mood" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="58" class="ldc-label-l">
                        專業技能 / 專(輔)修科目</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMTem:INT_Interview_M.Specialty" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="66" class="ldc-label-l">
                        離開前一家公司的理由/ 學生時代的收穫</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="BPMTem:INT_Interview_M.LeaveReason" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="66" class="ldc-label-l">
                        以前的職位、薪給／哪些方面要再加強</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="BPMTem:INT_Interview_M.BeforeWages" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label-l">
                        對工作的熱誠</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox20" runat="server" XDataBind="BPMTem:INT_Interview_M.Enthusiasm" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label-l">
                        對團隊工作的看法</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox19" runat="server" XDataBind="BPMTem:INT_Interview_M.Team" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="45" class="ldc-label-l">
                        理想的公司／到本公司應試的理由</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox18" runat="server" XDataBind="BPMTem:INT_Interview_M.InterviewReason" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="19" class="ldc-label-l">
                        工作的目的</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="BPMTem:INT_Interview_M.Purpose" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label-l">
                        對勞資關係的看法</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="BPMTem:INT_Interview_M.LabourRelation" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label-l">
                        對工作輪調的看法</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="BPMTem:INT_Interview_M.Shift" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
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
                    <td height="24" class="ldc-label-l">
                        能否加班、出差</td>
                    <td>
                    </td>
                    <td colspan="2">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMTem:INT_Interview_M.OvertimeAndBusinessTrip" BorderStyle="None" PlaceHolder HiddenInput="False" ValueToDisplayText Min="0" Max="0" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Height="60px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" class="ldc-panel" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <br />
                <tr>
                    <td height="48" class="ldc-tit" colspan="8">
                        <font size="4">●評價 
                        <hr />
                        </font></td>
                </tr>
                <tr>
                    <td width="81" height="24" class="ldc-label">
                        儀&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 容</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMTem:INT_Interview_M.GroomingScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td width="120" class="ldc-label">
                        服務熱誠</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMTem:INT_Interview_M.EnthusiasmScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                    </td>
                    <td width="69">
                    </td>
                    <td width="110">
                    </td>
                    <td width="102">
                    </td>
                    <td>
                    </td>
                    <td width="111">
                    </td>
                    <td width="58">
                    </td>
                    <td width="102">
                    </td>
                </tr>
                <tr>
                    <td height="24" class="ldc-label">
                        配&nbsp; 合&nbsp; 度</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList3" runat="server" XDataBind="BPMTem:INT_Interview_M.CooperationScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        專業知識</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList7" runat="server" XDataBind="BPMTem:INT_Interview_M.KnowledgeScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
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
                        誠懇實在</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList4" runat="server" XDataBind="BPMTem:INT_Interview_M.HonestScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td align="left" class="ldc-label">
                        理&nbsp; 解&nbsp; 力</td>
                    <td class="ldc-input-date-1" colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList8" runat="server" XDataBind="BPMTem:INT_Interview_M.UnderstandingScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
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
                        健康狀況</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList5" runat="server" XDataBind="BPMTem:INT_Interview_M.HealthyScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        管理才能</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList9" runat="server" XDataBind="BPMTem:INT_Interview_M.ManageScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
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
                        協&nbsp; 調&nbsp; 性</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList6" runat="server" XDataBind="BPMTem:INT_Interview_M.BalanceScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td class="ldc-label">
                        表&nbsp; 達&nbsp; 力</td>
                    <td colspan="3">
                        <aspxform:XRadioButtonList id="XRadioButtonList10" runat="server" XDataBind="BPMTem:INT_Interview_M.ExpressScore" ForeColor="#6BB6AE" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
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
                        總和評價</td>
                    <td class="ldc-input-date-1" colspan="7">
                        <aspxform:XRadioButtonList id="XRadioButtonList11" runat="server" XDataBind="BPMTem:INT_Interview_M.SumScore" ForeColor="#6BB6AE" Width="242px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' RepeatDirection="Horizontal" Font-Size="Small">
                            <asp:ListItem>錄用</asp:ListItem>
                            <asp:ListItem>不予錄用</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="#6BB6AE" text="報到日期" HiddenExpress='BPMTem:INT_Interview_M.SumScore !="錄用"'></aspxform:XLabel>
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMTem:INT_Interview_M.CheckInDate" BorderStyle="None" BorderWidth="1px" BorderColor="Gainsboro" Width="110px" Height="25px" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' HiddenExpress='BPMTem:INT_Interview_M.SumScore !="錄用"'></aspxform:XDateTimePicker>
                        &nbsp;&nbsp;&nbsp; 
                        <aspxform:XLabel id="XLabel2" runat="server" ForeColor="#6BB6AE" text="核定工資" HiddenExpress='BPMTem:INT_Interview_M.SumScore !="錄用"'></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox23" runat="server" XDataBind="BPMTem:INT_Interview_M.Salary" BorderStyle="None" width="120px" BorderWidth="1" BorderColor="#DCDCDC" DisableExpress='Global.StepName != "產品部面試" &amp;&amp; Global.StepName !="客服部面試" &amp;&amp;  Global.StepName !="資訊部面試"' CssClass="ldc-input-normal" HiddenExpress='BPMTem:INT_Interview_M.SumScore !="錄用"' TextAlign="Right" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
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
        <aspxform:XRequiredFieldValidator id="履歷" runat="server" ForeColor="Red" Display="None" ErrorMessage="請上傳應徵者履歷" ControlToValidate="XAttachments1"></aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="姓名" runat="server" ForeColor="Red" Display="None" ErrorMessage="請填寫應徵者姓名" ControlToValidate="XTextBox6"></aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="應徵部門" runat="server" ForeColor="Red" Display="None" ErrorMessage="請選擇應徵部門" ControlToValidate="XDropDownList1"></aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="應徵職稱" runat="server" ForeColor="Red" Display="None" ErrorMessage="請填寫應徵職稱" ControlToValidate="XTextBox7"></aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="生日" runat="server" ForeColor="Red" Display="None" ErrorMessage="請填寫應徵者出生日" ControlToValidate="XDateTimePicker2"></aspxform:XRequiredFieldValidator>
    </form>
</body>
</html>
