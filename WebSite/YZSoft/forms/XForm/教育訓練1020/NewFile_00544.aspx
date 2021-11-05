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
        <table width="800" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td align="center" colspan="4">
                        報價單</td>
                </tr>
                <tr>
                    <td width="152" height="13">
                        報價單編號</td>
                    <td width="197">
                        <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="示範_報價單主檔.報價單編號" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                    <td width="189">
                    </td>
                    <td width="254">
                    </td>
                </tr>
                <tr>
                    <td>
                        報價日期</td>
                    <td>
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                        有效日期</td>
                    <td>
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td>
                        報價人</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="示範_報價單主檔.報價人" width="82px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="示範_報價單主檔.報價人名稱" width="114px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                    </td>
                    <td>
                        報價部門</td>
                    <td>
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單主檔.報價人部門" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="示範_報價單主檔.客戶編號" width="72px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="示範_報價單主檔.客戶名稱" width="101px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton3" runat="server" Width="21px" XDataSource="TableName:示範_客戶主檔" DisplayColumns="客戶編號:;客戶名稱:;客戶等級:" DataMap="客戶編號->示範_報價單主檔.客戶編號;客戶名稱->示範_報價單主檔.客戶名稱;客戶等級->示範_報價單主檔.客戶等級"></aspxform:XDataBrowserButton>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" XDataBind="示範_報價單主檔.客戶等級" RepeatDirection="Horizontal">
                            <asp:ListItem>A</asp:ListItem>
                            <asp:ListItem>B</asp:ListItem>
                            <asp:ListItem>C</asp:ListItem>
                            <asp:ListItem>D</asp:ListItem>
                        </aspxform:XCheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="示範_報價單主檔.客戶連絡人" XDataSource="TableName:示範_客戶聯絡人;Filter:客戶編號->示範_報價單主檔.客戶編號" DataMap="聯絡人預設電子郵件->示範_報價單主檔.客戶聯絡信箱" ValueColumn="聯絡人名稱" DisplayColumn="聯絡人名稱"></aspxform:XDropDownList>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="示範_報價單主檔.客戶聯絡信箱" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <table width="800" border="0" cellspacing="0" cellpadding="0" xdatasource="TableName:示範_報價單明細表" dynamicarea="2,2">
            <tbody>
                <tr>
                    <td align="center" colspan="5">
                    </td>
                </tr>
                <tr>
                    <td width="203">
                    </td>
                    <td width="237">
                        <aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" Width="21px" XDataSource="TableName:示範_產品主檔" DisplayColumns="產品編號:;產品編碼:;產品名稱:" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->v1"></aspxform:XDataBrowserButton>
                    </td>
                    <td width="176">
                    </td>
                    <td width="87">
                    </td>
                    <td width="87">
                    </td>
                </tr>
                <tr>
                    <td rowspan="2">
                        <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                    </td>
                    <td height="20">
                        <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單明細表.產品編碼" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="v1" width="94px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" XDataSource="TableName:示範_產品主檔" DisplayColumns="產品編號:;產品編碼:;產品名稱:" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->v1"></aspxform:XDataBrowserButton>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="示範_報價單明細表.數量" width="60px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單明細表.單位" width="57px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" PlaceHolder HiddenInput="False" ValueToDisplayText></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="示範_報價單明細表.單價" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="示範_報價單明細表.小計" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="20">
                    </td>
                    <td colspan="3">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="示範_報價單明細表.規格" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
    </form>
</body>
</html>
