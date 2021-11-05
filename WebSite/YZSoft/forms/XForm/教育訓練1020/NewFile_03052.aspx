<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //

</script>
<html>
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>Demo Form-1020</title>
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
        <br />
        <br />
        <table width="800" border="1" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="22" colspan="4">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        報價單</td>
                </tr>
                <tr>
                    <td width="73" height="12">
                        報價單號</td>
                    <td width="318">
                    </td>
                    <td width="96">
                    </td>
                    <td width="308">
                    </td>
                </tr>
                <tr>
                    <td height="12">
                        報價日期</td>
                    <td>
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                        有效日期</td>
                    <td>
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td>
                        報價人</td>
                    <td>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="55px" XClass="YZSoft.Forms.Field.SelectUserButton" UseSubmitBehavior="False" Text="..."></aspxform:XSelectUserButton>
                        <aspxform:XTextBox id="XTextBox7" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="110px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_報價單主檔.報價人"></aspxform:XTextBox>
                    </td>
                    <td>
                        所屬部門</td>
                    <td>
                        &nbsp;<aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" Width="90px" XClass="YZSoft.Forms.Field.SelectOUButton" UseSubmitBehavior="False" Text="..."></aspxform:XSelectOUButton>
                        <br />
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" border="1" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="13" colspan="5">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        報價單明細</td>
                </tr>
                <tr>
                    <td width="20%" height="13">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        序號</td>
                    <td width="20%">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        編碼-品名<aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" Width="21px"></aspxform:XDataBrowserButton>
                    </td>
                    <td width="20%">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        數量-單位</td>
                    <td width="20%">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        單價</td>
                    <td width="20%">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        小計</td>
                </tr>
                <tr>
                    <td width="20%" rowspan="2">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                    </td>
                    <td height="23">
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="53px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_採購單明細表.採購單編號"></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox2" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="47px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_採購單明細表.品名"></aspxform:XTextBox>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" XDataSource="TableName:示範_報價單明細表" DisplayColumns="SN:;報價單編號:;產品編碼:;產品名稱:;單價:;數量:;單位:;小計:;規格:;說明:"></aspxform:XDataBrowserButton>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox3" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="64px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_採購單明細表.數量"></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox4" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="64px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_採購單明細表.單位"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox5" runat="server" BorderWidth="1px" BorderColor="Gainsboro" width="64px" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder XDataBind="示範_採購單明細表.單價"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="14">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        規格</td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox6" runat="server" BorderWidth="1" BorderColor="#DCDCDC" width="100%" XDataBind="示範_採購單明細表.規格"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="266" height="13" style="BORDER-TOP: transparent 1px solid; BORDER-LEFT: transparent 1px solid">
                    </td>
                    <td width="267" style="BORDER-TOP: transparent 1px solid">
                    </td>
                    <td width="267" style="BORDER-TOP: transparent 1px solid; BORDER-RIGHT: transparent 1px solid">
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-LEFT: transparent 1px solid">
                    </td>
                    <td>
                    </td>
                    <td style="BORDER-RIGHT: transparent 1px solid">
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-BOTTOM: transparent 1px solid; BORDER-LEFT: transparent 1px solid">
                    </td>
                    <td style="BORDER-BOTTOM: transparent 1px solid">
                    </td>
                    <td style="BORDER-RIGHT: transparent 1px solid; BORDER-BOTTOM: transparent 1px solid">
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <br />
        <br />
        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
        ~ 
    </form>
</body>
</html>
