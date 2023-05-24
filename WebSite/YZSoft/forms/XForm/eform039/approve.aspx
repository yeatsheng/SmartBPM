<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    { 
        var masterTable = "FRM039";
        var d1Table = "FRM039_D1";
        var srv = new FRM039Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform039_FormName", "電腦設備申請單");
        //FRM039_D1 加入項目
        tableD1.SetGridAttr(d1Table);

        lblItemName.XDataBind = lblItemName.GetBPMBindingString(d1Table);
        lblBeforeAssetNo.XDataBind = lblBeforeAssetNo.GetBPMBindingString(d1Table);


        txbBpStation.XDataBind = txbBpStation.GetBPMBindingString(GetBPstation());
        //txbEmpNo.XDataBind = txbBpStation.GetBPMBindingString();
        //txbcoCode.XDataBind = txbBpStation.GetBPMBindingString(GetBPstation());


        if (Array.IndexOf(new string[] { "C", "G" }, GetBPstation()) != -1)
        {
            txbType.XDataBind = txbType.GetBPMBindingString(d1Table);//機器型號
            txbSeq.XDataBind = txbSeq.GetBPMBindingString(d1Table);//序號
            txbRentNo.XDataBind = txbRentNo.GetBPMBindingString(d1Table);//租賃代碼
            txbAmount.XDataBind = txbAmount.GetBPMBindingString(d1Table);//未稅金額 須千分位

            divC_GStationTypeSeq.Visible = true;
            divC_GStationRentNoAmount.Visible = true;

            divStationTypeSeq.Visible = false;
            div_StationRentNoAmount.Visible = false;

            //txbType.Visible = true;
            //txbSeq.Visible = true;
            //txbRentNo.Visible = true;
            //txbAmount.Visible = true;

            //lblType.Visible = false;
            //lblSeq.Visible = false;
            //lblRentNo.Visible = false;
            //lblAmount.Visible = false;

        }
        else
        {
            lblType.XDataBind = lblType.GetBPMBindingString(d1Table);
            lblSeq.XDataBind = lblSeq.GetBPMBindingString(d1Table);
            lblRentNo.XDataBind = lblRentNo.GetBPMBindingString(d1Table);
            lblAmount.XDataBind = lblAmount.GetBPMBindingString(d1Table);
            hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);

            divC_GStationTypeSeq.Visible = false;
            divC_GStationRentNoAmount.Visible = false;

            divStationTypeSeq.Visible = true;
            div_StationRentNoAmount.Visible = true;
            //txbType.Visible = false;
            //txbSeq.Visible = false;
            //txbRentNo.Visible = false;
            //txbAmount.Visible = false;

            //lblType.Visible = true;
            //lblSeq.Visible = true;
            //lblRentNo.Visible = true;
            //lblAmount.Visible = true;
        }

        if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        {
            txbAfterAssetNo.XDataBind = txbAfterAssetNo.GetBPMBindingString(d1Table);
            //txbAfterAssetNo.Visible = true;
            //lblAfterAssetNo.Visible = false;
            divFStationAfterAssetNo.Visible = true;
            divStationAfterAssetNo.Visible = false;
        }
        else
        {
            divFStationAfterAssetNo.Visible = false;
            divStationAfterAssetNo.Visible = true;
            //txbAfterAssetNo.Visible = false;
            //lblAfterAssetNo.Visible = true;
            lblAfterAssetNo.XDataBind = lblAfterAssetNo.GetBPMBindingString(d1Table);
        }
        //FRM039_D1 加入項目 End

        //供應商
        //tbSupply.Visible = false;//預設隱藏
        if (Array.IndexOf(new string[] { "C", "G" }, GetBPstation()) != -1)
        {
            txbSupply.XDataBind = txbSupply.GetBPMBindingString(masterTable);
            //txbSupply.Visible = true;
            //lblSupply.Visible = false;
        }
        else
        {
            labSupply2.XDataBind = labSupply2.GetBPMBindingString(masterTable);
            lblSupply1.XDataBind = lblSupply1.GetBPMBindingString(masterTable);
            //txbSupply.Visible = false;
            //lblSupply.Visible = true;
        }

        //申請內容
        lblOffAreaName.XDataBind = lblOffAreaName.GetBPMBindingString(masterTable);
        lblUseAddress.XDataBind = lblUseAddress.GetBPMBindingString(masterTable);
        hidUseDate.XDataBind = lblUseDate.GetBPMBindingString(masterTable);
        lblUseDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidUseDate.XDataBind);

        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable);
        //申請內容End

        //短缺已申請的資料綁定
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform039.js?202103"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>

                    <!-- 各表單內容 -->
                    <%--申請加入--%>
                    <div>
                        [
                    <aspxform:XTextBox ID="txbBpStation" runat="server"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txbEmpNo" runat="server"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txbcoCode" runat="server"></aspxform:XTextBox>
                        ]
                    </div>
                    <br />
                    <table id="tableD1" runat="server" class="table table-bordered">
                        <thead class="table-secondary">
                            <tr class="text-center ">
                                <%--<td>序號</td>--%>
                                <td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>
                                <td class="tg-0pky table-secondary align-middle">
                                    <div>
                                        <div>
                                            <span class="TableText font-red">*</span>
                                            <%=PageLangs.Get("eform039_ItemType", "項目")%>
                                        </div>
                                        <div><%=PageLangs.Get("eform039_ItemTypeEmail", "(新增:公用Email帳號)")%></div>
                                    </div>
                                </td>
                                <td class="tg-0pky table-secondary align-middle"><%=PageLangs.Get("eform039_BeforeAssetNo", "更換前財產編號")%></td>
                                <td class="tg-0pky table-secondary align-middle"><%=PageLangs.Get("eform039_Type", "機器型號(Email)/序號")%>
                                    <br>
                                    <%=PageLangs.Get("eform039_Seq", "(資訊填)")%>
                                </td>
                                <td class="tg-0pky table-secondary align-middle"><%=PageLangs.Get("eform039_RentNo", "租賃代碼/未稅金額")%>

                                    <br>
                                    <%=PageLangs.Get("eform039_RentNoMemo", "(資訊填)")%>
                                </td>
                                <td class="tg-0pky table-secondary align-middle"><%=PageLangs.Get("eform039_AfterAssetNo", "更換後財產編號")%>
                                    <br>
                                    <%=PageLangs.Get("eform039_AfterAssetNoMemo", "(總務填)")%>
                                </td>
                            </tr>
                        </thead>
                        <tbody>
                            <tr id="rowD1" class="bg-white text-center">
                                <td class="d-none" style="width: 100px;">
                                    <div class="Title RowStyle">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblItemName" runat="server">lblItemName</aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <aspxform:XLabel ID="lblBeforeAssetNo" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky">
                                    <div id="divC_GStationTypeSeq" runat="server">
                                        <aspxform:XTextBox ID="txbType" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1">txb機器型號(Email)</aspxform:XTextBox>
                                        <br />
                                        <aspxform:XTextBox ID="txbSeq" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1">txb序號</aspxform:XTextBox>
                                    </div>
                                    <div id="divStationTypeSeq" runat="server">
                                        <aspxform:XLabel ID="lblType" runat="server">lbl機器型號(Email)</aspxform:XLabel>
                                        <br />
                                        <aspxform:XLabel ID="lblSeq" runat="server">lbl序號</aspxform:XLabel>
                                    </div>
                                </td>
                                <td class="tg-0pky">
                                    <div id="divC_GStationRentNoAmount" runat="server">
                                        <aspxform:XTextBox ID="txbRentNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1">txb租賃代碼</aspxform:XTextBox>
                                        <br />
                                        <aspxform:XTextBox ID="txbAmount" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1">txb未稅金額</aspxform:XTextBox>
                                    </div>
                                    <div id="div_StationRentNoAmount" runat="server">
                                        <aspxform:XLabel ID="lblRentNo" runat="server">lbl租賃代碼</aspxform:XLabel>
                                        <br />
                                        <aspxform:XLabel ID="lblAmount" runat="server">lbl未稅金額</aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                </td>
                                <td class="tg-0pky">
                                    <div id="divFStationAfterAssetNo" runat="server">
                                        <aspxform:XTextBox ID="txbAfterAssetNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1">txb更換後財產編號</aspxform:XTextBox>
                                    </div>
                                    <div id="divStationAfterAssetNo" runat="server">
                                        <aspxform:XLabel ID="lblAfterAssetNo" runat="server">lbl更換後財產編號</aspxform:XLabel>
                                    </div>
                                </td>

                            </tr>

                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <br />
                    <%--供應商--%>
                    <table id="tbSupply" runat="server" class="table table-bordered">
                        <thead class="table-secondary">
                            <%-- <tr class="text-center ">
                                <td>序號</td>
                            </tr>--%>
                        </thead>
                        <tbody>
                            <tr class="bg-white text-center">
                                <td class="tg-0pky table-secondary align-middle col-2">
                                    <div>
                                        <div>
                                            <span class="TableText font-red">*</span>
                                            <%=PageLangs.Get("eform039_Supply", "供應商")%>
                                        </div>
                                    </div>
                                </td>
                                <td class="tg-0pky text-left">
                                    <aspxform:XLabel ID="labSupply2" runat="server">lbl供應商</aspxform:XLabel>
                                    <aspxform:XLabel ID="lblSupply1" runat="server">lbl供應商1</aspxform:XLabel>
                                    <aspxform:XTextBox ID="txbSupply" runat="server" CssClass="w-50" BorderColor="#DCDCDC" BorderWidth="1">txb供應商</aspxform:XTextBox>
                                    <span class="TableText font-red">* <%=PageLangs.Get("eform039_SupplyMemo", "無供應商請輸入\"*\"")%></span>
                                </td>
                            </tr>

                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <br />

                    <h2 class="SubTitle"><%=PageLangs.Get("eform039_ApplySubTitle", "申請內容")%></h2>
                    <%--申請內容--%>
                    <table id="tableFRM039" class="table table-bordered ">
                        <%--   <thead class="table-secondary">
                        </thead>--%>
                        <tbody>
                            <tr class="bg-white text-center">
                                <td class="tg-0pky table-secondary col-2">
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("eform039_OffArea", "辦公區域")%>
                                </td>
                                <td class="tg-0pky text-left">
                                    <aspxform:XLabel ID="lblOffAreaName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="tg-0pky table-secondary col-2"><%=PageLangs.Get("eform039_UseAddress", "使用地點")%>
                                </td>
                                <td class="tg-0pky col-10 text-left">
                                    <aspxform:XLabel ID="lblUseAddress" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="tg-0pky table-secondary col-2"><%=PageLangs.Get("eform039_UseDate", "需求完成日")%>
                                </td>
                                <td class="tg-0pky text-left">
                                    <aspxform:XLabel ID="lblUseDate" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidUseDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="tg-0pky table-secondary col-2">
                                    <span class="TableText font-red">*</span>
                                    <%=PageLangs.Get("eform039_Remark", "申請說明")%>
                                </td>
                                <td class="tg-0pky text-left">
                                    <uc3:ucHtmlText ID="lblRemark" runat="server" />
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <h2 class="SubTitle"><%=PageLangs.Get("eform039_PCPsSubTitle", "目前使用中的電腦週邊相關設備")%></h2>
                    <%--目前使用中的電腦週邊相關設備--%>
                    <table id="tbPCList" class="table table-bordered">
                        <thead class="table-secondary">
                            <tr>
                                <th class="co1-1"><%=PageLangs.Get("eform039_ASNO", "資產編號")%></th>
                                <th class="co1-9"><%=PageLangs.Get("eform039_ASDESC", "說明")%></th>
                                <th class="co1-3"><%=PageLangs.Get("eform039_ASDATE", "取得日期")%></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="bg-white">
                                <td class="co1-1">00000</td>
                                <td class="co1-9">王小明</td>
                                <td class="co1-3">00000</td>
                            </tr>
                            <tr class="bg-white">
                                <td class="co1-1">00000</td>
                                <td class="co1-9">王小明</td>
                                <td class="co1-3">00000</td>
                            </tr>
                        </tbody>
                    </table>
                    <br />

                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <%--追加提示訊息--%>
                    <h2 class="SubTitle"><%= PageLangs.Get("eform039_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText1","1.申請週邊設備者，請務必填寫財產編號。") %></p>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText2","2.公用Email帳號命名原則為 用途(英文).service@topco-global.com") %></p>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText3","(ex. Email.service@topco-global.com)\r\n") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText4","3.資產管理人節點時，公用Email帳號入資產設定為：資產區別碼=B 一般資產，") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText5","科目屬性=61 生財器具，分類別號=X 其他") %></p>
                    <%--追加提示訊息--%>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                //return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                //return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {
                    ApplyItemNullValue: '<%= PageLangs.Get("eform039_validate_ApplyItemNullValue","請至少填選一組項目！") %>',
                    ddlItemTypeValue: '<%= PageLangs.Get("eform039_validate_ddlItemType","請選擇項目！") %>',
                    ddlOffAreaValue: '<%= PageLangs.Get("eform039_validate_ddlOffArea","辦公區域為必填！") %>',
                    txtRemarkValue: '<%= PageLangs.Get("eform039_validate_txtRemark","申請說明為必填！") %>',
                    NoDataValue: '<%= PageLangs.Get("eform039_validate_NoData","無資料") %>',
                };
                getPCList(YZSoft.LoginUser.Account, YZSoft.LoginUser.CoCode);
                ////getPCList('02619', 'A');
                ////getPCList('01561', 'T');
            });
        </script>
    </form>
</body>
</html>
