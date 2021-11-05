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
     <script type="text/javascript">



        //客戶ABCD等級的優惠
        function discount(level, num, price) {
            var endPrice="";
            var params = {}; // 宣告陣列
            params.level = level;
            params.num = num;
            params.price = price;

            YZSoft.Ajax.request({
                url:'../../../../../YZSoft/WebService/Process.ashx',
                async: false,
                dataType: "html",
                params: params, // 參數
                success: function (action) {
                console.log(action.responseText);
                    var json = Ext.decode(action.responseText);
                    endPrice = json.EndPrice;
                },
                failure: function (action) {
                    //console.log(action);
                    YZSoft.alert(action.result.errorMessage);

                }
            });
                return endPrice;

        }
        //產品庫存量回傳結果
        function checkNum(sn,num) {
            if(sn != ""){
                var nowNum = 0;
                var params = {}; // 宣告陣列
                params.sn = sn;
                params.keyNum = num;
                debugger;
                //透過ASHX取得庫存量
                YZSoft.Ajax.request({
                    //url:'./getNowNum.ashx',
                    url:'../../../../../YZSoft/WebService/getNowNum.ashx',
                    async: false,
                    dataType: "html",
                    params: params, // 參數
                    success: function (action) {
                        var json = Ext.decode(action.responseText);
                        result = json.msg;
                        nowNum=result;
                    },
                    failure: function (action) {
                        YZSoft.alert(action.result.errorMessage);
                    }
                });
                if(nowNum < num) {
                    return '庫存量不足';
                }else if(nowNum == "查無此商品!!"){
                    return nowNum;
                }else{
                    return "";
                }
            }
        }


        //送出的判斷，判斷數量是否有輸入
        agent.on({
            submit: function (event, ActionName, ValidationGroup) {
            //取得共多少明細
            var XGridLineNoList = document.querySelectorAll('[id=XGridLineNo1]').length;
            //紀錄 庫存量不足筆數
            var FCount = 0;
            for (var i = 0; i < XGridLineNoList; i++) {
                    //找每一筆的Lable是否有庫存量不足
                    var str =Ext.fly(document.querySelectorAll('[id=XLabel1]')[i]).down('.yz-xform-field-label',true).innerHTML;
                    if(str=="庫存量不足" || str=="查無此商品"){
                        FCount++;
                    }
            }
            if (FCount > 0) {
                alert('庫存量不足');
                return false; //阻擋送出
            }
            return true;//送出
            }
        });

    </script>
</head>

