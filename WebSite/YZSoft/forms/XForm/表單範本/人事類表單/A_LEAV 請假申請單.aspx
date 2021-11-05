<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
     void XRadioButton1_CheckedChanged(object sender, EventArgs e) {
    
    }
    
    void XTextBox6_TextChanged(object sender, EventArgs e) {
    
    }
    
    void XTextBox10_TextChanged(object sender, EventArgs e) {
    
    }

</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <title>BPM Form</title> <style>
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

<script type="text/javascript" src="../../FormScripts/CommonScript.js" charset="big5"></script>
<script type="text/javascript" src="../../FormScripts/jquery-1.11.3.min.js"></script>
<link type="text/css" href="../../Forms/Style/form02.css" rel="stylesheet"/>

<script type="text/javascript">

function CallTimeCount(start,end)
{
debugger;
    var result = TimeCount(start,end,"D");
    if(result != "")
    {
        Ext.fly(document.getElementById('XTextBox15')).down('.yz-xform-field-ele-input',true).value = result.split("/")[0];
        Ext.fly(document.getElementById('XTextBox9')).down('.yz-xform-field-ele-input',true).value = result.split("/")[1];
        return parseInt(result.split("/")[0])+parseInt(result.split("/")[1])/8;
    }
}
// 取得星期
//function CallGetWeek(date) {
  //  return GetWeek(date);
