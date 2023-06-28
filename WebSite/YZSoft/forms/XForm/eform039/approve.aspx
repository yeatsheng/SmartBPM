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
        var formData = GetFormData<Form039Data>();
        uceFormHeader.FormName = PageLangs.Get("eform039_FormName", "電腦設備申請單");
        lblSupplyTitle.Text = PageLangs.Get("eform039_Supply", "供應商");
        lblAfterAssetNoTitle.Text = PageLangs.Get("eform039_AfterAssetNo", "更換後財產編號");

        tableD1.SetGridAttr(d1Table);

        lblItemName.XDataBind = lblItemName.GetBPMBindingString(d1Table);
        hidItemType.XDataBind = hidItemType.GetBPMBindingString(d1Table);
        lblBeforeAssetNo.XDataBind = lblBeforeAssetNo.GetBPMBindingString(d1Table);


        hidBpStation.Value = GetBPstation();


        if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        {
            spaAfterAssetNo.Visible = true;
            txbAfterAssetNo.XDataBind = txbAfterAssetNo.GetBPMBindingString(d1Table);
            divFStationAfterAssetNo.Visible = true;
            divStationAfterAssetNo.Visible = false;
        }
        else
        {
            divFStationAfterAssetNo.Visible = false;
            divStationAfterAssetNo.Visible = true;
            lblAfterAssetNo.XDataBind = lblAfterAssetNo.GetBPMBindingString(d1Table);
        }

        //hidTip.Value = Request["pid"];
        if (Array.IndexOf(new string[] { "C", "G", "D", "F", "E", "FINISH" }, GetBPstation()) != -1)
        {
            tbSupply.Visible = true;
        }
        else if (Request["pid"] == null) //其他匣開啟表單顯示供應商
        {
            tbSupply.Visible = true;
            uceFormComment.Visible = false;
        }
        else
        {
            tbSupply.Visible = false;//預設隱藏
        }

        if (Array.IndexOf(new string[] { "A", "H", "B" }, GetBPstation()) != -1)
        {
            divC_GStationTypeSeq.Visible = false;
            divC_GStationRentNoAmount.Visible = false;
            divStationTypeSeq.Visible = false;
            div_StationRentNoAmount.Visible = false;
        }
        else if (Array.IndexOf(new string[] { "C", "G" }, GetBPstation()) != -1)
        {
            txbType.XDataBind = txbType.GetBPMBindingString(d1Table);
            txbSeq.XDataBind = txbSeq.GetBPMBindingString(d1Table);
            txbRentNo.XDataBind = txbRentNo.GetBPMBindingString(d1Table);
            txbAmount.XDataBind = txbAmount.GetBPMBindingString(d1Table);

            tbSupply.Visible = true;
            txtSupply.XDataBind = txtSupply.GetBPMBindingString(masterTable);
            spaSupply.Visible = true;
            txtSupply.Visible = true;
            lblSupply.Visible = false;
            spaSupplyMSG.Visible = true;

            divC_GStationTypeSeq.Visible = true;
            divC_GStationRentNoAmount.Visible = true;

            divStationTypeSeq.Visible = false;
            div_StationRentNoAmount.Visible = false;
        }
        else
        {
            lblType.XDataBind = lblType.GetBPMBindingString(d1Table);
            lblSeq.XDataBind = lblSeq.GetBPMBindingString(d1Table);
            lblRentNo.XDataBind = lblRentNo.GetBPMBindingString(d1Table);

            hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);
            lblAmount.HiddenExpress = string.Format("javascript('GetThousands',{0})", hidAmount.XDataBind);

            lblSupply.XDataBind = lblSupply.GetBPMBindingString(masterTable);
            spaSupply.Visible = false;
            txtSupply.Visible = false;
            lblSupply.Visible = true;
            spaSupplyMSG.Visible = false;

            divC_GStationTypeSeq.Visible = false;
            divC_GStationRentNoAmount.Visible = false;


            divStationTypeSeq.Visible = true;
            div_StationRentNoAmount.Visible = true;
            //追加判斷是否是無資料,控制顯示該區塊
            divStationTypeSeq.Attributes["Class"] = "d-none";
            div_StationRentNoAmount.Attributes["Class"] = "d-none";
            lblType.HiddenExpress = string.Format("javascript('UICtl',{0})", lblType.XDataBind);
            lblSeq.HiddenExpress = string.Format("javascript('UICtl',{0})", lblSeq.XDataBind);
            lblRentNo.HiddenExpress = string.Format("javascript('UICtl',{0})", lblRentNo.XDataBind);
            hidAmount.HiddenExpress = string.Format("javascript('UICtl',{0})", hidAmount.XDataBind);
            //追加判斷是否是無資料,控制顯示該區塊
        }

        lblOffAreaName.XDataBind = lblOffAreaName.GetBPMBindingString(masterTable);
        lblUseAddress.XDataBind = lblUseAddress.GetBPMBindingString(masterTable);
        hidUseDate.XDataBind = hidUseDate.GetBPMBindingString(masterTable);
        lblUseDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidUseDate.XDataBind);

        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable);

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
    <script src="../../scripts/eForm/eform039.js?202107"></script>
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

                    <%-- <div>
                        <input type="text" id="hidTip" runat="server">
                    </div>--%>
                    <!-- 各表單內容 -->
                    <div>
                        <input type="hidden" id="hidBpStation" runat="server">
                    </div>
                    <div class="mt-4 mb-4">
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead class="table-secondary">
                                <tr class="text-center">
                                    <%--<td>序號</td>--%>
                                    <td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>
                                    <td class="table-secondary align-middle col-2">
                                        <div class="mt-2 mb-2">
                                            <div class="mt-2">
                                                <%=PageLangs.Get("eform039_ItemType", "項目")%>
                                            </div>
                                            <div class="mt-2">
                                                <%=PageLangs.Get("eform039_ItemTypeEmail", "(新增:公用Email帳號)")%>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="table-secondary align-middle row-2 col-2"><%=PageLangs.Get("eform039_BeforeAssetNo", "更換前財產編號")%></td>
                                    <td class="table-secondary align-middle row-2 col-2">
                                        <div class="col text-left pl-3 pr-0">
                                            <div><%=PageLangs.Get("eform039_Type", "機器型號(Email)/序號")%></div>
                                            <div><%=PageLangs.Get("eform039_Seq", "(資訊填)")%></div>
                                        </div>
                                    </td>
                                    <td class="table-secondary align-middle row-2 col-2">
                                        <div class="col text-left pl-3 pr-0">
                                            <div><%=PageLangs.Get("eform039_RentNo", "租賃代碼/未稅金額")%></div>
                                            <div><%=PageLangs.Get("eform039_RentNoMemo", "(資訊填)")%></div>
                                        </div>
                                    </td>
                                    <td class="table-secondary align-middle row-2 col-2">
                                        <div class="col text-left pl-3 pr-0">
                                            <div>
                                                <span id="spaAfterAssetNo" class="font-red" runat="server" visible="false">*</span>
                                                <aspxform:XLabel ID="lblAfterAssetNoTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div><%=PageLangs.Get("eform039_AfterAssetNoMemo", "(總務填)")%></div>
                                        </div>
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
                                    <td class="align-middle col-2">
                                        <aspxform:XLabel ID="lblItemName" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidItemType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle col-2">
                                        <aspxform:XLabel ID="lblBeforeAssetNo" CssClass="text-break" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td id="tdTypeSeq" class="col-2 p-0">
                                        <div id="divC_GStationTypeSeq" runat="server" class="mt-2 mb-2">
                                            <div class="col text-left">
                                                <aspxform:XTextBox ID="txbType" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txbSeq" runat="server" CssClass="w-100 mt-3" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <div id="divStationTypeSeq" runat="server">
                                            <div class="text-center d-flex justify-content-center" id="divType">
                                                <aspxform:XLabel ID="lblType" CssClass="text-break" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div id="divSeq" class="border-top text-center d-flex justify-content-center" style="border-block-start: 1px solid #b6b6b6;">
                                                <aspxform:XLabel ID="lblSeq" CssClass="text-break" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                    </td>
                                    <td id="tdRentNoAmount" class="col-2 p-0">
                                        <div id="divC_GStationRentNoAmount" runat="server" class="mt-2 mb-2">
                                            <div class="col text-left">
                                                <aspxform:XTextBox ID="txbRentNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txbAmount" runat="server" CssClass="w-100 mt-3" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <div id="div_StationRentNoAmount" runat="server">
                                            <div class="text-center d-flex justify-content-center" id="divRentNo">
                                                <aspxform:XLabel ID="lblRentNo" CssClass="text-break" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div id="divAmount" class="border-top text-center d-flex justify-content-center" style="border-block-start: 1px solid #b6b6b6;">
                                                <aspxform:XLabel ID="lblAmount" CssClass="text-break" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true" CssClass="w-100 d-none" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="col-2 align-middle">
                                        <div id="divFStationAfterAssetNo" runat="server">
                                            <aspxform:XTextBox ID="txbAfterAssetNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                        <div id="divStationAfterAssetNo" runat="server">
                                            <uc3:ucHtmlText ID="lblAfterAssetNo" runat="server" />
                                        </div>
                                    </td>
                                </tr>

                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                    <table id="tbSupply" runat="server" class="table table-bordered">
                        <thead class="table-secondary">
                            <%-- <tr class="text-center "> <td>序號</td> </tr>--%>
                        </thead>
                        <tbody>
                            <tr class="bg-white text-center">
                                <td class="table-secondary align-middle col-2">
                                    <div>
                                        <div>
                                            <span id="spaSupply" class="font-red" runat="server">*</span>
                                            <aspxform:XLabel ID="lblSupplyTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </td>
                                <td class="text-left">
                                    <aspxform:XLabel ID="lblSupply" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtSupply" runat="server" CssClass="w-50" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    <br />
                                    <span id="spaSupplyMSG" class="font-red" runat="server">* <%=PageLangs.Get("eform039_SupplyMemo", "無供應商請輸入\"*\"")%></span>
                                </td>
                            </tr>

                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>

                    <h2 class="SubTitle"><%=PageLangs.Get("eform039_ApplySubTitle", "申請內容")%></h2>
                    <table id="tableFRM039" class="table table-bordered ">
                        <%-- <thead class="table-secondary"> </thead>--%>
                        <tbody>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-2">
                                    <%=PageLangs.Get("eform039_OffArea", "辦公區域")%>
                                </td>
                                <td class="text-left">
                                    <aspxform:XLabel ID="lblOffAreaName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-2"><%=PageLangs.Get("eform039_UseAddress", "使用地點")%>
                                </td>
                                <td class="col-10 text-left">
                                    <aspxform:XLabel ID="lblUseAddress" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-2"><%=PageLangs.Get("eform039_UseDate", "需求完成日")%>
                                </td>
                                <td class="text-left">
                                    <aspxform:XLabel ID="lblUseDate" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidUseDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-2">
                                    <%=PageLangs.Get("eform039_Remark", "申請說明")%>
                                </td>
                                <td class="text-left">
                                    <uc3:ucHtmlText ID="lblRemark" runat="server" />
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <h2 class="SubTitle"><%=PageLangs.Get("eform039_PCPsSubTitle", "目前使用中的電腦週邊相關設備")%></h2>
                    <table id="tbPCList" class="table table-bordered">
                        <thead class="table-secondary">
                            <tr>
                                <td class="co1-1"><%=PageLangs.Get("eform039_ASNO", "資產編號")%></td>
                                <td class="co1-9"><%=PageLangs.Get("eform039_ASDESC", "說明")%></td>
                                <td class="co1-3"><%=PageLangs.Get("eform039_ASDATE", "取得日期")%></td>
                            </tr>
                        </thead>
                        <tbody>
                        </tbody>
                    </table>
                    <br />

                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <h2 class="SubTitle"><%= PageLangs.Get("eform039_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText1","1.申請週邊設備者，請務必填寫財產編號。") %></p>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText2","2.公用Email帳號命名原則為 用途(英文).service@topco-global.com") %></p>
                    <p class="ListText "><%= PageLangs.Get("eform039_label_ListText3","(ex. Email.service@topco-global.com)\r\n") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText4","3.資產管理人節點時，公用Email帳號入資產設定為：資產區別碼=B 一般資產，") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText5","科目屬性=61 生財器具，分類別號=X 其他") %></p>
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
        <style>
            .table-bordered td {
                border: 1px solid #b6b6b6;
            }
        </style>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                validateMsg = {
                    ApplyItemNullValue: '<%= PageLangs.Get("eform039_validate_ApplyItemNullValue","請至少填選一組項目！") %>',
                    ddlItemTypeValue: '<%= PageLangs.Get("eform039_validate_ddlItemType","請選擇項目！") %>',
                    ddlOffAreaValue: '<%= PageLangs.Get("eform039_validate_ddlOffArea","辦公區域為必填！") %>',
                    txtRemarkValue: '<%= PageLangs.Get("eform039_validate_txtRemark","申請說明為必填！") %>',
                    NoDataValue: '<%= PageLangs.Get("eform039_validate_NoData","無資料") %>',
                    AfterAssetNoValue: '<%= PageLangs.Get("eform039_validate_AfterAssetNo","更換後財產編號為必填！") %>',
                    SupplyValue: '<%= PageLangs.Get("eform039_validate_Supply","供應商為必填！") %>',
                };
                var EmpNo = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].ApplyEmpNo;
                var coCode = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].Cocode;
                getPCList(EmpNo, coCode);

                resizeTable();
                $(window).resize(function () {
                    resizeTable();
                });
                function resizeTable() {
                    //console.log('----------------------------------------');
                    if (Array("D", "F", "E", "FINISH",'').indexOf($('#hidBpStation').val()) != -1) {
                        $('#tableD1 tbody tr').each(function () {
                            //console.log($(this).find('#lblItemName span').text());
                            var maxH1 = 0;
                            var maxH2 = 0;
                            var minH1 = 33;
                            var minH2 = 33;

                            var $divTypeH = $(this).find('#divType span').height();
                            var $divRentNoH = $(this).find('#divRentNo span').height();
                            if ($divTypeH >= $divRentNoH) { maxH1 = $divTypeH; }
                            if ($divTypeH < $divRentNoH) { maxH1 = $divRentNoH; }
                            maxH1 = maxH1 + 0;
                            if (maxH1 < minH1) { maxH1 = minH1; }

                            //重新設定div高度
                            $(this).find('#divType').height(maxH1);
                            $(this).find('#divRentNo').height(maxH1);

                            var $divSeqH = $(this).find('#divSeq span').height();
                            var $divAmountH = $(this).find('#divAmount span').height();

                            if ($divSeqH >= $divAmountH) { maxH2 = $divSeqH; }
                            if ($divSeqH < $divAmountH) { maxH2 = $divAmountH; }
                            maxH2 = maxH2 + 0;
                            if (maxH2 < minH2) { maxH2 = minH2; }

                            //重新設定div高度
                            $(this).find('#divSeq').height(maxH2);
                            $(this).find('#divAmount').height(maxH2);

                            //重新設定td高度
                            $(this).find('#tdTypeSeq').height(maxH1 + maxH2);
                            $(this).find('#tdRentNoAmount').height(maxH1 + maxH2);
                            //console.log($(this).find('#lblItemName span').text() + ' maxH1:' + maxH1 + ',maxH2:' + maxH2 + ',sum:' + (maxH1 + maxH2))
                        });
                    }
                }


            });
        </script>
    </form>
</body>
</html>
