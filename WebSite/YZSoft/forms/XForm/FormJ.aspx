<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //

</script>
<html>
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title></title>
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
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="14" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" bgcolor="#ffffc0" colspan="4">
                        報價單</td>
                </tr>
                <tr>
                    <td width="198" height="15" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        報價單編號</td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        報價日期</td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        有效日期</td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        報價人</td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                        報價部門</td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td height="14" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-LEFT: medium none" bgcolor="#ffffc0" colspan="4">
                        報價單名細</td>
                </tr>
                <tr>
                    <td width="198" height="14" align="center" style="BORDER-LEFT: medium none">
                        序號<aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td width="198" align="center">
                        編碼-品名<aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" XDataSource="TableName:示範_產品主檔" DisplayColumns="產品編碼:;產品名稱:;初期單價:;單位:;規格:;目前庫存量:" DataMap="產品編碼->示範_產品主檔.產品編碼;產品名稱->示範_產品主檔.產品名稱;初期單價->示範_產品主檔.初期單價;單位->示範_產品主檔.單位;規格->示範_產品主檔.規格;目前庫存量->示範_產品主檔.目前庫存量" MultiSelect="True"></aspxform:XDataBrowserButton>
                    </td>
                    <td width="198" align="center">
                        數量-單位</td>
                    <td width="198" align="center" style="BORDER-RIGHT: medium none">
                        小計</td>
                </tr>
                <tr>
                    <td style="BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" rowspan="2">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                    </td>
                    <td height="19">
                        <aspxform:XLabel id="XLabel1" runat="server" text="Label" XDataBind="示範_產品主檔.產品編碼"></aspxform:XLabel>
                        <aspxform:XLabel id="XLabel5" runat="server" text="Label" XDataBind="示範_產品主檔.產品名稱"></aspxform:XLabel>
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel2" runat="server" text="Label" XDataBind="示範_產品主檔.目前庫存量"></aspxform:XLabel>
                        -<aspxform:XLabel id="XLabel6" runat="server" text="Label" XDataBind="示範_產品主檔.單位"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-RIGHT: medium none">
                        <aspxform:XLabel id="XLabel3" runat="server" text="Label" XDataBind="示範_產品主檔.初期單價"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-BOTTOM: medium none">
                        規格</td>
                    <td style="BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none" colspan="2">
                        <aspxform:XLabel id="XLabel4" runat="server" text="Label" XDataBind="示範_產品主檔.規格"></aspxform:XLabel>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="400" height="12">
                        未稅金額</td>
                    <td width="400">
                        <aspxform:XLabel id="XLabel7" runat="server" text="Label"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="16">
                        5%稅額</td>
                    <td>
                        <aspxform:XLabel id="XLabel8" runat="server" text="Label"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td>
                        總金額</td>
                    <td>
                        <aspxform:XLabel id="XLabel9" runat="server" text="Label"></aspxform:XLabel>
                        <aspxform:XDropDownList id="XDropDownList1" runat="server"></aspxform:XDropDownList>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <div align="center">
            <aspxform:XCustomValidator id="XCustomValidator1" runat="server" Display="None" ForeColor="Red" ErrorMessage="CustomValidator"></aspxform:XCustomValidator>
            <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
            <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
        </div>
        <aspxform:XChildFormLink id="XChildFormLink1" runat="server"></aspxform:XChildFormLink>
    </form>
</body>
</html>