//}
// 日期格式轉換
function FormatDate(date){
    return date.substring(0, 10);
}
// 更換假別清值
function ClearData()
{
    $('#XCheckBox2').prop('checked',false);
    $('#XAttachments1').val("");
}
function CheckLeave(type,date,sd,ed){
    var params = {}; // 宣告陣列
    params.type = type;
    params.date = date;
    params.startdate = sd;
    params.enddate = ed;
    var result = ''; // 返回結果
    YZSoft.Ajax.request({
        url:YZSoft.$url( '5.7sWebSite_OA/YZSoft/Forms/Ashxs/LeaveAshx.ashx'),
        async: false,
        params: params, // 參數
        success: function (action) {
            var json = Ext.decode(action.responseText);
            result = json.result;
        },
        failure: function (action) {
            var json = Ext.decode(action.responseText);
            result = json.result;
            alert(json.errMsg);
         }
     });
     return result;
}
// 送件事件
agent.on({
	Submit:function(event,action,validationGroup){
        var Limit = agent.calcExpress(null, 'VarLimit');
        var Unit = agent.calcExpress(null, 'VarUnit');
        var Type = agent.calcExpress(null, 'BPMData:LEAV_請假申請單_M.請假假別');
        var Total = agent.calcExpress(null, 'BPMData:LEAV_請假申請單_M.合計天數');
        var start = agent.calcExpress(null, 'BPMData:LEAV_請假申請單_M.請假開始時間');
        if(action == "申請")
        {
            if(Type == "事假" || Type == "特休")
            {
                if(agent.calcExpress(null, 'BPMData:LEAV_請假申請單_M.特例申請') == "0")
                {
                    var today = new Date();
                    var s = new Date(start.replace(/\-/g, "/"));
                    var period = parseInt(Math.abs(s  -  today)  /  1000  /  60  /  60  /24);
                    if(period < 3)
                    {
                        alert("該假別需於請假開始日3天前申請，若為特殊情況，須經由主管核准後，勾選「特例申請」");
                        return false;
                    }
                }
            }
            if(agent.calcExpress(null, 'BPMData:LEAV_請假申請單_M.特例申請') == "1")
            {
                Unit = "時";
                Limit = 1;
            }
            if(Unit == "天")
            {
                if(Total < Limit)
                {
                    alert(Type+"最小請假單位為"+Limit+Unit);
                    return false;
                }
            }
            else
            {
                if((Total*8) < Limit)
                {
                    alert(Type+"最小請假單位為"+Limit+Unit);
                    return false;
                }
            }
        }
    }
});
</script>
<body>
    <form runat="server">
        <!-- Insert content here -->
        <table width="900" align="center" style="BORDER-RIGHT: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td height="54" class="NoPadding" colspan="7">
                        <table width="100%" class="banner" border="0" cellspacing="0" cellpadding="0">
                            <tbody>
                                <tr>
                                    <td width="100" valign="bottom">
                                    </td>
                                    <td height="32" class="title" valign="middle">
                                        請 假 申 請 單 
                                    </td>
                                    <td width="50%">
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td width="125" class="field_02">
                        表單編號</td>
                    <td width="250" class="field_01">
                        <aspxform:XLabel id="XLabel11" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.表單編號" ForeColor="Red" text="系統自動產生" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                    </td>
                    <td width="120">
                    </td>
                    <td width="133">
                    </td>
                    <td width="99" class="field_02">
                        申請日期</td>
                    <td width="180" class="field_01" colspan="2">
                        <aspxform:XLabel id="XLabel10" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.申請日期" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="field_02">
                        申請人</td>
                    <td class="field_01">
                        <aspxform:XLabel id="XLabel12" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.申請人帳號" ValueToDisplayText="DataSource:BPMData;TableName:COM_員工資料檔_Ref;FilterColumn:員工帳號;DisplayColumn:員工帳號" Font-Size="Medium" DataMap="特休截止日->VarEndDate"></aspxform:XLabel>
                        -<aspxform:XLabel id="XLabel13" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.申請人姓名" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                    </td>
                    <td class="field_02">
                        申請人職稱</td>
                    <td class="field_01">
                        <aspxform:XLabel id="XLabel14" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.申請人職稱" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                    </td>
                    <td width="120" class="field_02">
                        申請人部門</td>
                    <td class="field_01" colspan="2">
                        <aspxform:XLabel id="XLabel15" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.申請人部門" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                    </td>
                </tr>
                <tr>
                    <td height="31" class="dline" colspan="7">
                        <strong>請假資訊</strong></td>
                </tr>
                <tr>
                    <td height="40" class="field_02">
                        請假起始日期</td>
                    <td class="field_01">
                        <aspxform:XDateTimePicker id="XDateTimePicker2" runat="server" Width="100%" XDataBind="BPMData:LEAV_請假申請單_M.請假開始時間" DisableExpress='Global.StepName != "申請人"' BorderWidth="1" BorderColor="#DCDCDC" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td class="field_02">
                        星期 
                    </td>
                    <td>
                    </td>
                    <td class="field_02" rowspan="2">
                        合計天數</td>
                    <td width="94" class="field_01" rowspan="2">
                        <aspxform:XTextBox id="XTextBox15" runat="server" Width="60px" XDataBind="BPMData:LEAV_請假申請單_M.請假天數" DisableExpress="1" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        天&nbsp;</td>
                    <td width="87" class="field_01" rowspan="2">
                        <aspxform:XTextBox id="XTextBox9" runat="server" Width="60px" XDataBind="BPMData:LEAV_請假申請單_M.請假時數" DisableExpress="1" BorderWidth="1" BorderColor="#DCDCDC" Format="type:number;.1"></aspxform:XTextBox>
                        時</td>
                </tr>
                <tr>
                    <td height="40" class="field_02">
                        請假結束日期 
                    </td>
                    <td class="field_01">
                        <aspxform:XDateTimePicker id="XDateTimePicker3" runat="server" Width="100%" XDataBind="BPMData:LEAV_請假申請單_M.請假結束時間" DisableExpress='Global.StepName != "申請人"' BorderWidth="1" BorderColor="#DCDCDC" Type="TimeMinutes30"></aspxform:XDateTimePicker>
                    </td>
                    <td class="field_02">
                        星期 
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td class="field_02">
                        假別</td>
                    <td class="field_01">
                        <aspxform:XDropDownList id="XDropDownList1" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.請假假別" DataMap="單位限制->VarLimit;計假單位->VarUnit;是否需附件->VarAttach" DisableExpress='Global.StepName != "申請人"' onchange="ClearData()" DisplayColumn="假別" ValueColumn="假別" XDataSource="DataSource:BPMData;TableName:LEAV_請假規則表_Ref" PromptText="-請選擇-"></aspxform:XDropDownList>
                        <aspxform:XDropDownList id="XDropDownList2" runat="server" Width="100%" XDataBind="BPMData:LEAV_請假申請單_M.請假次類別" DisableExpress='Global.StepName != "申請人"' DisplayColumn="次類別" ValueColumn="次類別" XDataSource="DataSource:BPMData;TableName:LEAV_請假規則表_Ref;Filter:假別->BPMData:LEAV_請假申請單_M.請假假別" PromptText="-請選擇-" HiddenExpress='BPMData:LEAV_請假申請單_M.請假假別 != "病假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "喪假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "產假" '></aspxform:XDropDownList>
                        <br />
                        <aspxform:XCheckBox id="XCheckBox2" runat="server" Width="80px" XDataBind="BPMData:LEAV_請假申請單_M.特例申請" ForeColor="Red" DisableExpress='Global.StepName != "申請人"' HiddenExpress='BPMData:LEAV_請假申請單_M.請假假別 != "特休" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "事假"' Text="特例申請"></aspxform:XCheckBox>
                    </td>
                    <td colspan="5">
                        <font face="微軟正黑體" size="3" style="BACKGROUND-COLOR: #d2e9ff"> 
                        <table width="100%" height="100%" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" hiddenexpress='BPMData:LEAV_請假申請單_M.請假假別 != "特休"'>
                            <tbody>
                                <tr>
                                    <td width="120" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: medium none; BORDER-LEFT: black 1px solid">
                                        特休結束日期</td>
                                    <td style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none">
                                        <aspxform:XLabel id="XLabel4" runat="server" ValueToDisplayText Font-Size="Medium" Express="javascript('FormatDate',VarEndDate)"></aspxform:XLabel>
                                        <aspxform:XLabel id="XLabel16" runat="server" XDataBind="VarEndDate" ValueToDisplayText Font-Size="Medium" HiddenExpress="1"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <table width="100%" height="100%" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0" hiddenexpress='BPMData:LEAV_請假申請單_M.請假假別 != "特休" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "事假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "病假"' datamap="可休天數->VarTotal;已休天數->VarAlready;未休天數->VarRemain" xdatasource="DataSource:BPMData;TableName:LEAV_請假紀錄檔_Ref;Filter:員工帳號->BPMData:LEAV_請假申請單_M.申請人帳號,假別->BPMData:LEAV_請假申請單_M.請假假別,歷史資料->VarFlag" dynamicarea="0,1">
                            <tbody>
                                <tr>
                                    <td width="120" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                                        可休天數</td>
                                    <td width="80" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XLabel id="XLabel25" runat="server" XDataBind="VarTotal" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td class="fi" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                        已休天數</td>
                                    <td width="80" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XLabel id="XLabel26" runat="server" XDataBind="VarAlready" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                        剩餘天數</td>
                                    <td width="80" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                                        <aspxform:XLabel id="XLabel27" runat="server" XDataBind="VarRemain" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        </font></td>
                </tr>
                <tr>
                    <td height="80" class="field_02">
                        請假事由</td>
                    <td class="field_01" colspan="6">
                        <aspxform:XLabel id="XLabel1" runat="server" ForeColor="Red" text="請於請假事由內詳細填寫申請特殊事假之原因！" ValueToDisplayText HiddenExpress='BPMData:LEAV_請假申請單_M.特例申請 == "0"' Font-Bold="True"></aspxform:XLabel>
                        <br />
                        <aspxform:XTextBox id="XTextBox13" runat="server" Width="98%" XDataBind="BPMData:LEAV_請假申請單_M.請假事由" DisableExpress='Global.StepName != "申請人"' BorderWidth="1" BorderColor="#DCDCDC" Rows="4" TextMode="MultiLine"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="field_02">
                        主管確認</td>
                    <td class="field_01" colspan="6">
                        <aspxform:XCheckBox id="XCheckBox1" runat="server" Width="400px" XDataBind="BPMData:LEAV_請假申請單_M.主管確認" ForeColor="Red" DisableExpress='Global.StepName != "申請人"' Text="申請請假單前，請先以口頭或Email告知主管"></aspxform:XCheckBox>
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderWidth="1" BorderColor="#DCDCDC" Express="BPMData:LEAV_請假申請單_M.主管確認" HiddenExpress="1"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr hiddenexpress='VarAttach != "True"'>
                    <td height="40" class="field_02">
                        證明文件 
                    </td>
                    <td colspan="6">
                        <aspxform:XAttachments id="XAttachments1" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.附件" RepeatDirection="Horizontal" width="100%" FileTypesDescription="All" FileTypes="*.*"></aspxform:XAttachments>
                    </td>
                </tr>
                <tr>
                    <td height="40" class="field_02">
                        代理人</td>
                    <td class="field_01">
                        <aspxform:XTextBox id="XTextBox11" runat="server" XDataBind="BPMData:LEAV_請假申請單_M.職務代理人" DisableExpress="1" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                        <aspxform:XTextBox id="XTextBox5" runat="server" ValueToDisplayText="TableName:BPMSysUsers;FilterColumn:Account;DisplayColumn:DisplayName" DisableExpress="1" BorderWidth="1" BorderColor="#DCDCDC" Express="BPMData:LEAV_請假申請單_M.職務代理人"></aspxform:XTextBox>
                        <aspxform:XSelectUserButton id="XSelectUserButton1" runat="server" Width="21px" DataMap="Account->BPMData:LEAV_請假申請單_M.職務代理人" HiddenExpress='Global.StepName != "申請人"'></aspxform:XSelectUserButton>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td height="61" class="field_02">
                        交辦事務</td>
                    <td class="field_01" colspan="6">
                        <aspxform:XTextBox id="XTextBox16" runat="server" Width="98%" XDataBind="BPMData:LEAV_請假申請單_M.交辦事務" DisableExpress='Global.StepName != "申請人"' BorderWidth="1" BorderColor="#DCDCDC" Rows="4" TextMode="MultiLine"></aspxform:XTextBox>
                    </td>
                </tr>
                <tr>
                    <td class="NoPadding" style="BORDER-BOTTOM: medium none" colspan="7">
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" datamap="TaskID->VarTaskID_30;請假開始時間->VarStartDate_30;請假結束時間->VarEndDate_30;合計天數->VarDays_30;請假假別->VarType_30" xdatasource="DataSource:BPMData;TableName:vw_LEAV_30天請假紀錄;Filter:申請人帳號->BPMData:LEAV_請假申請單_M.申請人帳號" dynamicarea="2,1">
                            <tbody>
                                <tr>
                                    <td class="dline" colspan="5">
                                        <strong>近30天內請假紀錄</strong></td>
                                </tr>
                                <tr>
                                    <td class="field_02">
                                        表單編號</td>
                                    <td width="78" class="field_02">
                                        假別</td>
                                    <td class="field_02">
                                        請假起始日期</td>
                                    <td class="field_02">
                                        請假結束日期</td>
                                    <td class="field_02">
                                        請假天數</td>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XHistoryFormLink id="XHistoryFormLink1" runat="server" XDataBind="VarTaskID_30" EmptyText=" ">#SerialNum</aspxform:XHistoryFormLink>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel21" runat="server" XDataBind="VarType_30" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel22" runat="server" XDataBind="VarStartDate_30" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel23" runat="server" XDataBind="VarEndDate_30" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel24" runat="server" XDataBind="VarDays_30" ValueToDisplayText Font-Size="Medium" Format="type:number;.1" Font-Bold="False"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        &nbsp; 
                        <br />
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" datamap="TaskID->VarTaskID_Year;請假開始時間->VarStartDate_Year;請假結束時間->VarEndDate_Year;合計天數->VarDays_Year;請假假別->VarType_Year" xdatasource="DataSource:BPMData;TableName:vw_LEAV_當年度請假紀錄;Filter:申請人帳號->BPMData:LEAV_請假申請單_M.申請人帳號" dynamicarea="2,1">
                            <tbody>
                                <tr>
                                    <td class="dline" colspan="5">
                                        <strong>當年度請假紀錄</strong></td>
                                </tr>
                                <tr>
                                    <td class="field_02">
                                        表單編號</td>
                                    <td width="78" class="field_02">
                                        假別</td>
                                    <td class="field_02">
                                        請假起始日期</td>
                                    <td class="field_02">
                                        請假結束日期</td>
                                    <td class="field_02">
                                        請假天數</td>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XHistoryFormLink id="XHistoryFormLink2" runat="server" XDataBind="VarTaskID_Year" EmptyText=" ">#SerialNum</aspxform:XHistoryFormLink>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel17" runat="server" XDataBind="VarType_Year" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel18" runat="server" XDataBind="VarStartDate_Year" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel19" runat="server" XDataBind="VarEndDate_Year" ValueToDisplayText Font-Size="Medium"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel id="XLabel20" runat="server" XDataBind="VarDays_Year" ValueToDisplayText Font-Size="Medium" Format="type:number;.1"></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <br />
                        <br />
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" hiddenexpress='BPMData:LEAV_請假申請單_M.TaskID == ""'>
                            <tbody>
                                <tr>
                                    <td width="100%" class="dline">
                                        <strong><font size="3">簽核歷程 </font></strong></td>
                                </tr>
                                <tr>
                                    <td>
                                        <p align="center">
                                            <aspxform:XSignTrace id="XSignTrace1" runat="server" Width="650px" BorderWidth="1" BorderColor="#dcdcdc"></aspxform:XSignTrace>
                                        </p>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td height="27" align="left" colspan="7">
                        <p align="left">
                        </p>
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" hiddenexpress="1">
                            <tbody>
                                <tr>
                                    <td width="100" height="11">
                                        參數區</td>
                                    <td>
                                        <aspxform:XTextBox id="XTextBox2" runat="server" Width="80px" XDataBind="BPMData:LEAV_請假申請單_M.TaskID" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox4" runat="server" Width="80px" XDataBind="VarAttach" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox3" runat="server" Width="80px" XDataBind="BPMData:LEAV_請假申請單_M.合計天數" ValueToDisplayText BorderWidth="1px" BorderColor="Gainsboro" Express="javascript('CallTimeCount',BPMData:LEAV_請假申請單_M.請假開始時間,BPMData:LEAV_請假申請單_M.請假結束時間)" Max="0" Min="0" Font-Names="Verdana" HiddenInput="False"></aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox7" runat="server" Width="80px" XDataBind="VarLimit" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox6" runat="server" Width="80px" XDataBind="VarUnit" BorderWidth="1" BorderColor="#DCDCDC"></aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox8" runat="server" Width="80px" ValueToDisplayText="DataSource:BPMData;TableName:COM_文件範本規章_Ref;FilterColumn:流程代碼;DisplayColumn:流程代碼" DataMap="附件編號->VarRule" BorderWidth="1" BorderColor="#DCDCDC">A_LEAV</aspxform:XTextBox>
                                        <aspxform:XTextBox id="XTextBox10" runat="server" Width="80px" XDataBind="VarFlag" BorderWidth="1" BorderColor="#DCDCDC">False</aspxform:XTextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        觸發JS</td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        驗證控制項</td>
                                    <td>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator1" runat="server" ForeColor="Red" ControlToValidate="XDateTimePicker2" ErrorMessage="請選擇起始日期" Display="None">請選擇起始日期</aspxform:XRequiredFieldValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator2" runat="server" ForeColor="Red" ControlToValidate="XDateTimePicker3" ErrorMessage="請選擇結束日期" Display="None">請選擇結束日期</aspxform:XRequiredFieldValidator>
                                        <aspxform:XCompareValidator id="XCompareValidator1" runat="server" ForeColor="Red" ControlToValidate="XDateTimePicker3" ErrorMessage="起始日期不得大於等於結束日期" Display="None" Operator="GreaterThan" ValueToCompareExpress="BPMData:LEAV_請假申請單_M.請假開始時間">起始日期不得大於等於結束日期</aspxform:XCompareValidator>
                                        <aspxform:XCompareValidator id="XCompareValidator4" runat="server" ForeColor="Red" ControlToValidate="XTextBox3" ErrorMessage="請選擇請假時間!" Display="None" Operator="GreaterThan" ValueToCompare="0">請選擇請假時間!</aspxform:XCompareValidator>
                                        <aspxform:XCompareValidator id="XCompareValidator5" runat="server" ForeColor="Red" DisableExpress='Global.StepName != "申請人" ||  (BPMData:LEAV_請假申請單_M.請假假別 != "特休" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "病假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "事假")' Type="Double" ControlToValidate="XTextBox3" ErrorMessage="請假天數不可大於剩餘天數!" Display="None" Operator="LessThanEqual" ValueToCompareExpress="VarRemain">請假天數不可大於剩餘天數</aspxform:XCompareValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator3" runat="server" ForeColor="Red" ControlToValidate="XDropDownList1" ErrorMessage="請選擇假別" Display="None">請選擇假別</aspxform:XRequiredFieldValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator4" runat="server" ForeColor="Red" DisableExpress='BPMData:LEAV_請假申請單_M.請假假別 != "病假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "喪假" &amp;&amp; BPMData:LEAV_請假申請單_M.請假假別 != "產假" ' ControlToValidate="XDropDownList2" ErrorMessage="請選擇次類別" Display="None">請選擇次類別</aspxform:XRequiredFieldValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator5" runat="server" ForeColor="Red" ControlToValidate="XTextBox13" ErrorMessage="請輸入請假事由" Display="None">請輸入請假事由</aspxform:XRequiredFieldValidator>
                                        <aspxform:XCompareValidator id="XCompareValidator2" runat="server" ForeColor="Red" ControlToValidate="XTextBox1" ErrorMessage="申請請假單前，請先以口頭或Email告知主管" Display="None" Operator="NotEqual" ValueToCompare="0">主管確認</aspxform:XCompareValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator7" runat="server" ForeColor="Red" ControlToValidate="XTextBox11" ErrorMessage="請選擇職務代理人" Display="None">請選擇職務代理人</aspxform:XRequiredFieldValidator>
                                        <aspxform:XCompareValidator id="XCompareValidator3" runat="server" ForeColor="Red" ControlToValidate="XTextBox11" ErrorMessage="代理人不可同申請人!" Display="None" Operator="NotEqual" ValueToCompareExpress="BPMData:LEAV_請假申請單_M.申請人帳號">代理人不可同申請人</aspxform:XCompareValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator6" runat="server" ForeColor="Red" DisableExpress='VarAttach != "True"' ControlToValidate="XAttachments1" ErrorMessage="請附上證明文件" Display="None">請附上證明文件</aspxform:XRequiredFieldValidator>
                                        <aspxform:XRequiredFieldValidator id="XRequiredFieldValidator8" runat="server" ForeColor="Red" ControlToValidate="XTextBox16" ErrorMessage="請輸入交辦事務" Display="None">請輸入交辦事務</aspxform:XRequiredFieldValidator>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <p>
                        </p>
                    </td>
                </tr>
                <tr>
                    <td height="13" class="dline" colspan="7">
                        <strong><font size="3">請假規則</font></strong></td>
                </tr>
                <tr>
                    <td height="13" colspan="7">
                        <p>
                            一、請假應由本人填具假單，請假事由欄請填明具體事實，經單位主管及有關單位會章核准後方得離開公司。遇有疾病或緊急事故，得由其他同事或家屬親友代辦請假手續。 
                        </p>
                        <p>
                            二、請假在一日(含一日)以下者、授權由單位主管決行。 
                        </p>
                        <p>
                            三、娩、流產假、陪產假、病假，請附具合法醫療機構證明。 
                        </p>
                        <p>
                            <font color="red">四、特休必須在三天前申請，若有特殊情況需申請，須經由主管同意 </font>
                        </p>
                        <p>
                            <font color="red">五、請詳讀請假規章，送單後，即視為您已閱讀、瞭解並同意條款之所有內容。</font> 
                            <br />
                            <aspxform:XAttachments id="XAttachments2" runat="server" XDataBind="VarRule" DisableExpress="1" width="100%" FileTypesDescription="Word,Excel,Pdf" FileTypes="*.*"></aspxform:XAttachments>
                            <br />
                        </p>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>