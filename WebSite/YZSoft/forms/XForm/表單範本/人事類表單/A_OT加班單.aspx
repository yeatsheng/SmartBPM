<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
         //
    void XRadioButton1_CheckedChanged(object sender, EventArgs e) {
    
         }
    
         void XTextBox6_TextChanged(object sender, EventArgs e) {
    
         }
    
         void XTextBox10_TextChanged(object sender, EventArgs e) {
    
         }
    
         void XTextBox14_TextChanged(object sender, EventArgs e) {
    
         }
    
         void XDropDownList7_SelectedIndexChanged(object sender, EventArgs e) {
    
         }

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
    <link href="~/yzsoft/forms/style/ldcDev.css?v=2022004131046" rel="stylesheet" />
    <style>
       form {FONT-FAMILY: '微軟正黑體',Arial !important;}
     TEXTAREA {FONT-SIZE:12px;resize:none;}
    .SignTraceDefault{ background-color:white !important; border: 0.5px #aaa solid !important;border-spacing: 0px !important;border-collapse: collapse !important; }
    .SignTraceDefault td{border: 0.25px #aaa solid !important;padding: 5px !important; text-align:center !important; }
    .SignTraceDefault .HeaderRow{background-color:#37b599 !important; color: white !important;}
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
    <script src="/yzsoft/forms/scripts/jquery-1.8.2.js"></script>
    <script type="text/javascript">
        $(function () {
            var ldc_panel = $(".ldc-show").parent();
            var ldc_panel_prev = ldc_panel.prev();
            ldc_panel.hide();
            ldc_panel_prev.hide();
            $(".eventinfo").show();

            $("#base").click(function () {
                $(".ldc-nav-tabs td").removeClass("active");
                $(".ldc-nav-tabs td:eq(0)").addClass("active");
                ldc_panel.hide();
                ldc_panel_prev.hide();
                $(".eventinfo").show();
            });


            $("#other").click(function () {
                $(".ldc-nav-tabs td").removeClass("active");
                $(".ldc-nav-tabs td:eq(1)").addClass("active");
                ldc_panel.hide();
                ldc_panel_prev.hide();
                $(".impactinfo").show();
            });


            $("#eventconnection").click(function () {
                $(".ldc-nav-tabs td").removeClass("active");
                $(".ldc-nav-tabs td:eq(2)").addClass("active");
                ldc_panel.hide();
                ldc_panel_prev.hide();
                $(".APRinfo").show();
            });

        })

function test(v1,v2,v3,v4,v5,v6,v7,v8,v9)
{
debugger;
if(v1=="工作日")
 return  (parseInt(v8)+parseInt(v9)/60)-(parseInt(v4)+(parseInt(v5)/60))
else
 return (parseInt(v6)+parseInt(v7)/60)-(parseInt(v2)+(parseInt(v3)/60))

function test(t1,t2,t3,t4,t5,t6,t7,t8,t9)
{
debugger;

if(t1=="工作日")
return (parseInt(t8)+parseInt(t9)/60)-(parseInt(t4)+(parseInt(t5)/60))
else
return (parseInt(t6)+parseInt(t7)/60)-(parseInt(t2)+(parseInt(t3)/60))
}
}

</script>
<body>
    <form runat="server">
        <!-- Insert content here -->
        <table width="800" align="center" class="ldc-top" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="56" align="left" class="ldc-tit-top" style="BORDER-TOP: white 1px solid; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="mediumaquamarine" colspan="6">
                        <p align="center">
                            <font face="微軟正黑體" size="5"><strong>加班申請單</strong></font> 
                        </p>
                    </td>
                </tr>
                <tr>
                    <td width="120" height="3">
                    </td>
                    <td width="150">
                    </td>
                    <td width="120">
                    </td>
                    <td width="150">
                    </td>
                    <td width="120">
                    </td>
                    <td width="150">
                    </td>
                </tr>
                <tr>
                    <td height="60" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">表單編號</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" colspan="5">
                        <font face="微軟正黑體"> 
                        <p align="left">
                            <aspxform:XTextBox id="XTextBox1" runat="server" ForeColor="Red" XDataBind="BPMData:TIME_加班單_M.表單編號" BackColor="White" width="100%" DisableExpress="1" BorderColor="#DCDCDC" BorderWidth="1">系統自動帶入</aspxform:XTextBox>
                            <font size="3"></font>
                        </p>
                        </font></td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="60" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">申請日期</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" colspan="5">
                        <font face="微軟正黑體"> 
                        <p align="left">
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="BPMData:TIME_加班單_M.申請日期" DisableExpress="1" BorderColor="Gainsboro" BorderWidth="1px" Width="160px"></aspxform:XDateTimePicker>
                            <font size="3"></font>
                        </p>
                        </font></td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="60" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">申請人</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體">
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="BPMData:TIME_加班單_M.申請人" width="100%" DisableExpress="1" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <font size="3"></font></font>
                        </p>
                    </td>
                    <td class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">職稱</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體">
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="BPMData:TIME_加班單_M.職稱" width="100%" DisableExpress="1" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <font size="3"></font></font>
                        </p>
                    </td>
                    <td class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">申請部門</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="BPMData:TIME_加班單_M.申請部門" width="100%" DisableExpress="1" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <font size="3"></font></font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">加班事由</font> </font>
                        </p>
                    </td>
                    <td align="left" class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" colspan="5">
                        <font face="微軟正黑體"></font> 
                        <p align="left">
                            <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="BPMData:TIME_加班單_M.加班事由" width="100%" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <font size="3"></font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="60" align="center" class="ldc-label" bgcolor="powderblue">
                        <font face="微軟正黑體" size="3">假別</font></td>
                    <td class="ldc-input" colspan="5">
                        <p align="left">
                            <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMData:TIME_加班單_M.假別" Width="130px" XDataSource>
                                <asp:ListItem Selected="True"></asp:ListItem>
                                <asp:ListItem>工作日</asp:ListItem>
                                <asp:ListItem>休假日</asp:ListItem>
                                <asp:ListItem>例假日</asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XAttachments id="XAttachments1" runat="server" XDataBind="BPMData:TIME_加班單_M.附件1" width="599px" MaximumFileSize FileTypesDescription="Word,Excel,Pdf" FileTypes="*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif" HiddenExpress='BPMData:TIME_加班單_M.假別 !="例假日"'></aspxform:XAttachments>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="60" align="center" class="ldc-label" bgcolor="powderblue">
                        <font face="微軟正黑體" size="3">開始<br />
                        加班時間</font></td>
                    <td class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker10" runat="server" XDataBind="BPMData:TIME_加班單_M.開始加班日期" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                        <br />
                        <aspxform:XDropDownList id="XDropDownList2" runat="server" XDataBind="BPMData:TIME_加班單_M.a" DisableExpress='Global.StepName !="開始"' Width="56px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"'>
                            <asp:ListItem Selected="True">1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                            <asp:ListItem>13</asp:ListItem>
                            <asp:ListItem>14</asp:ListItem>
                            <asp:ListItem>15</asp:ListItem>
                            <asp:ListItem>16</asp:ListItem>
                            <asp:ListItem>17</asp:ListItem>
                            <asp:ListItem>18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem>22</asp:ListItem>
                            <asp:ListItem>23</asp:ListItem>
                            <asp:ListItem>24</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel15" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="時" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList6" runat="server" XDataBind="BPMData:TIME_加班單_M.b" DisableExpress='Global.StepName !="開始"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel16" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="分"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList4" runat="server" XDataBind="BPMData:TIME_加班單_M.c" DisableExpress='Global.StepName !="開始"' Width="55px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"'>
                            <asp:ListItem Selected="True">18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem Value="22"></asp:ListItem>
                        </aspxform:XDropDownList>
                        &nbsp;<aspxform:XLabel id="XLabel2" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="時"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList14" runat="server" XDataBind="BPMData:TIME_加班單_M.d" DisableExpress='Global.StepName !="開始"' Width="45px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel6" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="分"></aspxform:XLabel>
                    </td>
                    <td align="center" class="ldc-label" bgcolor="powderblue">
                        <font size="3">結束<br />
                        加班時間</font></td>
                    <td class="ldc-input">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="BPMData:TIME_加班單_M.結束加班日期" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                        <br />
                        <aspxform:XDropDownList id="XDropDownList5" runat="server" XDataBind="BPMData:TIME_加班單_M.a1" DisableExpress='Global.StepName !="開始"' Width="50px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"'>
                            <asp:ListItem Selected="True">1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                            <asp:ListItem>13</asp:ListItem>
                            <asp:ListItem>14</asp:ListItem>
                            <asp:ListItem>15</asp:ListItem>
                            <asp:ListItem>16</asp:ListItem>
                            <asp:ListItem>17</asp:ListItem>
                            <asp:ListItem>18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem>22</asp:ListItem>
                            <asp:ListItem>23</asp:ListItem>
                            <asp:ListItem>24</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel4" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="時"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList15" runat="server" XDataBind="BPMData:TIME_加班單_M.b1" DisableExpress='Global.StepName !="開始"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel7" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="分"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList7" runat="server" XDataBind="BPMData:TIME_加班單_M.c1" DisableExpress='Global.StepName !="開始"' Width="51px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' OnSelectedIndexChanged="XDropDownList7_SelectedIndexChanged">
                            <asp:ListItem Selected="True">18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem Value="22"></asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel5" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="時"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList3" runat="server" XDataBind="BPMData:TIME_加班單_M.d1" DisableExpress='Global.StepName !="開始"' Width="48px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <font size="3">
                        <aspxform:XLabel id="XLabel11" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="分"></aspxform:XLabel>
                        </font></td>
                    <td align="center" class="ldc-label" bgcolor="powderblue">
                        <font face="微軟正黑體" size="3">合計</font></td>
                    <td class="ldc-input">
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="BPMData:TIME_加班單_M.合計" width="45px" DisableExpress="1" BorderColor="Gainsboro" BorderWidth="1px" Max="0" Min="0" OnTextChanged="XTextBox14_TextChanged" Express="javascript('test',BPMData:TIME_加班單_M.假別,BPMData:TIME_加班單_M.a,BPMData:TIME_加班單_M.b,BPMData:TIME_加班單_M.c,BPMData:TIME_加班單_M.d,BPMData:TIME_加班單_M.a1,BPMData:TIME_加班單_M.b1,BPMData:TIME_加班單_M.c1,BPMData:TIME_加班單_M.d1)" HiddenInput="False" PlaceHolder ValueToDisplayText></aspxform:XTextBox>
                        <font size="2">小時</font></td>
                </tr>
                <tr>
                    <td height="3">
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                    <td>
                        <font size="3"></font></td>
                </tr>
                <tr>
                    <td height="66" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">實際開始<br />
                            加班時間</font> </font>
                        </p>
                    </td>
                    <td align="left" class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="BPMData:TIME_加班單_M.實際開始加班日期" DisableExpress='Global.StepName !="申請人/實際加班時間"' BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                        <br />
                        <aspxform:XDropDownList id="XDropDownList8" runat="server" XDataBind="BPMData:TIME_加班單_M.a2" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"'>
                            <asp:ListItem Selected="True">1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                            <asp:ListItem>13</asp:ListItem>
                            <asp:ListItem>14</asp:ListItem>
                            <asp:ListItem>15</asp:ListItem>
                            <asp:ListItem>16</asp:ListItem>
                            <asp:ListItem>17</asp:ListItem>
                            <asp:ListItem>18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem>22</asp:ListItem>
                            <asp:ListItem>23</asp:ListItem>
                            <asp:ListItem>24</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel9" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="時" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList9" runat="server" XDataBind="BPMData:TIME_加班單_M.b2" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel10" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="分" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList11" runat="server" XDataBind="BPMData:TIME_加班單_M.c2" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"'>
                            <asp:ListItem Selected="True">18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem Value="22"></asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel1" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="時"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList10" runat="server" XDataBind="BPMData:TIME_加班單_M.d2" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel8" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="分"></aspxform:XLabel>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">實際結束<br />
                            加班時間</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker4" runat="server" XDataBind="BPMData:TIME_加班單_M.實際結束加班時間" DisableExpress='Global.StepName !="申請人/實際加班時間"' BorderColor="Gainsboro" BorderWidth="1px" Width="100px"></aspxform:XDateTimePicker>
                        <br />
                        <aspxform:XDropDownList id="XDropDownList12" runat="server" XDataBind="BPMData:TIME_加班單_M.a3" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"'>
                            <asp:ListItem Selected="True">1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                            <asp:ListItem>13</asp:ListItem>
                            <asp:ListItem>14</asp:ListItem>
                            <asp:ListItem>15</asp:ListItem>
                            <asp:ListItem>16</asp:ListItem>
                            <asp:ListItem>17</asp:ListItem>
                            <asp:ListItem>18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem>22</asp:ListItem>
                            <asp:ListItem>23</asp:ListItem>
                            <asp:ListItem>24</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel13" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="時" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList13" runat="server" XDataBind="BPMData:TIME_加班單_M.b3" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel14" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 =="工作日"' text="分" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList17" runat="server" XDataBind="BPMData:TIME_加班單_M.c3" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="49px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"'>
                            <asp:ListItem Selected="True">18</asp:ListItem>
                            <asp:ListItem>19</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>21</asp:ListItem>
                            <asp:ListItem Value="22"></asp:ListItem>
                        </aspxform:XDropDownList>
                        <aspxform:XLabel id="XLabel3" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="時"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList16" runat="server" XDataBind="BPMData:TIME_加班單_M.d3" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="48px" XDataSource HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' Height="20px">
                            <asp:ListItem Selected="True">00</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                        </aspxform:XDropDownList>
                        <font size="3">
                        <aspxform:XLabel id="XLabel12" runat="server" BackColor="WhiteSmoke" HiddenExpress='BPMData:TIME_加班單_M.假別 !="工作日"' text="分"></aspxform:XLabel>
                        </font></td>
                    <td class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" bgcolor="powderblue">
                        <p align="center">
                            <font face="微軟正黑體" size="3">合計</font> 
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體"><font size="2">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="BPMData:TIME_加班單_M.合計2" width="45px" DisableExpress="1" BorderColor="Gainsboro" BorderWidth="1px" Max="0" Min="0" OnTextChanged="XTextBox14_TextChanged" Express="javascript('test',BPMData:TIME_加班單_M.假別,BPMData:TIME_加班單_M.a2,BPMData:TIME_加班單_M.b2,BPMData:TIME_加班單_M.c2,BPMData:TIME_加班單_M.a3,BPMData:TIME_加班單_M.b3,BPMData:TIME_加班單_M.c3,BPMData:TIME_加班單_M.d3)" HiddenInput="False" PlaceHolder ValueToDisplayText></aspxform:XTextBox>
                        小時</font></font></td>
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
                    <td height="40" align="center" class="ldc-label">
                        <font size="3"><strong>加班事項<br />
                        是否完成</strong></font></td>
                    <td colspan="5">
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" XDataBind="BPMData:TIME_加班單_M.是否完成" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="300px" Height="26px" Font-Size="Small" RepeatDirection="Horizontal">
                            <asp:ListItem>已完成</asp:ListItem>
                            <asp:ListItem>部分完成</asp:ListItem>
                            <asp:ListItem>未完成</asp:ListItem>
                        </aspxform:XRadioButtonList>
                        <aspxform:XLabel id="XLabel17" runat="server" ForeColor="Red" HiddenExpress='BPMData:TIME_加班單_M.是否完成 !="部分完成"' text="※請說明部分完成及未完成事項" ValueToDisplayText></aspxform:XLabel>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="BPMData:TIME_加班單_M.說明" width="100%" DisableExpress='Global.StepName != "申請人/實際加班時間"' BorderColor="#DCDCDC" BorderWidth="1" HiddenExpress='BPMData:TIME_加班單_M.是否完成 !="部分完成"'></aspxform:XTextBox>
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
                    <td height="30" class="ldc-label" style="BORDER-TOP: medium none; BORDER-RIGHT: aliceblue 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="powderblue">
                        <p align="center">
                            <font size="3"><font face="微軟正黑體">申請項目</font> </font>
                        </p>
                    </td>
                    <td class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: medium none" colspan="5">
                        <font face="微軟正黑體" size="4"> 
                        <p align="left">
                            <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="BPMData:TIME_加班單_M.申請項目" DisableExpress='Global.StepName !="申請人/實際加班時間"' Width="237px" Height="21px" Font-Size="Small" RepeatDirection="Horizontal">
                                <asp:ListItem>加班費</asp:ListItem>
                                <asp:ListItem>補休</asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </p>
                        </font></td>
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
                    <td height="21" align="left" class="ldc-tit" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: aliceblue 1px solid; BORDER-LEFT: white 1px solid" bgcolor="mediumaquamarine" colspan="6">
                        <font size="4">&nbsp;&nbsp; 加班說明</font></td>
                </tr>
                <tr>
                    <td height="178" class="ldc-input" style="BORDER-TOP: medium none; BORDER-RIGHT: white 1px solid; BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid" bgcolor="lightblue" colspan="6">
                        <font size="3">1.休假日定義：星期六、國定假日、彈性放假及個人申請特休。 
                        <br />
                        2.例假日定義：星期日。 
                        <br />
                        3.工作日定義：非休假日及例假日皆為工作日。 
                        <br />
                        4.加班日為星期日(例假日)，則需進行事先調移，將例假日調移至休假日。 
                        <br />
                        5.若星期六未加班，事先調移須優先選擇加班當週之星期六，其次為國定假日、彈性放假及個人申請特休 。<br />
                        6.若當週無可調移之休假日，經過主管核准後，可與工作日進行調移，調移後加班日視為工作日，公司須提供無加班補貼。<br />
                        7.工作日加班時間從18:30開始計算。<br />
                        8.當日上班時數不得超過12小時。</font></td>
                </tr>
                <tr>
                    <td height="21" class="ldc-tit" colspan="6">
                        <font size="3">&nbsp;&nbsp;</font><font size="4"> 簽核歷程</font></td>
                </tr>
                <tr>
                    <td height="147" class="ldc-inputA" colspan="6">
                        <div align="center">
                            <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
                        </div>
                    </td>
                </tr>
            </tbody>
        </table>
        <div align="center">
        </div>
        <div align="center">
        </div>
        <aspxform:XRequiredFieldValidator id="加班事由" runat="server" ForeColor="Red" ControlToValidate="XTextBox9" ErrorMessage="加班事由必填" Display="None"></aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="假別" runat="server" ForeColor="Red" ControlToValidate="XDropDownList1" ErrorMessage="假別必填" Display="None">假別必填</aspxform:XRequiredFieldValidator>
        <aspxform:XRequiredFieldValidator id="加班未完成說明" runat="server" ForeColor="Red" DisableExpress='TIME_加班單_M.是否完成 !="部分完成"' ControlToValidate="XTextBox6" ErrorMessage="請說明進度" Display="None"></aspxform:XRequiredFieldValidator>
    </form>
</body>
</html>
