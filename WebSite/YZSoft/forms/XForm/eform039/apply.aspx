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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM039";
        var d1Table = "FRM039_D1";
        var srv = new FRM039Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform039_FormName", "電腦設備申請單");
        lblItemTitle.Text = PageLangs.Get("eform039_ItemType", "項目");
        lblOffAreaTitle.Text = PageLangs.Get("eform039_OffArea", "辦公區域");
        lblRemarkTitle.Text = PageLangs.Get("eform039_Remark", "申請說明");

        ddlItemType.Items.Add(new ListItem("", "-1"));
        ddlItemType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlItemType_{0}", "1"), "PC"), "1"));
        ddlItemType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlItemType_{0}", "2"), "LCD Monitor"), "2"));
        ddlItemType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlItemType_{0}", "3"), "NoteBook"), "3"));
        ddlItemType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlItemType_{0}", "4"), "電腦加裝週邊設備"), "4"));
        ddlItemType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlItemType_{0}", "5"), "公用 Email 帳號"), "5"));

        ddlOffArea.Items.Add(new ListItem("", "-1"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "1"), "台北"), "1"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "2"), "新竹"), "2"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "3"), "湖口"), "3"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "4"), "其他(台灣地區)"), "4"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "5"), "上海"), "5"));
        ddlOffArea.Items.Add(new ListItem(PageLangs.Get(string.Format("eform039_ddlOffArea_{0}", "6"), "其他(大陸地區)"), "6"));

        tableD1.SetGridAttr(d1Table, trCounts: 2);
        ddlItemType.XDataBind = ddlItemType.GetBPMBindingString(d1Table);
        hidItemName.XDataBind = hidItemName.GetBPMBindingString(d1Table);

        hidItemName.Express = string.Format("javascript('ItemTypeValueChange',{0})", ddlItemType.XDataBind);
        hidItemName.HiddenExpress = string.Format("javascript('ItemTypeValueChange',{0})", ddlItemType.XDataBind);

        txtBeforeAssetNo.XDataBind = txtBeforeAssetNo.GetBPMBindingString(d1Table);
        lblType.XDataBind = lblType.GetBPMBindingString(d1Table);
        lblSeq.XDataBind = lblSeq.GetBPMBindingString(d1Table);
        lblRentNo.XDataBind = lblRentNo.GetBPMBindingString(d1Table);
        hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);
        lblAmount.HiddenExpress = string.Format("javascript('GetThousands',{0})", hidAmount.XDataBind);
        lblAfterAssetNo.XDataBind = lblAfterAssetNo.GetBPMBindingString(d1Table);

        ddlOffArea.XDataBind = ddlOffArea.GetBPMBindingString(masterTable);
        hidOffAreaName.XDataBind = hidOffAreaName.GetBPMBindingString(masterTable);
        hidOffAreaName.Express = string.Format("javascript('OffAreaValueChange',{0})", ddlOffArea.XDataBind);
        hidOffAreaName.HiddenExpress = string.Format("javascript('OffAreaValueChange',{0})", ddlOffArea.XDataBind);

        txtUseAddress.XDataBind = txtUseAddress.GetBPMBindingString(masterTable);
        dtpUseDate.XDataBind = dtpUseDate.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);


    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform039.js?20230725001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>

                    <!-- 各表單內容 -->
                    <br />
                    <div class="mt=4">
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead class="table-secondary">
                                <tr class="text-center">
                                    <td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>
                                    <td class="table-secondary align-middle row-2">
                                        <div class="mt-2 mb-2">
                                            <div class="mt-2">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblItemTitle" runat="server"></aspxform:XLabel>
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
                                            <div><%=PageLangs.Get("eform039_AfterAssetNo", "更換後財產編號")%></div>
                                            <div><%=PageLangs.Get("eform039_AfterAssetNoMemo", "(總務填)")%></div>
                                        </div>
                                    </td>
                                    <td class="table-secondary align-middle row-2"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="rowD1" class="bg-white text-center">
                                    <td rowspan="2" class="d-none" style="width: 100px;">
                                        <div class="Title RowStyle">
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                        </div>
                                    </td>
                                    <td rowspan="2" class="align-middle col-2">
                                        <aspxform:XDropDownList ID="ddlItemType" runat="server">
                                        </aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidItemName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                    <td rowspan="2" class="align-middle col-2">
                                        <aspxform:XTextBox ID="txtBeforeAssetNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td class="col-2 p-0">
                                        <div class="text-center d-flex justify-content-center">
                                            <aspxform:XLabel ID="lblType" runat="server"></aspxform:XLabel>
                                        </div>
                                    </td>
                                    <td class="col-2 p-0">
                                        <div class="text-center d-flex justify-content-center" runat="server">
                                            <aspxform:XLabel ID="lblRentNo" runat="server"></aspxform:XLabel>
                                        </div>
                                    </td>
                                    <td rowspan="2" class="align-middle col-2">
                                        <aspxform:XLabel ID="lblAfterAssetNo" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td rowspan="2" class="align-middle col-1">
                                        <button id="btnDel" type="button" class="btn btn-link" onclick="delD1Row(this);"><%=PageLangs.Get("eform039_D1DelItem", "刪除")%></button>
                                    </td>
                                </tr>
                                <tr>
                                     <td class="col-2 p-0 align-middle">
                                        <div class="text-center d-flex justify-content-center">
                                            <aspxform:XLabel ID="lblSeq" runat="server"></aspxform:XLabel>
                                        </div>
                                    </td>
                                   <td class="col-2 p-0 align-middle">
                                        <div class="text-center d-flex justify-content-center">
                                            <aspxform:XLabel ID="lblAmount" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true" CssClass="w-100 d-none" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </td>
                                </tr>

                            </tbody>
                            <tfoot>
                                <tr class="bg-white text-center">
                                    <td class="tg-0pky" colspan="6">
                                        <button type="button" class="btn btn-secondary" onclick="addD1Row()"><%=PageLangs.Get("eform039_D1AddItem", "新增項目")%></button>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <h2 class="SubTitle"><%=PageLangs.Get("eform039_ApplySubTitle", "申請內容")%></h2>
                    <table id="tableFRM039" class="table table-bordered ">
                        <%--   <thead class="table-secondary"></thead>--%>
                        <tbody>
                            <tr class="bg-white">
                                <td class="table-secondary  text-center align-middle col-3">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblOffAreaTitle" runat="server"></aspxform:XLabel>

                                </td>
                                <td class="col-9 text-left">
                                    <aspxform:XDropDownList ID="ddlOffArea" runat="server" CssClass="w-25">
                                        <%-- <asp:ListItem Value="-1" Text=""> </asp:ListItem>
                                        <asp:ListItem Value="1" Text="台北"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="新竹"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="湖口"></asp:ListItem>
                                        <asp:ListItem Value="4" Text="其他(台灣地區)"></asp:ListItem>
                                        <asp:ListItem Value="5" Text="上海"></asp:ListItem>
                                        <asp:ListItem Value="6" Text="其他(大陸地區)"></asp:ListItem>--%>
                                    </aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidOffAreaName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary  text-center align-middle col-3"><%=PageLangs.Get("eform039_UseAddress", "使用地點")%>
                                </td>
                                <td class="col-9 text-left">
                                    <aspxform:XTextBox ID="txtUseAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25 "></aspxform:XTextBox>
                                    <span class="font-red"><%=PageLangs.Get("eform039_UseAddressMemo", "(常駐地點)")%></span>
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-3"><%=PageLangs.Get("eform039_UseDate", "需求完成日")%>
                                </td>
                                <td class="col-9 text-left">
                                    <aspxform:XDateTimePicker ID="dtpUseDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-25" />
                                </td>
                            </tr>
                            <tr class="bg-white">
                                <td class="table-secondary text-center align-middle col-3">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblRemarkTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-9 text-left">
                                    <span class="font-red "><%=PageLangs.Get("eform039_RemarkMemo", "公用Email帳號請登打在此")%></span>
                                    <br />
                                    <aspxform:XTextBox ID="txtRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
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
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <h2 class="SubTitle"><%= PageLangs.Get("eform039_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText1","1.申請週邊設備者，請務必填寫財產編號。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText2","2.公用Email帳號命名原則為 用途(英文).service@topco-global.com") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform039_label_ListText3","(ex. Email.service@topco-global.com)") %></p>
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

            TOPCO.FnsReady.push(function (data) {
                //表單載入後事件
                validateMsg = {
                    ApplyItemNullValue: '<%= PageLangs.Get("eform039_validate_ApplyItemNullValue","請至少填選一組項目！") %>',
                    ddlItemTypeValue: '<%= PageLangs.Get("eform039_validate_ddlItemType","請選擇項目！") %>',
                    ddlOffAreaValue: '<%= PageLangs.Get("eform039_validate_ddlOffArea","辦公區域為必填！") %>',
                    txtRemarkValue: '<%= PageLangs.Get("eform039_validate_txtRemark","申請說明為必填！") %>',
                    NoDataValue: '<%= PageLangs.Get("eform039_validate_NoData","無資料") %>',
                };
                getPCList(YZSoft.LoginUser.Account, YZSoft.LoginUser.CoCode);
                TOPCO.lockRejectForm();
            });
        </script>
    </form>
</body>
</html>
