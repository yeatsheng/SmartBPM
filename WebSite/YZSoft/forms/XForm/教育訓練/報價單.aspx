<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    protected void Page_Load(object sender, EventArgs e)
    {
        //XLab_Quotation.Text = Resources.YZStrings.XLab_Quotation;
    }

</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title> <style>
    BODY {FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TABLE {border-collapse: collapse; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    P {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; MARGIN: 0px; PADDING-TOP: 0px; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TD {PADDING-RIGHT: 0px; PADDING-LEFT: 2px; PADDING-BOTTOM: 0px}
    TD.NoPadding {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; PADDING-TOP: 0px}
    INPUT {HEIGHT: 20px}
    INPUT.UL {BORDER-RIGHT: medium none; BORDER-TOP: medium none; BORDER-LEFT: medium none; BORDER-BOTTOM: #33ff33 1px solid}
    TEXTAREA {FONT-SIZE:12px}
    </style>
    <!-- <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    -->
    <script src="\YZSoft\forms\scripts\jquery-3.5.1.min.js"></script>


    <script type="text/javascript">



// 取值
//var kind = agent.calcExpress(null,'qc_supqcID.description');
// 賦值
//agent.setEleValue('XTextBox1', 'test'); // (id,value)

        // 測試引用是否成功
        $(document).ready(function (e) {
            //debugger;
            //alert('jQuery Version:' + $().jquery);
        });

        function totalAmount(Amount1,Amount2) {
            //總金額
            //javascript('totalAmount', 示範_報價單主檔.報價未稅金額, 示範_報價單主檔.報價稅額)
            //示範_報價單主檔.報價未稅金額+示範_報價單主檔.報價稅額

            return Amount1 + Amount2 ;
        }

        function callservices(price, qty, constructor, dom) {
            //小計
            //javascript('callservices', 示範_報價單明細表.數量, 示範_報價單明細表.單價)
            //示範_報價單明細表.數量*示範_報價單明細表.單價


            var rv;
            YZSoft.Ajax.request({

                url: YZSoft.$url('Demo/Samples/Services.ashx'),
                async: false , //true:非同步
                params:{

                    method: 'Calc' ,
                    price:price,
                    qty:qty
                },

                success: function (action){
                    rv = action.result;
                    //非同步時賦於資料
                    Ext.fly(dom).down('.yz-xform-field-ele-input',true).value = rv;

                },

                failure: function (action) {
                    YZSoft.alert(action.result.errorMessage);
                }


            });

            return rv;

        }

        function heckQuotationDepNull(QuotationDep){

            if(QuotationDep ==''){
                return '報價部門不能空白'
            }else{
                return '';
            }
        }

        function checkQuotationDep(source,arguments){
             //驗證組B
             debugger;
            var str = arguments.Value.replace(/,/g, "");
            source.errormessage = "報價部門不能空白!!";
            if(str == '') {
                arguments.IsValid = true;
            } else {
                arguments.IsValid = false;
            }
        }

        function myValidator(source, args){

            if (args.Value){

                args.IsValid = true ;

            } else {

                args.IsValid = false ;

            }

        }


        agent.on({

            ready:function() {
                //alert('ready');


            },


            beforeSubmit:function(event,action,validationGroup,params) {

                //alert('beforeSubmit');

                //取得XTaskStatus1,當前節點名稱
                //Ext.get('XTaskStatus1').down('.yz-step').dom.innerHTML
                // 閱示人數
                //params.data.Header.InviteIndicateUsers.length
                // 加會簽人數
                //params.data.Header.ConsignUsers.length

                //debugger;
                //return false;
            },


            Submit: function (event, action, validationGroup, data, params_data, params) {
                //debugger;
                //action：處理名(使用者按下的按鈕名稱)。
                //validationGroup：驗證組名稱。

                //送單前給於值
                //data.FormData.示範_報價單主檔.報價人部門 = '外商部門';
                //Ext.fly(document.getElementById('XTextBox4')).down('.yz-xform-field-ele-input',true).value = '外商部門';

                //alert('Submit');
                //return false;
            },

            afterSubmit:function(event,params) {
                //alert('afterSubmit');
                //return false;
            },


            beforeSave:function(event) {
                //alert('beforeSave');
                //return false;
            }

        });




    </script>
</head>


<body>
    <form runat="server">
        <p align="center">
            <!-- Insert content here -->&nbsp;
        </p>
        <p>
        </p>
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td align="center" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" colspan="4">
                        <aspxform:XLabel id="XLab_Quotation" runat="server" text="報價單" Font-Bold="True" Font-Size="X-Large"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td width="88" height="19" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XLabel id="XLab_QuotationNo" runat="server" text="報價單編號"></aspxform:XLabel>
                    </td>
                    <td width="308" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox1" runat="server" DisableBehavior="ReadOnly" ForeColor="Red" DisableExpress="1" Width="100%" XDataBind="示範_報價單主檔.報價單編號" BorderWidth="1" BorderColor="#DCDCDC">預設帶入</aspxform:XTextBox>
                    </td>
                    <td width="78" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XLabel id="XLab_OpenDate" runat="server" text="開單日期"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" XDataBind="示範_報價單主檔.填寫日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td height="18" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XLabel id="XLab_QuotationDate" runat="server" text="報價日期"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" Width="220px" XDataBind="示範_報價單主檔.報價日期" BorderWidth="1px" BorderColor="Gainsboro" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XLabel id="XLab_ExpiryDate" runat="server" text="有效日期"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" XDataBind="示範_報價單主檔.有效日期" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XDateTimePicker>
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XLabel id="XLabApplicantSelf" runat="server" text="填單人"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox2" runat="server" Width="40px" XDataBind="示範_報價單主檔.填寫人" BorderWidth="1" BorderColor="#DCDCDC" ValueToDisplayText></aspxform:XTextBox>
                        -<aspxform:XTextBox id="XTextBox5" runat="server" XDataBind="示範_報價單主檔.填寫人名稱" BorderWidth="1" BorderColor="#DCDCDC" ValueToDisplayText></aspxform:XTextBox>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XLabel id="XLab_StepName" runat="server" text="節點名稱"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTaskStatus id="XTaskStatus1" runat="server" text="Label" ForeColor="Blue"></aspxform:XTaskStatus>
                        \
                        <aspxform:XHistoryFormLink id="XHistoryFormLink1" runat="server" XDataBind="示範_報價單主檔.子流程TaskID" EmptyText="尚無連結">廠商表單</aspxform:XHistoryFormLink>
                        &nbsp;\
                        <aspxform:XLabel id="XLabel1" runat="server" text="None" XDataBind="示範_報價單主檔.子流程回傳值"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="24" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XLabel id="XLab_QuotationPerson" runat="server" text="報價人員"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox3" runat="server" Width="40px" XDataBind="示範_報價單主檔.報價人" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        -<aspxform:XTextBox id="XTextBox6" runat="server" XDataBind="示範_報價單主檔.報價人名稱" BorderWidth="1" BorderColor="#DCDCDC" ValueToDisplayText></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="21px" DataMap="Account->示範_報價單主檔.報價人;DisplayName->示範_報價單主檔.報價人名稱"></aspxform:XSelectUserButton>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XLabel id="XLab_QuotationDep" runat="server" text="報價部門"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox4" runat="server" XDataBind="示範_報價單主檔.報價人部門" BorderWidth="1" BorderColor="#DCDCDC" FieldName="報價部門"></aspxform:XTextBox>
                        <aspxform:XSelectOUButton id="XSelectOUButton1" runat="server" Width="21px" DataMap="OUName->示範_報價單主檔.報價人部門"></aspxform:XSelectOUButton>
                        <aspxform:XTextBox id="XTextBox9" runat="server" Font-Bold="True" ForeColor="Red" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" width="148px" Express="javascript('heckQuotationDepNull',示範_報價單主檔.報價人部門)" PlaceHolder></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XLabel id="XLab_CustomerName" runat="server" text="客戶名稱"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XTextBox id="XTextBox7" runat="server" Width="70px" XDataBind="示範_報價單主檔.客戶編號" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        -<aspxform:XTextBox id="XTextBox8" runat="server" XDataBind="示範_報價單主檔.客戶名稱" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        <aspxform:XDataBrowserButton id="XDataBrowserButton1" runat="server" Width="21px" DataMap="客戶編號->示範_報價單主檔.客戶編號;客戶名稱->示範_報價單主檔.客戶名稱;客戶等級->示範_報價單主檔.客戶等級" XDataSource="TableName:示範_客戶主檔;BufferType:RuntimeUpdate"></aspxform:XDataBrowserButton>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XLabel id="XLab_CustomerLevel" runat="server" text="客戶等級"></aspxform:XLabel>
                    </td>
                    <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" XDataBind="示範_報價單主檔.客戶等級" RepeatDirection="Horizontal">
                            <asp:ListItem>A</asp:ListItem>
                            <asp:ListItem>B</asp:ListItem>
                            <asp:ListItem>C</asp:ListItem>
                            <asp:ListItem>D</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                </tr>
            </tbody>
        </table>
        <p>
        </p>
        <div>
        </div>
        <div align="center">
            <table width="800" align="center" id="DetailTable" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" emptygrid="KeepEmpty" dynamicarea="1,2">
                <tbody>
                    <tr>
                        <td width="71" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <p align="center">
                                <font size="2">序</font>
                            </p>
                        </td>
                        <td width="429" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            編碼-品名<aspxform:XDataBrowserButton id="XDataBrowserButton2" runat="server" Width="21px" DataMap="產品編碼->示範_報價單明細表.產品編碼;產品名稱->示範_報價單明細表.產品名稱;初期單價->示範_報價單明細表.單價;單位->示範_報價單明細表.單位;規格->示範_報價單明細表.規格" XDataSource="TableName:示範_產品主檔;OrderBy:初期單價 ASC" MultiSelect="True"></aspxform:XDataBrowserButton>
                            <aspxform:XAddBlockButton id="XAddBlockButton1" runat="server" TableName="示範_報價單明細表" Text="新增一筆"></aspxform:XAddBlockButton>
                        </td>
                        <td width="134" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            數量-單位</td>
                        <td width="81" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            單價</td>
                        <td width="75" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            小計</td>
                    </tr>
                    <tr>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid" rowspan="2">
                            <aspxform:XGridLineNo id="XGridLineNo1" runat="server" Width="100%" BorderWidth="1" BorderColor="#DCDCDC" TextAlign="Center" BorderStyle="None" BackColor="Transparent"></aspxform:XGridLineNo>
                        </td>
                        <td height="20" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="示範_報價單明細表.產品編碼" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" width="129px" Value></aspxform:XTextBox>
                            -<aspxform:XTextBox id="XTextBox12" runat="server" Width="285px" XDataBind="示範_報價單明細表.產品名稱" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Value></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox13" runat="server" Width="50px" XDataBind="示範_報價單明細表.數量" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Value></aspxform:XTextBox>
                            -<aspxform:XTextBox id="XTextBox16" runat="server" Width="70px" XDataBind="示範_報價單明細表.單位" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Value></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox14" runat="server" Width="75px" XDataBind="示範_報價單明細表.單價" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Value Height="22px"></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            <aspxform:XTextBox id="XTextBox15" runat="server" Width="70px" XDataBind="示範_報價單明細表.小計" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Express="示範_報價單明細表.數量*示範_報價單明細表.單價" Value></aspxform:XTextBox>
                        </td>
                    </tr>
                    <tr>
                        <td height="19" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                            規格-<aspxform:XTextBox id="XTextBox20" runat="server" Width="390px" XDataBind="示範_報價單明細表.規格" BorderWidth="1px" BorderColor="Gainsboro" Max="0" Min="0" ValueToDisplayText HiddenInput="False" Value></aspxform:XTextBox>
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        </td>
                        <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div align="center">
            <table width="802" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                <tbody>
                    <tr>
                        <td width="796" height="73" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                            <div align="right">
                                <table width="198" height="71" align="right" style="BORDER-TOP: medium none; HEIGHT: 71px; BORDER-RIGHT: medium none; WIDTH: 198px; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
                                    <tbody>
                                        <tr>
                                            <td width="91" height="24" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                未稅金額</td>
                                            <td width="102" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <aspxform:XTextBox id="XTextBox17" runat="server" Width="100px" XDataBind="示範_報價單主檔.報價未稅金額" BorderWidth="1" BorderColor="#DCDCDC" Express="sum(示範_報價單明細表.小計)"></aspxform:XTextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td height="21" style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                5%稅金</td>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <aspxform:XTextBox id="XTextBox18" runat="server" Width="100px" XDataBind="示範_報價單主檔.報價稅額" BorderWidth="1" BorderColor="#DCDCDC" Express="示範_報價單主檔.報價未稅金額*0.05"></aspxform:XTextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                                總金額</td>
                                            <td style="BORDER-TOP: medium none; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                                <aspxform:XTextBox id="XTextBox19" runat="server" Width="100px" XDataBind="示範_報價單主檔.報價總金額" BorderWidth="1" BorderColor="#DCDCDC" Express="示範_報價單主檔.報價未稅金額+示範_報價單主檔.報價稅額"></aspxform:XTextBox>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <p align="center">
            <br />
            &nbsp;
        </p>
        <table width="800" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" hiddenexpress="1">
            <tbody>
                <tr>
                    <td width="800" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        <aspxform:XPositionMap id="XPositionMap1" runat="server" DataMap="ParentOUName->示範_報價單主檔.報價人部門"></aspxform:XPositionMap>
                        <aspxform:XCustomValidator id="XCustomValidator1" runat="server" Font-Bold="True" ForeColor="Red" ValidationGroup="B" ClientValidationFunction="checkQuotationDep" ControlToValidate="XTextBox9" ErrorMessage="CustomValidator" Display="None">報價部門不能空白</aspxform:XCustomValidator>
                    </td>
                </tr>
            </tbody>
        </table>
        <p>
        </p>
        &nbsp;
        <p>
        </p>
        <p align="center">
        </p>
        <p align="center">
        </p>
    </form>
</body>
</html>