<body>
    <form runat="server">
        <!-- Insert content here -->
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="22" align="center" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#e0e0e0" colspan="4">
                        <font face="微軟正黑體" size="3">報價單</font></td>
                </tr>
                <tr>
                    <td width="173" height="23" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <font face="微軟正黑體" size="3">報價單編號</font></td>
                    <td width="216" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox1" runat="server" DisableExpress="1" ForeColor="Red" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價單編號">系統自動產生</aspxform:XTextBox>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td width="173" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體" size="3">開單日期</font></td>
                    <td width="216" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.填寫日期"></aspxform:XDateTimePicker>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
                <tr>
                    <td height="23" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <font face="微軟正黑體" size="3">報價日期</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價日期"></aspxform:XDateTimePicker>
                        <font face="微軟正黑體" size="3"></font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體" size="3">有效日期</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.有效日期"></aspxform:XDateTimePicker>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
                <tr>
                    <td height="25" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <font face="微軟正黑體" size="3">報價人員</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox2" runat="server" width="40%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價人"></aspxform:XTextBox>
                        <font face="微軟正黑體" size="3">-</font>
                        <aspxform:XTextBox id="XTextBox3" runat="server" width="40%" BorderWidth="1px" BorderColor="Gainsboro" XDataBind="示範_報價單主檔.報價人名稱" Max="0" Min="0" ValueToDisplayText HiddenInput="False" PlaceHolder></aspxform:XTextBox>
                        <font face="微軟正黑體" size="3"></font>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱" Width="21px"></aspxform:XSelectUserButton>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體" size="3">報價部門</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox14" runat="server" width="80%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價人部門"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" DataMap="OUName->示範_報價單主檔.報價人部門" Width="21px"></aspxform:XSelectOUButton>
                        <font face="微軟正黑體" size="3"></font></td>
                </tr>
                <tr>
                    <td height="25" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <font face="微軟正黑體" size="3">客戶資料</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox15" runat="server" width="40%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.客戶編號"></aspxform:XTextBox>
                        <font face="微軟正黑體" size="3">-</font>
                        <aspxform:XTextBox id="XTextBox16" runat="server" width="40%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.客戶名稱"></aspxform:XTextBox>
                        <font face="微軟正黑體" size="3"></font>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton3" runat="server" DataMap="客戶編號->示範_報價單主檔.客戶編號;客戶名稱->示範_報價單主檔.客戶名稱;客戶等級->示範_報價單主檔.客戶等級" Width="21px" DisplayColumns="客戶編號:;客戶名稱:;客戶等級:" XDataSource="TableName:示範_客戶主檔"></aspxform:XDataBrowserButton>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <font face="微軟正黑體" size="3">客戶等級</font></td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <div align="left">
                            <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="示範_報價單主檔.客戶等級" Width="100%" RepeatDirection="Horizontal">
                                <asp:ListItem>A</asp:ListItem>
                                <asp:ListItem>B</asp:ListItem>
                                <asp:ListItem>C</asp:ListItem>
                                <asp:ListItem>D</asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <font face="微軟正黑體" size="3"></font>
                        </div>
                    </td>
                </tr>
            </tbody>
        </table>
        <div align="center">
            <br />
            <font face="微軟正黑體" size="3">&nbsp; </font>
        </div>
        <div align="center"><font face="微軟正黑體" size="3"></font>
        </div>
        <div align="center">
            <table width="800" id="Detail" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" dynamicarea="2,2">
                <tbody>
                    <tr>
                        <td height="22" align="center" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" bgcolor="#e0e0e0" colspan="6">
                            <font face="微軟正黑體" size="3">報價單明細</font>
                            <aspxform:XExcelDataImportButton id="XExcelDataImportButton1" runat="server" DataMap="A->示範_報價單明細表.產品編碼;B->示範_報價單明細表.產品名稱;C->示範_報價單明細表.數量;D->示範_報價單明細表.單位;E->示範_報價單明細表.單價;F->示範_報價單明細表.規格" Width="60px" text="Import" ColumnCount="6" HiddenExpress="1"></aspxform:XExcelDataImportButton>
                            <font face="微軟正黑體" size="3"></font>
                            <aspxform:XExcelDataExportButton id="XExcelDataExportButton1" runat="server" HiddenExpress="1" Text="Export" ExportTableID="Detail"></aspxform:XExcelDataExportButton>
                        </td>
                    </tr>
                    <tr>
                        <td width="77" height="21" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <font face="微軟正黑體" size="3">序號</font></td>
                        <td width="237" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <font face="微軟正黑體" size="3">編碼-品名 </font>
                            <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" Width="21px" DisplayColumns="產品編碼:;產品名稱:;初期單價:;單位:;規格:" XDataSource="TableName:示範_產品主檔" MultiSelect="True"></aspxform:XDataBrowserButton>
                            <font face="微軟正黑體" size="3">&nbsp;</font>
                            <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" Text="新增一筆" TableName="示範_報價單明細表"></aspxform:XAddBlockButton>
                            <font face="微軟正黑體" size="3"></font></td>
                        <td width="159" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">數量 </font>
                            </p>
                        </td>
                        <td width="80" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">單位 </font>
                            </p>
                        </td>
                        <td width="112" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">價格 </font>
                            </p>
                        </td>
                        <td width="117" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <p align="center">
                                <font face="微軟正黑體" size="3">小計 </font>
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" rowspan="2">
                            <aspxform:XGridLineNo id="XGridLineNo1" runat="server" BorderWidth="1" Width="100%" BorderStyle="None" TextAlign="Center"></aspxform:XGridLineNo>
                            <font face="微軟正黑體" size="3"></font></td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox4" runat="server" width="40%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.產品編碼"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3">-</font>
                            <aspxform:XTextBox id="XTextBox5" runat="server" width="40%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.產品名稱"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font>
                            <aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" Width="21px" DisplayColumns="產品編碼:;產品名稱:;初期單價:;單位:;規格:" XDataSource="TableName:示範_產品主檔"></aspxform:XDataBrowserButton>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox6" runat="server" width="80%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.數量"></aspxform:XTextBox>
                            <aspxform:XCustomBrowserButton id="XCustomBrowserButton1" runat="server" XClass="Demo.CustomDataBrowserButton.DemoAspxBrowserButton" DataMap="Price->示範_報價單明細表.單價;Qty->示範_報價單明細表.數量" Width="21px" HiddenExpress="1" Filter="ProductCode->示範_報價單明細表.產品編碼"></aspxform:XCustomBrowserButton>
                            <aspxform:XLabel id="XLabel1" runat="server" ForeColor="Red" HiddenExpress='示範_報價單明細表.數量 == ""' Express="javascript('checkNum',示範_報價單明細表.產品編碼,示範_報價單明細表.數量)" Font-Bold="True"></aspxform:XLabel>
                            <font face="微軟正黑體" size="3"></font></td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox7" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.單位"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font></td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox8" runat="server" DisableExpress="示範_報價單明細表.數量 > 0" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.單價" Format="type:currency;pfx:$;.0"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font></td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox9" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.小計" Express="javascript('discount',示範_報價單主檔.客戶等級,示範_報價單明細表.數量,示範_報價單明細表.單價)" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font></td>
                    </tr>
                    <tr>
                        <td height="22" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <font face="微軟正黑體" size="3">規格</font></td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none" colspan="4">
                            <aspxform:XTextBox id="XTextBox10" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單明細表.規格" TextMode="MultiLine"></aspxform:XTextBox>
                            <font face="微軟正黑體" size="3"></font></td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div align="center">
            <table width="800" align="center" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="70%" align="right">
                            <font face="微軟正黑體" size="3"></font></td>
                        <td width="399" align="right">
                            <table width="100%" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                                <tbody>
                                    <tr>
                                        <td width="116" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" colspan="1">
                                            <p align="center">
                                                <font face="微軟正黑體" size="3">未稅金額 </font>
                                            </p>
                                        </td>
                                        <td width="116" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                            <p align="center">
                                                <aspxform:XTextBox id="XTextBox11" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價未稅金額" Express="sum(示範_報價單明細表.小計)" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                                                <font face="微軟正黑體" size="3"></font>
                                            </p>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: 1px solid">
                                            <p align="center">
                                                <font face="微軟正黑體" size="3">5%稅額 </font>
                                            </p>
                                        </td>
                                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                            <p align="center">
                                                <aspxform:XTextBox id="XTextBox12" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價稅額" Express="示範_報價單主檔.報價未稅金額*0.05" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                                                <font face="微軟正黑體" size="3"></font>
                                            </p>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: 1px solid" colspan="1">
                                            <p align="center">
                                                <font face="微軟正黑體" size="3">總金額 </font>
                                            </p>
                                        </td>
                                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                            <aspxform:XTextBox id="XTextBox13" runat="server" width="100%" BorderWidth="1" BorderColor="#DCDCDC" XDataBind="示範_報價單主檔.報價總金額" Express="示範_報價單主檔.報價未稅金額+示範_報價單主檔.報價稅額" Format="type:currency;pfx:$;.2"></aspxform:XTextBox>
                                            <font face="微軟正黑體" size="3"></font></td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div align="center">
            <table width="800" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td>
                            <font face="微軟正黑體" size="3">目前節點： </font>
                            <aspxform:XTaskStatus id="XTaskStatus1" runat="server"></aspxform:XTaskStatus>
                        </td>
                    </tr>
                </tbody>
            </table>
            <table width="800" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="800" align="center" bgcolor="#e0e0e0">
                            <font face="微軟正黑體" size="3">簽核歷程</font></td>
                    </tr>
                    <tr>
                        <td>
                            <aspxform:XSignTrace id="XSignTrace1" runat="server" BorderWidth="1px" BorderColor="Gainsboro" Width="800px"></aspxform:XSignTrace>
                            <font face="微軟正黑體" size="3"></font></td>
                    </tr>
                </tbody>
            </table>
            <br />
            <br />
        </div>
        <font face="微軟正黑體"></font>
    </form>
</body>
</html>
