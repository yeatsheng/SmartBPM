<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    void XTextBox5_TextChanged(object sender, EventArgs e) {
    
    }

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
    <style>
    BODY {FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TABLE {border-collapse: collapse; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    P {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; MARGIN: 0px; PADDING-TOP: 0px; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TD {padding:1px}
    TD.NoPadding {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; PADDING-TOP: 0px}
    /*INPUT {height: 15px}*/
    INPUT.UL {BORDER-RIGHT: medium none; BORDER-TOP: medium none; BORDER-LEFT: medium none; BORDER-BOTTOM: #33ff33 1px solid}
    TEXTAREA {FONT-SIZE:12px}
    input {vertical-align:middle;/*margin-right:-3px*/}
    </style>
</head>
<body>
    <form runat="server">
        <!-- Insert content here -->
        <p align="center">
            <br />
            <br />
        </p>
        <div align="center">
            <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td height="16" align="center" colspan="4">
                            <font size="6">報價單</font> 
                        </td>
                    </tr>
                    <tr>
                        <td width="85" height="13">
                            報價單編號</td>
                        <td width="295">
                            <aspxform:XLabel id="XLabel2" runat="server" ForeColor="Red" XDataBind="示範_報價單主檔.報價單編號" text="{自動編號}"></aspxform:XLabel>
                        </td>
                        <td width="190">
                        </td>
                        <td width="222">
                        </td>
                    </tr>
                    <tr>
                        <td height="21">
                            報價日期</td>
                        <td>
                            <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="示範_報價單主檔.報價日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                        </td>
                        <td>
                            有效日期</td>
                        <td>
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="示範_報價單主檔.有效日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            報價人</td>
                        <td>
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="示範_報價單主檔.報價人" BorderWidth="1px" BorderColor="Gainsboro" width="102px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單主檔.報價人名稱" BorderWidth="1px" BorderColor="Gainsboro" width="138px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                            <aspxform:XSelectUserButton id="XSelectUserButton2" runat="server" Width="21px" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱"></aspxform:XSelectUserButton>
                        </td>
                        <td>
                            報價部門</td>
                        <td>
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="示範_報價單主檔.報價人部門" BorderWidth="1" BorderColor="#DCDCDC" width="100%"></aspxform:XTextBox>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <p align="center">
        </p>
        <table align="center" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="20" align="center" bgcolor="#ffffc0" colspan="5">
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="21px"></aspxform:XSelectUserButton>
                        明細資料</td>
                </tr>
                <tr>
                    <td width="89" height="25" rowspan="1">
                        序號</td>
                    <td width="199">
                        編碼-品名<aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" XDataSource="TableName:示範_產品主檔" Width="21px" DisplayColumns="產品編號:;產品編碼:;產品名稱:;初期單價:;單位:" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" MultiSelect="True"></aspxform:XDataBrowserButton>
                    </td>
                    <td width="245">
                        數量-單位</td>
                    <td width="107">
                        單價</td>
                    <td width="153">
                        小計</td>
                </tr>
                <tr>
                    <td rowspan="2">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                    </td>
                    <td height="35">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="示範_報價單明細表.產品編碼" BorderWidth="1px" BorderColor="Gainsboro" width="68px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單明細表.產品名稱" BorderWidth="1px" BorderColor="Gainsboro" width="87px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" XDataSource="TableName:示範_報價單明細表" Width="21px" DisplayColumns="報價單編號:;產品編碼:;產品名稱:;單價:" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;單價->示範_報價單明細表.單價;數量->示範_報價單明細表.數量;單位->示範_報價單明細表.單位"></aspxform:XDataBrowserButton>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="示範_報價單明細表.數量" BorderWidth="1px" BorderColor="Gainsboro" width="65px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單明細表.單位" BorderWidth="1px" BorderColor="Gainsboro" width="115px" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText OnTextChanged="XTextBox5_TextChanged"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="示範_報價單明細表.單價" BorderWidth="1" BorderColor="#DCDCDC" width="100%"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="示範_報價單明細表.小計" BorderWidth="1" BorderColor="#DCDCDC" width="100%"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="20" rowspan="1">
                        規格</td>
                    <td rowspan="1" colspan="3">
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="示範_報價單明細表.規格" BorderWidth="1" BorderColor="#DCDCDC" width="100%"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                </tr>
            </tbody>
        </table>
        <br />
        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator1" runat="server" ForeColor="Red" Display="None" ErrorMessage="RequiredFieldValidator"></aspxform:XRequiredFieldValidator>
        <p>
        </p>
        <div align="center">
            <aspxform:XSignTrace id="XSignTrace1" runat="server" ForeColor="Green" BorderWidth="1px" BorderColor="#80FF80" Width="650px" Height="250px"></aspxform:XSignTrace>
        </div>
    </form>
</body>
</html>
