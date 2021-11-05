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
                    <td height="23" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#c0ffff" colspan="4">
                        <p align="center">
                            <font face="微軟正黑體" size="4">採購單</font> 
                        </p>
                    </td>
                </tr>
                <tr>
                    <td width="192" height="28" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">採購單編號</font> 
                        </p>
                    </td>
                    <td width="195" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" XDataBind="示範_採購單主檔.採購單編號"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td width="192" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4"></font>
                        </p>
                    </td>
                    <td width="195" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4"></font>
                            <aspxform:XHistoryFormLink id="XHistoryFormLink1" runat="server" XDataBind="示範_採購單主檔.其他流程TaskID">歷史表單</aspxform:XHistoryFormLink>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="23" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">採購日期</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="示範_採購單主檔.採購日期"></aspxform:XDateTimePicker>
                            </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4"></font> 
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="23" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <p align="center">
                            <font face="微軟正黑體" size="4">採購人</font> 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="40%" XDataBind="示範_採購單主檔.採購人"></aspxform:XTextBox>
                            <aspxform:XTextBox id="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="40%" XDataBind="示範_採購單主檔.採購人帳號"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">廠商名稱</font>&nbsp; 
                        </p>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <p align="center">
                            <font face="微軟正黑體" size="4">
                            <aspxform:XTextBox id="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="80%" XDataBind="示範_採購單主檔.廠商名稱"></aspxform:XTextBox>
                            </font>
                        </p>
                    </td>
                </tr>
            </tbody>
        </table>
        <div align="center">
            <div align="center">
                <table width="800" border="0" cellspacing="0" cellpadding="0">
                    <tbody>
                        <tr>
                            <td width="400">
                            </td>
                            <td width="400" align="center">
                                <table width="100%" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                                    <tbody>
                                        <tr>
                                            <td width="50%" height="14" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                <p align="center">
                                                    <font face="微軟正黑體" size="4">未稅金額</font> 
                                                </p>
                                            </td>
                                            <td width="50%" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <p align="center">
                                                    <font face="微軟正黑體" size="4">
                                                    <aspxform:XTextBox id="XTextBox12" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" XDataBind="示範_採購單主檔.採購金額" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                                                    </font>
                                                </p>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                <p align="center">
                                                    <font face="微軟正黑體" size="4">5%稅額</font> 
                                                </p>
                                            </td>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <p align="center">
                                                    <font face="微軟正黑體" size="4">
                                                    <aspxform:XTextBox id="XTextBox13" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" XDataBind="示範_採購單主檔.稅額" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                                                    </font>
                                                </p>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                <p align="center">
                                                    <font face="微軟正黑體" size="4">總金額</font> 
                                                </p>
                                            </td>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <aspxform:XTextBox id="XTextBox14" runat="server" BorderColor="#DCDCDC" BorderWidth="1" width="100%" XDataBind="示範_採購單主檔.採購總金額" Format="type:currency;pfx:$;.0" TextAlign="Right"></aspxform:XTextBox>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <br />
                <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
            </div>
        </div>
    </form>
</body>
</html>
