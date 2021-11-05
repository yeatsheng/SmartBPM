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
                    <td style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0" colspan="4">
                        <p align="center">
                            <font face="微軟正黑體" size="3">報價單 </font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="19" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="3">報價單編號 </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">&nbsp;</font> 
                            <aspxform:XTextBox id="XTextBox1" runat="server" XDataBind="示範_報價單主檔.報價單編號" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3"></font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3"></font>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="3">報價日期 </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" XDataBind="示範_報價單主檔.報價日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">有效日期 </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="示範_報價單主檔.有效日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="3">報價人 </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">&nbsp;</font> 
                            <aspxform:XTextBox id="XTextBox2" runat="server" XDataBind="示範_報價單主檔.報價人" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font>
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="示範_報價單主檔.報價人名稱" BorderWidth="1" BorderColor="#DCDCDC" width="100px"></aspxform:XTextBox>
                            <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="21px" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱"></aspxform:XSelectUserButton>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">報價部門 </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XTextBox id="XTextBox3" runat="server" XDataBind="示範_報價單主檔.報價人部門" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" Width="21px" DataMap="OUName->示範_報價單主檔.報價人部門"></aspxform:XSelectOUButton>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="3">客戶資料</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XTextBox id="XTextBox15" runat="server" XDataBind="示範_客戶主檔.客戶編號" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox16" runat="server" XDataBind="示範_客戶主檔.客戶名稱" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                            <aspxform:XDataBrowserButton id="XDataBrowserButton3" runat="server" Width="21px" DataMap="客戶編號->示範_客戶主檔.客戶編號;客戶名稱->示範_客戶主檔.客戶名稱;客戶等級->示範_客戶主檔.客戶等級" XDataSource="TableName:示範_客戶主檔" DisplayColumns="客戶編號:;客戶名稱:;客戶等級:"></aspxform:XDataBrowserButton>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">客戶等級</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3"></font>
                            <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="示範_客戶主檔.客戶等級" RepeatDirection="Horizontal">
                                <asp:ListItem>A</asp:ListItem>
                                <asp:ListItem>B</asp:ListItem>
                                <asp:ListItem>C</asp:ListItem>
                                <asp:ListItem>D</asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="3">客戶聯絡人</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="示範_客戶聯絡人.聯絡人名稱" DataMap="聯絡人預設電子郵件->示範_客戶聯絡人.聯絡人預設電子郵件" XDataSource="TableName:示範_客戶聯絡人;Filter:客戶編號->示範_客戶主檔.客戶編號" DisplayColumn="聯絡人名稱"></aspxform:XDropDownList>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="3">聯絡人資料</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <aspxform:XTextBox id="XTextBox17" runat="server" XDataBind="示範_客戶聯絡人.聯絡人預設電子郵件" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        </p>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
            </tbody>
        </table>
        <div align="center">
            <table width="800" id="tableDetail" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
                <tbody>
                    <tr>
                        <td width="200" height="18" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0" colspan="5">
                            <p align="center">
                                <font face="微軟正黑體" size="3">報價單明細 
                                <aspxform:XExcelDataImportButton id="XExcelDataImportButton1" runat="server" Width="60px" text="Import"></aspxform:XExcelDataImportButton>
                                <aspxform:XExcelDataExportButton id="XExcelDataExportButton1" runat="server" ExportTableID="tableDetail" Text="Export"></aspxform:XExcelDataExportButton>
                                </font>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="center">
                                <font face="微軟正黑體" size="3">序號 </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">編碼-品名 </font>
                                <aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" Width="21px" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" XDataSource="TableName:示範_產品主檔" DisplayColumns="產品編碼:編碼;產品名稱:名稱;初期單價:單價;單位:" MultiSelect="True"></aspxform:XDataBrowserButton>
                                <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" Text="AddBlock" TableName="示範_報價單明細表"></aspxform:XAddBlockButton>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">數量-單位 </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">單價 </font>
                            </p>
                        </td>
                        <td width="115" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">小計 </font>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" rowspan="2">
                            <p align="center">
                                <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                        <td height="19" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單明細表.產品編碼" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3">-</font> 
                                <aspxform:XTextBox id="XTextBox10" runat="server" XDataBind="示範_報價單明細表.產品名稱" BorderWidth="1" BorderColor="#DCDCDC" width="100px"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3"></font>
                                <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" XDataSource="TableName:示範_產品主檔" DisplayColumns="產品編碼:編碼;產品名稱:名稱;初期單價:單價;單位:"></aspxform:XDataBrowserButton>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單明細表.數量" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3">-</font> 
                                <aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="示範_報價單明細表.單位" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox7" runat="server" XDataBind="示範_報價單明細表.單價" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                        <td width="115" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單明細表.小計" BorderWidth="1" BorderColor="#DCDCDC" Express="示範_報價單明細表.數量*示範_報價單明細表.單價"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td height="20" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">規格 </font>
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" colspan="3">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox9" runat="server" XDataBind="示範_報價單明細表.規格" BorderWidth="1" BorderColor="#DCDCDC" Width="80%"></aspxform:XTextBox>
                                <font face="微軟正黑體" size="3"></font>
                            </p>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div align="center">
            <table width="800" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="565" height="20" align="center" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#ffffc0">
                            <font face="微軟正黑體" size="3">報價單意見</font></td>
                        <td width="114" height="21" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" rowspan="2">
                            <p align="center">
                                <font face="微軟正黑體" size="3">未稅金額</font> 
                            </p>
                        </td>
                        <td width="116" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" rowspan="2">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox12" runat="server" XDataBind="示範_報價單主檔.報價未稅金額" BorderWidth="1" BorderColor="#DCDCDC" width="100%" Express="sum(示範_報價單明細表.小計)" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                            </p>
                            <font face="微軟正黑體" size="3"></font></td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" rowspan="3">
                            <aspxform:XTextBox id="XTextBox18" runat="server" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" Width="564px" PlaceHolder HiddenInput="False" ValueToDisplayText TextMode="MultiLine" Height="107px"></aspxform:XTextBox>
                        </td>
                    </tr>
                    <tr>
                        <td height="53" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">5%稅額</font> 
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <aspxform:XTextBox id="XTextBox13" runat="server" XDataBind="示範_報價單主檔.報價稅額" BorderWidth="1" BorderColor="#DCDCDC" width="100%" Express="示範_報價單主檔.報價未稅金額*0.05" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                            </p>
                            <font face="微軟正黑體" size="3"></font></td>
                    </tr>
                    <tr>
                        <td height="51" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">報價總金額</font> 
                            </p>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox14" runat="server" XDataBind="示範_報價單主檔.報價總金額" BorderWidth="1" BorderColor="#DCDCDC" width="100%" Express="示範_報價單主檔.報價未稅金額+示範_報價單主檔.報價稅額" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div align="center">
            <br />
            <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1" BorderColor="#dcdcdc" Width="800px"></aspxform:XSignTrace>
        </div>
        <table width="800" align="center" border="0" cellspacing="0" cellpadding="0" dynamicarea="1,1" datamap="TaskID->var3" xdatasource="TableName:示範_報價單主檔;Filter:報價人->示範_報價單主檔.報價人">
            <tbody>
                <tr>
                    <td width="400" height="12">
                        序號</td>
                    <td width="400">
                        表單編號</td>
                </tr>
                <tr>
                    <td>
                        <aspxform:XGridLineNo id="XGridLineNo2" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                    </td>
                    <td>
                        <aspxform:XHistoryFormLink id="XHistoryFormLink1" runat="server" XDataBind="var3">#TaskID</aspxform:XHistoryFormLink>
                    </td>
                </tr>
            </tbody>
        </table>
        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator1" runat="server" Display="None" ForeColor="Red" ErrorMessage="RequiredFieldValidator" ControlToValidate="XTextBox14"></aspxform:XRequiredFieldValidator>
        <aspxform:XImageAttachment id="XImageAttachment1" runat="server" BorderWidth="3px" BorderColor="Gainsboro" Width="112px" BorderStyle="Solid" Height="128px"></aspxform:XImageAttachment>
    </form>
</body>
</html>
