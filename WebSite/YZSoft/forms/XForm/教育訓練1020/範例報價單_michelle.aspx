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
                            <font face="微軟正黑體" size="4">報價單</font> 
                        </p>
                    </td>
                </tr>
                <tr>
                    <td width="198" height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">報價單編號</font> 
                        </p>
                    </td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="示範_報價單主檔.報價單編號" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4"></font>
                        </p>
                    </td>
                    <td width="198" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4"></font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">報價日期</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="示範_報價單主檔.報價日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                            </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">有效日期</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="示範_報價單主檔.有效日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                            </font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">報價人</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="示範_報價單主檔.報價人" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="示範_報價單主檔.報價人名稱" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱" Width="21px"></aspxform:XSelectUserButton>
                            </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">報價部門</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單主檔.報價人部門" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                </tr>
            </tbody>
        </table>
        <br />
        <div align="center">
            <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
                <tbody>
                    <tr>
                        <td height="24" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0" colspan="5">
                            <p align="center">
                                <font face="微軟正黑體" size="4">報價單明細</font> 
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td width="157" height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="center">
                                <font face="微軟正黑體" size="4">序號</font> 
                            </p>
                        </td>
                        <td width="220" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">編碼-品名 
                                <aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" Width="21px" MultiSelect="True" DisplayColumns="產品編碼:編碼;產品名稱:;初期單價:;單位:" XDataSource="TableName:示範_產品主檔"></aspxform:XDataBrowserButton>
                                <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" TableName="示範_報價單明細表" Text="新增一筆"></aspxform:XAddBlockButton>
                                </font>
                            </p>
                        </td>
                        <td width="172" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">數量-單位</font> 
                            </p>
                        </td>
                        <td width="105" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">單價</font> 
                            </p>
                        </td>
                        <td width="131" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">小計</font> 
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" rowspan="2">
                            <p align="center">
                                <font face="微軟正黑體" size="4">
                                <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                </font>
                            </p>
                        </td>
                        <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">
                                <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單明細表.產品編碼" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="示範_報價單明細表.產品名稱" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" Width="21px" DisplayColumns="產品編碼:編碼;產品名稱:;初期單價:;單位:" XDataSource="TableName:示範_產品主檔"></aspxform:XDataBrowserButton>
                                </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">
                                <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="示範_報價單明細表.數量" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單明細表.單位" width="40%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">
                                <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="示範_報價單明細表.單價" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">
                                <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="示範_報價單明細表.小計" width="100%" BorderWidth="1" BorderColor="#DCDCDC" Express="示範_報價單明細表.數量*示範_報價單明細表.單價"></aspxform:XTextBox>
                                </font>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td height="14" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">規格</font> 
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" colspan="3">
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="示範_報價單明細表.規格" width="100%" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        </td>
                    </tr>
                </tbody>
            </table>
            <br />
            <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="25">
                        </td>
                        <td width="25">
                        </td>
                        <td width="500">
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">未稅金額</font> 
                            </p>
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="示範_報價單主檔.報價未稅金額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" Express="sum(示範_報價單明細表.小計)"></aspxform:XTextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>
                        </td>
                        <td>
                        </td>
                        <td>
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">5%稅額</font> 
                            </p>
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="示範_報價單主檔.報價稅額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" Express="sum(示範_報價單主檔.報價未稅金額)*0.05"></aspxform:XTextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>
                        </td>
                        <td>
                        </td>
                        <td>
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="4">總金額</font> 
                            </p>
                        </td>
                        <td width="128" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="示範_報價單主檔.報價總金額" width="100%" BorderWidth="1" BorderColor="#DCDCDC" Express="示範_報價單主檔.報價未稅金額+示範_報價單主檔.報價稅額"></aspxform:XTextBox>
                        </td>
                    </tr>
                </tbody>
            </table>
            <br />
            <div align="center">
                <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="650px"></aspxform:XSignTrace>
            </div>
        </div>
    </form>
</body>
</html>
