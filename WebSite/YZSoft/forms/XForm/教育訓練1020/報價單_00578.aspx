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
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="14" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0" colspan="4">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">報價單</font> </font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td width="114" height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">報價單編號</font></font>
                        </p>
                    </td>
                    <td width="282" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體">
                            <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="示範_報價單主檔.報價單編號" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <font size="2"></font></font>
                        </p>
                    </td>
                    <td width="83" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="2"></font>
                        </p>
                    </td>
                    <td width="310" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="2"></font>&nbsp;
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">報價日期</font> </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體">
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="示範_報價單主檔.報價日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                            <font size="2"></font></font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">有效日期</font> </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體"> 
                        <p align="left">
                            <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="示範_報價單主檔.有效日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                        </p>
                        <font size="2"></font></font></td>
                </tr>
                <tr>
                    <td height="22" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">報價人</font> </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體"> 
                        <p align="left">
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="示範_報價單主檔.報價人" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="示範_報價單主檔.報價人名稱" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="2">
                            <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="21px" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱"></aspxform:XSelectUserButton>
                            </font><font face="微軟正黑體" size="2"></font><font face="微軟正黑體" size="2"></font>
                        </p>
                        <font size="2"></font></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font size="2"><font face="微軟正黑體">報價部門</font> </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體" size="4"> 
                        <p align="left">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單主檔.報價人部門" width="214px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                            <aspxform:XSelectUserButton id="XSelectUserButton2" runat="server" Width="21px" DataMap="Account->示範_報價單主檔.報價人部門"></aspxform:XSelectUserButton>
                        </p>
                        </font></td>
                </tr>
                <tr>
                    <td height="21">
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="示範_報價單主檔.客戶編號" width="83px" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="示範_報價單主檔.客戶等級">
                            <asp:ListItem>未綁定</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
            </tbody>
        </table>
        <div align="center">
            <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
                <tbody>
                    <tr>
                        <td height="15" align="center" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0" colspan="5">
                            報價單明細</td>
                    </tr>
                    <tr>
                        <td width="31" height="15" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            序號</td>
                        <td width="280" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            編碼-品名<aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" Width="21px" XDataSource="TableName:示範_產品主檔" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->Var1;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" DisplayColumns="產品編碼:編碼;產品名稱:;初期單價:;單位:" MultiSelect="True"></aspxform:XDataBrowserButton>
                            <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" Text="新增一筆" TableName="示範_報價單明細表"></aspxform:XAddBlockButton>
                        </td>
                        <td width="161" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            l數量-單位</td>
                        <td width="157" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            單價</td>
                        <td width="156" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            小計</td>
                    </tr>
                    <tr>
                        <td height="23" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單明細表.產品編碼" width="40%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="Var1" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" XDataSource="TableName:示範_產品主檔" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->Var1;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" DisplayColumns="產品編碼:編碼;產品名稱:;初期單價:;單位:"></aspxform:XDataBrowserButton>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="示範_報價單明細表.數量" width="50%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="示範_報價單明細表.單位" width="50%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單明細表.單價" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="示範_報價單明細表.小計" width="100%" BorderWidth="1" BorderColor="#DCDCDC" TextAlign="Right" Format="type:currency;.0" Express="示範_報價單明細表.數量*示範_報價單明細表.單價"></aspxform:XTextBox>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            規格</td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" colspan="3">
                            <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="示範_報價單明細表.規格" width="100%" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                        </td>
                    </tr>
                </tbody>
            </table>
            <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="638" height="18" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="right">
                                未稅金額
                            </p>
                        </td>
                        <td width="158" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="right">
                                <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="示範_報價單主檔.報價未稅金額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="sum(示範_報價單明細表.小計)"></aspxform:XTextBox>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td height="12" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="right">
                                5%稅額
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="right">
                                <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="示範_報價單主檔.報價稅額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="示範_報價單主檔.報價未稅金額 *0.05"></aspxform:XTextBox>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="right">
                                總金額
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="right">
                                <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="示範_報價單主檔.報價總金額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" TextAlign="Right" Format="type:currency;pfx:$;.0" Express="示範_報價單主檔.報價未稅金額 + 示範_報價單主檔.報價稅額"></aspxform:XTextBox>
                            </p>
                        </td>
                    </tr>
                </tbody>
            </table>
            <br />
            <div align="center">
                <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" Height="130px" Width="800px"></aspxform:XSignTrace>
            </div>
            <div align="center">
            </div>
        </div>
    </form>
</body>
</html>
